# nvarray full benchmark (x86_64, linux)

**2026-12-16 14:31 MST** · **4022 benchmark measurements** · **2011 NumPy comparisons**

nvarray faster than NumPy: **2003/2011**
Median nvarray vs NumPy: **3.37× faster** · Average nvarray vs NumPy: **5.50× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D repeat, axis 1 **NumPy wins** | 48 × 64, count 2 | 6,772.9 | 17,969.3 | 2.65× slower |
| asarray **NumPy wins** | 1,024 elements | 82.9 | 89.2 | 1.08× slower |
| asarray **NumPy wins** | 3 elements | 83.1 | 88.9 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.0 | 87.4 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.0 | 87.1 | 1.05× slower |
| 2D repeat, axis 1 **NumPy wins** | 8 × 12, count 2 | 1,074.4 | 1,113.1 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 47.3 | 47.6 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 47.0 | 47.1 | 1.00× slower |
| Output reuse: power | 512 × 3, float64 | 25,156.1 | 24,811.5 | 1.01× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,123.5 | 60,245.2 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,944.3 | 21,662.2 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,515.3 | 65,335.0 | 1.08× faster |
| divmod | 1,024 elements | 10,263.6 | 9,334.9 | 1.10× faster |
| Array method: tolist | 1,024 elements | 13,835.8 | 12,574.4 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 218.6 | 198.3 | 1.10× faster |
| Array method: transpose | 3 elements | 235.3 | 210.2 | 1.12× faster |
| less equal | 1,024 elements | 605.0 | 536.5 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 283.7 | 248.7 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,719.7 | 2,379.6 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 138.2 | 120.9 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 137.6 | 120.2 | 1.14× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 140.2 | 122.4 | 1.15× faster |
| Array method: tolist | 3 elements | 127.9 | 111.5 | 1.15× faster |
| Array method: transpose | 1,024 elements | 234.6 | 202.7 | 1.16× faster |
| Arguments: asarray copy | 512 × 3, float64 | 138.9 | 120.0 | 1.16× faster |
| Array method: reshape | 1,024 elements | 208.0 | 178.8 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.1 | 148.2 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 144.3 | 120.0 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,601.1 | 1,318.8 | 1.21× faster |
| Array method: tobytes | 3 elements | 106.8 | 87.8 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,142.9 | 2,479.4 | 1.27× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,795.6 | 50,956.0 | 1.27× faster |
| Output reuse: floor | 512 × 3, float64 | 780.3 | 608.9 | 1.28× faster |
| square | 3 elements | 371.8 | 288.6 | 1.29× faster |
| Output reuse: ceil | 512 × 3, float64 | 779.9 | 603.7 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,575.0 | 9,716.2 | 1.29× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,158.6 | 44,861.5 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,570.6 | 9,595.6 | 1.31× faster |
| where | 1,024 elements | 1,744.8 | 1,317.1 | 1.32× faster |
| isfinite | 1,024 elements | 596.2 | 447.1 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 158.6 | 118.5 | 1.34× faster |
| Array method: reshape | 3 elements | 211.2 | 157.8 | 1.34× faster |
| Arguments: astype copy | 512 × 3, float64 | 157.4 | 116.5 | 1.35× faster |
| integer divide | 1,024 elements, int64 | 2,460.3 | 1,802.0 | 1.37× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,649.5 | 1,206.5 | 1.37× faster |
| Output reuse: divide | 512 × 3, float64 | 1,474.2 | 1,063.8 | 1.39× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,464.6 | 1,770.7 | 1.39× faster |
| Output reuse: square | 8 × 3, float64 | 404.4 | 290.2 | 1.39× faster |
| Output reuse: trunc | 8 × 3, float64 | 404.8 | 290.2 | 1.39× faster |
| sqrt | 1,024 elements | 1,202.3 | 857.7 | 1.40× faster |
| integer true divide | 1,024 elements, int64 | 2,536.6 | 1,800.8 | 1.41× faster |
| Array method: ravel | 3 elements | 139.6 | 99.0 | 1.41× faster |
| Array method: ravel | 1,024 elements | 139.6 | 98.8 | 1.41× faster |
| Arguments: bincount weights | 512 elements | 1,047.5 | 739.3 | 1.42× faster |
| ceil | 1,024 elements | 607.1 | 427.0 | 1.42× faster |
| floor | 1,024 elements | 607.4 | 423.9 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,295.5 | 892.0 | 1.45× faster |
| Output reuse: arccos | 8 × 3, float64 | 535.1 | 366.6 | 1.46× faster |
| float64 | scalar 3 | 133.6 | 91.3 | 1.46× faster |
| float64 | scalar 1,024 | 133.6 | 90.2 | 1.48× faster |
| Output reuse: sinh | 8 × 3, float64 | 742.3 | 501.0 | 1.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 996.7 | 671.4 | 1.48× faster |
| Output reuse: cos | 8 × 3, float64 | 536.1 | 360.9 | 1.49× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,238.8 | 1,493.2 | 1.50× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 857.6 | 571.3 | 1.50× faster |
| Output reuse: floor divide | 8 × 3, float64 | 852.6 | 564.5 | 1.51× faster |
| iterable | 1,024 elements | 127.6 | 84.4 | 1.51× faster |
| sqrt out | 512 elements | 793.4 | 523.0 | 1.52× faster |
| integer subtract | 1,024 elements, int64 | 663.1 | 434.9 | 1.52× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,444.5 | 943.0 | 1.53× faster |
| Output reuse: power | 8 × 3, float64 | 1,047.4 | 683.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,213.4 | 2,094.3 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 673.1 | 436.4 | 1.54× faster |
| Output reuse: tan | 8 × 3, float64 | 556.1 | 359.3 | 1.55× faster |
| iterable | 3 elements | 130.5 | 84.1 | 1.55× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,408.2 | 898.7 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 389.3 | 247.0 | 1.58× faster |
| array | 3 elements | 319.0 | 200.8 | 1.59× faster |
| Output reuse: sin | 8 × 3, float64 | 563.0 | 354.3 | 1.59× faster |
| zeros | 1,024 elements | 292.0 | 183.2 | 1.59× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 63,159.3 | 39,437.3 | 1.60× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,834.0 | 1,144.5 | 1.60× faster |
| nvarray | 3 elements | 169.8 | 105.9 | 1.60× faster |
| zeros | 3 elements | 169.5 | 105.6 | 1.61× faster |
| empty | 3 elements | 167.3 | 103.9 | 1.61× faster |
| divide | 1,024 elements | 1,002.4 | 616.6 | 1.63× faster |
| greater equal | 1,024 elements | 560.3 | 343.1 | 1.63× faster |
| true divide | 1,024 elements | 1,012.2 | 618.4 | 1.64× faster |
| Output reuse: isfinite | 512 × 3, float64 | 720.7 | 439.8 | 1.64× faster |
| Array method: min | 1,024 elements | 727.1 | 443.6 | 1.64× faster |
| Output reuse: remainder | 8 × 3, float64 | 824.4 | 499.8 | 1.65× faster |
| ndim | 1,024 elements | 179.4 | 108.7 | 1.65× faster |
| ndim | 3 elements | 179.8 | 108.5 | 1.66× faster |
| Output reuse: abs | 512 × 3, float64 | 791.6 | 477.5 | 1.66× faster |
| subtract | 1,024 elements | 777.8 | 467.9 | 1.66× faster |
| greater | 1,024 elements | 573.5 | 344.4 | 1.67× faster |
| normalize | 1,024 elements | 2,839.5 | 1,704.1 | 1.67× faster |
| log | 1,024 elements | 6,122.0 | 3,672.6 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,868.6 | 5,254.8 | 1.69× faster |
| integer add | 1,024 elements, int64 | 643.6 | 380.1 | 1.69× faster |
| add | 3 elements | 381.1 | 223.9 | 1.70× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,231.5 | 10,079.5 | 1.71× faster |
| trunc | 1,024 elements | 643.1 | 376.1 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 540.5 | 315.1 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 818.2 | 473.5 | 1.73× faster |
| Output reuse: rint | 512 × 3, float64 | 792.7 | 458.7 | 1.73× faster |
| Array method: astype | 1,024 elements | 805.5 | 465.4 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,335.0 | 1,349.1 | 1.73× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,005.8 | 581.1 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 2,826.6 | 1,625.7 | 1.74× faster |
| in-place floor divide | 1,024 elements | 2,020.5 | 1,159.0 | 1.74× faster |
| Output reuse: log | 8 × 3, float64 | 542.4 | 310.6 | 1.75× faster |
| empty | 1,024 elements | 208.8 | 119.3 | 1.75× faster |
| abs | 1,024 elements | 670.7 | 382.8 | 1.75× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,955.8 | 2,254.5 | 1.75× faster |
| not equal | 1,024 elements | 561.3 | 319.5 | 1.76× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,771.5 | 4,986.5 | 1.76× faster |
| Output reuse: add | 512 × 3, float64 | 1,017.4 | 577.9 | 1.76× faster |
| Output reuse: trunc | 512 × 3, float64 | 792.6 | 449.6 | 1.76× faster |
| integer negative | 1,024 elements, int64 | 574.2 | 325.4 | 1.76× faster |
| isinf | 1,024 elements | 579.2 | 327.5 | 1.77× faster |
| exp | 1,024 elements | 6,048.7 | 3,420.1 | 1.77× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 892.5 | 504.0 | 1.77× faster |
| Output reuse: exp | 512 × 3, float64 | 8,685.0 | 4,895.8 | 1.77× faster |
| empty like | 3 elements | 279.2 | 157.2 | 1.78× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,247.0 | 1,264.5 | 1.78× faster |
| frombuffer.writable | 1,024 elements | 236.4 | 133.0 | 1.78× faster |
| size | 3 elements | 217.5 | 122.3 | 1.78× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,225.0 | 1,250.1 | 1.78× faster |
| absolute | 1,024 elements | 679.2 | 381.5 | 1.78× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,704.0 | 4,885.0 | 1.78× faster |
| less | 1,024 elements | 616.4 | 345.0 | 1.79× faster |
| size | 1,024 elements | 217.7 | 121.8 | 1.79× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,670.5 | 934.0 | 1.79× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 894.5 | 500.0 | 1.79× faster |
| concatenate | 1,024 elements | 1,006.9 | 562.8 | 1.79× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,974.0 | 9,486.0 | 1.79× faster |
| signbit | 1,024 elements | 532.1 | 297.1 | 1.79× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 939.4 | 523.2 | 1.80× faster |
| equal | 1,024 elements | 574.2 | 319.8 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 2,589.4 | 1,434.8 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,631.5 | 903.5 | 1.81× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,248.7 | 688.0 | 1.81× faster |
| random.rand | 1,024 elements | 6,150.8 | 3,384.0 | 1.82× faster |
| multiply | 3 elements | 381.4 | 209.0 | 1.82× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,066.3 | 583.9 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 617.6 | 337.8 | 1.83× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,281.3 | 699.1 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 2,498.1 | 1,356.9 | 1.84× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,268.6 | 1,226.1 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,489.0 | 804.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 457.5 | 246.2 | 1.86× faster |
| logical and | 1,024 elements | 1,681.5 | 904.8 | 1.86× faster |
| sinh | 3 elements | 396.4 | 213.1 | 1.86× faster |
| fabs | 3 elements | 362.0 | 194.4 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,451.0 | 9,361.0 | 1.86× faster |
| arcsinh | 3 elements | 403.4 | 215.7 | 1.87× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,422.3 | 760.3 | 1.87× faster |
| frombuffer.writable | 3 elements | 247.8 | 132.4 | 1.87× faster |
| Arguments: tobytes order | 512 × 3, float64 | 905.4 | 483.5 | 1.87× faster |
| subtract | 3 elements | 377.2 | 201.3 | 1.87× faster |
| Output reuse: arcsin | 8 × 3, float64 | 541.0 | 288.5 | 1.88× faster |
| Output reuse: arctan | 8 × 3, float64 | 534.3 | 284.9 | 1.88× faster |
| fromiter | 3 elements | 543.9 | 289.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 981.0 | 521.0 | 1.88× faster |
| log10 | 3 elements | 383.1 | 203.3 | 1.88× faster |
| nvarray | 1,024 elements | 326.8 | 173.1 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,525.5 | 804.5 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,457.5 | 766.5 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 576.1 | 302.7 | 1.90× faster |
| Array method: max | 1,024 elements | 766.0 | 401.7 | 1.91× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,522.7 | 13,369.9 | 1.91× faster |
| 3D vector addition | pre-existing rows | 405.4 | 211.9 | 1.91× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,678.3 | 13,383.7 | 1.92× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,764.0 | 919.0 | 1.92× faster |
| 2D vector addition | pre-existing rows | 405.2 | 210.6 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 283.8 | 147.4 | 1.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,268.5 | 13,573.8 | 1.94× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,481.0 | 765.0 | 1.94× faster |
| Arguments: fromiter count | 8 Python integers | 696.9 | 359.9 | 1.94× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 793.6 | 409.2 | 1.94× faster |
| Output reuse: expm1 | 8 × 3, float64 | 560.7 | 287.5 | 1.95× faster |
| integer operator.negative | 1,024 elements, int64 | 623.1 | 319.3 | 1.95× faster |
| Array method: all | 1,024 elements | 1,330.6 | 681.7 | 1.95× faster |
| fmin | 1,024 elements | 743.2 | 380.7 | 1.95× faster |
| column stack | 1,024 elements | 2,601.9 | 1,331.6 | 1.95× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,931.5 | 2,008.5 | 1.96× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,788.5 | 913.0 | 1.96× faster |
| Output reuse: log2 | 8 × 3, float64 | 572.2 | 292.0 | 1.96× faster |
| expm1 | 3 elements | 375.9 | 191.7 | 1.96× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,506.5 | 767.5 | 1.96× faster |
| negative | 1,024 elements | 583.9 | 297.2 | 1.96× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,494.0 | 759.0 | 1.97× faster |
| integer operator.subtract | 1,024 elements, int64 | 821.3 | 417.1 | 1.97× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,802.8 | 2,438.3 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,954.0 | 2,003.5 | 1.97× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 994.2 | 503.3 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 498.7 | 252.4 | 1.98× faster |
| log1p | 3 elements | 382.0 | 193.2 | 1.98× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,988.0 | 2,013.0 | 1.98× faster |
| Array method: copy | 3 elements | 243.1 | 122.7 | 1.98× faster |
| log2 | 3 elements | 376.3 | 189.8 | 1.98× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,332.5 | 671.5 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,596.0 | 803.0 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,615.0 | 812.5 | 1.99× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,013.5 | 2,017.5 | 1.99× faster |
| log | 3 elements | 372.2 | 187.0 | 1.99× faster |
| rint | 1,024 elements | 615.9 | 308.7 | 2.00× faster |
| arcsin | 3 elements | 373.7 | 186.9 | 2.00× faster |
| empty like | 1,024 elements | 311.9 | 155.7 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,543.0 | 769.5 | 2.01× faster |
| copy | 3 elements | 427.2 | 212.5 | 2.01× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,362.5 | 1,173.5 | 2.01× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 983.0 | 488.0 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,528.0 | 758.5 | 2.01× faster |
| arctan | 3 elements | 375.8 | 186.5 | 2.02× faster |
| Array method: flatten | 3 elements | 247.9 | 123.0 | 2.02× faster |
| Output reuse: degrees | 8 × 3, float64 | 415.3 | 206.0 | 2.02× faster |
| exp | 3 elements | 373.5 | 185.1 | 2.02× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,627.5 | 805.5 | 2.02× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,616.5 | 799.5 | 2.02× faster |
| Output reuse: invert | 512 × 3, int64 | 667.3 | 329.9 | 2.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,156.5 | 2,053.5 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,410.7 | 696.7 | 2.02× faster |
| arctan2 | 3 elements | 411.1 | 203.0 | 2.03× faster |
| interp.periodic | 1,024 elements | 38,038.2 | 18,775.8 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 443.9 | 218.8 | 2.03× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,415.5 | 1,190.0 | 2.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,165.5 | 2,052.0 | 2.03× faster |
| logical xor | 3 elements | 386.9 | 190.5 | 2.03× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,549.5 | 760.5 | 2.04× faster |
| sin out | 8 elements | 447.0 | 218.5 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 446.8 | 218.2 | 2.05× faster |
| integer add | 3 elements, int64 | 375.6 | 183.0 | 2.05× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 533.0 | 259.6 | 2.05× faster |
| integer multiply | 1,024 elements, int64 | 768.2 | 373.7 | 2.06× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,007.5 | 489.5 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,206.0 | 2,042.0 | 2.06× faster |
| radians | 3 elements | 335.3 | 162.6 | 2.06× faster |
| 3D vector subtraction | pre-existing rows | 401.8 | 194.8 | 2.06× faster |
| Output reuse: greater equal | 512 × 3, float64 | 834.4 | 403.3 | 2.07× faster |
| argmin | 1,024 elements | 1,142.4 | 551.8 | 2.07× faster |
| integer less | 1,024 elements, int64 | 692.1 | 334.2 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,259.5 | 2,055.0 | 2.07× faster |
| Output reuse: concatenate | 8 × 3, float64 | 789.6 | 380.8 | 2.07× faster |
| Output reuse: divide | 8 × 3, float64 | 654.9 | 315.8 | 2.07× faster |
| cumprod | 1,024 elements | 5,248.9 | 2,530.6 | 2.07× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,185.1 | 29,952.5 | 2.08× faster |
| Output reuse: radians | 8 × 3, float64 | 415.6 | 200.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,649.5 | 793.0 | 2.08× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,028.0 | 4,339.3 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 402.1 | 193.2 | 2.08× faster |
| deg2rad | 3 elements | 338.9 | 162.7 | 2.08× faster |
| Output reuse: greater | 512 × 3, float64 | 839.9 | 402.9 | 2.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 419.1 | 201.0 | 2.09× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,134.8 | 544.0 | 2.09× faster |
| integer greater | 1,024 elements, int64 | 695.2 | 333.1 | 2.09× faster |
| 2D vector component-wise multiplication | pre-existing rows | 419.8 | 200.2 | 2.10× faster |
| fmax | 1,024 elements | 779.0 | 371.3 | 2.10× faster |
| integer greater equal | 1,024 elements, int64 | 698.1 | 332.1 | 2.10× faster |
| frombuffer | 3 elements | 256.3 | 121.8 | 2.10× faster |
| integer less equal | 1,024 elements, int64 | 703.5 | 333.9 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,593.0 | 755.5 | 2.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 879.5 | 415.5 | 2.12× faster |
| integer operator.add | 1,024 elements, int64 | 777.5 | 366.1 | 2.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,082.5 | 509.5 | 2.12× faster |
| frombuffer | 1,024 elements | 256.1 | 120.4 | 2.13× faster |
| Array method: astype | 3 elements | 308.6 | 145.0 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,331.5 | 1,560.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,702.0 | 1,730.0 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 465.9 | 217.6 | 2.14× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,201.0 | 560.5 | 2.14× faster |
| where(condition): 1d | 8 elements | 374.7 | 174.6 | 2.15× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,926.2 | 897.5 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,495.0 | 696.0 | 2.15× faster |
| fmin.different | 1,024 elements | 704.9 | 327.7 | 2.15× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,112.5 | 982.0 | 2.15× faster |
| rad2deg | 3 elements | 334.8 | 155.6 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,805.5 | 2,696.5 | 2.15× faster |
| Arguments: transpose axes | 512 × 3, float64 | 469.2 | 217.9 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,416.1 | 656.1 | 2.16× faster |
| Output reuse: log10 | 8 × 3, float64 | 627.7 | 290.5 | 2.16× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.0 | 578.5 | 2.16× faster |
| integer divmod | 3 elements, int64 | 993.0 | 459.0 | 2.16× faster |
| Array method: copy | 1,024 elements | 395.5 | 182.7 | 2.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,368.0 | 631.5 | 2.17× faster |
| floor divide | 1,024 elements | 9,084.9 | 4,193.7 | 2.17× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,025.5 | 472.5 | 2.17× faster |
| Output reuse: square | 512 × 3, float64 | 784.5 | 361.1 | 2.17× faster |
| degrees | 3 elements | 339.3 | 155.7 | 2.18× faster |
| concatenate | 3 elements | 576.3 | 264.4 | 2.18× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 944.0 | 433.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,370.5 | 1,545.5 | 2.18× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,279.5 | 586.0 | 2.18× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 960.0 | 439.5 | 2.18× faster |
| pow | 1,024 elements | 16,911.7 | 7,729.1 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,778.0 | 1,726.5 | 2.19× faster |
| right shift | 3 elements | 372.4 | 170.0 | 2.19× faster |
| power | 1,024 elements | 16,930.5 | 7,724.9 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,274.0 | 580.5 | 2.19× faster |
| argmax | 1,024 elements | 1,137.9 | 518.0 | 2.20× faster |
| integer remainder | 3 elements, int64 | 412.8 | 187.9 | 2.20× faster |
| Arguments: interp period | 512 elements | 17,049.9 | 7,749.0 | 2.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,140.1 | 1,424.9 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 662.6 | 300.5 | 2.20× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,111.5 | 504.0 | 2.21× faster |
| arcsinh | 1,024 elements | 17,012.4 | 7,707.5 | 2.21× faster |
| integer equal | 1,024 elements, int64 | 608.7 | 275.6 | 2.21× faster |
| integer mod | 3 elements, int64 | 413.1 | 187.0 | 2.21× faster |
| rint | 3 elements | 359.1 | 162.5 | 2.21× faster |
| searchsorted | 1,024 elements | 13,606.6 | 6,154.6 | 2.21× faster |
| Arguments: bincount weights | 8 elements | 532.0 | 240.5 | 2.21× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.5 | 541.5 | 2.22× faster |
| integer floor divide | 3 elements, int64 | 413.6 | 186.5 | 2.22× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 556.2 | 250.7 | 2.22× faster |
| signbit | 3 elements | 363.0 | 163.6 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,184.5 | 22,584.0 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 937.0 | 421.5 | 2.22× faster |
| integer multiply | 3 elements, int64 | 393.7 | 176.7 | 2.23× faster |
| operator.divmod | 3 elements | 1,044.4 | 468.7 | 2.23× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,475.6 | 2,453.8 | 2.23× faster |
| random.uniform | 1,024 elements | 7,830.5 | 3,506.7 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,411.5 | 1,526.5 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,966.5 | 1,769.5 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,373.5 | 612.0 | 2.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,572.5 | 699.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,353.5 | 601.0 | 2.25× faster |
| Output reuse: multiply | 8 × 3, float64 | 655.6 | 291.0 | 2.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,294.5 | 574.5 | 2.25× faster |
| Output reuse: subtract | 8 × 3, float64 | 659.4 | 292.1 | 2.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 387.9 | 171.8 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,453.5 | 1,528.5 | 2.26× faster |
| integer maximum | 1,024 elements, int64 | 818.6 | 362.3 | 2.26× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 831.5 | 368.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,500.0 | 8,182.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,859.0 | 8,329.0 | 2.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,966.5 | 1,306.5 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,464.5 | 644.5 | 2.27× faster |
| left shift | 3 elements | 380.4 | 167.4 | 2.27× faster |
| integer operator.less | 1,024 elements, int64 | 747.0 | 328.6 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,533.0 | 674.0 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,484.0 | 8,112.0 | 2.28× faster |
| hypot | 3 elements | 387.7 | 169.9 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,429.5 | 1,502.0 | 2.28× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,354.5 | 22,472.5 | 2.29× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,482.5 | 1,523.0 | 2.29× faster |
| Arguments: astype dtype | 8 × 3, float64 | 353.8 | 154.7 | 2.29× faster |
| reshape | 1,024 elements | 645.1 | 282.0 | 2.29× faster |
| floor | 3 elements | 349.1 | 152.5 | 2.29× faster |
| transpose | 16 × 64 | 359.0 | 156.7 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,367.0 | 596.0 | 2.29× faster |
| Array protocol: pickle | 3 int64 elements | 4,248.3 | 1,850.8 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,304.5 | 568.0 | 2.30× faster |
| ceil | 3 elements | 349.1 | 151.9 | 2.30× faster |
| isnan | 1,024 elements | 557.4 | 242.5 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,572.0 | 1,988.0 | 2.30× faster |
| integer operator.greater equal | 1,024 elements, int64 | 752.6 | 327.1 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,495.5 | 1,518.0 | 2.30× faster |
| trunc | 3 elements | 373.4 | 162.1 | 2.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,918.0 | 832.5 | 2.30× faster |
| integer operator.greater | 1,024 elements, int64 | 753.5 | 327.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,384.0 | 1,468.0 | 2.31× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 458.0 | 198.5 | 2.31× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,164.7 | 1,371.3 | 2.31× faster |
| integer not equal | 1,024 elements, int64 | 636.2 | 275.6 | 2.31× faster |
| Array method: flatten | 1,024 elements | 427.5 | 185.1 | 2.31× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,399.5 | 604.5 | 2.32× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 993.5 | 429.0 | 2.32× faster |
| integer operator.less equal | 1,024 elements, int64 | 761.0 | 328.6 | 2.32× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,679.0 | 5,468.0 | 2.32× faster |
| where(condition): 1d | 512 elements | 1,517.2 | 653.9 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,904.0 | 1,682.5 | 2.32× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,426.5 | 614.5 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 450.5 | 194.0 | 2.32× faster |
| Output reuse: not equal | 512 × 3, float64 | 834.1 | 359.0 | 2.32× faster |
| integer operator.multiply | 1,024 elements, int64 | 842.2 | 362.4 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,875.5 | 8,117.0 | 2.33× faster |
| integer subtract | 3 elements, int64 | 393.6 | 169.2 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,280.5 | 550.0 | 2.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 645.4 | 277.2 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,700.0 | 11,038.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,181.5 | 7,807.0 | 2.33× faster |
| Output reuse: less | 512 × 3, float64 | 839.5 | 360.0 | 2.33× faster |
| bitwise xor | 3 elements | 375.2 | 160.8 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,613.5 | 1,976.0 | 2.33× faster |
| bitwise or | 3 elements | 375.7 | 160.9 | 2.33× faster |
| bitwise and | 3 elements | 375.1 | 160.5 | 2.34× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,536.8 | 11,321.1 | 2.34× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,150.7 | 490.9 | 2.34× faster |
| copysign | 3 elements | 395.7 | 168.3 | 2.35× faster |
| logical or | 3 elements | 454.3 | 193.1 | 2.35× faster |
| Output reuse: less equal | 512 × 3, float64 | 843.2 | 358.3 | 2.35× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,735.0 | 10,931.5 | 2.35× faster |
| atleast 2d | 1,024 elements | 465.8 | 197.1 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,327.0 | 561.5 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,489.5 | 7,817.5 | 2.37× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,292.5 | 546.0 | 2.37× faster |
| integer power | 3 elements, int64 | 392.8 | 165.9 | 2.37× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,313.0 | 554.0 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,200.0 | 7,669.5 | 2.37× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 844.5 | 355.5 | 2.38× faster |
| integer pow | 3 elements, int64 | 394.1 | 165.9 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,498.0 | 7,785.0 | 2.38× faster |
| bincount | 3 elements | 349.1 | 146.9 | 2.38× faster |
| nonzero | 3 elements | 500.5 | 210.6 | 2.38× faster |
| transpose | 1 × 3 | 358.1 | 150.5 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,870.5 | 2,466.5 | 2.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,374.0 | 577.0 | 2.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 467.0 | 196.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,438.0 | 7,727.0 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,322.0 | 554.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,513.5 | 10,268.5 | 2.39× faster |
| Output reuse: equal | 512 × 3, float64 | 859.2 | 359.7 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 544.0 | 2.39× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 748.5 | 313.0 | 2.39× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 464.0 | 194.0 | 2.39× faster |
| atleast 2d | 3 elements | 472.5 | 197.2 | 2.40× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,158.5 | 10,497.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 842.5 | 351.5 | 2.40× faster |
| bitwise or | 1,024 elements | 734.0 | 305.8 | 2.40× faster |
| shape | 1,024 elements | 203.6 | 84.8 | 2.40× faster |
| Output reuse: logical not | 8 × 3, float64 | 418.1 | 174.0 | 2.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,896.5 | 7,444.0 | 2.40× faster |
| reshape | 3 elements | 622.9 | 258.9 | 2.41× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,376.5 | 572.0 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,355.0 | 563.0 | 2.41× faster |
| isnan | 3 elements | 377.0 | 156.5 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 23,955.0 | 9,942.0 | 2.41× faster |
| isscalar | 1,024 elements | 674.0 | 279.4 | 2.41× faster |
| isinf | 3 elements | 376.9 | 156.1 | 2.41× faster |
| integer operator.add | 3 elements, int64 | 407.9 | 168.9 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,339.5 | 554.5 | 2.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,055.0 | 436.7 | 2.42× faster |
| isscalar | 3 elements | 673.5 | 278.5 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,343.5 | 10,479.0 | 2.42× faster |
| sqrt out | 8 elements | 388.0 | 160.3 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 855.5 | 353.0 | 2.42× faster |
| isfinite | 3 elements | 377.1 | 155.6 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,906.0 | 2,021.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,402.0 | 577.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 839.5 | 345.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,874.5 | 7,352.5 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,883.5 | 2,008.5 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 946.5 | 389.0 | 2.43× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,612.5 | 662.5 | 2.43× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,745.7 | 4,001.2 | 2.44× faster |
| square | 1,024 elements | 635.0 | 260.6 | 2.44× faster |
| atleast 1d | 1,024 elements | 248.5 | 101.9 | 2.44× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,434.4 | 997.9 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,807.5 | 7,708.0 | 2.44× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 804.9 | 329.7 | 2.44× faster |
| shape | 3 elements | 204.5 | 83.7 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 439.1 | 179.6 | 2.44× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,248.9 | 918.6 | 2.45× faster |
| cos | 3 elements | 352.6 | 144.0 | 2.45× faster |
| atleast 1d | 3 elements | 248.6 | 101.5 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,938.5 | 1,606.5 | 2.45× faster |
| unravel index | 3 elements | 760.8 | 310.3 | 2.45× faster |
| tan | 3 elements | 362.6 | 147.7 | 2.45× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 731.7 | 297.9 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,968.0 | 2,022.5 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 901.5 | 367.0 | 2.46× faster |
| integer minimum | 1,024 elements, int64 | 828.5 | 337.2 | 2.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,354.0 | 1,365.0 | 2.46× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 726.5 | 295.6 | 2.46× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 957.2 | 389.4 | 2.46× faster |
| sin | 3 elements | 359.7 | 146.3 | 2.46× faster |
| arccos | 3 elements | 344.5 | 140.0 | 2.46× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,509.5 | 1,426.0 | 2.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,053.0 | 1,240.5 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 386.7 | 156.9 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,970.5 | 7,290.5 | 2.46× faster |
| vstack | 1,024 elements | 2,385.8 | 967.9 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,368.5 | 554.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,506.0 | 1,419.0 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,245.5 | 1,718.0 | 2.47× faster |
| 3D vector component-wise division | pre-existing rows | 405.1 | 163.9 | 2.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,568.0 | 634.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,528.0 | 10,303.5 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 16,742.5 | 6,749.0 | 2.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,383.5 | 1,363.5 | 2.48× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,020.0 | 2,021.0 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,559.5 | 627.0 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,681.0 | 9,909.5 | 2.49× faster |
| arcsin | 1,024 elements | 6,196.4 | 2,483.5 | 2.50× faster |
| integer operator.equal | 1,024 elements, int64 | 670.0 | 268.5 | 2.50× faster |
| integer not equal | 3 elements, int64 | 383.0 | 153.2 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,970.5 | 787.5 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,047.5 | 2,014.5 | 2.51× faster |
| interp.unordered | 3 elements | 780.1 | 311.2 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,995.5 | 796.0 | 2.51× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,113.5 | 2,039.5 | 2.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,081.5 | 2,026.7 | 2.51× faster |
| Output reuse: sign | 512 × 3, float64 | 1,636.4 | 651.8 | 2.51× faster |
| 2D vector component-wise division | pre-existing rows | 404.1 | 160.9 | 2.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,030.5 | 2,002.5 | 2.51× faster |
| unique: return counts | 512 elements | 13,439.9 | 5,349.6 | 2.51× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,031.0 | 6,773.0 | 2.51× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,544.3 | 614.1 | 2.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,114.0 | 1,635.5 | 2.52× faster |
| invert | 3 elements | 340.2 | 135.2 | 2.52× faster |
| fmin | 3 elements | 427.8 | 170.0 | 2.52× faster |
| arctan | 1,024 elements | 6,208.1 | 2,466.5 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,069.0 | 7,177.5 | 2.52× faster |
| Output reuse: sign | 8 × 3, float64 | 417.2 | 165.7 | 2.52× faster |
| result type | 1,024 elements | 183.3 | 72.8 | 2.52× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,082.5 | 6,778.0 | 2.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,049.0 | 1,606.5 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,273.0 | 7,249.0 | 2.52× faster |
| integer operator.multiply | 3 elements, int64 | 422.3 | 167.5 | 2.52× faster |
| integer equal | 3 elements, int64 | 385.0 | 152.5 | 2.52× faster |
| bitwise invert | 3 elements | 340.3 | 134.7 | 2.53× faster |
| Output reuse: sqrt | 8 × 3, float64 | 387.5 | 153.3 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,658.0 | 2,238.0 | 2.53× faster |
| diagonal | 32 × 32 | 602.2 | 238.1 | 2.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 790.5 | 2.53× faster |
| add | 1,024 elements | 804.7 | 317.9 | 2.53× faster |
| bitwise not | 3 elements | 341.0 | 134.7 | 2.53× faster |
| divmod | 3 elements | 965.1 | 381.1 | 2.53× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 465.0 | 183.5 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,048.0 | 6,723.5 | 2.54× faster |
| result type | 3 elements | 183.2 | 72.2 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,953.5 | 1,556.5 | 2.54× faster |
| copysign | 1,024 elements | 1,252.7 | 492.8 | 2.54× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,903.9 | 747.9 | 2.55× faster |
| diagonal | 1 × 3 | 605.3 | 237.7 | 2.55× faster |
| log1p | 1,024 elements | 8,373.6 | 3,287.3 | 2.55× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,380.5 | 541.5 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,442.5 | 1,739.0 | 2.55× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,915.3 | 3,489.1 | 2.56× faster |
| bitwise and | 1,024 elements | 728.1 | 284.9 | 2.56× faster |
| Output reuse: floor | 8 × 3, float64 | 404.2 | 158.1 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,406.0 | 1,331.5 | 2.56× faster |
| less equal | 3 elements | 392.7 | 153.5 | 2.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,383.5 | 540.5 | 2.56× faster |
| where(condition): 2d | 8 × 2 | 672.7 | 262.6 | 2.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,907.0 | 1,523.5 | 2.56× faster |
| greater | 3 elements | 394.9 | 153.8 | 2.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,183.0 | 2,017.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,402.5 | 545.5 | 2.57× faster |
| interp | 3 elements | 779.7 | 303.2 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,370.5 | 532.5 | 2.57× faster |
| integer operator.not equal | 1,024 elements, int64 | 689.5 | 267.7 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,366.5 | 530.5 | 2.58× faster |
| not equal | 3 elements | 392.2 | 152.0 | 2.58× faster |
| integer less equal | 3 elements, int64 | 392.3 | 152.0 | 2.58× faster |
| operator.floordiv | 3 elements | 444.9 | 172.1 | 2.59× faster |
| squeeze | 1 × 3 | 278.0 | 107.5 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,645.5 | 2,952.0 | 2.59× faster |
| Output reuse: ceil | 8 × 3, float64 | 404.7 | 156.1 | 2.59× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,841.5 | 709.5 | 2.60× faster |
| greater equal | 3 elements | 394.3 | 151.9 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 419.9 | 161.4 | 2.60× faster |
| Output reuse: signbit | 8 × 3, float64 | 392.2 | 150.7 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 5,552.8 | 2,133.3 | 2.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,806.5 | 6,454.5 | 2.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,356.0 | 520.5 | 2.61× faster |
| copy | 1,024 elements | 708.1 | 271.8 | 2.61× faster |
| Output reuse: vecdot | 8 × 3, float64 | 991.1 | 380.2 | 2.61× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 461.5 | 177.0 | 2.61× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,115.0 | 811.0 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,557.0 | 597.0 | 2.61× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,373.0 | 525.5 | 2.61× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,037.5 | 6,891.0 | 2.62× faster |
| bitwise xor | 1,024 elements | 724.8 | 276.9 | 2.62× faster |
| matmul | 1,024 elements | 883.7 | 337.4 | 2.62× faster |
| integer operator.absolute | 1,024 elements, int64 | 663.1 | 253.1 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,212.0 | 462.5 | 2.62× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,455.0 | 555.0 | 2.62× faster |
| integer greater | 3 elements, int64 | 398.4 | 151.9 | 2.62× faster |
| integer less | 3 elements, int64 | 398.5 | 151.9 | 2.62× faster |
| flip | 1,024 elements | 406.4 | 154.9 | 2.62× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,051.5 | 1,543.5 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,208.5 | 460.0 | 2.63× faster |
| flip | 3 elements | 406.2 | 154.6 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,406.0 | 535.0 | 2.63× faster |
| integer operator.power | 3 elements, int64 | 414.8 | 157.7 | 2.63× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,071.5 | 7,249.0 | 2.63× faster |
| equal | 3 elements | 408.4 | 155.2 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 926.5 | 352.0 | 2.63× faster |
| Output reuse: invert | 8 × 3, int64 | 393.8 | 149.6 | 2.63× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,394.0 | 529.5 | 2.63× faster |
| operator.xor | 3 elements | 407.4 | 154.7 | 2.63× faster |
| less | 3 elements | 412.1 | 156.4 | 2.63× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,191.0 | 452.0 | 2.63× faster |
| integer greater equal | 3 elements, int64 | 398.0 | 151.0 | 2.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,116.5 | 6,486.0 | 2.64× faster |
| integer operator.bitwise and | 3 elements, int64 | 405.8 | 153.7 | 2.64× faster |
| frombuffer.offset | 1,024 elements | 487.2 | 184.4 | 2.64× faster |
| Output reuse: rint | 8 × 3, float64 | 405.7 | 153.4 | 2.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,439.5 | 1,299.5 | 2.65× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,491.5 | 2,073.5 | 2.65× faster |
| diff | 1,024 elements | 2,269.0 | 855.9 | 2.65× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,468.5 | 2,061.5 | 2.65× faster |
| frombuffer.offset | 3 elements | 487.2 | 183.6 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,252.0 | 4,993.5 | 2.65× faster |
| log2 | 1,024 elements | 7,445.2 | 2,805.1 | 2.65× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,734.5 | 7,052.5 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,999.5 | 9,033.0 | 2.66× faster |
| integer operator.bitwise or | 3 elements, int64 | 410.0 | 154.2 | 2.66× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,630.5 | 2,117.5 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,015.0 | 8,654.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,465.0 | 2,054.5 | 2.66× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,977.0 | 1,495.0 | 2.66× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,504.0 | 2,065.0 | 2.67× faster |
| integer minimum | 3 elements, int64 | 399.7 | 149.9 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,530.5 | 573.0 | 2.67× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,288.8 | 856.6 | 2.67× faster |
| logical xor | 1,024 elements | 1,627.8 | 609.1 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,361.0 | 9,485.5 | 2.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,281.5 | 7,959.0 | 2.67× faster |
| integer abs | 1,024 elements, int64 | 695.4 | 259.9 | 2.68× faster |
| sign | 3 elements | 358.6 | 134.0 | 2.68× faster |
| integer absolute | 1,024 elements, int64 | 696.1 | 260.1 | 2.68× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,912.0 | 1,461.0 | 2.68× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,407.5 | 525.5 | 2.68× faster |
| squared distance | 1,024 elements | 1,755.1 | 655.1 | 2.68× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,617.5 | 2,094.5 | 2.68× faster |
| integer negative | 3 elements, int64 | 361.3 | 134.7 | 2.68× faster |
| Output reuse: abs | 8 × 3, float64 | 404.8 | 150.9 | 2.68× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,399.5 | 521.5 | 2.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,204.0 | 1,938.5 | 2.68× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 895.5 | 333.5 | 2.69× faster |
| maximum | 3 elements | 392.1 | 146.0 | 2.69× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,388.5 | 517.0 | 2.69× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,955.6 | 1,471.4 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,498.5 | 2,042.0 | 2.69× faster |
| minimum | 3 elements | 390.9 | 145.1 | 2.69× faster |
| arange | 3 elements | 354.3 | 131.4 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,318.5 | 8,998.5 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,046.5 | 2,976.5 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,535.0 | 2,047.0 | 2.70× faster |
| integer maximum | 3 elements, int64 | 400.6 | 148.1 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,360.0 | 502.5 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.0 | 520.0 | 2.71× faster |
| positive | 3 elements | 343.4 | 126.8 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,251.0 | 1,200.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,414.5 | 522.0 | 2.71× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,270.2 | 3,419.4 | 2.71× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,763.3 | 1,019.2 | 2.71× faster |
| operator.right shift | 3 elements | 439.7 | 162.1 | 2.71× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.2 | 151.2 | 2.71× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 401.9 | 148.1 | 2.71× faster |
| Output reuse: positive | 8 × 3, float64 | 403.3 | 148.6 | 2.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,993.0 | 9,207.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,551.0 | 2,044.5 | 2.72× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,826.6 | 3,987.2 | 2.72× faster |
| arccos | 1,024 elements | 6,369.6 | 2,344.9 | 2.72× faster |
| operator.xor | 1,024 elements | 723.1 | 265.9 | 2.72× faster |
| in-place right shift | 1,024 elements | 1,352.5 | 497.0 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,621.0 | 6,839.5 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,135.5 | 417.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,629.0 | 1,698.5 | 2.73× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,201.5 | 440.0 | 2.73× faster |
| round.decimals | 3 elements | 2,338.6 | 855.4 | 2.73× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,407.0 | 514.5 | 2.73× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,469.5 | 537.0 | 2.74× faster |
| fmax | 3 elements | 455.3 | 166.1 | 2.74× faster |
| pow | 3 elements | 447.4 | 163.1 | 2.74× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,432.0 | 521.5 | 2.75× faster |
| multiply | 1,024 elements | 804.3 | 292.9 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,453.5 | 8,537.5 | 2.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,867.4 | 4,682.2 | 2.75× faster |
| column stack | 3 elements | 1,565.5 | 569.6 | 2.75× faster |
| around.decimals | 3 elements | 2,377.2 | 864.3 | 2.75× faster |
| array equiv | 1,024 elements | 1,943.6 | 706.2 | 2.75× faster |
| operator.left shift | 3 elements | 437.5 | 158.8 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,470.5 | 1,258.5 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,169.5 | 8,038.5 | 2.76× faster |
| divide | 3 elements | 367.7 | 133.3 | 2.76× faster |
| count nonzero | 3 elements | 268.7 | 97.4 | 2.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,234.5 | 4,797.0 | 2.76× faster |
| Output reuse: hypot | 8 × 3, float64 | 829.6 | 299.6 | 2.77× faster |
| maximum | 1,024 elements | 754.3 | 272.4 | 2.77× faster |
| power | 3 elements | 451.1 | 162.9 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,415.0 | 1,230.5 | 2.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,077.8 | 748.4 | 2.78× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,462.0 | 526.5 | 2.78× faster |
| true divide | 3 elements | 369.2 | 132.9 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,002.0 | 1,440.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,537.5 | 2,347.0 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 720.5 | 258.5 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,409.5 | 1,221.5 | 2.79× faster |
| dot | 1,024 elements | 657.1 | 235.2 | 2.79× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,401.0 | 500.5 | 2.80× faster |
| floor divide | 3 elements | 403.3 | 144.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,911.5 | 1,396.5 | 2.80× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,544.7 | 3,402.5 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,890.5 | 8,513.5 | 2.81× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,044.5 | 728.5 | 2.81× faster |
| fliplr | 1,024 elements | 347.0 | 123.5 | 2.81× faster |
| Output reuse: isinf | 8 × 3, float64 | 411.7 | 146.4 | 2.81× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,248.0 | 443.5 | 2.81× faster |
| integer positive | 3 elements, int64 | 357.5 | 127.0 | 2.81× faster |
| sqrt | 3 elements | 336.8 | 119.6 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,186.0 | 421.0 | 2.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 416.1 | 147.5 | 2.82× faster |
| argwhere | 1,024 elements | 5,290.1 | 1,872.6 | 2.83× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,928.0 | 1,389.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,998.0 | 8,486.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,579.5 | 2,324.0 | 2.83× faster |
| Arguments: index range | 512 × 3, float64 | 27,425.8 | 9,673.1 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,417.5 | 1,205.0 | 2.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,486.0 | 1,229.0 | 2.84× faster |
| sort | 3 elements, non-monotonic | 795.9 | 280.4 | 2.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,865.0 | 1,713.5 | 2.84× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,500.5 | 6,867.5 | 2.84× faster |
| integer true divide | 3 elements, int64 | 858.2 | 302.1 | 2.84× faster |
| diag | 3 elements | 995.5 | 350.3 | 2.84× faster |
| integer absolute | 3 elements, int64 | 368.4 | 129.4 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,475.0 | 518.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,519.5 | 533.5 | 2.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,654.0 | 1,282.5 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,469.0 | 515.5 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,387.5 | 486.5 | 2.85× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,443.5 | 505.5 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,856.5 | 7,995.0 | 2.86× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,330.0 | 1,514.0 | 2.86× faster |
| bitwise invert | 1,024 elements | 548.6 | 191.8 | 2.86× faster |
| integer operator.invert | 3 elements, int64 | 360.4 | 126.0 | 2.86× faster |
| integer abs | 3 elements, int64 | 369.6 | 129.1 | 2.86× faster |
| integer divide | 3 elements, int64 | 864.9 | 302.1 | 2.86× faster |
| round.decimals | 1,024 elements | 3,569.0 | 1,246.6 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,740.0 | 2,353.5 | 2.86× faster |
| Output reuse: isfinite | 8 × 3, float64 | 428.8 | 149.6 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,238.5 | 2,176.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,809.0 | 1,675.0 | 2.87× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,121.0 | 390.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,474.5 | 512.5 | 2.88× faster |
| fliplr | 3 elements | 344.1 | 119.6 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,268.0 | 440.5 | 2.88× faster |
| vecdot | 1,024 elements | 788.5 | 273.5 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,390.0 | 2,215.0 | 2.88× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,349.7 | 1,161.0 | 2.89× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,627.0 | 1,603.5 | 2.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,679.5 | 1,621.0 | 2.89× faster |
| invert | 1,024 elements | 551.7 | 190.9 | 2.89× faster |
| remainder | 3 elements | 399.5 | 138.2 | 2.89× faster |
| around.decimals | 1,024 elements | 3,611.8 | 1,248.5 | 2.89× faster |
| ones | 1,024 elements | 1,100.2 | 380.3 | 2.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,726.0 | 1,287.5 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,614.0 | 1,248.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,546.0 | 1,224.5 | 2.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,458.5 | 1,194.0 | 2.90× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,062.1 | 1,401.9 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,010.5 | 1,382.5 | 2.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,653.5 | 1,259.0 | 2.90× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,485.5 | 1,545.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,640.0 | 1,253.5 | 2.90× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 774.0 | 266.5 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,191.0 | 410.0 | 2.90× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,439.5 | 495.0 | 2.91× faster |
| broadcast arrays | 3 elements | 1,048.0 | 360.1 | 2.91× faster |
| mod | 3 elements | 401.7 | 138.0 | 2.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,366.5 | 1,500.0 | 2.91× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,067.2 | 366.5 | 2.91× faster |
| Output reuse: negative | 8 × 3, float64 | 436.4 | 149.7 | 2.92× faster |
| random.rand | 3 elements | 515.9 | 176.8 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,757.0 | 2,313.0 | 2.92× faster |
| hypot | 1,024 elements | 9,145.6 | 3,129.8 | 2.92× faster |
| operator.matmul | 1,024 elements | 873.6 | 298.4 | 2.93× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,172.0 | 400.0 | 2.93× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,343.2 | 799.4 | 2.93× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,615.0 | 1,574.0 | 2.93× faster |
| negative | 3 elements | 353.0 | 120.3 | 2.93× faster |
| minimum | 1,024 elements | 764.0 | 260.3 | 2.94× faster |
| squared length | 1,024 elements | 672.5 | 229.1 | 2.94× faster |
| vstack | 3 elements | 1,795.2 | 611.4 | 2.94× faster |
| ptp | 1,024 elements | 2,503.2 | 852.1 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,455.0 | 495.0 | 2.94× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,473.5 | 500.5 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,496.5 | 1,526.5 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,519.5 | 1,534.0 | 2.95× faster |
| integer operator.negative | 3 elements, int64 | 376.6 | 127.7 | 2.95× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,170.5 | 396.5 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,516.5 | 513.5 | 2.95× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,893.0 | 6,058.5 | 2.95× faster |
| logical not | 3 elements | 351.7 | 119.0 | 2.96× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,234.0 | 417.0 | 2.96× faster |
| broadcast arrays | 1,024 elements | 1,067.2 | 360.3 | 2.96× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,303.5 | 439.5 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,305.0 | 440.0 | 2.97× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,529.0 | 1,527.0 | 2.97× faster |
| fmin.different | 3 elements | 388.3 | 130.8 | 2.97× faster |
| right shift | 1,024 elements | 839.9 | 282.9 | 2.97× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,985.0 | 6,057.0 | 2.97× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,292.0 | 435.0 | 2.97× faster |
| arange | 1,024 elements | 686.7 | 231.2 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,530.0 | 1,525.0 | 2.97× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,727.0 | 1,589.5 | 2.97× faster |
| inner | 1,024 elements | 844.9 | 284.1 | 2.97× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,598.5 | 1,545.5 | 2.98× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,908.5 | 1,313.5 | 2.98× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,521.5 | 1,519.5 | 2.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,042.0 | 1,022.0 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,211.5 | 407.0 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,566.0 | 526.0 | 2.98× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,086.8 | 364.7 | 2.98× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,080.9 | 361.8 | 2.99× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,437.5 | 481.0 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,319.5 | 441.5 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.5 | 251.0 | 2.99× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,541.0 | 1,518.5 | 2.99× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,487.0 | 497.0 | 2.99× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 785.0 | 262.0 | 3.00× faster |
| 3D vector unary plus | pre-existing rows | 359.2 | 119.7 | 3.00× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,575.6 | 524.9 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,624.0 | 1,206.0 | 3.00× faster |
| 2D vector unary plus | pre-existing rows | 359.7 | 119.6 | 3.01× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,163.0 | 386.5 | 3.01× faster |
| integer operator.not equal | 3 elements, int64 | 438.9 | 145.7 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,317.5 | 437.0 | 3.01× faster |
| flatnonzero | 3 elements | 883.2 | 292.7 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,261.2 | 417.5 | 3.02× faster |
| diag | 32 elements | 1,336.7 | 442.4 | 3.02× faster |
| array equal | 1,024 elements | 1,698.3 | 561.3 | 3.03× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 811.0 | 268.0 | 3.03× faster |
| integer operator.equal | 3 elements, int64 | 443.4 | 146.5 | 3.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,689.0 | 1,546.5 | 3.03× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,354.5 | 1,436.0 | 3.03× faster |
| eye | 2 × 2 | 1,008.4 | 332.5 | 3.03× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 785.5 | 259.0 | 3.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,630.5 | 1,526.0 | 3.03× faster |
| left shift | 1,024 elements | 762.6 | 251.0 | 3.04× faster |
| operator.right shift | 1,024 elements | 830.3 | 273.2 | 3.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,462.5 | 1,138.5 | 3.04× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,244.0 | 409.0 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,325.0 | 435.5 | 3.04× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,663.0 | 1,532.5 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,371.0 | 450.5 | 3.04× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,184.5 | 1,702.0 | 3.05× faster |
| random.randint | 1,024 elements | 11,646.8 | 3,822.9 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,590.0 | 1,506.5 | 3.05× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,660.4 | 4,482.0 | 3.05× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,323.0 | 434.0 | 3.05× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,413.5 | 1,445.0 | 3.05× faster |
| logical not | 1,024 elements | 1,095.0 | 358.2 | 3.06× faster |
| in-place left shift | 1,024 elements | 1,217.0 | 398.0 | 3.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,266.5 | 1,393.5 | 3.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,273.5 | 1,720.5 | 3.07× faster |
| bool | scalar 3 | 255.3 | 83.2 | 3.07× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 759.5 | 247.5 | 3.07× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,194.0 | 389.0 | 3.07× faster |
| isneginf | 1,024 elements | 1,734.4 | 564.8 | 3.07× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,881.4 | 612.4 | 3.07× faster |
| expm1 | 1,024 elements | 7,452.4 | 2,423.3 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,347.0 | 438.0 | 3.08× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,353.0 | 8,567.1 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,189.0 | 386.5 | 3.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,678.5 | 1,519.5 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,226.9 | 723.2 | 3.08× faster |
| bool | scalar 1,024 | 255.6 | 83.0 | 3.08× faster |
| bitwise not | 1,024 elements | 592.5 | 192.2 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,321.0 | 1,077.0 | 3.08× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,363.0 | 442.0 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,243.5 | 402.5 | 3.09× faster |
| integer operator.absolute | 3 elements, int64 | 377.7 | 122.0 | 3.10× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,642.2 | 7,630.9 | 3.10× faster |
| ix  | 1,024 elements | 1,881.4 | 607.1 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,323.5 | 427.0 | 3.10× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,057.2 | 4,855.9 | 3.10× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,863.0 | 1,245.0 | 3.10× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,295.5 | 417.5 | 3.10× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,945.5 | 1,271.5 | 3.10× faster |
| in-place floor divide | 3 elements | 993.0 | 319.5 | 3.11× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,057.3 | 661.8 | 3.11× faster |
| sign | 1,024 elements | 1,251.0 | 402.0 | 3.11× faster |
| Output reuse: radians | 512 × 3, float64 | 2,434.8 | 782.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,519.5 | 488.0 | 3.11× faster |
| 3D vector absolute value | pre-existing rows | 376.4 | 120.8 | 3.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,195.0 | 383.5 | 3.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,409.0 | 1,091.0 | 3.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,189.0 | 380.5 | 3.12× faster |
| stack | 1,024 elements | 2,741.3 | 876.0 | 3.13× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,352.0 | 432.0 | 3.13× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,676.5 | 6,925.0 | 3.13× faster |
| 2D vector absolute value | pre-existing rows | 376.0 | 120.1 | 3.13× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,655.5 | 848.2 | 3.13× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,506.0 | 1,438.5 | 3.13× faster |
| integer operator.positive | 3 elements, int64 | 372.5 | 118.9 | 3.13× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,577.0 | 1,141.4 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,148.5 | 1,323.5 | 3.13× faster |
| Output reuse: clip | 8 × 3, float64 | 1,859.7 | 592.9 | 3.14× faster |
| linspace: dtype=float64 | 512 samples | 5,866.8 | 1,869.7 | 3.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,321.3 | 421.0 | 3.14× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,337.5 | 425.5 | 3.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,854.0 | 1,224.5 | 3.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,987.5 | 1,265.5 | 3.15× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 728.0 | 231.0 | 3.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,736.5 | 1,502.5 | 3.15× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,719.6 | 1,179.5 | 3.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,625.0 | 1,149.0 | 3.15× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 822.0 | 260.5 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,232.5 | 390.5 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,952.0 | 1,252.0 | 3.16× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,419.9 | 449.6 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,309.5 | 414.5 | 3.16× faster |
| ix  | 3 elements | 1,844.8 | 583.9 | 3.16× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,130.5 | 1,621.5 | 3.16× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,928.5 | 1,241.5 | 3.16× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,986.0 | 4,735.5 | 3.16× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,726.0 | 1,176.0 | 3.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 668.3 | 210.9 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,507.5 | 475.0 | 3.17× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,876.0 | 906.1 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,087.0 | 1,287.5 | 3.17× faster |
| array equiv | 3 elements | 1,516.8 | 477.8 | 3.17× faster |
| integer operator.invert | 1,024 elements, int64 | 596.0 | 187.7 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,110.5 | 1,294.0 | 3.18× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 804.0 | 253.0 | 3.18× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,520.0 | 6,771.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,307.5 | 1,040.5 | 3.18× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,401.0 | 440.5 | 3.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,114.0 | 979.0 | 3.18× faster |
| Array method: prod | 3 elements | 660.8 | 207.7 | 3.18× faster |
| absolute | 3 elements | 381.8 | 120.0 | 3.18× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,211.9 | 694.3 | 3.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,871.7 | 901.1 | 3.19× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,503.0 | 471.5 | 3.19× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,419.0 | 445.0 | 3.19× faster |
| abs | 3 elements | 382.3 | 119.8 | 3.19× faster |
| Output reuse: fmin | 8 × 3, float64 | 676.9 | 212.1 | 3.19× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,246.5 | 1,643.0 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,546.0 | 1,423.0 | 3.19× faster |
| operator.left shift | 1,024 elements | 762.5 | 238.4 | 3.20× faster |
| Arguments: unique equal nan | 512 elements | 11,867.1 | 3,707.6 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,455.5 | 454.5 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,932.0 | 1,227.5 | 3.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,397.5 | 5,743.0 | 3.20× faster |
| integer operator.true divide | 3 elements, int64 | 885.5 | 276.3 | 3.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,687.5 | 1,462.5 | 3.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,662.0 | 1,454.5 | 3.21× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,524.0 | 475.0 | 3.21× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,312.0 | 5,700.5 | 3.21× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,817.0 | 4,923.5 | 3.21× faster |
| Arguments: searchsorted right | 512 elements | 965.9 | 300.6 | 3.21× faster |
| 3D vector negation | pre-existing rows | 370.3 | 115.1 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,141.0 | 1,286.0 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,232.0 | 382.5 | 3.22× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,285.4 | 2,260.8 | 3.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,339.0 | 415.5 | 3.22× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,859.5 | 1,196.0 | 3.23× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 758.5 | 234.5 | 3.23× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,076.1 | 332.3 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,742.0 | 1,155.5 | 3.24× faster |
| linspace: dtype=bool | 512 samples | 6,557.4 | 2,024.2 | 3.24× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,216.5 | 375.5 | 3.24× faster |
| integer operator.greater | 3 elements, int64 | 476.6 | 147.0 | 3.24× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,232.5 | 380.0 | 3.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,885.0 | 1,196.5 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,081.5 | 1,256.0 | 3.25× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,696.5 | 4,829.5 | 3.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 772.0 | 237.5 | 3.25× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,769.0 | 4,542.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,401.5 | 430.5 | 3.26× faster |
| integer operator.less equal | 3 elements, int64 | 475.1 | 145.9 | 3.26× faster |
| Array method: sum | 1,024 elements | 796.7 | 244.5 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,029.5 | 1,236.5 | 3.26× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,078.5 | 330.7 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,044.5 | 1,239.5 | 3.26× faster |
| nanmin | 1,024 elements, finite/NaN | 2,907.8 | 890.8 | 3.26× faster |
| integer operator.less | 3 elements, int64 | 474.2 | 145.2 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,986.0 | 1,219.0 | 3.27× faster |
| radians | 1,024 elements | 1,770.8 | 540.1 | 3.28× faster |
| full | 1,024 elements | 989.6 | 301.6 | 3.28× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,516.5 | 5,640.0 | 3.28× faster |
| integer positive | 1,024 elements, int64 | 632.1 | 192.5 | 3.28× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,126.5 | 1,255.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,101.0 | 1,551.0 | 3.29× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,937.7 | 588.7 | 3.29× faster |
| ones like | 1,024 elements | 1,373.3 | 416.7 | 3.30× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,514.4 | 459.5 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,595.5 | 484.0 | 3.30× faster |
| log10 | 1,024 elements | 9,363.5 | 2,837.8 | 3.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 836.5 | 253.5 | 3.30× faster |
| nanmax | 1,024 elements, finite/NaN | 2,920.4 | 884.7 | 3.30× faster |
| deg2rad | 1,024 elements | 1,782.0 | 539.4 | 3.30× faster |
| take | 3 elements | 852.9 | 258.1 | 3.30× faster |
| moveaxis | 1 × 3 | 2,082.1 | 629.3 | 3.31× faster |
| Array method: prod | 1,024 elements | 1,723.2 | 520.8 | 3.31× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,073.0 | 928.6 | 3.31× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,793.0 | 1,145.0 | 3.31× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 375.8 | 113.4 | 3.31× faster |
| rad2deg | 1,024 elements | 1,770.9 | 534.2 | 3.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 679.5 | 204.6 | 3.32× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,411.5 | 424.5 | 3.33× faster |
| in-place power | 1,024 elements | 855.0 | 257.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,343.5 | 1,305.5 | 3.33× faster |
| eye | 32 × 32 | 1,435.3 | 430.7 | 3.33× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 684.6 | 205.3 | 3.33× faster |
| degrees | 1,024 elements | 1,778.7 | 532.9 | 3.34× faster |
| cumsum | 1,024 elements | 3,914.8 | 1,172.8 | 3.34× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,411.4 | 422.2 | 3.34× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,107.0 | 1,227.0 | 3.35× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,425.2 | 724.4 | 3.35× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,716.7 | 810.5 | 3.35× faster |
| Arguments: take clip | 8 × 3, float64 | 1,076.3 | 320.9 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,892.5 | 1,160.0 | 3.36× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 830.0 | 247.0 | 3.36× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,418.0 | 421.5 | 3.36× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,433.3 | 722.8 | 3.37× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,433.9 | 425.6 | 3.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,236.0 | 1,257.0 | 3.37× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,573.5 | 466.8 | 3.37× faster |
| moveaxis | 16 × 64 | 2,122.4 | 629.3 | 3.37× faster |
| full like | 1,024 elements | 1,156.4 | 342.8 | 3.37× faster |
| Output reuse: argmin | 8 × 3, float64 | 899.9 | 266.7 | 3.37× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,546.3 | 457.7 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 715.6 | 211.8 | 3.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,577.0 | 466.5 | 3.38× faster |
| integer operator.greater equal | 3 elements, int64 | 493.4 | 145.8 | 3.38× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,996.5 | 1,771.5 | 3.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,197.0 | 1,535.0 | 3.39× faster |
| isposinf | 1,024 elements | 2,159.4 | 637.4 | 3.39× faster |
| trace | 32 × 32 | 1,040.6 | 307.1 | 3.39× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 783.0 | 231.0 | 3.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 915.3 | 269.9 | 3.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,940.0 | 572.0 | 3.39× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,402.5 | 413.5 | 3.39× faster |
| all | 1,024 elements | 2,135.3 | 629.5 | 3.39× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,824.8 | 537.2 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,435.0 | 422.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,396.0 | 410.5 | 3.40× faster |
| 2D vector negation | pre-existing rows | 387.8 | 114.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,285.5 | 1,258.5 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,347.5 | 3,329.5 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,507.5 | 3,374.5 | 3.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,231.5 | 1,827.0 | 3.41× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,515.0 | 444.0 | 3.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,549.5 | 454.0 | 3.41× faster |
| Array protocol: iter | 1,024 int64 elements | 29,055.8 | 8,512.3 | 3.41× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,615.1 | 3,401.7 | 3.41× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,253.5 | 1,245.5 | 3.42× faster |
| diff | 3 elements | 1,759.3 | 513.9 | 3.42× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,169.5 | 1,801.5 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,676.8 | 3,991.1 | 3.43× faster |
| Array protocol: contains | 1,024 int64 elements | 1,884.3 | 549.4 | 3.43× faster |
| array equal | 3 elements | 1,319.8 | 384.0 | 3.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,499.0 | 436.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,368.0 | 3,304.5 | 3.44× faster |
| take | 1,024 elements | 2,230.0 | 646.8 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,605.5 | 3,655.5 | 3.45× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,417.5 | 411.0 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,567.0 | 3,639.0 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,392.5 | 3,582.0 | 3.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,617.0 | 467.0 | 3.46× faster |
| integer operator.positive | 1,024 elements, int64 | 633.9 | 182.9 | 3.47× faster |
| in-place power | 3 elements | 482.0 | 139.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,282.5 | 3,253.5 | 3.47× faster |
| Array method: max | 3 elements | 561.4 | 161.8 | 3.47× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,536.0 | 442.0 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,489.5 | 1,865.5 | 3.48× faster |
| Array method: min | 3 elements | 562.6 | 161.6 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 2,312.6 | 662.1 | 3.49× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,537.0 | 439.5 | 3.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 656.3 | 187.4 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,403.0 | 3,540.0 | 3.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,632.0 | 5,601.5 | 3.50× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,061.0 | 6,008.5 | 3.51× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,634.0 | 1,036.7 | 3.51× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,783.0 | 1,363.0 | 3.51× faster |
| Output reuse: positive | 512 × 3, float64 | 1,031.3 | 292.9 | 3.52× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,957.5 | 5,661.5 | 3.53× faster |
| intp | scalar 1,024 | 292.8 | 83.0 | 3.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,624.0 | 460.0 | 3.53× faster |
| Array method: any | 3 elements | 1,171.4 | 331.8 | 3.53× faster |
| linspace: dtype=int64 | 512 samples | 7,201.9 | 2,039.0 | 3.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,935.0 | 1,396.5 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,331.0 | 3,202.0 | 3.54× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,550.0 | 437.9 | 3.54× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,405.5 | 397.0 | 3.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,528.0 | 6,078.0 | 3.54× faster |
| Output reuse: maximum | 8 × 3, float64 | 673.1 | 189.9 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,560.0 | 3,258.5 | 3.55× faster |
| ravel multi index | 3 elements | 931.5 | 262.2 | 3.55× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 803.0 | 226.0 | 3.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,726.0 | 5,532.5 | 3.57× faster |
| sin out | 512 elements | 4,004.6 | 1,122.9 | 3.57× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,997.0 | 1,401.0 | 3.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,497.0 | 419.0 | 3.57× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,227.0 | 5,378.5 | 3.57× faster |
| rollaxis | 1 × 3 | 618.7 | 173.0 | 3.58× faster |
| intp | scalar 3 | 292.9 | 81.7 | 3.59× faster |
| linspace: endpoint=False | 512 samples | 4,614.9 | 1,285.5 | 3.59× faster |
| hstack | 1,024 elements | 1,930.5 | 537.6 | 3.59× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,580.5 | 440.0 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,769.5 | 3,275.5 | 3.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,785.5 | 1,328.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,741.5 | 1,315.5 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,689.0 | 1,300.0 | 3.61× faster |
| Output reuse: minimum | 8 × 3, float64 | 684.0 | 189.6 | 3.61× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,818.5 | 1,334.5 | 3.61× faster |
| logical or | 1,024 elements | 1,617.5 | 447.7 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,664.0 | 3,225.5 | 3.62× faster |
| trace | 1 × 3 | 1,039.7 | 287.4 | 3.62× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,944.0 | 6,065.5 | 3.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,731.5 | 1,307.5 | 3.62× faster |
| sin | 1,024 elements | 6,813.2 | 1,879.6 | 3.62× faster |
| distance | 1,024 elements | 2,571.2 | 709.3 | 3.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,622.5 | 1,274.0 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,082.5 | 3,324.0 | 3.63× faster |
| Output reuse: cos | 512 × 3, float64 | 10,690.9 | 2,934.2 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,099.5 | 3,042.0 | 3.65× faster |
| Arguments: fromiter count | 512 Python integers | 10,298.8 | 2,814.3 | 3.66× faster |
| cross | 1,024 × 3 | 23,467.8 | 6,409.4 | 3.66× faster |
| Output reuse: round | 512 × 3, float64 | 1,479.5 | 403.3 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,884.0 | 2,962.5 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,186.5 | 1,410.0 | 3.68× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,812.0 | 7,549.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,987.5 | 2,979.0 | 3.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,730.5 | 1,281.5 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,635.5 | 1,255.0 | 3.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,566.5 | 423.5 | 3.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,438.4 | 388.5 | 3.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,752.1 | 1,013.3 | 3.70× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,460.5 | 394.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,653.0 | 1,254.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,514.5 | 3,640.5 | 3.71× faster |
| rollaxis | 16 × 64 | 638.6 | 172.0 | 3.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,606.0 | 432.5 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,788.5 | 1,289.0 | 3.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,860.5 | 1,308.0 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,996.0 | 3,226.0 | 3.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,105.0 | 297.0 | 3.72× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,295.5 | 347.5 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,948.5 | 1,059.0 | 3.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,761.0 | 1,543.5 | 3.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,769.0 | 1,545.5 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,876.5 | 2,910.5 | 3.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,806.0 | 5,831.0 | 3.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,889.5 | 505.0 | 3.74× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,168.5 | 1,112.5 | 3.75× faster |
| linspace: retstep=True | 512 samples | 5,348.9 | 1,425.6 | 3.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,049.0 | 1,079.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,275.0 | 1,405.5 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,834.5 | 3,686.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,792.5 | 1,275.5 | 3.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,135.0 | 1,366.5 | 3.76× faster |
| int64 | scalar 3 | 305.6 | 81.3 | 3.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,597.5 | 1,222.0 | 3.76× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,204.6 | 319.3 | 3.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,571.0 | 416.0 | 3.78× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,770.0 | 1,262.0 | 3.78× faster |
| cos | 1,024 elements | 7,637.0 | 2,020.0 | 3.78× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,201.6 | 317.8 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,760.0 | 1,256.5 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,211.5 | 1,375.5 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,246.0 | 2,964.0 | 3.79× faster |
| Output reuse: tan | 512 × 3, float64 | 11,233.8 | 2,960.6 | 3.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,030.0 | 1,325.5 | 3.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,009.5 | 1,319.0 | 3.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,766.5 | 1,255.0 | 3.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,824.5 | 1,533.5 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,635.0 | 3,589.0 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,382.5 | 3,521.0 | 3.80× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,135.0 | 298.5 | 3.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,753.0 | 1,249.5 | 3.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,810.5 | 1,525.5 | 3.81× faster |
| stack | 3 elements | 1,948.4 | 511.5 | 3.81× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,320.5 | 871.4 | 3.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,771.5 | 1,251.5 | 3.81× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,220.0 | 1,105.5 | 3.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,911.0 | 5,206.0 | 3.82× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,538.5 | 402.0 | 3.83× faster |
| Output reuse: sin | 512 × 3, float64 | 10,379.9 | 2,711.2 | 3.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,769.5 | 1,245.0 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,417.0 | 1,671.0 | 3.84× faster |
| linalg.norm | 1,024 elements | 1,218.3 | 316.4 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,025.5 | 2,859.5 | 3.86× faster |
| Arguments: index range | 8 × 3, float64 | 2,483.8 | 643.6 | 3.86× faster |
| fromiter | 1,024 elements | 20,058.5 | 5,194.3 | 3.86× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,991.8 | 515.1 | 3.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,338.5 | 1,891.0 | 3.88× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,287.8 | 587.8 | 3.89× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 784.5 | 201.5 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,242.5 | 1,600.5 | 3.90× faster |
| expand dims | 3 elements | 1,261.6 | 323.2 | 3.90× faster |
| fabs | 1,024 elements | 1,776.7 | 455.0 | 3.90× faster |
| outer | 1,024 elements | 12,104.6 | 3,091.0 | 3.92× faster |
| 2D vector addition | indexed row, tuple as right operand | 861.3 | 219.8 | 3.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,170.0 | 1,829.5 | 3.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,480.5 | 377.0 | 3.93× faster |
| around | 1,024 elements | 1,385.5 | 352.7 | 3.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,575.5 | 401.0 | 3.93× faster |
| int64 | scalar 1,024 | 319.1 | 81.2 | 3.93× faster |
| expand dims | 1,024 elements | 1,271.7 | 323.5 | 3.93× faster |
| Arguments: searchsorted right | 8 elements | 940.8 | 239.0 | 3.94× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,675.5 | 1,441.5 | 3.94× faster |
| amin | 1,024 elements | 1,540.3 | 391.2 | 3.94× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 626.9 | 159.2 | 3.94× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,159.2 | 293.7 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,941.0 | 3,273.0 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,137.6 | 287.7 | 3.95× faster |
| Output reuse: equal | 8 × 3, float64 | 673.8 | 169.5 | 3.98× faster |
| Output reuse: not equal | 8 × 3, float64 | 675.5 | 169.9 | 3.98× faster |
| identity | 2 × 2 | 1,411.9 | 354.8 | 3.98× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,681.4 | 2,430.3 | 3.98× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,701.5 | 1,430.0 | 3.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,284.5 | 5,334.5 | 3.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,805.5 | 951.0 | 4.00× faster |
| Output reuse: less | 8 × 3, float64 | 664.4 | 165.9 | 4.00× faster |
| full like | 3 elements | 846.4 | 211.0 | 4.01× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 858.2 | 213.8 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 878.7 | 218.9 | 4.01× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,913.6 | 476.5 | 4.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,550.5 | 5,354.0 | 4.03× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,149.3 | 285.5 | 4.03× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 868.9 | 215.8 | 4.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,134.5 | 1,274.0 | 4.03× faster |
| Output reuse: greater equal | 8 × 3, float64 | 673.5 | 166.9 | 4.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,188.0 | 1,533.0 | 4.04× faster |
| Output reuse: less equal | 8 × 3, float64 | 662.7 | 163.8 | 4.05× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,512.1 | 373.6 | 4.05× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,436.0 | 354.5 | 4.05× faster |
| 2D vector addition | indexed row, tuple as left operand | 879.6 | 216.9 | 4.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,368.5 | 1,322.5 | 4.06× faster |
| Output reuse: greater | 8 × 3, float64 | 681.1 | 167.6 | 4.06× faster |
| tan | 1,024 elements | 8,148.5 | 2,004.4 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,950.5 | 3,185.0 | 4.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,472.5 | 607.0 | 4.07× faster |
| full | 3 elements | 689.1 | 168.9 | 4.08× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,060.0 | 3,197.0 | 4.09× faster |
| 3D vector addition | indexed row, tuple as right operand | 918.1 | 224.6 | 4.09× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,464.7 | 602.3 | 4.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,678.5 | 409.5 | 4.10× faster |
| broadcast shapes | 1,024 elements | 1,123.2 | 273.9 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 879.3 | 214.3 | 4.10× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 884.4 | 215.1 | 4.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,773.0 | 1,401.0 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,031.5 | 3,162.5 | 4.12× faster |
| broadcast shapes | 3 elements | 1,131.6 | 274.3 | 4.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,937.5 | 5,315.0 | 4.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,275.5 | 1,274.0 | 4.14× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 895.9 | 216.1 | 4.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,968.0 | 715.7 | 4.15× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 904.5 | 217.9 | 4.15× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,487.0 | 358.0 | 4.15× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,397.0 | 577.0 | 4.15× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,244.0 | 1,262.0 | 4.16× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 878.2 | 211.2 | 4.16× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,244.5 | 1,261.0 | 4.16× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,431.5 | 5,148.5 | 4.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,323.5 | 1,278.5 | 4.16× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,674.5 | 1,362.5 | 4.16× faster |
| 3D vector addition | indexed row, tuple as left operand | 921.3 | 220.7 | 4.17× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 921.0 | 220.4 | 4.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,731.5 | 1,371.5 | 4.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,198.0 | 5,293.5 | 4.19× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,544.0 | 606.5 | 4.19× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 869.6 | 207.3 | 4.19× faster |
| linalg.det | 32 × 32 | 9,666.6 | 2,303.5 | 4.20× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,544.0 | 606.0 | 4.20× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,667.9 | 1,349.0 | 4.20× faster |
| logical and | 3 elements | 678.8 | 160.9 | 4.22× faster |
| unique: return index | 512 elements | 15,038.4 | 3,564.6 | 4.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,599.0 | 616.0 | 4.22× faster |
| identity | 32 × 32 | 1,881.2 | 445.7 | 4.22× faster |
| meshgrid | two 32-element vectors | 11,437.4 | 2,708.0 | 4.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,584.0 | 610.0 | 4.24× faster |
| repeat | 3 elements | 827.2 | 195.2 | 4.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 589.0 | 4.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,844.0 | 669.8 | 4.25× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 907.2 | 213.5 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,455.0 | 577.5 | 4.25× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,461.0 | 813.7 | 4.25× faster |
| determinant | 32 × 32 | 9,809.3 | 2,304.3 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 616.5 | 4.26× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,440.5 | 337.5 | 4.27× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,274.5 | 4,976.0 | 4.28× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,527.0 | 357.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,599.5 | 607.5 | 4.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,230.5 | 1,221.0 | 4.28× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,114.0 | 5,149.5 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,474.5 | 575.5 | 4.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,283.5 | 1,228.0 | 4.30× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,059.5 | 1,408.0 | 4.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,324.5 | 4,954.5 | 4.30× faster |
| clip | 1,024 elements | 2,402.9 | 557.3 | 4.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,461.5 | 1,266.5 | 4.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,395.5 | 555.5 | 4.31× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,863.0 | 894.5 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,599.5 | 1,528.0 | 4.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,325.5 | 1,001.0 | 4.32× faster |
| vecdot | 3 elements | 656.0 | 151.8 | 4.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,867.6 | 662.4 | 4.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,370.5 | 778.0 | 4.33× faster |
| in-place bitwise and | 1,024 elements | 1,222.5 | 282.0 | 4.34× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 905.5 | 208.6 | 4.34× faster |
| interp | 1,024 elements | 7,267.2 | 1,669.3 | 4.35× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,390.0 | 778.1 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,608.5 | 597.5 | 4.37× faster |
| in-place bitwise xor | 1,024 elements | 1,225.5 | 280.5 | 4.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,823.5 | 1,104.0 | 4.37× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,472.0 | 336.5 | 4.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,472.0 | 565.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,676.0 | 611.5 | 4.38× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,868.7 | 426.8 | 4.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,461.5 | 561.5 | 4.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,871.5 | 1,564.5 | 4.39× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,523.5 | 574.5 | 4.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,086.0 | 1,155.0 | 4.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,520.5 | 571.5 | 4.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,315.5 | 1,205.0 | 4.41× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,441.0 | 326.5 | 4.41× faster |
| Array protocol: iter | 3 int64 elements | 621.1 | 140.6 | 4.42× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,618.5 | 592.5 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,763.5 | 625.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,585.5 | 584.0 | 4.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,449.0 | 327.0 | 4.43× faster |
| amax | 1,024 elements | 1,544.7 | 348.5 | 4.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,349.5 | 1,204.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,112.0 | 1,151.0 | 4.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,428.0 | 321.0 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,468.5 | 554.0 | 4.46× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,478.0 | 1,004.5 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,395.5 | 1,210.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,360.5 | 1,202.0 | 4.46× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,935.3 | 433.8 | 4.46× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,528.0 | 342.5 | 4.46× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 742.3 | 165.8 | 4.48× faster |
| Output reuse: std | 512 × 3, float64 | 29,268.9 | 6,536.2 | 4.48× faster |
| broadcast to | 1,024 elements | 2,083.6 | 465.0 | 4.48× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,115.7 | 2,697.2 | 4.49× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,462.5 | 325.5 | 4.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,762.5 | 1,726.5 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,491.0 | 554.0 | 4.50× faster |
| Array method: any | 1,024 elements | 1,475.3 | 327.8 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,782.5 | 1,061.5 | 4.51× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,650.5 | 588.0 | 4.51× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,909.7 | 422.5 | 4.52× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,304.4 | 2,942.6 | 4.52× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,425.0 | 315.0 | 4.52× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,111.5 | 5,984.0 | 4.53× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,459.5 | 322.0 | 4.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,396.6 | 749.3 | 4.53× faster |
| broadcast to | 3 elements | 2,103.4 | 463.8 | 4.54× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,572.0 | 566.5 | 4.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,741.0 | 1,263.5 | 4.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,953.5 | 1,309.0 | 4.55× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,741.0 | 1,041.5 | 4.55× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,588.5 | 1,226.7 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,441.0 | 534.5 | 4.57× faster |
| round | 1,024 elements | 1,266.8 | 277.1 | 4.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,191.5 | 1,791.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,654.0 | 578.5 | 4.59× faster |
| positive | 1,024 elements | 855.2 | 186.3 | 4.59× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,559.5 | 5,992.5 | 4.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,454.0 | 316.0 | 4.60× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,733.0 | 593.5 | 4.60× faster |
| Output reuse: right shift | 8 × 3, int64 | 771.3 | 167.4 | 4.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,208.0 | 262.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,318.5 | 1,153.0 | 4.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 20,699.5 | 4,483.0 | 4.62× faster |
| integer pow | 1,024 elements, int64 | 2,444.1 | 528.7 | 4.62× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 759.6 | 163.9 | 4.63× faster |
| integer power | 1,024 elements, int64 | 2,413.5 | 520.4 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,335.0 | 1,149.5 | 4.64× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,467.5 | 531.0 | 4.65× faster |
| Output reuse: sum | 512 × 3, float64 | 9,048.0 | 1,941.3 | 4.66× faster |
| bincount | 1,024 elements | 1,266.7 | 271.7 | 4.66× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,271.5 | 272.5 | 4.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,644.5 | 566.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 567.5 | 4.67× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,542.4 | 6,324.8 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,546.5 | 544.0 | 4.68× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,975.5 | 849.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,425.5 | 1,158.5 | 4.68× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,945.0 | 415.1 | 4.69× faster |
| Output reuse: left shift | 8 × 3, int64 | 774.3 | 165.2 | 4.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,867.0 | 4,446.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,501.5 | 1,170.5 | 4.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,085.5 | 869.0 | 4.70× faster |
| 2D vector addition | existing row, tuple as right operand | 701.0 | 149.0 | 4.70× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,942.0 | 4,447.5 | 4.71× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 767.1 | 162.9 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,673.0 | 566.0 | 4.72× faster |
| 3D vector addition | existing row, tuple as right operand | 717.0 | 151.8 | 4.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,464.7 | 733.2 | 4.73× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,441.0 | 516.5 | 4.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,255.0 | 1,111.5 | 4.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,924.5 | 4,414.0 | 4.74× faster |
| indices | 32 × 32 | 3,238.4 | 683.1 | 4.74× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,662.0 | 561.5 | 4.74× faster |
| matmul | 3 elements | 771.3 | 162.6 | 4.74× faster |
| where | 3 elements | 811.6 | 171.0 | 4.75× faster |
| Arguments: std correction | 512 × 3, float64 | 29,110.0 | 6,131.5 | 4.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,661.5 | 560.5 | 4.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,633.5 | 554.5 | 4.75× faster |
| count nonzero | 1,024 elements | 783.2 | 164.9 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,660.0 | 560.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,208.0 | 1,096.0 | 4.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,726.5 | 4,566.5 | 4.76× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,501.5 | 315.5 | 4.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,637.5 | 4,543.0 | 4.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,889.0 | 1,236.0 | 4.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,128.5 | 1,075.0 | 4.77× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,871.5 | 1,228.5 | 4.78× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,703.0 | 565.5 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,635.5 | 551.0 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,484.5 | 519.0 | 4.79× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,619.0 | 547.0 | 4.79× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,646.5 | 552.0 | 4.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,134.5 | 861.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,537.0 | 528.5 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,453.5 | 510.5 | 4.81× faster |
| integer operator.power | 1,024 elements, int64 | 2,436.4 | 505.9 | 4.82× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,575.0 | 327.0 | 4.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,466.5 | 512.0 | 4.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,305.0 | 893.0 | 4.82× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,544.5 | 527.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,587.5 | 535.5 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 688.1 | 142.3 | 4.84× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,587.5 | 535.0 | 4.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,857.0 | 4,514.5 | 4.84× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,557.5 | 528.0 | 4.84× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,667.5 | 550.5 | 4.85× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,215.0 | 250.5 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,599.0 | 535.0 | 4.86× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,062.1 | 836.1 | 4.86× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,681.1 | 6,108.1 | 4.86× faster |
| Output reuse: var | 512 × 3, float64 | 28,138.2 | 5,790.1 | 4.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,632.5 | 953.0 | 4.86× faster |
| 3D vector addition | existing row, tuple as left operand | 720.3 | 148.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,669.5 | 548.5 | 4.87× faster |
| interp.unordered | 1,024 elements | 61,412.6 | 12,617.9 | 4.87× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,287.5 | 1,086.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,705.5 | 555.5 | 4.87× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,407.1 | 494.2 | 4.87× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,917.0 | 804.0 | 4.87× faster |
| 2D vector addition | existing row, tuple as left operand | 708.6 | 145.3 | 4.88× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 703.3 | 144.2 | 4.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,223.0 | 250.5 | 4.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 714.1 | 146.2 | 4.88× faster |
| array | 1,024 elements | 30,280.9 | 6,197.4 | 4.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,427.0 | 1,110.5 | 4.89× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,624.5 | 537.0 | 4.89× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,798.1 | 572.4 | 4.89× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,212.0 | 247.5 | 4.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,920.0 | 4,475.5 | 4.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,027.0 | 821.5 | 4.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,537.5 | 517.5 | 4.90× faster |
| meshgrid | two 3-element vectors | 10,020.6 | 2,043.0 | 4.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 724.2 | 147.6 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,697.0 | 549.5 | 4.91× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,200.8 | 855.1 | 4.91× faster |
| 2D vector subtraction | existing row, tuple as left operand | 704.7 | 143.4 | 4.91× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,411.5 | 287.0 | 4.92× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,720.6 | 1,568.9 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,648.0 | 538.0 | 4.92× faster |
| in-place bitwise or | 1,024 elements | 1,218.5 | 247.5 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,501.5 | 508.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,563.0 | 519.0 | 4.94× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,443.5 | 494.5 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 716.4 | 144.9 | 4.94× faster |
| outer | 3 elements | 1,723.2 | 348.4 | 4.95× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,610.5 | 325.5 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,366.5 | 1,084.5 | 4.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 708.7 | 143.2 | 4.95× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,471.0 | 296.5 | 4.96× faster |
| Output reuse: stack | 512 × 3, float64 | 7,273.7 | 1,463.8 | 4.97× faster |
| array split | 1,024 elements | 5,749.6 | 1,155.9 | 4.97× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,634.0 | 529.5 | 4.97× faster |
| nonzero | 1,024 elements | 2,919.9 | 586.5 | 4.98× faster |
| 2D vector subtraction | existing row, tuple as right operand | 699.8 | 140.3 | 4.99× faster |
| zeros like: dtype=bool | 8 elements | 1,014.5 | 202.8 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,555.5 | 510.5 | 5.01× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,635.5 | 926.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,454.0 | 490.0 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,436.5 | 1,085.5 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,562.0 | 511.5 | 5.01× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,331.0 | 1,064.0 | 5.01× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,056.6 | 409.9 | 5.02× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,646.5 | 527.0 | 5.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,711.5 | 1,732.5 | 5.03× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 693.3 | 137.7 | 5.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,890.5 | 971.0 | 5.04× faster |
| 3D vector subtraction | existing row, tuple as right operand | 716.9 | 142.2 | 5.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,710.5 | 933.5 | 5.05× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,667.5 | 1,122.5 | 5.05× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,526.0 | 500.0 | 5.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,021.0 | 1,784.5 | 5.06× faster |
| Arguments: var correction | 512 × 3, float64 | 28,115.2 | 5,560.7 | 5.06× faster |
| flatnonzero | 1,024 elements | 3,409.0 | 674.1 | 5.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,461.0 | 486.5 | 5.06× faster |
| repeat | 1,024 elements | 2,871.7 | 565.2 | 5.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,490.0 | 489.5 | 5.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,224.0 | 240.5 | 5.09× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,806.4 | 1,728.2 | 5.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,823.5 | 946.0 | 5.10× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,466.0 | 287.5 | 5.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,193.5 | 1,016.0 | 5.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,732.0 | 924.5 | 5.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,520.0 | 492.0 | 5.12× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,441.0 | 476.5 | 5.12× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,315.0 | 1,037.5 | 5.12× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,592.5 | 505.5 | 5.13× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,494.0 | 486.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,242.0 | 1,021.0 | 5.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,981.0 | 1,164.5 | 5.14× faster |
| split | 1,024 elements | 6,399.4 | 1,245.5 | 5.14× faster |
| prod | 1,024 elements | 2,380.0 | 461.8 | 5.15× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,619.7 | 5,550.2 | 5.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 746.1 | 144.6 | 5.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,458.0 | 282.5 | 5.16× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,518.0 | 294.0 | 5.16× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,246.0 | 241.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,761.0 | 533.5 | 5.18× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,741.7 | 5,553.3 | 5.18× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,508.5 | 483.5 | 5.19× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,609.5 | 502.0 | 5.20× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,443.7 | 1,047.1 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,524.5 | 484.0 | 5.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,120.0 | 214.5 | 5.22× faster |
| array split | 3 elements | 5,003.3 | 957.9 | 5.22× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 726.6 | 139.1 | 5.22× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,640.0 | 505.0 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,538.5 | 484.0 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,493.5 | 475.0 | 5.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,669.5 | 507.5 | 5.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,840.0 | 918.5 | 5.27× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,344.5 | 255.0 | 5.27× faster |
| Array method: mean | 1,024 elements | 2,368.3 | 449.1 | 5.27× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,411.0 | 457.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,448.0 | 464.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,847.5 | 915.0 | 5.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,567.0 | 1,239.0 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,188.0 | 1,166.0 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,656.0 | 500.0 | 5.31× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,406.2 | 1,017.0 | 5.32× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,134.5 | 776.4 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,484.5 | 466.5 | 5.33× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,656.7 | 1,812.5 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,347.0 | 252.5 | 5.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,555.0 | 291.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,364.5 | 255.0 | 5.35× faster |
| arctan2 | 1,024 elements | 16,706.8 | 3,116.8 | 5.36× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,348.0 | 251.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,983.5 | 1,114.0 | 5.37× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,241.5 | 7,678.0 | 5.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,611.0 | 486.0 | 5.37× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,278.4 | 424.0 | 5.37× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,349.3 | 1,738.8 | 5.38× faster |
| split | 3 elements | 5,642.8 | 1,047.7 | 5.39× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,653.5 | 492.0 | 5.39× faster |
| integer operator.matmul | 3 elements, int64 | 764.0 | 141.6 | 5.40× faster |
| zeros like: dtype=float | 8 elements | 1,022.0 | 189.2 | 5.40× faster |
| zeros like: dtype=int | 8 elements | 1,021.0 | 189.0 | 5.40× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,682.4 | 496.5 | 5.40× faster |
| searchsorted | 3 elements | 881.4 | 163.1 | 5.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,983.0 | 1,106.5 | 5.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,411.5 | 813.0 | 5.43× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,466.0 | 823.0 | 5.43× faster |
| sinh | 1,024 elements | 13,909.1 | 2,556.8 | 5.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,482.5 | 455.5 | 5.45× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,457.0 | 267.0 | 5.46× faster |
| Array method: sum | 3 elements | 558.9 | 102.3 | 5.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,420.5 | 441.5 | 5.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,973.0 | 906.5 | 5.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,658.5 | 849.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,557.0 | 465.5 | 5.49× faster |
| around | 3 elements | 963.1 | 175.2 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 1,107.2 | 201.1 | 5.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,372.5 | 249.0 | 5.51× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,027.5 | 186.0 | 5.52× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,384.5 | 431.0 | 5.53× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,808.0 | 507.0 | 5.54× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,494.0 | 269.5 | 5.54× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,375.5 | 428.5 | 5.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,454.5 | 803.0 | 5.55× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,456.6 | 982.9 | 5.55× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,588.5 | 466.0 | 5.55× faster |
| argsort | 3 elements, non-monotonic | 1,126.5 | 202.6 | 5.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,990.0 | 894.0 | 5.58× faster |
| Array protocol: repr | 1,024 int64 elements | 31,197.3 | 5,576.3 | 5.59× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,378.5 | 246.0 | 5.60× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,877.5 | 7,281.0 | 5.61× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,705.5 | 481.5 | 5.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,513.0 | 268.5 | 5.64× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,471.5 | 970.5 | 5.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,453.5 | 435.0 | 5.64× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,429.0 | 430.0 | 5.65× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.5 | 247.5 | 5.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,053.0 | 186.0 | 5.66× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,607.5 | 636.5 | 5.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,287.0 | 932.5 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,340.0 | 412.5 | 5.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,377.5 | 242.5 | 5.68× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,670.0 | 470.0 | 5.68× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,878.0 | 1,210.5 | 5.68× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,503.0 | 440.5 | 5.68× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,106.5 | 194.5 | 5.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,312.0 | 932.0 | 5.70× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,428.9 | 425.6 | 5.71× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,190.0 | 208.5 | 5.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 7,878.5 | 1,380.0 | 5.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,377.0 | 241.0 | 5.71× faster |
| Output reuse: mean | 512 × 3, float64 | 11,178.1 | 1,955.7 | 5.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,026.0 | 878.5 | 5.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,771.5 | 834.0 | 5.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,878.5 | 1,202.0 | 5.72× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,611.5 | 455.5 | 5.73× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,472.0 | 430.0 | 5.75× faster |
| operator.matmul | 3 elements | 746.4 | 129.6 | 5.76× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,067.0 | 185.0 | 5.77× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,155.5 | 199.5 | 5.79× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,403.5 | 414.0 | 5.81× faster |
| interp.periodic | 3 elements | 8,841.0 | 1,521.2 | 5.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,662.0 | 458.0 | 5.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,720.0 | 640.0 | 5.81× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,471.0 | 424.5 | 5.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,686.5 | 461.0 | 5.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,936.0 | 847.0 | 5.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,393.5 | 239.0 | 5.83× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,399.1 | 239.8 | 5.83× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 7,934.0 | 1,358.0 | 5.84× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,095.9 | 3,604.6 | 5.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,690.0 | 630.5 | 5.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,949.5 | 845.0 | 5.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,510.5 | 428.0 | 5.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,979.0 | 848.0 | 5.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,444.0 | 416.0 | 5.88× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,915.9 | 831.6 | 5.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,233.0 | 1,390.5 | 5.92× faster |
| Array method: all | 3 elements | 1,030.8 | 173.9 | 5.93× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,379.5 | 401.0 | 5.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 446.5 | 5.94× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,044.5 | 1,354.0 | 5.94× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,109.5 | 1,532.5 | 5.94× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,603.8 | 2,119.6 | 5.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,176.5 | 1,371.0 | 5.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,627.5 | 1,111.0 | 5.97× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,300.4 | 552.8 | 5.97× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,396.0 | 400.5 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,958.5 | 826.5 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,559.0 | 426.5 | 6.00× faster |
| zeros like: dtype=float | 512 elements | 1,321.4 | 220.2 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,404.0 | 399.5 | 6.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,429.5 | 1,067.0 | 6.03× faster |
| zeros like: dtype=int | 512 elements | 1,323.9 | 219.7 | 6.03× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,525.5 | 419.0 | 6.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 7,986.5 | 1,323.0 | 6.04× faster |
| Arguments: interp period | 8 elements | 9,721.5 | 1,608.1 | 6.05× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,237.0 | 1,357.0 | 6.07× faster |
| argmin | 3 elements | 904.2 | 148.8 | 6.08× faster |
| in-place right shift | 3 elements | 872.0 | 143.5 | 6.08× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,623.5 | 1,418.3 | 6.08× faster |
| in-place left shift | 3 elements | 870.0 | 143.0 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,700.0 | 771.0 | 6.10× faster |
| isclose | 1,024 elements | 17,212.3 | 2,815.4 | 6.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,122.5 | 674.0 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,319.5 | 1,360.0 | 6.12× faster |
| Output reuse: round | 8 × 3, float64 | 997.8 | 162.9 | 6.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,453.0 | 237.0 | 6.13× faster |
| argmax | 3 elements | 928.1 | 150.1 | 6.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,018.5 | 4,192.0 | 6.21× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,555.7 | 571.8 | 6.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,284.0 | 4,208.5 | 6.25× faster |
| ptp | 3 elements | 2,050.3 | 327.6 | 6.26× faster |
| inner | 3 elements | 733.7 | 117.1 | 6.27× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,954.8 | 471.3 | 6.27× faster |
| 2D vector cross product | pre-existing rows | 447.9 | 71.3 | 6.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,985.0 | 1,109.5 | 6.30× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,737.7 | 433.5 | 6.32× faster |
| in-place bitwise or | 3 elements | 897.5 | 142.0 | 6.32× faster |
| in-place bitwise xor | 3 elements | 909.5 | 143.5 | 6.34× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,501.2 | 2,913.0 | 6.35× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,022.3 | 160.1 | 6.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,427.0 | 692.5 | 6.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,244.4 | 350.1 | 6.41× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,330.2 | 1,922.8 | 6.41× faster |
| in-place mod | 3 elements | 899.0 | 140.0 | 6.42× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,108.0 | 638.5 | 6.43× faster |
| sum | 1,024 elements | 1,640.8 | 254.9 | 6.44× faster |
| ones like | 3 elements | 1,046.2 | 162.0 | 6.46× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,767.4 | 428.2 | 6.46× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,143.5 | 1,103.0 | 6.48× faster |
| in-place bitwise and | 3 elements | 931.5 | 143.5 | 6.49× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,308.1 | 10,366.7 | 6.49× faster |
| allclose | 1,024 elements | 18,929.7 | 2,909.6 | 6.51× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,921.9 | 1,514.5 | 6.55× faster |
| Array method: mean | 3 elements | 1,986.2 | 302.5 | 6.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,370.5 | 361.0 | 6.57× faster |
| Output reuse: take | 512 × 3, float64 | 3,724.7 | 567.0 | 6.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,814.4 | 732.1 | 6.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,851.0 | 1,192.0 | 6.59× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,106.7 | 925.7 | 6.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,543.0 | 383.5 | 6.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,108.5 | 1,071.5 | 6.63× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,126.3 | 10,257.1 | 6.64× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,027.9 | 4,213.7 | 6.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,936.5 | 440.5 | 6.67× faster |
| hstack | 3 elements | 1,264.5 | 189.5 | 6.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,883.0 | 1,178.0 | 6.69× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,228.5 | 774.9 | 6.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,627.0 | 1,721.5 | 6.75× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,808.5 | 266.3 | 6.79× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,326.0 | 340.5 | 6.83× faster |
| ravel multi index | 1,024 elements | 5,781.9 | 841.8 | 6.87× faster |
| mod | 1,024 elements | 8,132.7 | 1,172.0 | 6.94× faster |
| round | 3 elements | 929.2 | 133.5 | 6.96× faster |
| Output reuse: sum | 8 × 3, float64 | 1,917.9 | 275.2 | 6.97× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,541.0 | 364.5 | 6.97× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,391.0 | 341.0 | 7.01× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,167.7 | 589.0 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,073.0 | 434.0 | 7.08× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,331.0 | 611.4 | 7.08× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,090.5 | 2,834.4 | 7.09× faster |
| cumsum | 3 elements | 1,274.3 | 179.6 | 7.10× faster |
| indices | 2 × 2 | 2,236.6 | 313.6 | 7.13× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,434.0 | 341.0 | 7.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,366.5 | 331.5 | 7.14× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,626.7 | 8,632.6 | 7.14× faster |
| linspace | 1,024 elements | 5,447.0 | 757.2 | 7.19× faster |
| remainder | 1,024 elements | 8,445.9 | 1,173.8 | 7.20× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,199.0 | 582.1 | 7.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,312.5 | 320.0 | 7.23× faster |
| zeros like | 1,024 elements | 1,290.9 | 177.9 | 7.26× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,507.2 | 207.7 | 7.26× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,971.4 | 270.8 | 7.28× faster |
| Output reuse: amin | 512 × 3, float64 | 19,077.7 | 2,618.9 | 7.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,441.5 | 334.5 | 7.30× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,244.0 | 307.0 | 7.31× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,707.5 | 2,421.5 | 7.31× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,646.9 | 8,563.0 | 7.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,593.0 | 353.5 | 7.34× faster |
| ones | 3 elements | 792.7 | 107.9 | 7.35× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,073.8 | 1,233.0 | 7.36× faster |
| tile | 1,024 elements | 3,048.6 | 413.6 | 7.37× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,657.0 | 359.5 | 7.39× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,520.6 | 475.4 | 7.41× faster |
| Arguments: unique options | 512 elements | 32,493.1 | 4,345.9 | 7.48× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,485.5 | 4,476.2 | 7.48× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,659.5 | 355.0 | 7.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,474.5 | 328.5 | 7.53× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,835.2 | 243.0 | 7.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,016.0 | 397.5 | 7.59× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,069.7 | 2,643.7 | 7.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,950.5 | 388.0 | 7.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,393.5 | 314.0 | 7.62× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,315.0 | 303.5 | 7.63× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,391.5 | 1,618.7 | 7.66× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,099.2 | 1,708.2 | 7.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,868.0 | 372.0 | 7.71× faster |
| Output reuse: prod | 8 × 3, float64 | 1,869.3 | 242.2 | 7.72× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,632.8 | 599.5 | 7.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,461.5 | 318.5 | 7.73× faster |
| random.uniform | 3 elements | 1,695.3 | 218.4 | 7.76× faster |
| Output reuse: take | 8 × 3, float64 | 1,618.9 | 208.4 | 7.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,637.0 | 2,782.0 | 7.78× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,192.5 | 410.0 | 7.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,270.5 | 291.5 | 7.79× faster |
| isneginf | 3 elements | 1,243.4 | 159.5 | 7.80× faster |
| zeros like | 3 elements | 903.1 | 115.7 | 7.81× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,642.2 | 466.4 | 7.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,649.5 | 339.0 | 7.82× faster |
| var | 1,024 elements | 10,513.7 | 1,343.9 | 7.82× faster |
| Output reuse: amin | 8 × 3, float64 | 2,113.1 | 269.8 | 7.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,301.0 | 293.0 | 7.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,555.0 | 324.5 | 7.87× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,719.7 | 217.9 | 7.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,176.0 | 402.0 | 7.90× faster |
| 3D vector dot product | pre-existing rows | 543.6 | 68.7 | 7.91× faster |
| clip | 3 elements | 1,770.8 | 223.4 | 7.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,433.5 | 306.5 | 7.94× faster |
| diagflat | 32 elements | 4,237.3 | 531.6 | 7.97× faster |
| Output reuse: amax | 8 × 3, float64 | 2,123.0 | 266.0 | 7.98× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,752.1 | 218.9 | 8.00× faster |
| 2D vector dot product | pre-existing rows | 550.8 | 68.6 | 8.03× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,020.0 | 375.0 | 8.05× faster |
| std | 1,024 elements | 11,314.2 | 1,398.8 | 8.09× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,337.5 | 288.5 | 8.10× faster |
| Output reuse: all | 8 × 3, float64 | 1,985.6 | 244.8 | 8.11× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,403.0 | 293.5 | 8.19× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,467.2 | 179.1 | 8.19× faster |
| Output reuse: any | 8 × 3, float64 | 1,953.5 | 238.1 | 8.20× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,142.8 | 2,451.4 | 8.22× faster |
| operator.divmod | 1,024 elements | 10,300.2 | 1,252.1 | 8.23× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,315.5 | 281.0 | 8.24× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,751.0 | 575.1 | 8.26× faster |
| Output reuse: amax | 512 × 3, float64 | 19,061.1 | 2,306.2 | 8.27× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,000.5 | 363.0 | 8.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,337.5 | 403.5 | 8.27× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,057.0 | 369.5 | 8.27× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,534.5 | 306.0 | 8.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,514.0 | 303.0 | 8.30× faster |
| dot | 3 elements | 558.7 | 67.1 | 8.33× faster |
| prod | 3 elements | 1,262.6 | 151.5 | 8.33× faster |
| integer divmod | 1,024 elements, int64 | 10,265.8 | 1,225.8 | 8.37× faster |
| any | 3 elements | 1,785.0 | 212.9 | 8.38× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,269.6 | 151.4 | 8.39× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,217.0 | 977.5 | 8.41× faster |
| diagflat | 3 elements | 3,635.3 | 432.1 | 8.41× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,196.0 | 379.5 | 8.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,118.5 | 604.5 | 8.47× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,426.5 | 286.0 | 8.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,884.0 | 574.0 | 8.51× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,835.7 | 1,035.8 | 8.53× faster |
| mean | 1,024 elements | 2,751.0 | 322.4 | 8.53× faster |
| linspace: dtype=int64 | 8 samples | 5,780.9 | 675.6 | 8.56× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,661.5 | 543.2 | 8.58× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,249.0 | 261.5 | 8.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,177.0 | 253.0 | 8.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,339.0 | 268.5 | 8.71× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,183.5 | 365.0 | 8.72× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,312.0 | 264.5 | 8.74× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,530.0 | 287.5 | 8.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,231.5 | 367.0 | 8.81× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,710.4 | 194.2 | 8.81× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,337.5 | 3,443.5 | 8.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,163.5 | 357.5 | 8.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,662.0 | 299.0 | 8.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,633.0 | 632.0 | 8.91× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,614.5 | 292.5 | 8.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,173.0 | 353.0 | 8.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,593.0 | 288.0 | 9.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,986.5 | 331.0 | 9.02× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,501.5 | 388.0 | 9.02× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,664.0 | 294.0 | 9.06× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,751.5 | 522.6 | 9.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,433.0 | 597.5 | 9.09× faster |
| isposinf | 3 elements | 1,526.5 | 167.5 | 9.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,663.1 | 2,265.0 | 9.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,655.0 | 1,714.0 | 9.13× faster |
| 3D vector squared length | pre-existing rows | 623.0 | 67.7 | 9.20× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,673.0 | 2,897.1 | 9.21× faster |
| unique: return index | 8 elements | 5,262.6 | 571.1 | 9.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,176.6 | 2,187.2 | 9.22× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,119.8 | 2,180.9 | 9.23× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,529.7 | 598.4 | 9.24× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,427.5 | 260.5 | 9.32× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,485.5 | 265.5 | 9.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,577.0 | 275.0 | 9.37× faster |
| cumprod | 3 elements | 1,281.0 | 136.6 | 9.38× faster |
| Output reuse: all | 512 × 3, float64 | 8,404.9 | 893.1 | 9.41× faster |
| squared length | 3 elements | 603.8 | 64.1 | 9.42× faster |
| determinant | 3 × 3 | 2,421.3 | 257.0 | 9.42× faster |
| linspace: dtype=float64 | 8 samples | 5,049.5 | 533.3 | 9.47× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,283.5 | 2,978.0 | 9.50× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,991.5 | 2,943.5 | 9.51× faster |
| linalg.det | 3 × 3 | 2,441.5 | 256.1 | 9.53× faster |
| 2D vector squared length | pre-existing rows | 616.3 | 64.6 | 9.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,055.0 | 1,572.5 | 9.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,170.0 | 331.0 | 9.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,964.5 | 1,562.5 | 9.58× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,907.3 | 198.2 | 9.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,226.5 | 231.0 | 9.64× faster |
| linspace: dtype=bool | 8 samples | 5,466.0 | 562.8 | 9.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,464.0 | 253.0 | 9.74× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,550.0 | 260.5 | 9.79× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,827.6 | 186.2 | 9.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,355.5 | 1,561.5 | 9.83× faster |
| Output reuse: prod | 512 × 3, float64 | 8,783.8 | 888.0 | 9.89× faster |
| linspace: endpoint=False | 8 samples | 4,100.1 | 413.6 | 9.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,444.5 | 1,554.0 | 9.94× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,004.0 | 196.7 | 10.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,134.0 | 502.0 | 10.23× faster |
| any | 1,024 elements | 2,174.2 | 212.5 | 10.23× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,812.7 | 177.1 | 10.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,603.2 | 5,776.8 | 10.49× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,678.2 | 5,744.7 | 10.56× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,732.2 | 353.2 | 10.57× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,730.6 | 5,725.4 | 10.78× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,648.2 | 152.7 | 10.79× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,386.5 | 1,422.0 | 10.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,793.2 | 5,790.3 | 10.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,197.3 | 5,804.3 | 10.89× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,710.0 | 1,625.1 | 10.90× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,920.8 | 267.0 | 10.94× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,812.2 | 347.7 | 10.96× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,997.9 | 273.1 | 10.98× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,429.7 | 5,773.9 | 10.99× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,042.5 | 276.9 | 10.99× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,847.0 | 258.6 | 11.01× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,224.1 | 559.8 | 11.12× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,100.2 | 5,746.7 | 11.15× faster |
| linspace: retstep=True | 8 samples | 4,736.7 | 423.5 | 11.18× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,658.2 | 669.9 | 11.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,197.6 | 274.4 | 11.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,446.5 | 1,061.5 | 11.73× faster |
| amin | 3 elements | 1,295.9 | 109.7 | 11.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,350.0 | 1,040.0 | 11.88× faster |
| sum | 3 elements | 1,344.6 | 113.2 | 11.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,269.5 | 1,031.0 | 11.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,547.5 | 1,050.0 | 11.95× faster |
| amax | 3 elements | 1,312.3 | 109.6 | 11.97× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,972.0 | 410.5 | 12.11× faster |
| integer remainder | 1,024 elements, int64 | 8,480.3 | 663.2 | 12.79× faster |
| mean | 3 elements | 2,326.2 | 181.5 | 12.82× faster |
| integer mod | 1,024 elements, int64 | 8,480.0 | 660.5 | 12.84× faster |
| nansum | 1,024 elements, finite/NaN | 7,051.4 | 549.2 | 12.84× faster |
| roll | 1,024 elements | 6,448.6 | 500.9 | 12.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,405.0 | 1,037.5 | 12.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,521.0 | 657.5 | 12.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,499.0 | 1,040.5 | 12.97× faster |
| argwhere | 3 elements | 1,896.4 | 145.7 | 13.02× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,400.5 | 1,028.5 | 13.03× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,646.9 | 5,723.1 | 13.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,582.5 | 1,039.0 | 13.07× faster |
| Output reuse: any | 512 × 3, float64 | 7,595.1 | 573.5 | 13.24× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,773.0 | 2,237.0 | 13.31× faster |
| tile | 3 elements | 2,507.5 | 188.4 | 13.31× faster |
| integer floor divide | 1,024 elements, int64 | 8,403.6 | 631.1 | 13.32× faster |
| linalg.norm | 3 elements | 1,084.6 | 81.2 | 13.36× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,856.0 | 360.0 | 13.49× faster |
| 2D vector length (norm) | pre-existing rows | 1,107.8 | 82.1 | 13.49× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,047.0 | 4,672.0 | 13.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,075.1 | 1,184.1 | 13.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,825.0 | 354.0 | 13.63× faster |
| 3D vector length (norm) | pre-existing rows | 1,122.8 | 82.2 | 13.66× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,837.5 | 2,037.0 | 13.67× faster |
| unique: axis=0, return counts | 512 × 2 | 198,081.7 | 14,420.7 | 13.74× faster |
| distance | 3 elements | 1,615.9 | 117.0 | 13.81× faster |
| random.seed | seed value | 1,368.7 | 99.1 | 13.81× faster |
| 3D vector squared distance | pre-existing rows | 1,062.6 | 76.9 | 13.82× faster |
| Output reuse: mean | 8 × 3, float64 | 3,748.8 | 270.5 | 13.86× faster |
| operator.floordiv | 1,024 elements | 8,542.4 | 613.5 | 13.92× faster |
| 3D vector distance | pre-existing rows | 1,633.2 | 117.1 | 13.95× faster |
| unravel index | 1,024 elements | 15,501.9 | 1,097.5 | 14.12× faster |
| 2D vector distance | pre-existing rows | 1,631.8 | 115.3 | 14.15× faster |
| all | 3 elements | 1,764.1 | 124.3 | 14.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,055.0 | 356.0 | 14.20× faster |
| 2D vector squared distance | pre-existing rows | 1,072.9 | 75.1 | 14.29× faster |
| squared distance | 3 elements | 1,048.9 | 73.2 | 14.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,609.5 | 320.0 | 14.40× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,117.3 | 4,439.4 | 14.44× faster |
| unique: axis=0, return index | 512 × 2 | 207,000.9 | 14,324.4 | 14.45× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 274,799.4 | 18,842.4 | 14.58× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,331.8 | 913.7 | 14.59× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,874.5 | 1,967.5 | 14.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,910.0 | 811.0 | 14.69× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,902.5 | 2,495.3 | 14.79× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,541.6 | 171.3 | 14.84× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,223.9 | 1,613.3 | 15.02× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,997.2 | 198.2 | 15.12× faster |
| normalize | 3 elements | 1,797.0 | 118.6 | 15.15× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,896.0 | 1,907.0 | 15.15× faster |
| roll | 3 elements | 5,645.4 | 372.0 | 15.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,695.0 | 768.0 | 15.23× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,966.0 | 4,522.5 | 15.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,721.5 | 763.0 | 15.36× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,993.5 | 4,470.9 | 15.43× faster |
| random.randint | 3 elements | 4,210.0 | 272.0 | 15.48× faster |
| Output reuse: var | 8 × 3, float64 | 9,532.7 | 614.3 | 15.52× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 230,707.2 | 14,832.9 | 15.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,822.0 | 759.0 | 15.58× faster |
| 3D vector normalization | pre-existing rows | 1,893.6 | 119.0 | 15.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,609.0 | 788.0 | 16.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,999.1 | 3,705.9 | 16.46× faster |
| 2D vector normalization | pre-existing rows | 1,959.9 | 118.1 | 16.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,923.0 | 356.0 | 16.64× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,132.6 | 187.2 | 16.73× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,791.5 | 3,679.5 | 16.79× faster |
| Output reuse: std | 8 × 3, float64 | 10,162.7 | 604.5 | 16.81× faster |
| linspace | 3 elements | 4,253.2 | 252.1 | 16.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,871.5 | 762.0 | 16.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,108.0 | 361.0 | 16.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,586.0 | 742.0 | 16.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,065.0 | 239.5 | 16.97× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,686.8 | 3,630.5 | 16.99× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,474.8 | 3,610.2 | 17.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,817.5 | 744.0 | 17.23× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,047.0 | 233.5 | 17.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,734.0 | 326.0 | 17.59× faster |
| nanmax | 3 elements, finite/NaN | 2,477.0 | 138.7 | 17.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,185.0 | 230.0 | 18.20× faster |
| nanmin | 3 elements, finite/NaN | 2,484.3 | 136.3 | 18.23× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,785.1 | 262.4 | 18.24× faster |
| unique | 1,024 elements | 10,945.7 | 586.9 | 18.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,985.5 | 318.0 | 18.82× faster |
| unique: return counts | 8 elements | 9,446.3 | 498.6 | 18.95× faster |
| sum function: out | 512 × 4 × 3, float64 | 59,201.2 | 3,100.6 | 19.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,683.5 | 558.0 | 19.15× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,707.9 | 806.6 | 19.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,102.4 | 510.1 | 19.80× faster |
| Arguments: unique equal nan | 8 elements | 9,321.5 | 469.0 | 19.88× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,280.0 | 1,182.5 | 20.53× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,009.5 | 1,202.5 | 20.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,855.5 | 519.0 | 20.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,232.5 | 533.0 | 21.07× faster |
| Arguments: var correction | 8 × 3, float64 | 9,776.1 | 458.4 | 21.33× faster |
| in-place mod | 1,024 elements | 9,091.5 | 396.5 | 22.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,152.0 | 485.0 | 22.99× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,653.4 | 460.5 | 23.13× faster |
| Array protocol: contains | 3 int64 elements | 1,580.7 | 67.6 | 23.38× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,576.8 | 824.8 | 23.74× faster |
| Arguments: std correction | 8 × 3, float64 | 10,376.4 | 429.9 | 24.14× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,981.7 | 411.0 | 24.29× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,610.5 | 427.5 | 24.82× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,454.5 | 527.0 | 25.53× faster |
| nansum | 3 elements, finite/NaN | 3,552.1 | 138.7 | 25.61× faster |
| Arguments: unique options | 8 elements | 19,223.8 | 749.2 | 25.66× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,276.0 | 515.5 | 25.75× faster |
| isclose | 3 elements | 13,282.1 | 497.2 | 26.71× faster |
| sum method: out | 512 × 4 × 3, float64 | 58,128.9 | 2,149.4 | 27.04× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,492.3 | 2,136.9 | 27.37× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,800.0 | 533.0 | 27.77× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,388.8 | 2,101.9 | 28.25× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,899.0 | 513.0 | 29.04× faster |
| unique | 3 elements | 8,015.0 | 267.9 | 29.92× faster |
| allclose | 3 elements | 15,243.9 | 349.9 | 43.57× faster |
| std | 3 elements | 9,603.2 | 203.1 | 47.28× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,703.8 | 899.0 | 49.73× faster |
| unique: axis=0, return index | 8 × 2 | 34,808.4 | 675.9 | 51.50× faster |
| var | 3 elements | 9,198.3 | 153.2 | 60.04× faster |
| unique: axis=0, return counts | 8 × 2 | 41,348.8 | 688.5 | 60.06× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,877.0 | 878.8 | 61.31× faster |
| 3D vector cross product | pre-existing rows | 15,274.9 | 125.3 | 121.91× faster |
| cross | 3 elements | 15,567.9 | 124.4 | 125.14× faster |
| Array protocol: repr | 3 int64 elements | 19,972.2 | 101.8 | 196.19× faster |
| coplanar | 4 points | 20,356.4 | 67.3 | 302.47× faster |
| coplanar | 1,024 points | 1,059,709.4 | 1,695.4 | 625.05× faster |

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
