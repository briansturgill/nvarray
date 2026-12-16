# nvarray full benchmark (x86_64, linux)

**2026-12-16 15:31 MST** · **4034 benchmark measurements** · **2017 NumPy comparisons**

nvarray faster than NumPy: **2011/2017**
Median nvarray vs NumPy: **3.39× faster** · Average nvarray vs NumPy: **5.48× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 81.3 | 88.8 | 1.09× slower |
| asarray **NumPy wins** | 1,024 elements | 82.8 | 87.8 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.8 | 87.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.1 | 86.6 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.7 | 47.2 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 46.8 | 47.0 | 1.00× slower |
| Output reuse: power | 512 × 3, float64 | 25,303.3 | 24,854.7 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,412.6 | 60,528.6 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 22,686.3 | 21,533.4 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,857.2 | 65,769.3 | 1.06× faster |
| Arguments: bincount weights | 512 elements | 1,057.9 | 995.9 | 1.06× faster |
| Array method: tolist | 3 elements | 128.5 | 118.4 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 218.8 | 200.7 | 1.09× faster |
| Array method: tolist | 1,024 elements | 13,918.2 | 12,614.1 | 1.10× faster |
| Array method: transpose | 1,024 elements | 234.6 | 212.2 | 1.11× faster |
| divmod | 1,024 elements | 10,341.6 | 9,316.4 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.0 | 126.3 | 1.12× faster |
| Array method: transpose | 3 elements | 235.8 | 209.4 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.2 | 153.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 289.6 | 250.8 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,752.1 | 2,381.5 | 1.16× faster |
| Arguments: asarray copy | 512 × 3, float64 | 148.5 | 122.0 | 1.22× faster |
| Array method: tobytes | 3 elements | 107.8 | 88.4 | 1.22× faster |
| Arguments: array copy | 512 × 3, float64 | 151.4 | 123.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 222.0 | 179.3 | 1.24× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,410.2 | 52,731.3 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.5 | 120.1 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,585.7 | 1,264.7 | 1.25× faster |
| Arguments: array copy | 8 × 3, float64 | 152.3 | 120.9 | 1.26× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,188.9 | 46,138.5 | 1.26× faster |
| Output reuse: ceil | 512 × 3, float64 | 771.8 | 606.8 | 1.27× faster |
| Output reuse: floor | 512 × 3, float64 | 769.3 | 602.4 | 1.28× faster |
| square | 3 elements | 371.9 | 288.5 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,206.1 | 2,469.9 | 1.30× faster |
| subtract | 1,024 elements | 729.8 | 548.4 | 1.33× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,910.9 | 9,584.2 | 1.35× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,866.5 | 9,464.1 | 1.36× faster |
| Output reuse: trunc | 8 × 3, float64 | 395.6 | 286.7 | 1.38× faster |
| Output reuse: square | 8 × 3, float64 | 402.9 | 291.6 | 1.38× faster |
| sqrt | 1,024 elements | 1,200.6 | 854.6 | 1.40× faster |
| Array method: reshape | 3 elements | 220.4 | 156.7 | 1.41× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,624.5 | 1,145.0 | 1.42× faster |
| integer subtract | 1,024 elements, int64 | 649.3 | 453.7 | 1.43× faster |
| Output reuse: arccos | 8 × 3, float64 | 535.4 | 373.6 | 1.43× faster |
| float64 | scalar 3 | 133.0 | 92.2 | 1.44× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.5 | 118.0 | 1.44× faster |
| Output reuse: divide | 512 × 3, float64 | 1,516.6 | 1,048.0 | 1.45× faster |
| Output reuse: sinh | 8 × 3, float64 | 735.8 | 507.7 | 1.45× faster |
| isfinite | 1,024 elements | 603.5 | 414.6 | 1.46× faster |
| Arguments: astype copy | 512 × 3, float64 | 172.5 | 117.9 | 1.46× faster |
| floor | 1,024 elements | 618.2 | 420.4 | 1.47× faster |
| float64 | scalar 1,024 | 135.6 | 91.9 | 1.48× faster |
| Array method: ravel | 1,024 elements | 148.3 | 99.8 | 1.49× faster |
| Output reuse: cos | 8 × 3, float64 | 537.6 | 361.7 | 1.49× faster |
| sqrt out | 512 elements | 783.7 | 523.3 | 1.50× faster |
| iterable | 3 elements | 124.7 | 83.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,289.5 | 856.5 | 1.51× faster |
| Output reuse: negative | 512 × 3, float64 | 725.3 | 476.7 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,277.2 | 2,139.2 | 1.53× faster |
| iterable | 1,024 elements | 126.7 | 82.6 | 1.53× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,452.5 | 946.5 | 1.53× faster |
| ceil | 1,024 elements | 651.9 | 423.9 | 1.54× faster |
| Array method: ravel | 3 elements | 155.7 | 100.9 | 1.54× faster |
| integer divide | 1,024 elements, int64 | 2,428.5 | 1,563.4 | 1.55× faster |
| Output reuse: sin | 8 × 3, float64 | 552.3 | 355.0 | 1.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 860.9 | 551.9 | 1.56× faster |
| integer true divide | 1,024 elements, int64 | 2,438.8 | 1,563.4 | 1.56× faster |
| integer operator.negative | 1,024 elements, int64 | 595.9 | 381.7 | 1.56× faster |
| Output reuse: tan | 8 × 3, float64 | 558.7 | 357.5 | 1.56× faster |
| normalize | 1,024 elements | 2,675.4 | 1,711.2 | 1.56× faster |
| integer negative | 1,024 elements, int64 | 613.5 | 389.0 | 1.58× faster |
| Output reuse: power | 8 × 3, float64 | 1,083.3 | 682.8 | 1.59× faster |
| Output reuse: floor divide | 8 × 3, float64 | 891.5 | 561.5 | 1.59× faster |
| Output reuse: trunc | 512 × 3, float64 | 776.8 | 487.3 | 1.59× faster |
| integer operator.subtract | 1,024 elements, int64 | 704.7 | 442.0 | 1.59× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,856.0 | 1,155.5 | 1.61× faster |
| true divide | 1,024 elements | 992.4 | 615.7 | 1.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,486.5 | 1,537.4 | 1.62× faster |
| trunc | 1,024 elements | 651.6 | 398.9 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 784.2 | 479.8 | 1.63× faster |
| divide | 1,024 elements | 1,010.5 | 614.5 | 1.64× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,464.7 | 888.1 | 1.65× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,343.4 | 1,415.3 | 1.66× faster |
| Output reuse: log | 8 × 3, float64 | 529.8 | 317.3 | 1.67× faster |
| log | 1,024 elements | 6,132.1 | 3,662.6 | 1.67× faster |
| Output reuse: log | 512 × 3, float64 | 8,846.1 | 5,245.2 | 1.69× faster |
| ndim | 3 elements | 179.6 | 106.4 | 1.69× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 17,180.5 | 10,163.5 | 1.69× faster |
| Arguments: empty like shape | 8 × 3, float64 | 413.9 | 244.7 | 1.69× faster |
| ndim | 1,024 elements | 179.9 | 106.3 | 1.69× faster |
| add | 3 elements | 383.9 | 225.9 | 1.70× faster |
| nvarray | 3 elements | 181.4 | 106.6 | 1.70× faster |
| integer add | 1,024 elements, int64 | 676.2 | 396.9 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,804.5 | 1,645.8 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 532.8 | 310.4 | 1.72× faster |
| Output reuse: remainder | 8 × 3, float64 | 865.6 | 504.0 | 1.72× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,625.5 | 942.0 | 1.73× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,459.5 | 835.5 | 1.75× faster |
| zeros | 3 elements | 188.6 | 107.2 | 1.76× faster |
| size | 1,024 elements | 219.8 | 124.9 | 1.76× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,618.5 | 919.5 | 1.76× faster |
| empty like | 3 elements | 278.8 | 158.2 | 1.76× faster |
| Output reuse: exp | 512 × 3, float64 | 8,642.7 | 4,890.9 | 1.77× faster |
| empty | 3 elements | 181.2 | 101.6 | 1.78× faster |
| Output reuse: clip | 512 × 3, float64 | 2,644.1 | 1,479.8 | 1.79× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,279.7 | 714.8 | 1.79× faster |
| Array method: astype | 1,024 elements | 839.3 | 468.1 | 1.79× faster |
| Output reuse: rint | 512 × 3, float64 | 772.9 | 430.9 | 1.79× faster |
| less | 1,024 elements | 583.4 | 324.8 | 1.80× faster |
| size | 3 elements | 221.5 | 123.3 | 1.80× faster |
| fabs | 3 elements | 358.9 | 199.4 | 1.80× faster |
| multiply | 3 elements | 393.3 | 218.4 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,519.5 | 840.5 | 1.81× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,451.5 | 801.5 | 1.81× faster |
| Output reuse: isinf | 512 × 3, float64 | 673.9 | 371.8 | 1.81× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,288.0 | 9,526.5 | 1.81× faster |
| Output reuse: signbit | 512 × 3, float64 | 611.8 | 336.3 | 1.82× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.5 | 797.0 | 1.82× faster |
| exp | 1,024 elements | 6,226.0 | 3,419.1 | 1.82× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 911.0 | 500.0 | 1.82× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 975.0 | 535.0 | 1.82× faster |
| equal | 1,024 elements | 585.4 | 321.2 | 1.82× faster |
| isinf | 1,024 elements | 591.3 | 324.1 | 1.82× faster |
| rint | 1,024 elements | 619.8 | 338.9 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,704.5 | 931.5 | 1.83× faster |
| greater equal | 1,024 elements | 577.5 | 315.6 | 1.83× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,920.8 | 2,140.9 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,708.0 | 932.5 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,430.0 | 780.0 | 1.83× faster |
| Output reuse: add | 512 × 3, float64 | 1,027.4 | 560.3 | 1.83× faster |
| Output reuse: arctan | 8 × 3, float64 | 519.5 | 283.1 | 1.84× faster |
| random.rand | 1,024 elements | 6,201.5 | 3,376.5 | 1.84× faster |
| in-place floor divide | 1,024 elements | 2,109.0 | 1,147.5 | 1.84× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 930.5 | 504.0 | 1.85× faster |
| less equal | 1,024 elements | 588.4 | 318.2 | 1.85× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,270.8 | 685.4 | 1.85× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,547.5 | 834.0 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,445.5 | 9,386.5 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,767.5 | 2,025.5 | 1.86× faster |
| arcsinh | 3 elements | 403.1 | 216.5 | 1.86× faster |
| zeros | 1,024 elements | 349.9 | 187.9 | 1.86× faster |
| Arguments: empty like shape | 512 × 3, float64 | 467.1 | 250.8 | 1.86× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,078.9 | 578.8 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,422.0 | 762.1 | 1.87× faster |
| negative | 1,024 elements | 563.7 | 301.8 | 1.87× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,481.0 | 792.0 | 1.87× faster |
| sinh | 3 elements | 396.5 | 211.9 | 1.87× faster |
| not equal | 1,024 elements | 593.4 | 315.8 | 1.88× faster |
| fromiter | 3 elements | 549.8 | 292.5 | 1.88× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,047.3 | 556.4 | 1.88× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,044.5 | 554.8 | 1.88× faster |
| Output reuse: arcsin | 8 × 3, float64 | 539.8 | 286.2 | 1.89× faster |
| signbit | 1,024 elements | 535.7 | 283.7 | 1.89× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,567.5 | 830.0 | 1.89× faster |
| array | 3 elements | 358.2 | 189.4 | 1.89× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,245.0 | 1,186.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,559.5 | 823.0 | 1.89× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.9 | 368.8 | 1.90× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,321.0 | 1,219.0 | 1.90× faster |
| subtract | 3 elements | 390.2 | 204.1 | 1.91× faster |
| nvarray | 1,024 elements | 344.4 | 180.1 | 1.91× faster |
| greater | 1,024 elements | 608.9 | 317.9 | 1.92× faster |
| Output reuse: log1p | 8 × 3, float64 | 575.3 | 300.2 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,930.5 | 2,046.0 | 1.92× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,305.5 | 679.5 | 1.92× faster |
| frombuffer.writable | 1,024 elements | 245.0 | 127.1 | 1.93× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,188.5 | 616.5 | 1.93× faster |
| frombuffer.writable | 3 elements | 245.7 | 127.4 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,860.0 | 2,000.0 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,681.6 | 2,425.4 | 1.93× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,270.0 | 1,174.5 | 1.93× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,548.0 | 800.5 | 1.93× faster |
| Arguments: fromiter count | 8 Python integers | 724.7 | 374.5 | 1.94× faster |
| column stack | 1,024 elements | 2,590.5 | 1,330.9 | 1.95× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 787.5 | 404.4 | 1.95× faster |
| integer maximum | 1,024 elements, int64 | 702.9 | 360.8 | 1.95× faster |
| logical xor | 3 elements | 388.5 | 199.3 | 1.95× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,560.0 | 799.5 | 1.95× faster |
| Array method: all | 1,024 elements | 1,354.5 | 692.0 | 1.96× faster |
| log10 | 3 elements | 384.1 | 195.9 | 1.96× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,338.0 | 1,191.5 | 1.96× faster |
| Output reuse: degrees | 8 × 3, float64 | 406.7 | 207.2 | 1.96× faster |
| searchsorted | 1,024 elements | 13,676.8 | 6,952.6 | 1.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,136.5 | 4,643.5 | 1.97× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,537.5 | 781.0 | 1.97× faster |
| expm1 | 3 elements | 377.6 | 191.8 | 1.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,684.4 | 13,552.3 | 1.97× faster |
| empty like | 1,024 elements | 310.9 | 157.8 | 1.97× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,948.0 | 2,002.5 | 1.97× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,514.7 | 1,274.1 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 288.7 | 145.9 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,581.5 | 796.5 | 1.99× faster |
| where(condition): 1d | 512 elements | 1,525.0 | 767.5 | 1.99× faster |
| Output reuse: expm1 | 8 × 3, float64 | 558.2 | 280.9 | 1.99× faster |
| Output reuse: log2 | 8 × 3, float64 | 572.4 | 288.0 | 1.99× faster |
| arcsin | 3 elements | 378.9 | 190.6 | 1.99× faster |
| log1p | 3 elements | 384.4 | 193.3 | 1.99× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,151.5 | 1,582.0 | 1.99× faster |
| 3D vector addition | pre-existing rows | 427.1 | 214.1 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 406.0 | 203.4 | 2.00× faster |
| fmax | 1,024 elements | 743.8 | 372.5 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,162.5 | 2,081.5 | 2.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,998.8 | 13,495.4 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,115.5 | 2,057.0 | 2.00× faster |
| concatenate | 1,024 elements | 1,058.0 | 528.7 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,295.0 | 1,646.0 | 2.00× faster |
| 2D vector addition | pre-existing rows | 426.8 | 212.8 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,402.5 | 4,682.5 | 2.01× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,115.5 | 2,049.0 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,569.5 | 781.0 | 2.01× faster |
| sin out | 8 elements | 437.2 | 217.1 | 2.01× faster |
| log | 3 elements | 378.0 | 187.6 | 2.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,277.0 | 1,625.5 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 523.1 | 259.4 | 2.02× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,391.5 | 690.0 | 2.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,566.8 | 13,662.8 | 2.02× faster |
| integer greater | 1,024 elements, int64 | 676.6 | 335.0 | 2.02× faster |
| log2 | 3 elements | 378.1 | 186.7 | 2.03× faster |
| interp.periodic | 1,024 elements | 38,050.8 | 18,763.6 | 2.03× faster |
| integer minimum | 1,024 elements, int64 | 687.7 | 339.0 | 2.03× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 446.1 | 219.9 | 2.03× faster |
| fmin | 1,024 elements | 746.8 | 368.1 | 2.03× faster |
| Array method: min | 1,024 elements | 815.4 | 401.7 | 2.03× faster |
| empty | 1,024 elements | 248.0 | 122.0 | 2.03× faster |
| arctan | 3 elements | 376.0 | 184.9 | 2.03× faster |
| arctan2 | 3 elements | 413.3 | 202.8 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1,032.4 | 506.5 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 412.0 | 202.1 | 2.04× faster |
| Array method: max | 1,024 elements | 819.7 | 401.1 | 2.04× faster |
| logical or | 3 elements | 411.1 | 200.8 | 2.05× faster |
| Arguments: tobytes order | 512 × 3, float64 | 952.5 | 465.2 | 2.05× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,777.7 | 4,285.0 | 2.05× faster |
| exp | 3 elements | 375.3 | 183.2 | 2.05× faster |
| where | 1,024 elements | 1,767.1 | 862.4 | 2.05× faster |
| Output reuse: radians | 8 × 3, float64 | 412.8 | 201.3 | 2.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,204.5 | 2,047.5 | 2.05× faster |
| multiply | 1,024 elements | 724.0 | 352.1 | 2.06× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,893.7 | 30,514.6 | 2.06× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,020.0 | 494.5 | 2.06× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,833.2 | 30,347.2 | 2.07× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 989.5 | 477.5 | 2.07× faster |
| argmax | 1,024 elements | 1,105.7 | 532.7 | 2.08× faster |
| integer greater equal | 1,024 elements, int64 | 691.0 | 331.6 | 2.08× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 421.0 | 202.0 | 2.08× faster |
| Arguments: interp period | 512 elements | 16,270.8 | 7,797.0 | 2.09× faster |
| integer operator.add | 1,024 elements, int64 | 812.8 | 389.2 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 449.1 | 215.0 | 2.09× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,256.5 | 1,557.0 | 2.09× faster |
| 3D vector subtraction | pre-existing rows | 410.9 | 196.1 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,830.5 | 873.5 | 2.10× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,460.7 | 696.9 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,393.5 | 664.5 | 2.10× faster |
| deg2rad | 3 elements | 343.5 | 163.3 | 2.10× faster |
| Output reuse: greater equal | 512 × 3, float64 | 850.0 | 403.9 | 2.10× faster |
| integer multiply | 3 elements, int64 | 380.8 | 180.8 | 2.11× faster |
| radians | 3 elements | 338.7 | 160.6 | 2.11× faster |
| 2D vector subtraction | pre-existing rows | 410.7 | 194.7 | 2.11× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,683.5 | 796.0 | 2.11× faster |
| Array method: copy | 3 elements | 255.7 | 120.9 | 2.11× faster |
| absolute | 1,024 elements | 627.5 | 295.3 | 2.12× faster |
| frombuffer | 3 elements | 249.5 | 117.4 | 2.13× faster |
| Output reuse: greater | 512 × 3, float64 | 850.7 | 400.2 | 2.13× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,068.0 | 502.0 | 2.13× faster |
| integer less | 1,024 elements, int64 | 709.9 | 333.5 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 399.8 | 187.5 | 2.13× faster |
| cumprod | 1,024 elements | 5,411.3 | 2,534.1 | 2.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 946.0 | 443.0 | 2.14× faster |
| Array method: flatten | 3 elements | 261.1 | 122.2 | 2.14× faster |
| frombuffer | 1,024 elements | 251.3 | 117.6 | 2.14× faster |
| fmin.different | 1,024 elements | 692.8 | 324.2 | 2.14× faster |
| integer less equal | 1,024 elements, int64 | 711.7 | 333.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,225.0 | 1,976.5 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,736.0 | 1,742.0 | 2.14× faster |
| pow | 1,024 elements | 16,765.5 | 7,810.0 | 2.15× faster |
| power | 1,024 elements | 16,768.1 | 7,809.5 | 2.15× faster |
| Output reuse: concatenate | 8 × 3, float64 | 820.0 | 381.9 | 2.15× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.0 | 582.5 | 2.15× faster |
| Output reuse: log10 | 8 × 3, float64 | 626.9 | 291.3 | 2.15× faster |
| integer remainder | 3 elements, int64 | 402.4 | 186.9 | 2.15× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,174.8 | 543.9 | 2.16× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 682.0 | 315.5 | 2.16× faster |
| rint | 3 elements | 359.0 | 165.7 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,345.5 | 1,543.5 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,328.5 | 1,535.5 | 2.17× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 32,897.3 | 15,170.7 | 2.17× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,118.0 | 976.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,385.0 | 2,020.5 | 2.17× faster |
| operator.divmod | 3 elements | 1,047.9 | 482.8 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,248.5 | 574.5 | 2.17× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 32,952.2 | 15,156.0 | 2.17× faster |
| abs | 1,024 elements | 641.1 | 294.8 | 2.17× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,440.8 | 662.3 | 2.18× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 954.0 | 438.0 | 2.18× faster |
| copy | 3 elements | 425.0 | 195.1 | 2.18× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.5 | 574.5 | 2.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,359.0 | 623.0 | 2.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,123.5 | 22,976.0 | 2.18× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,260.0 | 577.5 | 2.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,760.5 | 1,722.5 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.0 | 556.5 | 2.19× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,197.0 | 546.0 | 2.19× faster |
| right shift | 3 elements | 377.0 | 171.9 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,369.0 | 624.0 | 2.19× faster |
| integer divmod | 3 elements, int64 | 1,018.1 | 463.6 | 2.20× faster |
| Arguments: bincount weights | 8 elements | 537.5 | 244.6 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.5 | 564.5 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,249.0 | 567.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 872.5 | 396.0 | 2.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 438.5 | 199.0 | 2.20× faster |
| arcsinh | 1,024 elements | 17,039.5 | 7,728.4 | 2.20× faster |
| concatenate | 3 elements | 579.3 | 262.6 | 2.21× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,430.2 | 2,457.7 | 2.21× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,270.5 | 575.0 | 2.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,392.0 | 1,535.0 | 2.21× faster |
| integer add | 3 elements, int64 | 408.9 | 184.6 | 2.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 885.5 | 399.5 | 2.22× faster |
| unravel index | 3 elements | 795.0 | 358.6 | 2.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,251.5 | 564.0 | 2.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,364.0 | 614.5 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,413.5 | 1,537.5 | 2.22× faster |
| floor divide | 1,024 elements | 9,116.4 | 4,100.8 | 2.22× faster |
| Array method: flatten | 1,024 elements | 469.0 | 210.5 | 2.23× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,889.5 | 1,745.0 | 2.23× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 469.5 | 210.5 | 2.23× faster |
| Arguments: transpose axes | 512 × 3, float64 | 508.4 | 227.9 | 2.23× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 583.0 | 261.3 | 2.23× faster |
| integer mod | 3 elements, int64 | 417.5 | 187.0 | 2.23× faster |
| random.uniform | 1,024 elements | 7,805.8 | 3,494.3 | 2.23× faster |
| Array protocol: pickle | 3 int64 elements | 4,175.1 | 1,867.3 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.5 | 585.5 | 2.24× faster |
| Arguments: transpose axes | 8 × 3, float64 | 507.5 | 226.6 | 2.24× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,037.5 | 463.0 | 2.24× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.0 | 561.0 | 2.24× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,016.9 | 898.0 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,861.0 | 22,644.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,219.0 | 542.5 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,566.0 | 2,032.0 | 2.25× faster |
| integer subtract | 3 elements, int64 | 383.0 | 170.4 | 2.25× faster |
| degrees | 3 elements | 348.1 | 154.6 | 2.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,127.0 | 500.5 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,175.0 | 1,409.0 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,858.5 | 1,266.0 | 2.26× faster |
| Output reuse: square | 512 × 3, float64 | 771.1 | 341.2 | 2.26× faster |
| integer pow | 3 elements, int64 | 377.9 | 166.9 | 2.26× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,314.5 | 580.5 | 2.26× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,284.5 | 567.0 | 2.27× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,540.0 | 679.5 | 2.27× faster |
| integer equal | 1,024 elements, int64 | 627.9 | 275.6 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,455.0 | 638.5 | 2.28× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,331.0 | 1,457.5 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 688.0 | 300.5 | 2.29× faster |
| rad2deg | 3 elements | 353.6 | 154.4 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,337.5 | 583.5 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,919.5 | 836.0 | 2.30× faster |
| Output reuse: divide | 8 × 3, float64 | 697.0 | 302.9 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 851.5 | 370.0 | 2.30× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,392.5 | 605.0 | 2.30× faster |
| bitwise or | 3 elements | 373.8 | 162.2 | 2.30× faster |
| Arguments: take clip | 512 × 3, float64 | 2,449.8 | 1,063.0 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,338.5 | 1,448.5 | 2.30× faster |
| Output reuse: invert | 512 × 3, int64 | 731.5 | 316.9 | 2.31× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 997.0 | 431.5 | 2.31× faster |
| integer operator.less | 1,024 elements, int64 | 765.6 | 331.1 | 2.31× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,375.0 | 594.5 | 2.31× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 438.5 | 189.5 | 2.31× faster |
| integer multiply | 1,024 elements, int64 | 776.6 | 335.4 | 2.32× faster |
| where(condition): 1d | 8 elements | 422.4 | 182.4 | 2.32× faster |
| Output reuse: equal | 512 × 3, float64 | 840.6 | 362.9 | 2.32× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 943.3 | 407.0 | 2.32× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,770.5 | 1,625.5 | 2.32× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 389.4 | 167.8 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,684.5 | 2,017.5 | 2.32× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,350.0 | 581.0 | 2.32× faster |
| signbit | 3 elements | 364.6 | 156.9 | 2.32× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.5 | 584.5 | 2.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 415.2 | 178.2 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,109.5 | 8,194.5 | 2.33× faster |
| reshape | 1,024 elements | 639.1 | 274.0 | 2.33× faster |
| integer operator.less equal | 1,024 elements, int64 | 767.2 | 328.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 855.5 | 366.5 | 2.33× faster |
| integer operator.greater | 1,024 elements, int64 | 762.2 | 326.2 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,227.0 | 524.5 | 2.34× faster |
| integer operator.remainder | 3 elements, int64 | 421.7 | 180.1 | 2.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,869.5 | 1,651.5 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.5 | 554.5 | 2.34× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,769.0 | 5,448.5 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 866.5 | 369.5 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,935.5 | 825.0 | 2.35× faster |
| bitwise and | 3 elements | 378.5 | 161.3 | 2.35× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,656.0 | 11,359.1 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,015.0 | 8,099.0 | 2.35× faster |
| ceil | 3 elements | 355.5 | 151.3 | 2.35× faster |
| copysign | 3 elements | 396.9 | 168.7 | 2.35× faster |
| left shift | 3 elements | 398.7 | 169.4 | 2.35× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,629.0 | 692.0 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 883.5 | 375.0 | 2.36× faster |
| integer operator.greater equal | 1,024 elements, int64 | 769.8 | 326.7 | 2.36× faster |
| sqrt out | 8 elements | 380.7 | 161.4 | 2.36× faster |
| full | 1,024 elements | 992.4 | 420.5 | 2.36× faster |
| log1p | 1,024 elements | 8,392.0 | 3,553.8 | 2.36× faster |
| integer not equal | 1,024 elements, int64 | 650.0 | 274.9 | 2.36× faster |
| bitwise xor | 3 elements | 384.3 | 162.4 | 2.37× faster |
| trunc | 3 elements | 375.8 | 158.8 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,845.0 | 2,046.0 | 2.37× faster |
| Output reuse: less | 512 × 3, float64 | 849.2 | 358.3 | 2.37× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,362.5 | 574.5 | 2.37× faster |
| diff | 1,024 elements | 2,322.1 | 979.1 | 2.37× faster |
| Array method: astype | 3 elements | 342.5 | 144.4 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 505.0 | 2.38× faster |
| hypot | 3 elements | 408.5 | 171.9 | 2.38× faster |
| Output reuse: isnan | 512 × 3, float64 | 643.8 | 270.9 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,444.5 | 607.5 | 2.38× faster |
| nonzero | 3 elements | 503.4 | 211.5 | 2.38× faster |
| Output reuse: not equal | 512 × 3, float64 | 850.1 | 357.0 | 2.38× faster |
| bincount | 3 elements | 353.9 | 148.6 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,886.0 | 2,051.5 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,294.0 | 543.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,079.0 | 1,711.0 | 2.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 424.5 | 178.0 | 2.38× faster |
| isnan | 1,024 elements | 565.0 | 236.8 | 2.39× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,885.0 | 2,047.0 | 2.39× faster |
| vstack | 1,024 elements | 2,335.8 | 978.1 | 2.39× faster |
| atleast 2d | 3 elements | 466.1 | 195.1 | 2.39× faster |
| integer power | 3 elements, int64 | 399.0 | 166.9 | 2.39× faster |
| transpose | 16 × 64 | 362.2 | 151.5 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,694.0 | 10,326.5 | 2.39× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,312.4 | 1,384.5 | 2.39× faster |
| atleast 2d | 1,024 elements | 466.4 | 194.9 | 2.39× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,886.0 | 2,038.5 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,755.0 | 7,819.5 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,293.0 | 539.0 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,867.5 | 1,611.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 917.0 | 382.0 | 2.40× faster |
| isscalar | 3 elements | 684.4 | 284.9 | 2.40× faster |
| copy | 1,024 elements | 687.7 | 286.0 | 2.40× faster |
| isscalar | 1,024 elements | 684.8 | 284.7 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,170.2 | 1,733.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,689.5 | 7,766.5 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,295.5 | 538.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,664.5 | 10,232.0 | 2.41× faster |
| integer operator.multiply | 3 elements, int64 | 414.2 | 171.8 | 2.41× faster |
| Output reuse: subtract | 8 × 3, float64 | 700.3 | 290.4 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,433.5 | 7,642.5 | 2.41× faster |
| Output reuse: less equal | 512 × 3, float64 | 870.2 | 360.6 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,209.5 | 501.0 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,312.5 | 543.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,384.5 | 10,901.0 | 2.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,050.5 | 434.0 | 2.42× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.0 | 470.0 | 2.42× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,369.5 | 565.5 | 2.42× faster |
| isnan | 3 elements | 378.3 | 156.2 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 867.5 | 358.0 | 2.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,326.5 | 547.0 | 2.43× faster |
| Arguments: astype dtype | 8 × 3, float64 | 387.0 | 159.4 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 867.5 | 357.0 | 2.43× faster |
| sin | 3 elements | 357.8 | 147.0 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 674.5 | 277.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,255.5 | 7,497.0 | 2.44× faster |
| shape | 1,024 elements | 204.6 | 84.0 | 2.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,923.0 | 7,356.5 | 2.44× faster |
| Output reuse: multiply | 8 × 3, float64 | 705.4 | 289.4 | 2.44× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 444.0 | 182.0 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,883.0 | 2,000.5 | 2.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,124.2 | 870.2 | 2.44× faster |
| tan | 3 elements | 362.2 | 148.3 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,916.0 | 2,012.0 | 2.44× faster |
| Array method: copy | 1,024 elements | 434.5 | 177.7 | 2.45× faster |
| isinf | 3 elements | 378.4 | 154.7 | 2.45× faster |
| 3D vector component-wise division | pre-existing rows | 400.3 | 163.6 | 2.45× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,322.0 | 948.7 | 2.45× faster |
| atleast 1d | 1,024 elements | 249.2 | 101.8 | 2.45× faster |
| isfinite | 3 elements | 382.4 | 155.8 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,946.5 | 2,015.0 | 2.45× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,338.5 | 545.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,942.0 | 790.5 | 2.46× faster |
| atleast 1d | 3 elements | 249.6 | 101.5 | 2.46× faster |
| shape | 3 elements | 203.7 | 82.7 | 2.46× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 614.5 | 249.4 | 2.46× faster |
| integer operator.add | 3 elements, int64 | 422.2 | 171.3 | 2.46× faster |
| full like | 1,024 elements | 1,140.5 | 462.6 | 2.47× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,181.5 | 2,099.5 | 2.47× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,787.0 | 724.0 | 2.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,187.5 | 481.0 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 873.0 | 353.0 | 2.47× faster |
| integer less | 3 elements, int64 | 380.9 | 153.9 | 2.47× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,351.5 | 546.0 | 2.48× faster |
| Output reuse: sign | 8 × 3, float64 | 412.4 | 166.5 | 2.48× faster |
| Arguments: tobytes order | 8 × 3, float64 | 384.9 | 155.2 | 2.48× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,622.6 | 1,056.8 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,861.0 | 10,820.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,408.0 | 7,814.0 | 2.48× faster |
| 2D vector component-wise division | pre-existing rows | 401.2 | 161.5 | 2.48× faster |
| cos | 3 elements | 361.1 | 145.2 | 2.49× faster |
| transpose | 1 × 3 | 375.2 | 150.8 | 2.49× faster |
| logical and | 3 elements | 387.9 | 155.8 | 2.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,926.5 | 1,577.0 | 2.49× faster |
| square | 1,024 elements | 645.2 | 259.0 | 2.49× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,961.0 | 10,019.5 | 2.49× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 954.0 | 382.8 | 2.49× faster |
| reshape | 3 elements | 628.5 | 252.1 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,188.0 | 476.5 | 2.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,333.0 | 534.5 | 2.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,306.0 | 2,127.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,468.5 | 7,796.5 | 2.50× faster |
| Output reuse: floor | 8 × 3, float64 | 391.3 | 156.6 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,197.5 | 1,279.0 | 2.50× faster |
| integer abs | 1,024 elements, int64 | 653.0 | 261.1 | 2.50× faster |
| integer greater | 3 elements, int64 | 381.0 | 152.3 | 2.50× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,001.0 | 6,793.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 673.0 | 268.0 | 2.51× faster |
| floor | 3 elements | 381.2 | 151.8 | 2.51× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,343.5 | 534.5 | 2.51× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 17,053.5 | 6,781.0 | 2.51× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,388.0 | 551.5 | 2.52× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,412.5 | 561.0 | 2.52× faster |
| result type | 3 elements | 183.6 | 72.9 | 2.52× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,387.0 | 550.5 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,555.0 | 7,364.0 | 2.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,630.9 | 647.1 | 2.52× faster |
| result type | 1,024 elements | 183.5 | 72.8 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,209.0 | 6,824.5 | 2.52× faster |
| integer absolute | 1,024 elements, int64 | 659.0 | 261.3 | 2.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,929.5 | 1,161.0 | 2.52× faster |
| bitwise xor | 1,024 elements | 740.4 | 293.3 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,071.0 | 9,532.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,210.5 | 7,207.0 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,918.0 | 1,550.5 | 2.53× faster |
| integer operator.multiply | 1,024 elements, int64 | 819.1 | 323.6 | 2.53× faster |
| arctan | 1,024 elements | 6,255.9 | 2,470.1 | 2.53× faster |
| integer operator.power | 3 elements, int64 | 398.2 | 157.0 | 2.54× faster |
| nanmax | 1,024 elements, finite/NaN | 2,837.6 | 1,118.0 | 2.54× faster |
| Output reuse: sqrt | 8 × 3, float64 | 385.0 | 151.6 | 2.54× faster |
| bitwise and | 1,024 elements | 741.6 | 291.8 | 2.54× faster |
| squared distance | 1,024 elements | 1,697.5 | 667.9 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,878.5 | 1,524.5 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,633.0 | 2,214.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,042.0 | 1,588.5 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,645.5 | 2,218.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,061.0 | 1,986.5 | 2.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,381.0 | 542.0 | 2.55× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,708.4 | 1,062.8 | 2.55× faster |
| unique: return counts | 512 elements | 12,767.9 | 5,008.6 | 2.55× faster |
| Output reuse: ceil | 8 × 3, float64 | 401.2 | 157.3 | 2.55× faster |
| less | 3 elements | 392.9 | 154.0 | 2.55× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,014.6 | 397.5 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,606.5 | 7,286.0 | 2.55× faster |
| arcsin | 1,024 elements | 6,255.4 | 2,449.2 | 2.55× faster |
| copysign | 1,024 elements | 1,271.9 | 497.8 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,207.0 | 1,254.5 | 2.56× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 751.0 | 293.5 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,391.5 | 9,531.0 | 2.56× faster |
| interp.unordered | 3 elements | 792.9 | 309.7 | 2.56× faster |
| flip | 1,024 elements | 407.7 | 159.1 | 2.56× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,796.5 | 6,554.0 | 2.56× faster |
| fmax | 3 elements | 427.0 | 166.4 | 2.57× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,270.9 | 495.2 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,255.0 | 489.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,820.0 | 1,487.0 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 677.0 | 263.5 | 2.57× faster |
| logical and | 1,024 elements | 1,648.2 | 640.7 | 2.57× faster |
| fmin | 3 elements | 427.9 | 166.2 | 2.57× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 678.5 | 263.5 | 2.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,151.0 | 8,205.5 | 2.58× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,182.5 | 458.5 | 2.58× faster |
| interp | 3 elements | 790.9 | 306.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,354.5 | 2,075.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,113.5 | 7,406.5 | 2.58× faster |
| flip | 3 elements | 405.3 | 156.8 | 2.58× faster |
| not equal | 3 elements | 390.7 | 151.1 | 2.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,833.5 | 1,482.0 | 2.59× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,894.2 | 3,434.3 | 2.59× faster |
| Output reuse: signbit | 8 × 3, float64 | 390.7 | 150.8 | 2.59× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 768.5 | 296.5 | 2.59× faster |
| bitwise invert | 3 elements | 348.4 | 134.3 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,128.0 | 434.5 | 2.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,387.0 | 534.0 | 2.60× faster |
| greater equal | 3 elements | 393.3 | 151.4 | 2.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,363.0 | 524.5 | 2.60× faster |
| operator.right shift | 3 elements | 426.5 | 164.1 | 2.60× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 861.9 | 331.6 | 2.60× faster |
| operator.floordiv | 3 elements | 449.5 | 172.8 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,426.0 | 2,085.5 | 2.60× faster |
| bitwise not | 3 elements | 349.0 | 134.1 | 2.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,375.0 | 528.0 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 896.0 | 344.0 | 2.60× faster |
| frombuffer.offset | 1,024 elements | 480.2 | 184.2 | 2.61× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,568.7 | 984.8 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,453.0 | 7,071.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,471.5 | 2,096.5 | 2.61× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 272.0 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,419.5 | 2,076.0 | 2.61× faster |
| diagonal | 1 × 3 | 628.3 | 240.6 | 2.61× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,949.7 | 746.5 | 2.61× faster |
| less equal | 3 elements | 399.5 | 152.6 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,332.5 | 2,036.5 | 2.62× faster |
| integer operator.subtract | 3 elements, int64 | 430.8 | 164.5 | 2.62× faster |
| nanmin | 1,024 elements, finite/NaN | 2,796.8 | 1,067.4 | 2.62× faster |
| integer operator.bitwise or | 3 elements, int64 | 408.3 | 155.8 | 2.62× faster |
| integer greater equal | 3 elements, int64 | 397.3 | 151.6 | 2.62× faster |
| minimum | 3 elements | 423.1 | 161.4 | 2.62× faster |
| integer less equal | 3 elements, int64 | 398.3 | 151.9 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,342.0 | 1,274.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,458.0 | 2,079.5 | 2.62× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 721.0 | 274.5 | 2.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,076.5 | 1,932.0 | 2.63× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,249.0 | 475.0 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,430.5 | 2,064.5 | 2.63× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 684.0 | 260.0 | 2.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 17,060.0 | 6,482.0 | 2.63× faster |
| integer equal | 3 elements, int64 | 400.8 | 152.1 | 2.64× faster |
| integer not equal | 3 elements, int64 | 399.9 | 151.7 | 2.64× faster |
| integer minimum | 3 elements, int64 | 384.4 | 145.8 | 2.64× faster |
| integer operator.bitwise and | 3 elements, int64 | 409.5 | 155.3 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,088.0 | 1,929.5 | 2.64× faster |
| maximum | 3 elements | 395.1 | 149.8 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,249.0 | 1,231.0 | 2.64× faster |
| operator.xor | 3 elements | 419.5 | 158.9 | 2.64× faster |
| Output reuse: invert | 8 × 3, int64 | 389.6 | 147.5 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,315.5 | 9,582.0 | 2.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 25,175.5 | 9,515.0 | 2.65× faster |
| log2 | 1,024 elements | 7,417.7 | 2,802.9 | 2.65× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.1 | 152.3 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,961.0 | 10,185.0 | 2.65× faster |
| Output reuse: rint | 8 × 3, float64 | 414.1 | 156.4 | 2.65× faster |
| integer operator.equal | 1,024 elements, int64 | 712.9 | 269.2 | 2.65× faster |
| divmod | 3 elements | 1,024.1 | 386.4 | 2.65× faster |
| operator.xor | 1,024 elements | 768.6 | 289.9 | 2.65× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,164.0 | 439.0 | 2.65× faster |
| add | 1,024 elements | 686.8 | 258.7 | 2.65× faster |
| vstack | 3 elements | 1,737.3 | 653.9 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,715.0 | 7,042.5 | 2.66× faster |
| frombuffer.offset | 3 elements | 488.4 | 183.7 | 2.66× faster |
| integer absolute | 3 elements, int64 | 345.0 | 129.7 | 2.66× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,580.5 | 2,096.0 | 2.66× faster |
| where(condition): 2d | 512 × 2 | 5,507.9 | 2,066.3 | 2.67× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,581.2 | 593.1 | 2.67× faster |
| integer operator.absolute | 1,024 elements, int64 | 680.2 | 255.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,436.5 | 2,038.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,156.5 | 433.5 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,240.0 | 1,214.0 | 2.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,416.0 | 530.5 | 2.67× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,694.5 | 7,003.5 | 2.67× faster |
| integer maximum | 3 elements, int64 | 389.8 | 146.0 | 2.67× faster |
| diagonal | 32 × 32 | 643.5 | 240.9 | 2.67× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,241.6 | 3,459.4 | 2.67× faster |
| logical xor | 1,024 elements | 1,648.0 | 615.2 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,695.5 | 8,464.0 | 2.68× faster |
| equal | 3 elements | 412.2 | 153.7 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,386.5 | 9,087.5 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,420.5 | 529.0 | 2.69× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 714.5 | 266.0 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,119.5 | 416.5 | 2.69× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 2,123.0 | 789.5 | 2.69× faster |
| in-place right shift | 1,024 elements | 1,361.5 | 506.0 | 2.69× faster |
| integer operator.not equal | 1,024 elements, int64 | 725.2 | 269.5 | 2.69× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,136.5 | 422.0 | 2.69× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,103.5 | 409.5 | 2.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.5 | 409.0 | 2.70× faster |
| count nonzero | 3 elements | 270.2 | 100.2 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,397.5 | 518.0 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,086.0 | 402.5 | 2.70× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,130.0 | 418.5 | 2.70× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,097.0 | 7,069.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,192.5 | 1,551.5 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,369.0 | 506.5 | 2.70× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,393.0 | 1,625.0 | 2.70× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,238.5 | 458.0 | 2.70× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,503.2 | 555.7 | 2.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,144.5 | 423.0 | 2.71× faster |
| greater | 3 elements | 413.6 | 152.8 | 2.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,395.0 | 515.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,919.5 | 8,444.5 | 2.71× faster |
| Output reuse: log2 | 512 × 3, float64 | 10,789.8 | 3,972.4 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,700.0 | 6,515.0 | 2.72× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,953.0 | 6,975.5 | 2.72× faster |
| Output reuse: abs | 8 × 3, float64 | 406.6 | 149.4 | 2.72× faster |
| arccos | 3 elements | 378.9 | 139.2 | 2.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,273.5 | 1,202.0 | 2.72× faster |
| operator.left shift | 3 elements | 441.1 | 161.9 | 2.72× faster |
| integer negative | 3 elements, int64 | 370.5 | 135.9 | 2.73× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,450.0 | 531.5 | 2.73× faster |
| power | 3 elements | 444.9 | 162.9 | 2.73× faster |
| squeeze | 1 × 3 | 283.9 | 103.9 | 2.73× faster |
| bitwise or | 1,024 elements | 738.1 | 270.0 | 2.73× faster |
| Output reuse: isnan | 8 × 3, float64 | 407.9 | 149.1 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,381.5 | 504.5 | 2.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,402.0 | 1,238.0 | 2.75× faster |
| around.decimals | 3 elements | 2,302.6 | 837.9 | 2.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,843.5 | 4,671.5 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 738.5 | 268.5 | 2.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,451.5 | 527.5 | 2.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 677.0 | 246.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 941.5 | 342.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,848.5 | 9,021.0 | 2.75× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,366.0 | 5,572.5 | 2.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,502.0 | 1,268.5 | 2.76× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,917.0 | 6,852.0 | 2.76× faster |
| dot | 1,024 elements | 652.4 | 236.2 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,174.5 | 425.0 | 2.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,893.5 | 1,406.5 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,390.0 | 502.0 | 2.77× faster |
| Output reuse: positive | 8 × 3, float64 | 403.6 | 145.7 | 2.77× faster |
| Arguments: index range | 512 × 3, float64 | 27,015.7 | 9,741.6 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,502.5 | 2,344.5 | 2.77× faster |
| invert | 3 elements | 372.4 | 134.2 | 2.77× faster |
| integer abs | 3 elements, int64 | 360.2 | 129.8 | 2.78× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,152.0 | 415.0 | 2.78× faster |
| minimum | 1,024 elements | 742.9 | 267.5 | 2.78× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,415.5 | 509.0 | 2.78× faster |
| round.decimals | 3 elements | 2,360.7 | 848.8 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,411.5 | 2,303.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,548.0 | 1,273.5 | 2.79× faster |
| integer divide | 3 elements, int64 | 848.9 | 304.6 | 2.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,783.0 | 1,715.5 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,129.5 | 405.0 | 2.79× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,374.5 | 1,568.5 | 2.79× faster |
| integer true divide | 3 elements, int64 | 850.7 | 304.8 | 2.79× faster |
| column stack | 3 elements | 1,588.2 | 569.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,411.5 | 1,222.0 | 2.79× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,375.0 | 1,567.0 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,719.0 | 4,555.5 | 2.79× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,879.0 | 1,388.0 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,393.0 | 498.0 | 2.80× faster |
| Output reuse: isfinite | 8 × 3, float64 | 411.9 | 147.2 | 2.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,999.5 | 714.5 | 2.80× faster |
| arccos | 1,024 elements | 6,388.5 | 2,282.8 | 2.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 725.0 | 259.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,394.5 | 1,569.5 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.5 | 455.5 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,909.0 | 1,037.5 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,327.5 | 1,543.0 | 2.80× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,480.1 | 526.5 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,050.0 | 8,197.5 | 2.81× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.1 | 145.6 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,518.0 | 1,249.0 | 2.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,309.7 | 818.4 | 2.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,293.5 | 458.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,796.0 | 1,696.5 | 2.83× faster |
| arange | 3 elements | 363.6 | 128.5 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,263.5 | 446.5 | 2.83× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 775.5 | 274.0 | 2.83× faster |
| Output reuse: negative | 8 × 3, float64 | 429.1 | 151.6 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,462.5 | 2,282.5 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,424.0 | 502.5 | 2.83× faster |
| argwhere | 1,024 elements | 5,333.1 | 1,881.4 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,640.5 | 2,342.5 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,244.0 | 438.5 | 2.84× faster |
| divide | 3 elements | 375.7 | 132.4 | 2.84× faster |
| Output reuse: fabs | 8 × 3, float64 | 416.0 | 146.5 | 2.84× faster |
| positive | 3 elements | 351.9 | 123.8 | 2.84× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,527.6 | 537.4 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,273.5 | 448.0 | 2.84× faster |
| Output reuse: hypot | 8 × 3, float64 | 862.0 | 303.0 | 2.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,121.3 | 745.0 | 2.85× faster |
| sign | 3 elements | 381.6 | 133.9 | 2.85× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,075.7 | 377.4 | 2.85× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,176.5 | 412.5 | 2.85× faster |
| pow | 3 elements | 467.2 | 163.8 | 2.85× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 710.0 | 248.5 | 2.86× faster |
| array equal | 1,024 elements | 1,594.0 | 557.9 | 2.86× faster |
| fliplr | 3 elements | 345.1 | 120.7 | 2.86× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,489.0 | 1,567.5 | 2.86× faster |
| sort | 3 elements, non-monotonic | 806.5 | 281.6 | 2.86× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,537.1 | 3,328.2 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,414.5 | 1,540.5 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,277.0 | 445.5 | 2.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,409.0 | 1,538.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,354.0 | 1,518.5 | 2.87× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,544.7 | 537.8 | 2.87× faster |
| true divide | 3 elements | 376.1 | 130.8 | 2.88× faster |
| fliplr | 1,024 elements | 348.7 | 121.2 | 2.88× faster |
| maximum | 1,024 elements | 769.5 | 267.3 | 2.88× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,875.0 | 5,161.0 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,280.0 | 444.0 | 2.88× faster |
| right shift | 1,024 elements | 798.4 | 276.8 | 2.88× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,265.0 | 438.5 | 2.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,279.5 | 443.5 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,290.5 | 447.0 | 2.89× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,214.1 | 1,458.2 | 2.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,520.0 | 1,563.5 | 2.89× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,232.5 | 1,463.5 | 2.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,865.5 | 1,336.5 | 2.89× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,444.0 | 499.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,151.5 | 7,642.5 | 2.90× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,577.5 | 1,579.0 | 2.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.0 | 395.5 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,420.0 | 7,719.0 | 2.90× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,084.0 | 373.1 | 2.91× faster |
| arange | 1,024 elements | 692.1 | 238.2 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,479.0 | 1,540.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,400.5 | 481.5 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,514.0 | 1,208.0 | 2.91× faster |
| hypot | 1,024 elements | 9,124.1 | 3,136.1 | 2.91× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,824.0 | 5,094.5 | 2.91× faster |
| ptp | 1,024 elements | 2,364.0 | 811.9 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,675.5 | 1,604.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,441.0 | 1,523.5 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,277.0 | 438.0 | 2.92× faster |
| diag | 3 elements | 1,012.3 | 347.1 | 2.92× faster |
| array equiv | 1,024 elements | 1,931.3 | 662.0 | 2.92× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,641.0 | 6,729.5 | 2.92× faster |
| integer operator.negative | 3 elements, int64 | 390.6 | 133.8 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,182.5 | 405.0 | 2.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,419.0 | 486.0 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,337.5 | 458.0 | 2.92× faster |
| round.decimals | 1,024 elements | 3,671.3 | 1,257.0 | 2.92× faster |
| 3D vector absolute value | pre-existing rows | 351.1 | 120.1 | 2.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,135.0 | 387.5 | 2.93× faster |
| sqrt | 3 elements | 348.6 | 119.0 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,390.5 | 474.5 | 2.93× faster |
| squared length | 1,024 elements | 674.3 | 230.1 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,270.5 | 433.5 | 2.93× faster |
| mod | 3 elements | 403.6 | 137.7 | 2.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,376.5 | 469.5 | 2.93× faster |
| around.decimals | 1,024 elements | 3,706.2 | 1,263.6 | 2.93× faster |
| matmul | 1,024 elements | 979.3 | 333.8 | 2.93× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,350.5 | 460.0 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,350.5 | 460.0 | 2.94× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,225.0 | 1,439.0 | 2.94× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 788.5 | 268.5 | 2.94× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,246.8 | 424.5 | 2.94× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,361.5 | 463.5 | 2.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,912.5 | 6,094.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,445.5 | 1,510.5 | 2.94× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,332.0 | 5,206.0 | 2.95× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,146.3 | 1,068.3 | 2.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,887.0 | 6,073.0 | 2.95× faster |
| random.rand | 3 elements | 510.9 | 173.4 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.0 | 456.0 | 2.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,524.5 | 1,534.0 | 2.95× faster |
| random.randint | 1,024 elements | 11,277.2 | 3,822.2 | 2.95× faster |
| integer positive | 3 elements, int64 | 366.6 | 124.1 | 2.95× faster |
| broadcast arrays | 3 elements | 1,048.9 | 355.0 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,421.5 | 481.0 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,161.5 | 393.0 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,512.0 | 1,524.0 | 2.96× faster |
| floor divide | 3 elements | 415.4 | 140.3 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,313.0 | 1,455.5 | 2.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,887.0 | 974.0 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,165.5 | 393.0 | 2.97× faster |
| flatnonzero | 3 elements | 902.0 | 304.0 | 2.97× faster |
| integer operator.absolute | 3 elements, int64 | 364.7 | 122.9 | 2.97× faster |
| linspace: dtype=float64 | 512 samples | 5,553.4 | 1,870.7 | 2.97× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,361.0 | 458.0 | 2.97× faster |
| Output reuse: clip | 8 × 3, float64 | 1,936.5 | 651.1 | 2.97× faster |
| bitwise invert | 1,024 elements | 576.5 | 193.8 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,215.0 | 2,761.5 | 2.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,542.5 | 1,526.0 | 2.98× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,101.5 | 370.0 | 2.98× faster |
| broadcast arrays | 1,024 elements | 1,058.9 | 355.4 | 2.98× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,710.5 | 1,245.0 | 2.98× faster |
| diag | 32 elements | 1,321.5 | 443.0 | 2.98× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,749.5 | 1,255.5 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,165.0 | 390.0 | 2.99× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,473.5 | 2,166.5 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,911.0 | 1,308.0 | 2.99× faster |
| in-place floor divide | 3 elements | 979.5 | 327.5 | 2.99× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,036.8 | 679.4 | 3.00× faster |
| negative | 3 elements | 366.0 | 122.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 433.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,351.5 | 1,116.0 | 3.00× faster |
| 2D vector absolute value | pre-existing rows | 357.6 | 118.9 | 3.01× faster |
| stack | 1,024 elements | 2,661.2 | 884.8 | 3.01× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,348.5 | 8,760.0 | 3.01× faster |
| integer operator.less equal | 3 elements, int64 | 440.4 | 146.4 | 3.01× faster |
| Arguments: unique equal nan | 512 elements | 11,252.9 | 3,740.1 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,757.5 | 8,227.5 | 3.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,760.5 | 1,248.5 | 3.01× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,686.0 | 2,218.0 | 3.01× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,778.0 | 1,253.0 | 3.02× faster |
| argmin | 1,024 elements | 1,111.3 | 368.4 | 3.02× faster |
| integer operator.less | 3 elements, int64 | 447.7 | 148.3 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,448.0 | 479.5 | 3.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,224.5 | 1,067.5 | 3.02× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,411.0 | 467.0 | 3.02× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 775.0 | 256.5 | 3.02× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,281.5 | 424.0 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,175.0 | 2,701.5 | 3.03× faster |
| vecdot | 1,024 elements | 850.6 | 281.0 | 3.03× faster |
| logical not | 1,024 elements | 1,075.5 | 354.9 | 3.03× faster |
| in-place left shift | 1,024 elements | 1,213.0 | 400.0 | 3.03× faster |
| invert | 1,024 elements | 592.9 | 195.3 | 3.04× faster |
| integer operator.equal | 3 elements, int64 | 448.4 | 147.5 | 3.04× faster |
| left shift | 1,024 elements | 742.8 | 244.2 | 3.04× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,379.5 | 1,439.5 | 3.04× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,185.5 | 389.5 | 3.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,822.5 | 1,583.0 | 3.05× faster |
| sign | 1,024 elements | 1,237.2 | 405.4 | 3.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,518.0 | 1,479.5 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,693.5 | 1,536.0 | 3.06× faster |
| linspace: dtype=bool | 512 samples | 6,343.9 | 2,074.9 | 3.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,371.5 | 448.0 | 3.06× faster |
| inner | 1,024 elements | 870.6 | 283.9 | 3.07× faster |
| array equiv | 3 elements | 1,487.0 | 484.9 | 3.07× faster |
| integer operator.not equal | 3 elements, int64 | 448.6 | 146.0 | 3.07× faster |
| bool | scalar 1,024 | 257.5 | 83.8 | 3.07× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,369.5 | 445.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,915.0 | 1,272.0 | 3.08× faster |
| fmin.different | 3 elements | 388.6 | 126.2 | 3.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,837.0 | 1,246.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,179.0 | 1,031.0 | 3.08× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,730.4 | 4,447.0 | 3.09× faster |
| expm1 | 1,024 elements | 7,474.8 | 2,419.7 | 3.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 15,002.4 | 4,856.0 | 3.09× faster |
| integer operator.invert | 3 elements, int64 | 388.8 | 125.8 | 3.09× faster |
| integer operator.greater equal | 3 elements, int64 | 451.7 | 146.1 | 3.09× faster |
| isneginf | 1,024 elements | 1,724.7 | 557.6 | 3.09× faster |
| bitwise not | 1,024 elements | 592.9 | 191.6 | 3.09× faster |
| bool | scalar 3 | 257.8 | 83.3 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,882.0 | 1,254.0 | 3.10× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,401.0 | 452.5 | 3.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,651.0 | 6,988.5 | 3.10× faster |
| operator.matmul | 1,024 elements | 927.1 | 299.2 | 3.10× faster |
| Array method: prod | 1,024 elements | 1,705.7 | 549.8 | 3.10× faster |
| logical not | 3 elements | 376.2 | 121.1 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,341.0 | 431.5 | 3.11× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,496.5 | 481.5 | 3.11× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,615.4 | 841.5 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,082.5 | 1,311.5 | 3.11× faster |
| eye | 2 × 2 | 1,021.7 | 328.2 | 3.11× faster |
| absolute | 3 elements | 371.9 | 119.4 | 3.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,718.5 | 1,193.0 | 3.12× faster |
| integer operator.greater | 3 elements, int64 | 455.1 | 146.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,507.5 | 1,446.0 | 3.12× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 793.0 | 254.0 | 3.12× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,475.0 | 6,873.0 | 3.12× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,943.5 | 1,262.0 | 3.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,769.0 | 566.0 | 3.13× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,382.5 | 442.0 | 3.13× faster |
| Arguments: take wrap | 8 × 3, float64 | 995.7 | 318.1 | 3.13× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,908.7 | 609.7 | 3.13× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,981.0 | 1,270.5 | 3.13× faster |
| remainder | 3 elements | 429.3 | 137.0 | 3.13× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,977.0 | 1,268.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,395.5 | 443.5 | 3.15× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,423.0 | 451.5 | 3.15× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,380.0 | 437.5 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,302.5 | 5,797.0 | 3.16× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,629.5 | 1,149.0 | 3.16× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,622.0 | 1,146.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,346.5 | 426.0 | 3.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,409.5 | 5,823.0 | 3.16× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,575.8 | 814.3 | 3.16× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,845.5 | 1,215.5 | 3.16× faster |
| integer operator.true divide | 3 elements, int64 | 876.6 | 276.8 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,941.0 | 1,240.5 | 3.18× faster |
| moveaxis | 1 × 3 | 2,101.4 | 661.4 | 3.18× faster |
| linspace: dtype=int64 | 512 samples | 7,137.1 | 2,245.8 | 3.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,510.5 | 475.0 | 3.18× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 24,289.0 | 7,636.5 | 3.18× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,324.5 | 415.5 | 3.19× faster |
| Output reuse: radians | 512 × 3, float64 | 2,454.8 | 769.1 | 3.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,007.0 | 1,254.5 | 3.19× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,959.5 | 926.2 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,316.0 | 1,662.0 | 3.20× faster |
| Array method: prod | 3 elements | 662.3 | 206.8 | 3.20× faster |
| array equal | 3 elements | 1,217.6 | 380.1 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,103.0 | 1,278.5 | 3.21× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,635.5 | 1,131.5 | 3.21× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,921.5 | 1,220.0 | 3.21× faster |
| abs | 3 elements | 383.5 | 119.3 | 3.21× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,857.5 | 1,193.5 | 3.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,346.5 | 416.0 | 3.24× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,321.1 | 716.9 | 3.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,905.0 | 1,514.0 | 3.24× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,259.0 | 1,621.5 | 3.24× faster |
| cumsum | 1,024 elements | 3,802.9 | 1,171.9 | 3.25× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,631.9 | 2,965.6 | 3.25× faster |
| Arguments: take clip | 8 × 3, float64 | 1,000.2 | 307.6 | 3.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,463.5 | 449.5 | 3.26× faster |
| Arguments: searchsorted right | 512 elements | 1,012.8 | 310.6 | 3.26× faster |
| trace | 32 × 32 | 1,003.0 | 307.5 | 3.26× faster |
| 2D vector negation | pre-existing rows | 370.6 | 113.6 | 3.26× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 370.7 | 113.5 | 3.27× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,959.9 | 600.0 | 3.27× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,829.6 | 558.2 | 3.28× faster |
| in-place power | 3 elements | 459.0 | 140.0 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,437.0 | 438.0 | 3.28× faster |
| ix  | 1,024 elements | 1,999.3 | 608.1 | 3.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,978.5 | 1,208.5 | 3.29× faster |
| integer operator.positive | 3 elements, int64 | 384.8 | 116.7 | 3.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,188.5 | 1,570.5 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,865.0 | 1,169.5 | 3.30× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,385.1 | 721.5 | 3.31× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,548.5 | 5,608.0 | 3.31× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,199.6 | 362.2 | 3.31× faster |
| diff | 3 elements | 1,714.6 | 517.0 | 3.32× faster |
| radians | 1,024 elements | 1,783.7 | 537.8 | 3.32× faster |
| linspace: retstep=True | 512 samples | 5,106.8 | 1,539.1 | 3.32× faster |
| Array method: any | 3 elements | 1,090.4 | 328.0 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,155.0 | 1,247.5 | 3.33× faster |
| deg2rad | 1,024 elements | 1,790.3 | 537.5 | 3.33× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,194.2 | 358.5 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,921.5 | 1,177.0 | 3.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,238.5 | 972.0 | 3.33× faster |
| 3D vector unary plus | pre-existing rows | 390.3 | 117.1 | 3.33× faster |
| Array protocol: iter | 1,024 int64 elements | 28,719.4 | 8,609.1 | 3.34× faster |
| all | 1,024 elements | 2,143.9 | 641.4 | 3.34× faster |
| 2D vector unary plus | pre-existing rows | 390.3 | 116.7 | 3.34× faster |
| log10 | 1,024 elements | 9,416.5 | 2,812.8 | 3.35× faster |
| eye | 32 × 32 | 1,427.3 | 425.6 | 3.35× faster |
| integer operator.invert | 1,024 elements, int64 | 642.9 | 191.4 | 3.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,407.5 | 419.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,725.0 | 1,405.5 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,420.5 | 421.0 | 3.37× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 7,290.3 | 2,156.4 | 3.38× faster |
| take | 3 elements | 859.6 | 254.1 | 3.38× faster |
| integer positive | 1,024 elements, int64 | 642.1 | 189.8 | 3.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,332.0 | 393.5 | 3.39× faster |
| ix  | 3 elements | 2,001.2 | 590.0 | 3.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,080.0 | 1,497.0 | 3.39× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,873.0 | 1,436.0 | 3.39× faster |
| moveaxis | 16 × 64 | 2,125.9 | 626.1 | 3.40× faster |
| Array protocol: contains | 1,024 int64 elements | 1,941.9 | 571.3 | 3.40× faster |
| Output reuse: expm1 | 512 × 3, float64 | 11,585.2 | 3,395.6 | 3.41× faster |
| Output reuse: log10 | 512 × 3, float64 | 13,646.8 | 3,995.0 | 3.42× faster |
| operator.right shift | 1,024 elements | 932.6 | 272.6 | 3.42× faster |
| trace | 1 × 3 | 976.8 | 285.5 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,580.5 | 3,676.5 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,575.5 | 3,381.5 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,697.5 | 3,415.5 | 3.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,071.5 | 1,480.5 | 3.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 918.2 | 267.8 | 3.43× faster |
| distance | 1,024 elements | 2,460.2 | 716.4 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,822.5 | 3,731.5 | 3.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 731.6 | 212.7 | 3.44× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,784.0 | 6,327.0 | 3.44× faster |
| Output reuse: argmin | 8 × 3, float64 | 924.8 | 268.4 | 3.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,849.0 | 1,406.5 | 3.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 19,118.5 | 5,544.5 | 3.45× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,202.0 | 1,217.0 | 3.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,457.0 | 421.5 | 3.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,614.5 | 1,045.5 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,399.5 | 3,584.0 | 3.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,836.5 | 530.0 | 3.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,219.5 | 928.0 | 3.47× faster |
| operator.left shift | 1,024 elements | 808.6 | 233.0 | 3.47× faster |
| Arguments: index range | 8 × 3, float64 | 2,308.2 | 664.9 | 3.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,498.5 | 1,295.5 | 3.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 725.7 | 208.8 | 3.48× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,066.6 | 881.9 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,760.5 | 3,380.0 | 3.48× faster |
| Output reuse: fmin | 8 × 3, float64 | 731.8 | 210.1 | 3.48× faster |
| isposinf | 1,024 elements | 2,160.3 | 620.1 | 3.48× faster |
| take | 1,024 elements | 2,267.7 | 650.1 | 3.49× faster |
| in-place power | 1,024 elements | 841.5 | 241.0 | 3.49× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,771.5 | 1,651.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,400.5 | 400.5 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,072.1 | 878.4 | 3.50× faster |
| Output reuse: stack | 8 × 3, float64 | 2,302.4 | 658.2 | 3.50× faster |
| rollaxis | 1 × 3 | 612.3 | 174.9 | 3.50× faster |
| Output reuse: fmax | 8 × 3, float64 | 711.8 | 203.1 | 3.50× faster |
| rollaxis | 16 × 64 | 614.1 | 175.1 | 3.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,670.0 | 1,331.0 | 3.51× faster |
| 3D vector negation | pre-existing rows | 401.5 | 114.4 | 3.51× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,411.0 | 402.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,757.5 | 3,341.5 | 3.52× faster |
| expand dims | 1,024 elements | 1,302.4 | 369.7 | 3.52× faster |
| expand dims | 3 elements | 1,290.6 | 366.0 | 3.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,636.5 | 5,563.5 | 3.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,557.0 | 1,291.0 | 3.53× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 822.5 | 233.0 | 3.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,682.5 | 1,325.0 | 3.53× faster |
| hstack | 1,024 elements | 1,920.5 | 543.0 | 3.54× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,759.0 | 5,579.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,997.0 | 3,669.5 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,948.5 | 3,371.5 | 3.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,479.5 | 6,055.0 | 3.55× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,567.1 | 722.7 | 3.55× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,121.5 | 5,945.0 | 3.55× faster |
| int64 | scalar 3 | 290.4 | 81.7 | 3.55× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,254.6 | 915.2 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,665.5 | 1,030.0 | 3.56× faster |
| integer operator.positive | 1,024 elements, int64 | 646.8 | 181.4 | 3.57× faster |
| sin out | 512 elements | 4,006.0 | 1,123.2 | 3.57× faster |
| int64 | scalar 1,024 | 289.7 | 81.2 | 3.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 1,135.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,719.5 | 7,763.5 | 3.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,046.0 | 292.5 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,746.5 | 3,280.0 | 3.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,595.0 | 1,281.0 | 3.59× faster |
| intp | scalar 3 | 291.9 | 81.3 | 3.59× faster |
| stack | 3 elements | 1,846.6 | 513.9 | 3.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 20,179.0 | 5,603.5 | 3.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,939.0 | 3,315.0 | 3.60× faster |
| intp | scalar 1,024 | 291.8 | 81.0 | 3.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,506.0 | 972.0 | 3.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,584.0 | 1,270.0 | 3.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 21,967.5 | 6,069.0 | 3.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,907.5 | 1,355.0 | 3.62× faster |
| Arguments: fromiter count | 512 Python integers | 10,387.6 | 2,855.7 | 3.64× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,608.5 | 1,266.0 | 3.64× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,099.5 | 302.0 | 3.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 760.3 | 208.8 | 3.64× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,622.5 | 1,268.5 | 3.64× faster |
| logical or | 1,024 elements | 1,659.2 | 455.3 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,874.5 | 1,337.5 | 3.64× faster |
| Output reuse: cos | 512 × 3, float64 | 10,696.1 | 2,933.2 | 3.65× faster |
| sin | 1,024 elements | 6,856.2 | 1,880.1 | 3.65× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,712.0 | 1,291.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,136.0 | 3,319.0 | 3.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,572.0 | 1,249.0 | 3.66× faster |
| Output reuse: positive | 512 × 3, float64 | 1,025.8 | 279.9 | 3.66× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,644.0 | 1,267.0 | 3.67× faster |
| Output reuse: copysign | 8 × 3, float64 | 702.7 | 191.6 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,905.5 | 1,064.5 | 3.67× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,628.0 | 1,260.5 | 3.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,668.5 | 1,271.5 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,095.0 | 298.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,351.5 | 3,089.0 | 3.67× faster |
| linspace: endpoint=False | 512 samples | 4,628.5 | 1,259.4 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,316.5 | 3,350.5 | 3.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,641.5 | 1,259.5 | 3.69× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,615.0 | 1,250.5 | 3.69× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,606.5 | 1,246.5 | 3.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,752.5 | 1,556.0 | 3.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,992.5 | 1,349.5 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,282.0 | 346.5 | 3.70× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,694.0 | 1,538.0 | 3.70× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,213.4 | 327.7 | 3.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,703.0 | 1,540.0 | 3.70× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,031.4 | 547.6 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,899.5 | 1,050.5 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,624.5 | 3,670.0 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,586.5 | 1,233.5 | 3.72× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,706.5 | 1,265.0 | 3.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,706.0 | 1,530.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,098.5 | 1,367.0 | 3.73× faster |
| ravel multi index | 3 elements | 975.6 | 261.5 | 3.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,723.5 | 997.4 | 3.73× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,795.2 | 1,016.3 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,180.0 | 2,993.0 | 3.74× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,466.9 | 392.1 | 3.74× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,261.8 | 604.4 | 3.74× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,414.5 | 1,713.5 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,375.0 | 3,038.0 | 3.74× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,729.4 | 461.6 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,362.0 | 3,299.5 | 3.75× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,372.9 | 900.1 | 3.75× faster |
| cross | 1,024 × 3 | 24,228.2 | 6,464.7 | 3.75× faster |
| Output reuse: round | 512 × 3, float64 | 1,505.8 | 401.7 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,910.0 | 3,703.0 | 3.76× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,475.2 | 392.3 | 3.76× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,541.5 | 1,207.5 | 3.76× faster |
| Output reuse: maximum | 8 × 3, float64 | 705.4 | 187.2 | 3.77× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,729.8 | 459.0 | 3.77× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,857.0 | 1,288.5 | 3.77× faster |
| Output reuse: sin | 512 × 3, float64 | 10,251.5 | 2,717.9 | 3.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,031.5 | 1,068.0 | 3.77× faster |
| linalg.norm | 1,024 elements | 1,205.2 | 319.1 | 3.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,791.0 | 5,237.5 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,684.0 | 3,621.0 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,331.0 | 2,998.0 | 3.78× faster |
| cos | 1,024 elements | 7,613.4 | 2,014.0 | 3.78× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,419.0 | 1,698.0 | 3.78× faster |
| fromiter | 1,024 elements | 19,547.0 | 5,158.3 | 3.79× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,239.7 | 327.1 | 3.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,745.0 | 1,774.0 | 3.80× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,483.6 | 390.1 | 3.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,529.0 | 1,453.0 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,776.5 | 3,608.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 827.5 | 216.6 | 3.82× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,464.3 | 383.0 | 3.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,419.9 | 632.4 | 3.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,351.0 | 353.0 | 3.83× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,990.5 | 519.9 | 3.83× faster |
| Array method: sum | 1,024 elements | 887.9 | 230.5 | 3.85× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,419.0 | 1,405.5 | 3.86× faster |
| Output reuse: minimum | 8 × 3, float64 | 714.6 | 185.3 | 3.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,761.7 | 973.3 | 3.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,573.0 | 1,700.5 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,218.5 | 2,900.5 | 3.87× faster |
| meshgrid | two 32-element vectors | 11,662.6 | 3,012.3 | 3.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,564.5 | 2,985.5 | 3.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,230.5 | 1,350.0 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 844.3 | 217.7 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,262.5 | 582.5 | 3.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,704.2 | 438.5 | 3.89× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,445.5 | 371.5 | 3.89× faster |
| Output reuse: tan | 512 × 3, float64 | 11,174.0 | 2,870.1 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,648.0 | 1,448.5 | 3.90× faster |
| outer | 1,024 elements | 12,108.0 | 3,089.7 | 3.92× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 622.5 | 158.7 | 3.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,113.0 | 283.0 | 3.93× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,041.0 | 264.5 | 3.94× faster |
| Array method: min | 3 elements | 642.9 | 162.9 | 3.95× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,507.3 | 381.2 | 3.95× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,261.0 | 824.5 | 3.96× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,457.0 | 368.0 | 3.96× faster |
| rad2deg | 1,024 elements | 1,742.6 | 439.6 | 3.96× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,340.0 | 338.0 | 3.96× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,241.5 | 313.0 | 3.97× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,557.0 | 392.5 | 3.97× faster |
| 2D vector addition | indexed row, tuple as right operand | 878.9 | 221.3 | 3.97× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,443.5 | 363.0 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,167.5 | 3,303.5 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,473.5 | 369.5 | 3.99× faster |
| Array method: max | 3 elements | 645.5 | 161.8 | 3.99× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,247.5 | 312.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,256.5 | 1,064.0 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 870.9 | 217.6 | 4.00× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,199.9 | 299.7 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,074.5 | 1,266.5 | 4.01× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,418.0 | 1,352.0 | 4.01× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,519.5 | 1,377.0 | 4.01× faster |
| full like | 3 elements | 846.5 | 210.9 | 4.01× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,147.0 | 285.5 | 4.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,843.7 | 956.4 | 4.02× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,703.0 | 1,418.5 | 4.02× faster |
| 3D vector addition | indexed row, tuple as left operand | 892.8 | 222.0 | 4.02× faster |
| Output reuse: less equal | 8 × 3, float64 | 686.9 | 170.8 | 4.02× faster |
| 2D vector addition | indexed row, tuple as left operand | 877.1 | 218.0 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 874.0 | 217.0 | 4.03× faster |
| Array protocol: iter | 3 int64 elements | 586.9 | 145.5 | 4.03× faster |
| Output reuse: less | 8 × 3, float64 | 690.8 | 171.2 | 4.04× faster |
| Output reuse: not equal | 8 × 3, float64 | 691.3 | 171.3 | 4.04× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 1,362.0 | 4.04× faster |
| Arguments: searchsorted right | 8 elements | 982.5 | 243.3 | 4.04× faster |
| Output reuse: equal | 8 × 3, float64 | 683.8 | 169.0 | 4.05× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,499.5 | 617.5 | 4.05× faster |
| 3D vector addition | indexed row, tuple as right operand | 911.0 | 224.6 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,467.0 | 608.0 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,382.0 | 587.0 | 4.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,027.5 | 1,238.5 | 4.06× faster |
| Output reuse: greater | 8 × 3, float64 | 681.7 | 167.9 | 4.06× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 889.8 | 219.0 | 4.06× faster |
| Output reuse: sum | 512 × 3, float64 | 8,962.8 | 2,203.9 | 4.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,746.0 | 1,411.5 | 4.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,555.5 | 3,082.5 | 4.07× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 2,890.7 | 709.6 | 4.07× faster |
| unique: return index | 512 elements | 14,536.9 | 3,566.2 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 879.9 | 215.4 | 4.08× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 876.1 | 214.2 | 4.09× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,109.5 | 271.0 | 4.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,092.5 | 1,243.5 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,245.0 | 3,228.0 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,394.0 | 1,313.0 | 4.11× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 890.9 | 216.6 | 4.11× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 2,920.8 | 710.0 | 4.11× faster |
| degrees | 1,024 elements | 1,784.1 | 433.3 | 4.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,175.0 | 1,256.0 | 4.12× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 867.4 | 210.5 | 4.12× faster |
| identity | 2 × 2 | 1,455.4 | 352.7 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,106.0 | 268.0 | 4.13× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,893.0 | 943.0 | 4.13× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,279.5 | 1,036.5 | 4.13× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 915.0 | 221.5 | 4.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,044.5 | 1,221.0 | 4.13× faster |
| clip | 1,024 elements | 2,409.6 | 581.5 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,179.9 | 284.4 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,489.0 | 599.5 | 4.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,641.5 | 3,284.0 | 4.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,499.0 | 1,562.0 | 4.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,019.0 | 965.5 | 4.16× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,088.0 | 1,220.5 | 4.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,254.0 | 5,331.5 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,612.5 | 625.5 | 4.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,233.5 | 1,253.0 | 4.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,441.0 | 5,360.5 | 4.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,190.5 | 1,000.5 | 4.19× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,621.5 | 625.5 | 4.19× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,136.0 | 271.0 | 4.19× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,132.0 | 270.0 | 4.19× faster |
| broadcast shapes | 1,024 elements | 1,147.4 | 273.5 | 4.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,293.0 | 1,023.0 | 4.20× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,514.5 | 598.5 | 4.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,178.5 | 280.5 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,218.5 | 290.0 | 4.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,526.0 | 601.0 | 4.20× faster |
| tan | 1,024 elements | 8,174.4 | 1,944.1 | 4.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,109.5 | 1,215.0 | 4.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,277.0 | 1,730.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,622.5 | 623.0 | 4.21× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 880.5 | 209.0 | 4.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,779.5 | 1,609.0 | 4.21× faster |
| broadcast shapes | 3 elements | 1,155.8 | 274.0 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,601.0 | 3,219.0 | 4.23× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,408.5 | 570.0 | 4.23× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,128.5 | 267.0 | 4.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,052.0 | 5,214.0 | 4.23× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 799.5 | 189.0 | 4.23× faster |
| Output reuse: greater equal | 8 × 3, float64 | 689.2 | 162.8 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,593.0 | 1,792.0 | 4.24× faster |
| identity | 32 × 32 | 1,927.2 | 454.7 | 4.24× faster |
| repeat | 3 elements | 827.2 | 195.0 | 4.24× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,468.0 | 346.0 | 4.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,987.0 | 5,181.5 | 4.24× faster |
| ones | 1,024 elements | 1,108.4 | 260.7 | 4.25× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,715.8 | 1,578.9 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,374.5 | 558.0 | 4.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,171.0 | 275.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,435.0 | 571.5 | 4.26× faster |
| full | 3 elements | 717.6 | 168.1 | 4.27× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,314.5 | 542.0 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,731.5 | 405.0 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,439.5 | 336.0 | 4.28× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 918.5 | 214.2 | 4.29× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 906.9 | 211.4 | 4.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,514.5 | 353.0 | 4.29× faster |
| in-place bitwise and | 1,024 elements | 1,180.0 | 275.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,965.0 | 924.0 | 4.29× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 912.0 | 212.5 | 4.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,118.0 | 260.0 | 4.30× faster |
| linalg.det | 32 × 32 | 9,836.1 | 2,285.2 | 4.30× faster |
| determinant | 32 × 32 | 9,845.2 | 2,284.3 | 4.31× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,205.5 | 279.5 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,556.0 | 592.0 | 4.32× faster |
| Output reuse: std | 512 × 3, float64 | 29,563.6 | 6,844.6 | 4.32× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,533.5 | 355.0 | 4.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,227.5 | 1,209.0 | 4.32× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 6,008.0 | 1,389.0 | 4.33× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,026.6 | 699.1 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,143.5 | 264.0 | 4.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,430.5 | 5,174.0 | 4.34× faster |
| array | 1,024 elements | 30,251.1 | 6,976.7 | 4.34× faster |
| around | 1,024 elements | 1,401.5 | 322.6 | 4.34× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,464.5 | 336.5 | 4.35× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,468.5 | 336.5 | 4.36× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,661.0 | 1,067.0 | 4.37× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,821.0 | 1,560.5 | 4.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,398.0 | 548.0 | 4.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,854.0 | 4,979.0 | 4.39× faster |
| interp | 1,024 elements | 7,271.1 | 1,656.5 | 4.39× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,236.0 | 281.5 | 4.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,965.5 | 4,988.5 | 4.40× faster |
| Output reuse: cumprod | 512 × 3, float64 | 9,355.6 | 2,123.9 | 4.40× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,479.0 | 562.0 | 4.41× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,096.5 | 248.5 | 4.41× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,482.5 | 334.0 | 4.44× faster |
| Array method: any | 1,024 elements | 1,397.0 | 314.6 | 4.44× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,179.0 | 265.5 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,561.0 | 1,026.5 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,482.0 | 1,233.5 | 4.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,407.0 | 541.5 | 4.45× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,407.0 | 990.5 | 4.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,455.5 | 326.5 | 4.46× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 605.0 | 4.46× faster |
| positive | 1,024 elements | 828.0 | 185.5 | 4.46× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,547.0 | 1,242.3 | 4.47× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,529.5 | 566.5 | 4.47× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,359.5 | 528.0 | 4.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,261.5 | 951.5 | 4.48× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,374.0 | 1,198.0 | 4.49× faster |
| ravel multi index | 1,024 elements | 5,703.8 | 1,268.7 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,233.0 | 1,163.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,525.5 | 560.5 | 4.51× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 27,030.5 | 5,998.5 | 4.51× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,481.5 | 550.5 | 4.51× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,449.5 | 543.0 | 4.51× faster |
| in-place bitwise xor | 1,024 elements | 1,249.5 | 276.5 | 4.52× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,395.5 | 530.0 | 4.52× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,467.5 | 545.5 | 4.52× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,495.6 | 551.7 | 4.52× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,775.7 | 6,581.2 | 4.52× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,523.5 | 557.5 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,503.0 | 1,213.5 | 4.53× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,494.5 | 329.0 | 4.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,295.0 | 5,113.0 | 4.56× faster |
| ones like | 1,024 elements | 1,344.4 | 295.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,632.0 | 576.5 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,685.0 | 588.0 | 4.57× faster |
| integer pow | 1,024 elements, int64 | 2,409.3 | 527.4 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,556.0 | 6,030.5 | 4.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,513.6 | 766.6 | 4.58× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 881.0 | 192.0 | 4.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,191.1 | 2,655.0 | 4.59× faster |
| integer power | 1,024 elements, int64 | 2,425.7 | 528.1 | 4.59× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.1 | 165.2 | 4.60× faster |
| vecdot | 3 elements | 719.4 | 156.0 | 4.61× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,094.2 | 6,512.9 | 4.62× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,169.5 | 253.0 | 4.62× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 959.5 | 207.5 | 4.62× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,923.6 | 2,145.3 | 4.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,972.0 | 641.9 | 4.63× faster |
| Arguments: std correction | 512 × 3, float64 | 29,755.9 | 6,423.7 | 4.63× faster |
| 2D vector addition | existing row, tuple as right operand | 700.1 | 151.1 | 4.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,032.5 | 1,732.5 | 4.64× faster |
| Output reuse: argmin | 512 × 3, float64 | 4,053.2 | 873.3 | 4.64× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,219.1 | 2,847.6 | 4.64× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,517.5 | 542.0 | 4.64× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,033.5 | 222.5 | 4.64× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,543.0 | 547.0 | 4.65× faster |
| amax | 1,024 elements | 1,631.8 | 350.8 | 4.65× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 944.5 | 203.0 | 4.65× faster |
| Output reuse: var | 512 × 3, float64 | 28,608.4 | 6,146.5 | 4.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,767.5 | 1,239.0 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,707.0 | 581.0 | 4.66× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,992.7 | 2,143.7 | 4.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,576.2 | 766.7 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,545.0 | 544.5 | 4.67× faster |
| Output reuse: cumsum | 512 × 3, float64 | 9,161.8 | 1,956.7 | 4.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,845.5 | 821.0 | 4.68× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,536.5 | 541.5 | 4.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,978.7 | 635.8 | 4.68× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,423.5 | 517.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.5 | 576.0 | 4.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,508.0 | 1,388.0 | 4.69× faster |
| bincount | 1,024 elements | 1,278.7 | 272.4 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,848.0 | 1,244.0 | 4.70× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,466.5 | 524.5 | 4.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,104.5 | 872.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,615.5 | 555.5 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,153.5 | 1,093.0 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,723.0 | 577.5 | 4.72× faster |
| broadcast to | 3 elements | 2,176.6 | 461.1 | 4.72× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,594.5 | 549.5 | 4.72× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,981.1 | 2,107.4 | 4.74× faster |
| Output reuse: right shift | 8 × 3, int64 | 788.1 | 166.2 | 4.74× faster |
| integer operator.power | 1,024 elements, int64 | 2,435.2 | 513.5 | 4.74× faster |
| prod | 1,024 elements | 2,342.2 | 493.2 | 4.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,877.5 | 1,237.0 | 4.75× faster |
| Output reuse: stack | 512 × 3, float64 | 7,078.5 | 1,489.5 | 4.75× faster |
| count nonzero | 1,024 elements | 784.0 | 164.8 | 4.76× faster |
| fabs | 1,024 elements | 1,785.6 | 375.3 | 4.76× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 782.6 | 164.3 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,512.5 | 1,155.0 | 4.77× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,537.5 | 531.5 | 4.77× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,732.0 | 572.0 | 4.78× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 889.5 | 186.0 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,483.0 | 519.0 | 4.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,160.5 | 869.5 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,630.0 | 1,176.5 | 4.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,258.5 | 889.5 | 4.79× faster |
| amin | 1,024 elements | 1,677.7 | 350.3 | 4.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,467.5 | 515.0 | 4.79× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,400.0 | 500.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,623.0 | 547.0 | 4.80× faster |
| broadcast to | 1,024 elements | 2,205.1 | 459.4 | 4.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,558.5 | 740.6 | 4.80× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 783.0 | 162.9 | 4.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,114.0 | 1,687.0 | 4.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,485.5 | 932.0 | 4.81× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,543.0 | 1,566.8 | 4.81× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 42,550.7 | 8,831.7 | 4.82× faster |
| outer | 3 elements | 1,673.9 | 347.4 | 4.82× faster |
| round | 1,024 elements | 1,339.2 | 277.8 | 4.82× faster |
| 2D vector addition | existing row, tuple as left operand | 709.8 | 147.2 | 4.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,355.0 | 4,427.0 | 4.82× faster |
| 3D vector addition | existing row, tuple as right operand | 735.1 | 152.2 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,715.0 | 562.0 | 4.83× faster |
| Output reuse: left shift | 8 × 3, int64 | 788.9 | 163.3 | 4.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,929.5 | 4,537.5 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as left operand | 703.6 | 145.5 | 4.84× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,331.5 | 275.0 | 4.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,883.0 | 4,512.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,609.0 | 537.5 | 4.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,979.5 | 1,231.5 | 4.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,745.5 | 565.0 | 4.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,643.0 | 4,451.0 | 4.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 703.9 | 144.7 | 4.86× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 696.1 | 142.9 | 4.87× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,582.0 | 530.0 | 4.87× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,447.5 | 502.3 | 4.87× faster |
| indices | 32 × 32 | 3,104.9 | 637.2 | 4.87× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,021.5 | 1,030.5 | 4.87× faster |
| where | 3 elements | 865.1 | 177.5 | 4.87× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 712.7 | 146.2 | 4.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,042.0 | 828.5 | 4.88× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,171.0 | 4,541.5 | 4.88× faster |
| in-place bitwise or | 1,024 elements | 1,203.5 | 246.5 | 4.88× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,968.8 | 5,927.8 | 4.89× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,468.5 | 505.0 | 4.89× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,570.0 | 525.5 | 4.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,918.0 | 800.5 | 4.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,511.5 | 4,392.0 | 4.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,439.5 | 498.0 | 4.90× faster |
| repeat | 1,024 elements | 2,846.6 | 580.3 | 4.91× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,634.0 | 536.5 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,364.5 | 481.5 | 4.91× faster |
| Arguments: var correction | 512 × 3, float64 | 28,818.2 | 5,867.3 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,717.5 | 552.5 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,582.5 | 525.0 | 4.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,832.0 | 4,436.5 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,601.5 | 528.5 | 4.92× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,799.5 | 5,850.1 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,674.0 | 543.0 | 4.92× faster |
| interp.unordered | 1,024 elements | 61,548.5 | 12,490.0 | 4.93× faster |
| flatnonzero | 1,024 elements | 3,395.0 | 688.3 | 4.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,607.5 | 528.5 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,682.0 | 542.0 | 4.95× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,103.2 | 425.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,489.0 | 1,107.0 | 4.96× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,407.5 | 485.5 | 4.96× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,089.0 | 823.8 | 4.96× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,080.8 | 418.6 | 4.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,456.5 | 494.0 | 4.97× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,591.5 | 1,124.0 | 4.97× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,085.9 | 419.1 | 4.98× faster |
| 3D vector addition | existing row, tuple as left operand | 740.5 | 148.7 | 4.98× faster |
| 2D vector subtraction | existing row, tuple as right operand | 710.9 | 142.4 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,723.5 | 545.5 | 4.99× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,667.5 | 1,135.0 | 4.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,876.5 | 974.5 | 5.00× faster |
| array split | 1,024 elements | 5,781.7 | 1,154.6 | 5.01× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,685.5 | 536.0 | 5.01× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,333.5 | 1,064.5 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 723.0 | 144.3 | 5.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,831.0 | 4,551.5 | 5.02× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,316.0 | 461.5 | 5.02× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,705.0 | 936.5 | 5.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,822.5 | 959.5 | 5.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,658.5 | 926.0 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,516.0 | 1,095.5 | 5.04× faster |
| nonzero | 1,024 elements | 2,967.8 | 589.2 | 5.04× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 695.1 | 137.9 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,773.0 | 1,144.0 | 5.05× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,314.0 | 1,051.0 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as left operand | 746.1 | 147.4 | 5.06× faster |
| Array method: mean | 1,024 elements | 2,196.8 | 434.0 | 5.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 745.2 | 147.1 | 5.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 740.8 | 145.8 | 5.08× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,388.0 | 273.0 | 5.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,923.6 | 573.6 | 5.10× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,348.5 | 264.5 | 5.10× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,468.5 | 483.5 | 5.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,642.5 | 909.0 | 5.11× faster |
| split | 1,024 elements | 6,378.0 | 1,246.0 | 5.12× faster |
| searchsorted | 3 elements | 868.8 | 169.2 | 5.13× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,548.5 | 1,274.5 | 5.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,343.0 | 843.5 | 5.15× faster |
| 3D vector subtraction | existing row, tuple as right operand | 739.5 | 143.5 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,597.5 | 504.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,465.0 | 477.5 | 5.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,591.6 | 695.5 | 5.16× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,513.0 | 1,066.5 | 5.17× faster |
| zeros like: dtype=bool | 8 elements | 1,070.8 | 206.9 | 5.18× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,621.0 | 505.5 | 5.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,314.5 | 446.0 | 5.19× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 727.9 | 139.8 | 5.21× faster |
| Output reuse: mean | 512 × 3, float64 | 11,566.3 | 2,219.3 | 5.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,902.0 | 1,705.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,600.5 | 1,072.5 | 5.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,161.0 | 1,753.5 | 5.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,238.0 | 810.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,616.5 | 1,073.0 | 5.23× faster |
| linspace | 1,024 elements | 5,266.9 | 1,006.1 | 5.23× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,385.5 | 264.5 | 5.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,435.0 | 463.5 | 5.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,502.5 | 476.0 | 5.26× faster |
| split | 3 elements | 5,536.3 | 1,050.9 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,541.0 | 1,051.5 | 5.27× faster |
| matmul | 3 elements | 879.8 | 166.8 | 5.27× faster |
| array split | 3 elements | 5,055.2 | 958.4 | 5.27× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,601.5 | 493.0 | 5.28× faster |
| arctan2 | 1,024 elements | 16,680.3 | 3,154.6 | 5.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,370.5 | 259.0 | 5.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,323.0 | 250.0 | 5.29× faster |
| zeros like: dtype=bool | 512 elements | 1,171.9 | 221.2 | 5.30× faster |
| meshgrid | two 3-element vectors | 10,527.9 | 1,983.2 | 5.31× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,682.5 | 505.0 | 5.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,525.5 | 475.0 | 5.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,812.0 | 901.0 | 5.34× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,467.5 | 461.0 | 5.35× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,024.5 | 1,125.5 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,652.5 | 494.5 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,641.0 | 492.0 | 5.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,607.0 | 485.5 | 5.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,389.0 | 817.0 | 5.37× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,443.5 | 454.5 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,061.5 | 1,126.5 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,017.5 | 1,118.0 | 5.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,460.0 | 457.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,517.5 | 466.5 | 5.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,928.0 | 913.0 | 5.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,282.0 | 7,641.0 | 5.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,100.5 | 939.0 | 5.43× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,547.0 | 468.5 | 5.44× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,282.0 | 971.0 | 5.44× faster |
| zeros like: dtype=int | 8 elements | 1,076.3 | 197.8 | 5.44× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,499.5 | 459.0 | 5.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,491.5 | 457.5 | 5.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,429.0 | 445.5 | 5.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,955.5 | 1,091.5 | 5.46× faster |
| sinh | 1,024 elements | 13,925.9 | 2,547.2 | 5.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,776.0 | 1,238.5 | 5.47× faster |
| around | 3 elements | 965.5 | 176.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,521.0 | 459.5 | 5.49× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,820.4 | 514.0 | 5.49× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,339.1 | 425.4 | 5.50× faster |
| zeros like: dtype=float | 8 elements | 1,072.4 | 195.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,558.5 | 464.0 | 5.51× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,405.0 | 435.5 | 5.52× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,670.9 | 1,024.5 | 5.54× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,741.8 | 1,036.5 | 5.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,774.5 | 1,222.5 | 5.54× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,308.0 | 236.0 | 5.54× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,655.0 | 478.5 | 5.55× faster |
| Array protocol: repr | 1,024 int64 elements | 30,549.1 | 5,504.3 | 5.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,434.0 | 437.5 | 5.56× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,467.5 | 442.5 | 5.58× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,403.5 | 430.5 | 5.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,658.0 | 475.5 | 5.59× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,967.5 | 888.5 | 5.59× faster |
| Arguments: interp period | 8 elements | 9,170.5 | 1,639.2 | 5.59× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,419.5 | 432.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,696.0 | 481.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,528.0 | 450.0 | 5.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,485.0 | 442.0 | 5.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,680.0 | 476.5 | 5.62× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 4,230.5 | 752.1 | 5.62× faster |
| argsort | 3 elements, non-monotonic | 1,160.2 | 206.2 | 5.63× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,708.0 | 480.0 | 5.64× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,761.1 | 1,019.6 | 5.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,156.5 | 912.5 | 5.65× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,285.5 | 933.5 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,632.5 | 464.5 | 5.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,764.0 | 839.5 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,368.0 | 416.5 | 5.69× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,986.3 | 1,578.9 | 5.69× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,519.5 | 440.5 | 5.72× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,461.6 | 1,653.9 | 5.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.5 | 435.5 | 5.74× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,412.6 | 246.0 | 5.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,624.5 | 456.5 | 5.75× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,849.4 | 843.1 | 5.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,468.5 | 428.5 | 5.76× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,629.5 | 455.0 | 5.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,493.0 | 430.5 | 5.79× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,408.0 | 414.0 | 5.82× faster |
| zeros like: dtype=int | 512 elements | 1,335.5 | 229.3 | 5.82× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,963.9 | 508.3 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,412.5 | 413.0 | 5.84× faster |
| argmax | 3 elements | 891.2 | 152.5 | 5.84× faster |
| argmin | 3 elements | 888.7 | 151.7 | 5.86× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 41,769.0 | 7,125.5 | 5.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,577.5 | 439.0 | 5.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,375.5 | 404.5 | 5.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,018.5 | 854.5 | 5.87× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,303.5 | 391.5 | 5.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,891.5 | 826.0 | 5.92× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,611.9 | 2,128.8 | 5.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,448.5 | 413.0 | 5.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,469.5 | 416.5 | 5.93× faster |
| Output reuse: take | 512 × 3, float64 | 3,473.7 | 585.4 | 5.93× faster |
| interp.periodic | 3 elements | 8,877.0 | 1,489.2 | 5.96× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,142.1 | 1,533.3 | 5.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,006.5 | 836.5 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,844.0 | 808.5 | 5.99× faster |
| Output reuse: sinh | 512 × 3, float64 | 21,105.9 | 3,520.5 | 6.00× faster |
| zeros like: dtype=float | 512 elements | 1,347.9 | 224.7 | 6.00× faster |
| isclose | 1,024 elements | 16,941.3 | 2,819.3 | 6.01× faster |
| Array method: all | 3 elements | 1,045.5 | 173.8 | 6.02× faster |
| integer operator.matmul | 3 elements, int64 | 864.5 | 143.7 | 6.02× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,069.5 | 676.0 | 6.02× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,997.0 | 826.0 | 6.05× faster |
| operator.matmul | 3 elements | 795.0 | 130.8 | 6.08× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,964.8 | 815.2 | 6.09× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,727.9 | 1,925.1 | 6.09× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,419.8 | 559.2 | 6.12× faster |
| ptp | 3 elements | 2,015.1 | 328.7 | 6.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,942.0 | 1,128.5 | 6.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,091.0 | 826.5 | 6.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 26,206.0 | 4,253.0 | 6.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,420.0 | 1,041.5 | 6.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,376.5 | 709.5 | 6.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,944.5 | 4,193.0 | 6.19× faster |
| Array method: mean | 3 elements | 1,866.5 | 300.9 | 6.20× faster |
| Output reuse: round | 8 × 3, float64 | 997.9 | 160.0 | 6.24× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,337.0 | 1,015.5 | 6.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,818.0 | 606.0 | 6.30× faster |
| inner | 3 elements | 741.0 | 117.6 | 6.30× faster |
| Array method: sum | 3 elements | 659.7 | 104.6 | 6.31× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,475.0 | 2,922.0 | 6.32× faster |
| ones like | 3 elements | 1,031.4 | 162.7 | 6.34× faster |
| 2D vector cross product | pre-existing rows | 448.0 | 70.6 | 6.35× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,248.4 | 979.3 | 6.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,839.0 | 600.0 | 6.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,233.2 | 661.5 | 6.40× faster |
| in-place left shift | 3 elements | 929.5 | 145.0 | 6.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,933.0 | 1,081.0 | 6.41× faster |
| in-place bitwise xor | 3 elements | 924.0 | 144.0 | 6.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,338.5 | 1,295.5 | 6.44× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,361.0 | 1,298.0 | 6.44× faster |
| remainder | 1,024 elements | 8,143.8 | 1,262.7 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,687.5 | 1,346.5 | 6.45× faster |
| mod | 1,024 elements | 8,150.2 | 1,262.0 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,628.5 | 1,335.0 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,516.0 | 1,311.5 | 6.49× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,209.6 | 802.2 | 6.49× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,501.0 | 1,309.0 | 6.49× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,110.3 | 4,164.7 | 6.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,784.0 | 1,346.0 | 6.53× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,583.9 | 10,338.6 | 6.54× faster |
| in-place bitwise or | 3 elements | 929.5 | 142.0 | 6.55× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,507.5 | 382.5 | 6.56× faster |
| hstack | 3 elements | 1,253.7 | 191.0 | 6.56× faster |
| in-place bitwise and | 3 elements | 952.0 | 145.0 | 6.57× faster |
| allclose | 1,024 elements | 18,805.0 | 2,859.3 | 6.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,307.5 | 350.6 | 6.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,371.0 | 359.5 | 6.60× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,872.6 | 434.4 | 6.61× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,246.5 | 339.5 | 6.62× faster |
| Output reuse: amin | 512 × 3, float64 | 18,964.0 | 2,850.8 | 6.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,704.0 | 1,302.5 | 6.68× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,917.0 | 435.7 | 6.69× faster |
| in-place mod | 3 elements | 951.0 | 142.0 | 6.70× faster |
| zeros like | 1,024 elements | 1,226.6 | 183.0 | 6.70× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,429.4 | 10,326.1 | 6.72× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,860.5 | 1,015.5 | 6.76× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 2,227.8 | 328.8 | 6.78× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,816.7 | 267.4 | 6.79× faster |
| in-place right shift | 3 elements | 984.0 | 144.0 | 6.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,867.0 | 419.0 | 6.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,731.0 | 1,699.5 | 6.90× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,130.4 | 162.6 | 6.95× faster |
| indices | 2 × 2 | 2,207.6 | 317.0 | 6.96× faster |
| round | 3 elements | 933.7 | 133.7 | 6.98× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,810.0 | 1,115.5 | 7.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,791.0 | 1,106.5 | 7.04× faster |
| Output reuse: sum | 8 × 3, float64 | 1,996.0 | 281.8 | 7.08× faster |
| cumsum | 3 elements | 1,284.5 | 180.8 | 7.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,573.7 | 642.9 | 7.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,862.0 | 400.0 | 7.15× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,344.5 | 327.5 | 7.16× faster |
| tile | 1,024 elements | 2,972.7 | 414.1 | 7.18× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,482.3 | 484.9 | 7.18× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,502.6 | 486.4 | 7.20× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,684.2 | 8,526.2 | 7.23× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,424.0 | 333.0 | 7.28× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,694.0 | 2,430.5 | 7.28× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,703.1 | 4,476.0 | 7.31× faster |
| Output reuse: take | 8 × 3, float64 | 1,501.5 | 205.0 | 7.32× faster |
| Arguments: unique options | 512 elements | 32,183.8 | 4,372.8 | 7.36× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,934.5 | 533.5 | 7.37× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,288.0 | 310.0 | 7.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,493.5 | 337.0 | 7.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,819.5 | 379.5 | 7.43× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,444.2 | 595.5 | 7.46× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,767.3 | 8,408.3 | 7.46× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,473.5 | 331.0 | 7.47× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,054.7 | 274.9 | 7.47× faster |
| ones | 3 elements | 808.3 | 108.0 | 7.48× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,313.0 | 309.0 | 7.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,279.5 | 304.0 | 7.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,037.5 | 404.5 | 7.51× faster |
| random.uniform | 3 elements | 1,630.7 | 217.1 | 7.51× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,476.3 | 590.8 | 7.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 402.5 | 7.58× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,502.0 | 330.0 | 7.58× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,204.5 | 290.5 | 7.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,977.0 | 391.0 | 7.61× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,208.5 | 290.0 | 7.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,684.5 | 352.0 | 7.63× faster |
| sum | 1,024 elements | 1,795.5 | 235.2 | 7.63× faster |
| var | 1,024 elements | 10,307.4 | 1,349.7 | 7.64× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,866.5 | 243.5 | 7.67× faster |
| diagflat | 32 elements | 4,164.1 | 542.8 | 7.67× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,484.5 | 1,624.5 | 7.69× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,484.5 | 322.0 | 7.72× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,083.2 | 2,598.6 | 7.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,283.5 | 295.0 | 7.74× faster |
| std | 1,024 elements | 10,882.7 | 1,404.1 | 7.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,834.0 | 365.5 | 7.75× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,564.1 | 201.5 | 7.76× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,231.0 | 287.0 | 7.77× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,188.5 | 409.5 | 7.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,449.5 | 313.5 | 7.81× faster |
| zeros like | 3 elements | 941.9 | 119.9 | 7.86× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,702.9 | 470.6 | 7.87× faster |
| 3D vector dot product | pre-existing rows | 554.1 | 70.1 | 7.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,175.0 | 401.5 | 7.91× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,750.5 | 347.0 | 7.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,494.0 | 314.0 | 7.94× faster |
| Output reuse: prod | 8 × 3, float64 | 1,933.9 | 243.3 | 7.95× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,893.5 | 364.0 | 7.95× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,728.7 | 217.2 | 7.96× faster |
| diagflat | 3 elements | 3,579.8 | 449.4 | 7.97× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,323.5 | 290.5 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,820.1 | 600.8 | 8.02× faster |
| dot | 3 elements | 561.1 | 69.9 | 8.03× faster |
| isneginf | 3 elements | 1,226.7 | 152.8 | 8.03× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,669.5 | 332.5 | 8.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 8,125.5 | 1,006.5 | 8.07× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,668.0 | 2,681.0 | 8.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,378.0 | 294.0 | 8.09× faster |
| 2D vector dot product | pre-existing rows | 562.7 | 69.5 | 8.10× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,775.2 | 218.9 | 8.11× faster |
| Output reuse: all | 8 × 3, float64 | 1,965.9 | 242.0 | 8.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,053.5 | 374.5 | 8.15× faster |
| clip | 3 elements | 1,830.0 | 224.2 | 8.16× faster |
| prod | 3 elements | 1,251.1 | 152.7 | 8.19× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,048.0 | 371.0 | 8.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,409.0 | 292.0 | 8.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,064.0 | 250.0 | 8.26× faster |
| Output reuse: amax | 512 × 3, float64 | 18,969.9 | 2,294.8 | 8.27× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,902.6 | 1,558.4 | 8.28× faster |
| Output reuse: amin | 8 × 3, float64 | 2,258.2 | 272.7 | 8.28× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,832.5 | 341.5 | 8.29× faster |
| Output reuse: amax | 8 × 3, float64 | 2,207.5 | 265.9 | 8.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,857.0 | 344.0 | 8.31× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,094.5 | 613.1 | 8.31× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,216.7 | 2,423.2 | 8.34× faster |
| mean | 1,024 elements | 2,586.2 | 307.7 | 8.40× faster |
| any | 3 elements | 1,775.3 | 210.2 | 8.45× faster |
| operator.divmod | 1,024 elements | 10,284.0 | 1,216.3 | 8.46× faster |
| unique: return index | 8 elements | 4,772.9 | 564.0 | 8.46× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,398.5 | 282.5 | 8.49× faster |
| integer divmod | 1,024 elements, int64 | 10,176.5 | 1,195.5 | 8.51× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,089.5 | 597.5 | 8.52× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.0 | 303.0 | 8.52× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,391.5 | 280.0 | 8.54× faster |
| linspace: dtype=int64 | 8 samples | 5,642.9 | 657.6 | 8.58× faster |
| Output reuse: any | 8 × 3, float64 | 2,030.3 | 236.2 | 8.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,003.0 | 348.0 | 8.63× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,003.5 | 3,467.0 | 8.65× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,273.8 | 146.9 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,429.0 | 279.5 | 8.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,471.0 | 283.5 | 8.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,713.0 | 309.0 | 8.78× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,960.8 | 565.0 | 8.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,582.0 | 1,746.5 | 8.92× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,927.9 | 552.3 | 8.92× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,890.5 | 547.5 | 8.93× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,256.0 | 251.5 | 8.97× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,355.5 | 262.5 | 8.97× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,741.6 | 193.8 | 8.99× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,543.5 | 282.5 | 9.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,662.5 | 295.5 | 9.01× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,530.0 | 612.0 | 9.04× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,318.0 | 256.0 | 9.05× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,183.0 | 351.5 | 9.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 27,128.4 | 2,991.8 | 9.07× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,702.1 | 187.6 | 9.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,829.5 | 311.0 | 9.10× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,365.0 | 258.0 | 9.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,597.0 | 281.0 | 9.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,169.5 | 234.0 | 9.27× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,593.5 | 279.0 | 9.30× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,603.8 | 172.5 | 9.30× faster |
| 2D vector squared length | pre-existing rows | 599.6 | 64.2 | 9.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,652.0 | 605.0 | 9.34× faster |
| squared length | 3 elements | 604.1 | 64.6 | 9.35× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,556.0 | 2,941.0 | 9.37× faster |
| 3D vector squared length | pre-existing rows | 605.3 | 64.6 | 9.37× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,802.9 | 617.6 | 9.40× faster |
| linspace: dtype=float64 | 8 samples | 4,829.3 | 511.6 | 9.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,284.0 | 2,990.5 | 9.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,050.0 | 1,584.5 | 9.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,946.1 | 204.3 | 9.53× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,236.7 | 969.0 | 9.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,955.5 | 1,568.5 | 9.53× faster |
| Output reuse: all | 512 × 3, float64 | 8,451.7 | 885.7 | 9.54× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,261.0 | 235.0 | 9.62× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,030.5 | 314.5 | 9.64× faster |
| Output reuse: nanmin | 512 × 3, float64 | 20,052.4 | 2,080.5 | 9.64× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,473.0 | 256.0 | 9.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,207.7 | 2,180.3 | 9.73× faster |
| linspace: dtype=bool | 8 samples | 5,291.5 | 543.6 | 9.73× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,493.5 | 256.0 | 9.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,407.0 | 1,576.5 | 9.77× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,627.0 | 268.8 | 9.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,386.0 | 1,574.0 | 9.78× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,063.6 | 2,251.1 | 9.80× faster |
| Output reuse: prod | 512 × 3, float64 | 8,694.0 | 878.9 | 9.89× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,385.4 | 2,159.6 | 9.90× faster |
| linspace: endpoint=False | 8 samples | 3,926.0 | 393.3 | 9.98× faster |
| linalg.det | 3 × 3 | 2,587.8 | 259.1 | 9.99× faster |
| determinant | 3 × 3 | 2,612.7 | 259.4 | 10.07× faster |
| isposinf | 3 elements | 1,539.5 | 152.6 | 10.09× faster |
| any | 1,024 elements | 2,136.6 | 210.1 | 10.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,314.5 | 1,503.5 | 10.19× faster |
| linspace: retstep=True | 8 samples | 4,373.9 | 418.4 | 10.45× faster |
| cumprod | 3 elements | 1,430.9 | 135.2 | 10.58× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,607.3 | 151.0 | 10.64× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,089.3 | 191.4 | 10.92× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,097.9 | 280.2 | 11.06× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,591.5 | 1,134.5 | 11.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,510.0 | 1,125.0 | 11.12× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,050.7 | 271.6 | 11.23× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,901.9 | 347.3 | 11.23× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,982.5 | 175.9 | 11.27× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,921.2 | 258.9 | 11.28× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,407.6 | 567.7 | 11.29× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,535.6 | 664.9 | 11.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,172.5 | 1,072.5 | 11.35× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,171.1 | 277.1 | 11.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,738.5 | 1,113.0 | 11.45× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,936.5 | 343.8 | 11.45× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,564.5 | 386.5 | 11.81× faster |
| tile | 3 elements | 2,318.5 | 195.0 | 11.89× faster |
| roll | 1,024 elements | 6,106.1 | 511.8 | 11.93× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,399.0 | 363.5 | 12.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,337.0 | 1,082.5 | 12.32× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,805.5 | 390.0 | 12.32× faster |
| mean | 3 elements | 2,262.8 | 182.1 | 12.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,294.5 | 1,067.0 | 12.46× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,583.0 | 1,089.0 | 12.47× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,784.9 | 1,422.2 | 12.51× faster |
| amax | 3 elements | 1,401.9 | 111.4 | 12.58× faster |
| integer remainder | 1,024 elements, int64 | 8,459.9 | 670.8 | 12.61× faster |
| amin | 3 elements | 1,407.8 | 111.4 | 12.64× faster |
| nansum | 1,024 elements, finite/NaN | 7,142.8 | 559.8 | 12.76× faster |
| linalg.norm | 3 elements | 1,054.7 | 82.1 | 12.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,561.5 | 1,052.0 | 12.89× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,826.1 | 4,712.7 | 12.91× faster |
| integer mod | 1,024 elements, int64 | 8,511.7 | 659.1 | 12.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,085.5 | 2,092.5 | 12.94× faster |
| sum | 3 elements | 1,460.5 | 112.7 | 12.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,736.6 | 4,675.9 | 12.99× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,306.4 | 5,229.1 | 13.06× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,445.4 | 646.4 | 13.07× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,974.8 | 4,817.7 | 13.07× faster |
| argwhere | 3 elements | 1,969.8 | 150.3 | 13.11× faster |
| 3D vector length (norm) | pre-existing rows | 1,080.2 | 82.3 | 13.13× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,445.5 | 2,240.5 | 13.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,680.1 | 1,267.8 | 13.16× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,739.8 | 4,634.4 | 13.32× faster |
| integer floor divide | 1,024 elements, int64 | 8,344.6 | 624.1 | 13.37× faster |
| 2D vector length (norm) | pre-existing rows | 1,063.7 | 79.3 | 13.41× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,393.1 | 4,718.4 | 13.44× faster |
| 3D vector distance | pre-existing rows | 1,549.0 | 114.9 | 13.48× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,929.2 | 2,732.5 | 13.51× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,678.0 | 346.0 | 13.52× faster |
| Output reuse: any | 512 × 3, float64 | 7,665.4 | 566.9 | 13.52× faster |
| 2D vector distance | pre-existing rows | 1,553.2 | 114.7 | 13.54× faster |
| operator.floordiv | 1,024 elements | 8,346.4 | 614.4 | 13.58× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,806.0 | 4,685.1 | 13.62× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 64,141.5 | 4,684.5 | 13.69× faster |
| random.seed | seed value | 1,409.6 | 102.9 | 13.70× faster |
| distance | 3 elements | 1,579.1 | 114.9 | 13.74× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 64,027.3 | 4,647.8 | 13.78× faster |
| all | 3 elements | 1,735.4 | 125.7 | 13.81× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 64,140.9 | 4,627.6 | 13.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,960.5 | 356.5 | 13.91× faster |
| unique: axis=0, return counts | 512 × 2 | 197,994.0 | 14,224.3 | 13.92× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,833.2 | 1,701.1 | 14.01× faster |
| 3D vector squared distance | pre-existing rows | 1,030.5 | 72.7 | 14.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,864.0 | 271.0 | 14.26× faster |
| squared distance | 3 elements | 1,035.3 | 72.5 | 14.28× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 273,255.5 | 19,122.8 | 14.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,803.0 | 335.5 | 14.32× faster |
| unravel index | 1,024 elements | 15,372.3 | 1,063.8 | 14.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,796.5 | 816.0 | 14.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,134.0 | 837.0 | 14.50× faster |
| 2D vector squared distance | pre-existing rows | 1,040.9 | 71.6 | 14.54× faster |
| Output reuse: mean | 8 × 3, float64 | 4,080.0 | 280.5 | 14.55× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,249.6 | 910.1 | 14.56× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,970.5 | 203.9 | 14.57× faster |
| unique: axis=0, return index | 512 × 2 | 207,215.6 | 14,108.6 | 14.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,022.0 | 814.5 | 14.76× faster |
| random.randint | 3 elements | 4,044.3 | 273.2 | 14.80× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,324.8 | 4,671.6 | 14.84× faster |
| roll | 3 elements | 5,447.8 | 366.2 | 14.88× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,803.0 | 1,913.5 | 15.05× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,784.0 | 1,897.0 | 15.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,762.5 | 773.5 | 15.21× faster |
| normalize | 3 elements | 1,794.8 | 117.1 | 15.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,812.0 | 375.5 | 15.48× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 230,121.1 | 14,789.5 | 15.56× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,582.8 | 165.6 | 15.60× faster |
| 3D vector normalization | pre-existing rows | 1,839.8 | 117.0 | 15.72× faster |
| linspace | 3 elements | 4,009.7 | 253.5 | 15.82× faster |
| 2D vector normalization | pre-existing rows | 1,858.5 | 116.4 | 15.97× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,975.0 | 246.0 | 16.16× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 74,699.4 | 4,616.1 | 16.18× faster |
| Output reuse: var | 8 × 3, float64 | 10,069.6 | 620.6 | 16.23× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,116.5 | 791.5 | 16.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,233.5 | 794.5 | 16.66× faster |
| nanmax | 3 elements, finite/NaN | 2,417.1 | 145.0 | 16.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,964.5 | 357.5 | 16.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,799.5 | 760.0 | 16.84× faster |
| Output reuse: std | 8 × 3, float64 | 10,462.0 | 613.9 | 17.04× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,240.0 | 248.5 | 17.06× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,083.0 | 762.0 | 17.17× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,786.4 | 3,586.7 | 17.23× faster |
| unique | 1,024 elements | 10,351.6 | 599.2 | 17.28× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,265.4 | 188.8 | 17.30× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,589.9 | 3,543.1 | 17.38× faster |
| nanmin | 3 elements, finite/NaN | 2,373.2 | 134.6 | 17.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,693.5 | 322.5 | 17.65× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,045.1 | 3,489.0 | 17.78× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,216.7 | 853.6 | 17.83× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,358.9 | 3,494.5 | 17.84× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,851.4 | 265.2 | 18.29× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,886.5 | 319.5 | 18.42× faster |
| Arguments: unique equal nan | 8 elements | 8,760.5 | 473.7 | 18.49× faster |
| unique: return counts | 8 elements | 9,220.3 | 497.7 | 18.53× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,962.0 | 571.5 | 19.18× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,079.8 | 263.4 | 19.29× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,380.8 | 514.0 | 20.20× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,917.1 | 2,894.0 | 20.36× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,303.0 | 1,155.0 | 21.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,096.0 | 524.5 | 21.16× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,933.5 | 1,177.0 | 21.18× faster |
| Arguments: var correction | 8 × 3, float64 | 10,192.9 | 474.1 | 21.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,786.0 | 538.0 | 21.91× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,880.6 | 482.7 | 22.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,454.0 | 503.5 | 22.75× faster |
| nansum | 3 elements, finite/NaN | 3,477.0 | 151.3 | 22.98× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,361.2 | 833.9 | 23.22× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,173.0 | 430.3 | 23.64× faster |
| Arguments: std correction | 8 × 3, float64 | 10,719.9 | 443.5 | 24.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,053.5 | 535.5 | 24.38× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,308.0 | 544.5 | 24.44× faster |
| Array protocol: contains | 3 int64 elements | 1,632.8 | 66.6 | 24.52× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,761.1 | 438.8 | 24.52× faster |
| Arguments: unique options | 8 elements | 19,031.2 | 763.6 | 24.92× faster |
| isclose | 3 elements | 13,290.5 | 506.5 | 26.24× faster |
| unique | 3 elements | 7,305.0 | 273.4 | 26.72× faster |
| in-place mod | 1,024 elements | 9,108.0 | 333.0 | 27.35× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,714.5 | 529.0 | 27.82× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,967.0 | 531.5 | 28.16× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,926.6 | 2,026.1 | 28.59× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 58,368.2 | 2,019.9 | 28.90× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 59,298.8 | 1,955.3 | 30.33× faster |
| std | 3 elements | 8,967.8 | 221.3 | 40.52× faster |
| allclose | 3 elements | 14,822.6 | 351.4 | 42.18× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,457.0 | 915.0 | 47.49× faster |
| unique: axis=0, return index | 8 × 2 | 33,999.1 | 657.1 | 51.74× faster |
| var | 3 elements | 8,535.0 | 158.3 | 53.92× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,267.6 | 896.9 | 59.39× faster |
| unique: axis=0, return counts | 8 × 2 | 40,495.0 | 671.8 | 60.28× faster |
| 3D vector cross product | pre-existing rows | 15,718.9 | 123.2 | 127.59× faster |
| cross | 3 elements | 15,840.7 | 122.7 | 129.10× faster |
| Array protocol: repr | 3 int64 elements | 20,366.0 | 103.9 | 196.02× faster |
| coplanar | 4 points | 19,917.5 | 67.0 | 297.28× faster |
| coplanar | 1,024 points | 1,073,897.6 | 1,698.2 | 632.37× faster |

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
