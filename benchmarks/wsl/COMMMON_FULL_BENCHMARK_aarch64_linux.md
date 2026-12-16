# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 18:59 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1962/1997**
Median nvarray vs NumPy: **1.96× faster** · Average nvarray vs NumPy: **3.38× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| divide **NumPy wins** | 1,024 elements | 440.9 | 592.2 | 1.34× slower |
| true divide **NumPy wins** | 1,024 elements | 444.5 | 589.4 | 1.33× slower |
| fmin **NumPy wins** | 1,024 elements | 415.6 | 529.9 | 1.28× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,557.5 | 12,468.0 | 1.18× slower |
| fmax **NumPy wins** | 1,024 elements | 407.5 | 479.3 | 1.18× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 8,446.0 | 9,652.5 | 1.14× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 8,144.0 | 9,251.0 | 1.14× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,865.0 | 13,473.0 | 1.14× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,960.0 | 12,266.5 | 1.12× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,557.5 | 11,663.5 | 1.10× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 717.9 | 788.6 | 1.10× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,021.5 | 14,076.5 | 1.08× slower |
| sin out **NumPy wins** | 512 elements | 1,955.7 | 2,091.4 | 1.07× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,042.8 | 1,114.9 | 1.07× slower |
| minimum **NumPy wins** | 1,024 elements | 421.3 | 446.5 | 1.06× slower |
| fmin.different **NumPy wins** | 1,024 elements | 429.8 | 453.5 | 1.06× slower |
| maximum **NumPy wins** | 1,024 elements | 420.8 | 441.3 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.6 | 61.2 | 1.04× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 15,886.5 | 16,490.0 | 1.04× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,715.0 | 2,815.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 58.1 | 60.2 | 1.04× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,256.0 | 10,608.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 58.1 | 59.7 | 1.03× slower |
| Array method: tolist **NumPy wins** | 1,024 elements | 14,238.9 | 14,567.3 | 1.02× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,987.0 | 16,288.5 | 1.02× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,715.0 | 2,765.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.7 | 60.7 | 1.02× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 6,187.9 | 6,278.8 | 1.01× slower |
| Array method: transpose **NumPy wins** | 1,024 elements | 158.8 | 160.8 | 1.01× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 849.3 | 859.5 | 1.01× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 5,055.4 | 5,090.9 | 1.01× slower |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,815.0 | 2,815.0 | same speed |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,715.0 | 2,715.0 | same speed |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,106.0 | 1,106.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 50.4 | 50.4 | same speed |
| floor | 1,024 elements | 362.8 | 359.8 | 1.01× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,598.3 | 7,527.5 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,155.0 | 10,055.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,998.0 | 17,796.5 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,446.0 | 8,345.0 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,893.5 | 9,772.2 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,814.0 | 11,664.0 | 1.01× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,300.5 | 9,150.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,432.5 | 8,296.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 9,099.8 | 8,938.1 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,841.5 | 16,489.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,400.0 | 17,898.0 | 1.03× faster |
| arcsinh | 1,024 elements | 6,058.5 | 5,877.5 | 1.03× faster |
| Array method: transpose | 3 elements | 183.5 | 178.0 | 1.03× faster |
| sinh | 1,024 elements | 5,895.7 | 5,716.2 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,462.0 | 11,111.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,601.4 | 5,429.6 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,161.0 | 10,808.5 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,004.9 | 4,843.2 | 1.03× faster |
| arctan2 | 1,024 elements | 7,578.5 | 7,322.6 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,647.0 | 8,345.0 | 1.04× faster |
| arcsin | 1,024 elements | 3,819.7 | 3,681.7 | 1.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,714.0 | 2,614.0 | 1.04× faster |
| log10 | 1,024 elements | 5,041.2 | 4,855.2 | 1.04× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,688.3 | 6,440.7 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 200.9 | 192.8 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,116.0 | 11,613.0 | 1.04× faster |
| cos | 1,024 elements | 4,190.4 | 4,008.9 | 1.05× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 17,143.5 | 16,389.5 | 1.05× faster |
| log1p | 1,024 elements | 4,599.3 | 4,394.1 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,955.3 | 5,672.2 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,928.3 | 77,978.7 | 1.05× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,065.0 | 11,462.0 | 1.05× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,653.0 | 9,150.0 | 1.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,552.0 | 9,049.0 | 1.06× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 905.0 | 855.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,467.5 | 11,764.0 | 1.06× faster |
| expm1 | 1,024 elements | 3,531.5 | 3,329.8 | 1.06× faster |
| sin | 1,024 elements | 3,886.7 | 3,656.6 | 1.06× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,245.0 | 7,742.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 151.6 | 141.6 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 151.6 | 141.5 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,066.0 | 11,261.0 | 1.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,017.0 | 2,815.0 | 1.07× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,309.1 | 5,884.6 | 1.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,194.5 | 7,642.0 | 1.07× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,966.0 | 2,764.5 | 1.07× faster |
| tan | 1,024 elements | 4,253.7 | 3,959.8 | 1.07× faster |
| Array method: min | 1,024 elements | 443.4 | 411.8 | 1.08× faster |
| arctan | 1,024 elements | 3,245.9 | 3,012.3 | 1.08× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 11,412.0 | 10,557.5 | 1.08× faster |
| Array method: max | 1,024 elements | 441.2 | 407.6 | 1.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,616.0 | 2,415.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,345.0 | 7,692.0 | 1.08× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 899.9 | 829.1 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 250.0 | 229.5 | 1.09× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,206.0 | 1,106.0 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,206.0 | 1,106.0 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,207.0 | 1,106.0 | 1.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,345.5 | 7,642.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 91.5 | 83.7 | 1.09× faster |
| Array protocol: len | 3 int64 elements | 54.4 | 49.6 | 1.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 1,005.0 | 1.10× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 1,005.0 | 1.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 1,005.0 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,106.0 | 1,005.0 | 1.10× faster |
| sqrt out | 512 elements | 437.4 | 397.1 | 1.10× faster |
| Output reuse: tan | 512 × 3, float64 | 5,914.9 | 5,358.8 | 1.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,119.0 | 2,817.0 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,016.0 | 2,715.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,006.0 | 905.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,479.1 | 58,003.8 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,424.0 | 3,972.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,880.6 | 62,610.6 | 1.12× faster |
| bincount | 1,024 elements | 1,079.9 | 965.2 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 194.7 | 173.9 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,446.0 | 7,541.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,446.0 | 7,541.0 | 1.12× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 905.0 | 805.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 181.9 | 161.8 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 182.0 | 161.8 | 1.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,717.0 | 2,415.0 | 1.13× faster |
| interp | 1,024 elements | 2,986.5 | 2,654.3 | 1.13× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,715.0 | 2,413.0 | 1.13× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,715.0 | 2,413.0 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,715.0 | 2,413.0 | 1.13× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,424.0 | 3,921.0 | 1.13× faster |
| Output reuse: square | 512 × 3, float64 | 444.9 | 394.3 | 1.13× faster |
| Array method: tolist | 3 elements | 125.2 | 110.6 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,547.0 | 7,541.0 | 1.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,850.3 | 1,627.9 | 1.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,725.5 | 4,122.0 | 1.15× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,155.0 | 8,848.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,211.9 | 1,055.3 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 52,935.0 | 46,092.8 | 1.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,715.0 | 2,363.0 | 1.15× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,156.0 | 1,005.0 | 1.15× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,141.5 | 4,464.0 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,597.0 | 7,441.0 | 1.16× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,211.0 | 9,703.0 | 1.16× faster |
| log2 | 1,024 elements | 3,410.2 | 2,937.0 | 1.16× faster |
| Output reuse: ceil | 512 × 3, float64 | 434.8 | 374.1 | 1.16× faster |
| Output reuse: rint | 512 × 3, float64 | 434.8 | 374.1 | 1.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,234.8 | 9,660.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,815.0 | 2,413.0 | 1.17× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,056.0 | 905.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 705.0 | 604.0 | 1.17× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 705.0 | 604.0 | 1.17× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,753.0 | 8,345.0 | 1.17× faster |
| arccos | 1,024 elements | 4,316.3 | 3,688.3 | 1.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,653.0 | 8,244.5 | 1.17× faster |
| power | 1,024 elements | 6,498.6 | 5,542.3 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,715.0 | 2,313.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,715.0 | 2,313.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,715.0 | 2,312.5 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,715.0 | 2,312.0 | 1.17× faster |
| pow | 1,024 elements | 6,527.5 | 5,557.8 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 128.4 | 109.2 | 1.18× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,005.0 | 854.5 | 1.18× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,005.0 | 854.5 | 1.18× faster |
| sqrt | 1,024 elements | 501.6 | 426.4 | 1.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,006.0 | 854.5 | 1.18× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,425.9 | 9,680.1 | 1.18× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,468.0 | 10,558.0 | 1.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,614.5 | 2,212.0 | 1.18× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,466.2 | 9,695.2 | 1.18× faster |
| Output reuse: power | 512 × 3, float64 | 9,711.5 | 8,210.1 | 1.18× faster |
| Output reuse: log | 512 × 3, float64 | 5,101.0 | 4,307.2 | 1.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,220.0 | 2,716.0 | 1.19× faster |
| Output reuse: trunc | 512 × 3, float64 | 505.6 | 424.7 | 1.19× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.0 | 1,006.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,207.0 | 1,006.0 | 1.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,207.0 | 1,006.0 | 1.20× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 1,005.0 | 1.20× faster |
| Output reuse: logical not | 512 × 3, float64 | 915.0 | 758.3 | 1.21× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,534.5 | 12,820.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 171.8 | 141.5 | 1.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 855.0 | 704.0 | 1.21× faster |
| log | 1,024 elements | 3,382.4 | 2,781.2 | 1.22× faster |
| Output reuse: abs | 512 × 3, float64 | 455.0 | 374.1 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 455.0 | 374.1 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,106.0 | 905.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 905.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,106.0 | 905.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,106.0 | 905.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,106.0 | 905.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,106.0 | 905.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,106.0 | 905.0 | 1.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,106.0 | 905.0 | 1.22× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 905.0 | 1.22× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,106.0 | 905.0 | 1.22× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.0 | 905.0 | 1.22× faster |
| in-place power | 1,024 elements | 1,112.0 | 909.5 | 1.22× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,106.0 | 904.5 | 1.22× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.0 | 904.5 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,107.0 | 905.0 | 1.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.0 | 904.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 904.0 | 1.22× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.0 | 904.0 | 1.22× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 904.0 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 414.6 | 338.7 | 1.22× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 879.6 | 717.9 | 1.23× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 879.6 | 717.9 | 1.23× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 879.6 | 717.9 | 1.23× faster |
| Output reuse: signbit | 512 × 3, float64 | 384.2 | 313.4 | 1.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,717.0 | 2,214.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,715.0 | 2,212.0 | 1.23× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,610.0 | 1,308.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,432.8 | 1,162.9 | 1.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,113.0 | 1,711.0 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 424.7 | 343.8 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,418.5 | 2,765.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,111.0 | 8,948.5 | 1.24× faster |
| Array method: reshape | 1,024 elements | 156.5 | 125.4 | 1.25× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,005.0 | 805.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,005.0 | 804.5 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,515.5 | 2,013.0 | 1.25× faster |
| in-place power | 3 elements | 758.0 | 606.5 | 1.25× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1,005.0 | 804.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 755.0 | 604.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 755.0 | 604.0 | 1.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,014.0 | 2,411.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,017.0 | 2,413.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,017.0 | 2,413.0 | 1.25× faster |
| Output reuse: sinh | 8 × 3, float64 | 404.5 | 323.5 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,005.0 | 803.0 | 1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,413.0 | 1,911.0 | 1.26× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 955.0 | 1.26× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,327.0 | 3,421.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,117.0 | 2,463.5 | 1.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,067.0 | 2,413.0 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,407.5 | 1,106.0 | 1.27× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,409.0 | 1,107.0 | 1.27× faster |
| Array method: ravel | 3 elements | 106.8 | 83.9 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,408.0 | 1,106.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,424.0 | 3,469.0 | 1.28× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,012.0 | 5,495.3 | 1.28× faster |
| Array method: ravel | 1,024 elements | 106.6 | 83.4 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,620.0 | 2,815.5 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 905.4 | 704.0 | 1.29× faster |
| in-place left shift | 3 elements | 910.0 | 707.5 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 905.5 | 704.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 905.5 | 704.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 905.5 | 704.0 | 1.29× faster |
| zeros | 1,024 elements | 182.8 | 142.1 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 906.0 | 704.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 906.0 | 704.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 906.0 | 704.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 906.0 | 704.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 906.0 | 704.0 | 1.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 906.0 | 704.0 | 1.29× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,368.0 | 2,614.0 | 1.29× faster |
| fromiter | 1,024 elements | 12,572.1 | 9,747.4 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.0 | 855.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 855.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,224.0 | 1,718.5 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 854.5 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 854.5 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,107.0 | 855.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.0 | 1,006.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,307.0 | 1,006.0 | 1.30× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,614.0 | 2,011.0 | 1.30× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,307.0 | 1,005.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,307.0 | 1,005.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.0 | 1,005.0 | 1.30× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,307.0 | 1,005.0 | 1.30× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,307.0 | 1,005.0 | 1.30× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,327.0 | 3,321.0 | 1.30× faster |
| nvarray | 3 elements | 120.2 | 92.2 | 1.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,016.0 | 2,313.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,017.0 | 2,312.0 | 1.30× faster |
| logical and | 1,024 elements | 726.5 | 555.3 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,767.0 | 2,113.0 | 1.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,167.0 | 2,413.0 | 1.31× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,446.0 | 6,435.0 | 1.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,056.0 | 804.5 | 1.31× faster |
| Output reuse: radians | 8 × 3, float64 | 293.2 | 222.4 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,552.0 | 7,240.0 | 1.32× faster |
| Output reuse: arcsin | 8 × 3, float64 | 353.8 | 268.0 | 1.32× faster |
| right shift | 1,024 elements | 523.1 | 395.8 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,157.1 | 872.9 | 1.33× faster |
| Output reuse: log10 | 8 × 3, float64 | 389.3 | 293.2 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.0 | 905.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,206.0 | 905.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,206.0 | 905.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,206.0 | 905.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,206.0 | 905.0 | 1.33× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,206.0 | 905.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,206.0 | 905.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,206.0 | 905.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,206.0 | 905.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,206.0 | 905.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,206.0 | 905.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,206.0 | 905.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,206.0 | 905.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,206.0 | 905.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 805.0 | 604.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 805.0 | 604.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 805.0 | 604.0 | 1.33× faster |
| in-place bitwise xor | 1,024 elements | 1,213.0 | 910.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,206.5 | 905.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,206.5 | 905.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,206.5 | 905.0 | 1.33× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,206.5 | 905.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,206.5 | 905.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,206.5 | 905.0 | 1.33× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,456.0 | 7,843.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,206.0 | 904.5 | 1.33× faster |
| Output reuse: logical not | 8 × 3, float64 | 283.1 | 212.3 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 905.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 905.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,207.0 | 905.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 905.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 905.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,207.0 | 905.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,207.0 | 905.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,005.0 | 753.5 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,206.5 | 904.5 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,413.0 | 1,809.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,208.0 | 905.5 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 904.5 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 904.0 | 1.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,726.0 | 3,519.0 | 1.34× faster |
| operator.right shift | 1,024 elements | 533.2 | 396.6 | 1.34× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,117.0 | 2,313.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,712.0 | 2,009.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,715.0 | 2,011.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,715.0 | 2,011.0 | 1.35× faster |
| Output reuse: floor | 512 × 3, float64 | 505.6 | 374.1 | 1.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,315.0 | 1,711.0 | 1.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,313.0 | 1,709.0 | 1.35× faster |
| Output reuse: clip | 512 × 3, float64 | 1,602.7 | 1,183.0 | 1.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,223.0 | 3,117.0 | 1.35× faster |
| squeeze | 1 × 3 | 208.3 | 153.7 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 209.3 | 154.3 | 1.36× faster |
| where(condition): 1d | 8 elements | 286.8 | 211.3 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 192.1 | 141.5 | 1.36× faster |
| Output reuse: expm1 | 8 × 3, float64 | 364.0 | 268.0 | 1.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,547.0 | 6,284.0 | 1.36× faster |
| Output reuse: arctan | 8 × 3, float64 | 343.8 | 252.7 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,215.0 | 2,361.0 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,691.5 | 3,442.8 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 303.3 | 222.4 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,903.5 | 7,240.0 | 1.37× faster |
| multiply | 1,024 elements | 418.9 | 305.7 | 1.37× faster |
| Output reuse: log1p | 8 × 3, float64 | 374.1 | 273.0 | 1.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,854.0 | 7,189.0 | 1.37× faster |
| ptp | 1,024 elements | 1,458.6 | 1,063.8 | 1.37× faster |
| arange | 1,024 elements | 539.5 | 393.1 | 1.37× faster |
| frombuffer.writable | 3 elements | 167.3 | 121.9 | 1.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 805.0 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 805.0 | 1.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 805.0 | 1.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 805.0 | 1.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 805.0 | 1.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 805.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,106.0 | 805.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 805.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,106.0 | 805.0 | 1.37× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 805.0 | 1.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 805.0 | 1.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 805.0 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,106.0 | 805.0 | 1.37× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 804.5 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,954.0 | 7,240.0 | 1.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,320.5 | 2,415.0 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,318.0 | 2,413.0 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,107.0 | 805.0 | 1.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,105.0 | 803.5 | 1.38× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.7 | 242.6 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,106.0 | 804.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,106.0 | 804.0 | 1.38× faster |
| Arguments: fromiter count | 8 Python integers | 515.6 | 374.1 | 1.38× faster |
| empty | 3 elements | 116.5 | 84.5 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,055.0 | 7,290.0 | 1.38× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,406.3 | 5,368.9 | 1.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,918.0 | 2,113.0 | 1.38× faster |
| random.rand | 1,024 elements | 3,528.2 | 2,554.1 | 1.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,978.9 | 17,357.9 | 1.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,004.5 | 7,239.5 | 1.38× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 364.0 | 262.9 | 1.38× faster |
| Output reuse: arccos | 8 × 3, float64 | 364.0 | 262.9 | 1.38× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 906.0 | 654.0 | 1.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,753.5 | 7,038.0 | 1.39× faster |
| empty | 1,024 elements | 141.9 | 102.3 | 1.39× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,257.0 | 905.0 | 1.39× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 647.0 | 465.1 | 1.39× faster |
| square | 1,024 elements | 359.5 | 258.4 | 1.39× faster |
| Arguments: fromiter count | 512 Python integers | 6,915.9 | 4,959.4 | 1.39× faster |
| unique | 1,024 elements | 7,440.8 | 5,335.4 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,137.0 | 815.0 | 1.40× faster |
| isfinite | 1,024 elements | 317.5 | 227.5 | 1.40× faster |
| exp | 1,024 elements | 3,126.6 | 2,239.8 | 1.40× faster |
| concatenate | 1,024 elements | 618.8 | 442.4 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,406.0 | 1,005.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,409.0 | 1,007.0 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,408.0 | 1,006.0 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,407.0 | 1,005.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,113.0 | 1,509.0 | 1.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,409.0 | 1,006.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,409.0 | 1,006.0 | 1.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,409.0 | 1,006.0 | 1.40× faster |
| zeros | 3 elements | 121.1 | 86.3 | 1.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 925.7 | 659.1 | 1.40× faster |
| flip | 1,024 elements | 347.8 | 247.2 | 1.41× faster |
| hypot | 1,024 elements | 3,855.1 | 2,737.6 | 1.41× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,951.4 | 1,385.2 | 1.41× faster |
| isnan | 1,024 elements | 331.2 | 235.1 | 1.41× faster |
| isinf | 1,024 elements | 318.5 | 226.0 | 1.41× faster |
| Output reuse: sign | 512 × 3, float64 | 869.6 | 616.8 | 1.41× faster |
| frombuffer.writable | 1,024 elements | 170.4 | 120.8 | 1.41× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,206.0 | 854.5 | 1.41× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,206.0 | 854.5 | 1.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 855.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,207.0 | 855.0 | 1.41× faster |
| Output reuse: divmod | 8 × 3, float64 | 728.0 | 515.6 | 1.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,414.0 | 1,709.0 | 1.41× faster |
| subtract | 1,024 elements | 424.4 | 300.3 | 1.41× faster |
| Output reuse: log2 | 8 × 3, float64 | 343.8 | 242.7 | 1.42× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,419.0 | 2,413.0 | 1.42× faster |
| Output reuse: log | 8 × 3, float64 | 343.8 | 242.6 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,712.0 | 1,909.0 | 1.42× faster |
| Output reuse: square | 8 × 3, float64 | 273.0 | 192.1 | 1.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,720.5 | 2,614.0 | 1.42× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,721.0 | 2,614.0 | 1.42× faster |
| rint | 1,024 elements | 351.4 | 246.2 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,005.0 | 704.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,004.0 | 703.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,004.0 | 703.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,004.0 | 703.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,004.0 | 703.0 | 1.43× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,007.0 | 705.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,004.5 | 703.0 | 1.43× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1,006.0 | 704.0 | 1.43× faster |
| in-place mod | 3 elements | 1,010.5 | 707.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,005.0 | 703.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,005.0 | 703.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,005.0 | 703.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,005.0 | 703.0 | 1.43× faster |
| in-place floor divide | 3 elements | 1,011.0 | 707.0 | 1.43× faster |
| ceil | 1,024 elements | 354.9 | 248.1 | 1.43× faster |
| add | 1,024 elements | 432.1 | 301.6 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,156.0 | 805.0 | 1.44× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,914.7 | 17,347.8 | 1.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,975.2 | 17,377.9 | 1.44× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,157.0 | 805.0 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,314.0 | 1,610.0 | 1.44× faster |
| Output reuse: sin | 8 × 3, float64 | 364.0 | 252.7 | 1.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,031.2 | 17,337.7 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,307.0 | 905.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,307.0 | 905.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.0 | 905.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,307.0 | 905.0 | 1.44× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.0 | 905.0 | 1.44× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.0 | 905.0 | 1.44× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.5 | 905.0 | 1.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,767.0 | 1,911.5 | 1.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 940.9 | 649.0 | 1.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,558.0 | 1,764.3 | 1.45× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,459.0 | 1,006.0 | 1.45× faster |
| divmod | 1,024 elements | 4,713.8 | 3,249.7 | 1.45× faster |
| radians | 3 elements | 187.1 | 128.8 | 1.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,220.0 | 2,214.0 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,610.0 | 1,107.0 | 1.45× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 808.8 | 556.1 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,218.0 | 2,212.0 | 1.45× faster |
| Array method: reshape | 3 elements | 157.6 | 108.2 | 1.46× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,277.0 | 17,347.7 | 1.46× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 707.7 | 485.3 | 1.46× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,519.0 | 2,413.0 | 1.46× faster |
| nvarray | 1,024 elements | 185.0 | 126.8 | 1.46× faster |
| var | 3 elements | 4,297.5 | 2,941.0 | 1.46× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,344.7 | 920.1 | 1.46× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,821.0 | 2,614.0 | 1.46× faster |
| Arguments: transpose axes | 8 × 3, float64 | 399.3 | 273.0 | 1.46× faster |
| abs | 1,024 elements | 350.9 | 239.6 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,533.3 | 1,728.8 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,214.0 | 1,510.0 | 1.47× faster |
| deg2rad | 3 elements | 186.6 | 127.2 | 1.47× faster |
| argmax | 1,024 elements | 920.7 | 627.4 | 1.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,729.0 | 3,220.0 | 1.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,730.0 | 3,220.0 | 1.47× faster |
| Output reuse: greater | 512 × 3, float64 | 535.9 | 364.0 | 1.47× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,102.1 | 748.2 | 1.47× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,718.6 | 4,560.0 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,818.0 | 1,912.0 | 1.47× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.1 | 318.5 | 1.48× faster |
| var | 1,024 elements | 5,077.1 | 3,437.0 | 1.48× faster |
| Output reuse: subtract | 512 × 3, float64 | 687.5 | 465.1 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,419.0 | 2,312.5 | 1.48× faster |
| Output reuse: tan | 8 × 3, float64 | 358.9 | 242.7 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,570.0 | 2,413.0 | 1.48× faster |
| Output reuse: maximum | 512 × 3, float64 | 748.2 | 505.6 | 1.48× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 839.2 | 566.2 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,200.1 | 2,153.6 | 1.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 586.5 | 394.4 | 1.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 616.7 | 414.5 | 1.49× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 829.1 | 556.1 | 1.49× faster |
| trunc | 3 elements | 216.4 | 145.1 | 1.49× faster |
| random.seed | seed value | 1,376.2 | 921.0 | 1.49× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,206.0 | 805.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,206.0 | 805.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,206.5 | 805.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 910.0 | 607.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,509.0 | 1,006.5 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 805.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 805.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,207.0 | 805.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,207.0 | 805.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,207.0 | 805.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,207.0 | 805.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,207.0 | 805.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,207.0 | 805.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,113.0 | 1,409.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,019.0 | 2,013.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,469.0 | 2,313.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,616.0 | 2,411.0 | 1.50× faster |
| Output reuse: cos | 8 × 3, float64 | 364.0 | 242.7 | 1.50× faster |
| Output reuse: minimum | 512 × 3, float64 | 758.3 | 505.6 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,415.0 | 1,610.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,207.5 | 805.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,207.5 | 805.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,207.5 | 805.0 | 1.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 906.0 | 604.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 906.0 | 604.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 906.0 | 604.0 | 1.50× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,113.0 | 4,742.0 | 1.50× faster |
| Output reuse: fmin | 512 × 3, float64 | 758.3 | 505.5 | 1.50× faster |
| in-place bitwise or | 1,024 elements | 1,213.0 | 808.5 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,207.0 | 804.5 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,208.0 | 805.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,208.0 | 805.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,208.0 | 805.0 | 1.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,208.0 | 805.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,208.0 | 805.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,208.0 | 805.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,208.0 | 805.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,208.0 | 805.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,208.0 | 805.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,208.0 | 805.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,208.0 | 805.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,208.0 | 805.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,208.0 | 805.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,208.0 | 805.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,208.0 | 805.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,208.0 | 805.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,208.0 | 805.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,208.0 | 805.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,208.0 | 805.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,208.0 | 805.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,208.0 | 805.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,208.0 | 805.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,208.0 | 805.0 | 1.50× faster |
| in-place right shift | 1,024 elements | 1,213.0 | 808.0 | 1.50× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,603.6 | 1,734.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 910.0 | 606.0 | 1.50× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,122.1 | 17,304.1 | 1.51× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 748.1 | 495.5 | 1.51× faster |
| Output reuse: exp | 8 × 3, float64 | 343.7 | 227.5 | 1.51× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,421.0 | 2,264.0 | 1.51× faster |
| Output reuse: add | 512 × 3, float64 | 596.5 | 394.4 | 1.51× faster |
| trunc | 1,024 elements | 396.4 | 261.9 | 1.51× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 26,328.5 | 17,367.8 | 1.52× faster |
| rad2deg | 3 elements | 211.2 | 139.3 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,214.0 | 1,459.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,425.0 | 2,916.0 | 1.52× faster |
| integer negative | 1,024 elements, int64 | 365.8 | 240.6 | 1.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,859.0 | 7,139.0 | 1.52× faster |
| float64 | scalar 3 | 107.7 | 70.8 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,522.0 | 2,315.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,519.0 | 2,313.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,519.0 | 2,313.0 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,351.0 | 6,133.0 | 1.52× faster |
| count nonzero | 1,024 elements | 480.3 | 315.0 | 1.52× faster |
| array | 3 elements | 205.6 | 134.8 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,357.0 | 6,787.0 | 1.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,918.0 | 1,912.0 | 1.53× faster |
| Output reuse: less equal | 512 × 3, float64 | 556.1 | 364.0 | 1.53× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,307.0 | 854.5 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,614.0 | 1,709.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,614.0 | 1,709.0 | 1.53× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,308.0 | 855.0 | 1.53× faster |
| integer operator.negative | 1,024 elements, int64 | 364.6 | 238.3 | 1.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,312.0 | 1,508.0 | 1.53× faster |
| square | 3 elements | 213.9 | 139.5 | 1.53× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,469.0 | 2,912.0 | 1.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,960.0 | 7,139.0 | 1.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,658.0 | 6,938.0 | 1.54× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,726.0 | 17,327.6 | 1.54× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,491.2 | 4,206.2 | 1.54× faster |
| bincount | 3 elements | 209.3 | 135.5 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,710.0 | 1,107.0 | 1.54× faster |
| mod | 1,024 elements | 4,233.5 | 2,740.3 | 1.54× faster |
| degrees | 3 elements | 203.8 | 131.9 | 1.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,421.0 | 2,214.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,419.0 | 2,212.0 | 1.55× faster |
| Output reuse: round | 512 × 3, float64 | 1,001.0 | 647.1 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,653.0 | 6,234.0 | 1.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,830.0 | 3,119.0 | 1.55× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,091.8 | 704.4 | 1.55× faster |
| negative | 1,024 elements | 368.8 | 237.8 | 1.55× faster |
| integer floor divide | 1,024 elements, int64 | 1,103.7 | 711.6 | 1.55× faster |
| take | 1,024 elements | 1,245.8 | 802.4 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,409.0 | 906.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,409.0 | 906.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,409.0 | 906.0 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 283.1 | 182.0 | 1.56× faster |
| power | 3 elements | 243.7 | 156.5 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,848.0 | 5,681.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,218.0 | 2,061.0 | 1.56× faster |
| fmin | 3 elements | 244.7 | 156.7 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,798.0 | 5,631.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,258.0 | 805.0 | 1.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,258.0 | 805.0 | 1.56× faster |
| pow | 3 elements | 244.1 | 156.2 | 1.56× faster |
| where(condition): 2d | 8 × 2 | 432.7 | 276.7 | 1.56× faster |
| integer less | 1,024 elements, int64 | 374.6 | 239.5 | 1.56× faster |
| less equal | 1,024 elements | 381.0 | 243.4 | 1.57× faster |
| logical xor | 1,024 elements | 834.2 | 532.7 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,726.0 | 3,016.5 | 1.57× faster |
| Output reuse: isfinite | 512 × 3, float64 | 475.2 | 303.3 | 1.57× faster |
| sin out | 8 elements | 291.6 | 186.0 | 1.57× faster |
| remainder | 1,024 elements | 4,192.0 | 2,668.6 | 1.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,530.0 | 3,519.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,318.0 | 2,111.0 | 1.57× faster |
| absolute | 1,024 elements | 369.6 | 234.2 | 1.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,016.0 | 1,910.0 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,824.0 | 2,415.0 | 1.58× faster |
| in-place bitwise or | 3 elements | 960.5 | 606.5 | 1.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,312.0 | 1,458.0 | 1.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,312.0 | 1,458.0 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,314.0 | 1,459.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,055.0 | 6,334.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,712.0 | 1,708.0 | 1.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,717.0 | 1,711.0 | 1.59× faster |
| Output reuse: sqrt | 8 × 3, float64 | 273.0 | 171.9 | 1.59× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,715.0 | 1,709.0 | 1.59× faster |
| floor divide | 1,024 elements | 4,365.8 | 2,746.8 | 1.59× faster |
| less | 1,024 elements | 384.9 | 242.1 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,753.0 | 6,133.0 | 1.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 353.8 | 222.4 | 1.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,758.0 | 1,105.0 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 379.5 | 238.4 | 1.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,323.0 | 2,715.0 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,564.0 | 1,609.0 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,292.9 | 3,320.6 | 1.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,564.0 | 1,608.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,371.0 | 2,113.0 | 1.60× faster |
| operator.floordiv | 1,024 elements | 1,133.1 | 710.2 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 381.0 | 238.6 | 1.60× faster |
| Array method: flatten | 1,024 elements | 319.6 | 200.1 | 1.60× faster |
| iterable | 3 elements | 114.8 | 71.8 | 1.60× faster |
| equal | 1,024 elements | 381.9 | 238.7 | 1.60× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,413.0 | 1,508.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,220.0 | 2,012.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,415.0 | 1,509.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,501.5 | 5,932.0 | 1.60× faster |
| Arguments: take clip | 8 × 3, float64 | 697.6 | 434.8 | 1.60× faster |
| round.decimals | 1,024 elements | 1,964.7 | 1,224.0 | 1.61× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 455.0 | 283.1 | 1.61× faster |
| subtract | 3 elements | 229.1 | 142.5 | 1.61× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,723.0 | 2,314.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,318.0 | 2,061.0 | 1.61× faster |
| greater | 1,024 elements | 386.4 | 239.7 | 1.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,514.0 | 1,558.5 | 1.61× faster |
| mod | 3 elements | 238.1 | 147.6 | 1.61× faster |
| Output reuse: concatenate | 8 × 3, float64 | 505.6 | 313.4 | 1.61× faster |
| multiply | 3 elements | 230.3 | 142.7 | 1.61× faster |
| concatenate | 3 elements | 403.5 | 249.8 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,113.0 | 1,308.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,824.0 | 2,365.0 | 1.62× faster |
| Array method: flatten | 3 elements | 167.4 | 103.5 | 1.62× faster |
| integer remainder | 1,024 elements, int64 | 1,501.3 | 928.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,602.0 | 5,932.0 | 1.62× faster |
| iterable | 1,024 elements | 99.1 | 61.2 | 1.62× faster |
| Array method: copy | 3 elements | 166.2 | 102.6 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,363.0 | 1,458.0 | 1.62× faster |
| Output reuse: left shift | 512 × 3, int64 | 778.6 | 480.3 | 1.62× faster |
| add | 3 elements | 232.4 | 143.3 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,307.0 | 805.0 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,307.0 | 805.0 | 1.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,307.0 | 804.5 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,307.0 | 804.5 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,308.0 | 805.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,308.0 | 805.0 | 1.62× faster |
| operator.divmod | 1,024 elements | 1,813.5 | 1,116.1 | 1.62× faster |
| array split | 3 elements | 3,567.4 | 2,195.3 | 1.63× faster |
| left shift | 1,024 elements | 489.9 | 301.4 | 1.63× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,614.0 | 1,608.0 | 1.63× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,307.0 | 804.0 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,306.0 | 803.0 | 1.63× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,991.7 | 4,297.1 | 1.63× faster |
| atleast 2d | 3 elements | 349.9 | 214.9 | 1.63× faster |
| around.decimals | 1,024 elements | 2,002.6 | 1,225.6 | 1.63× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,273.0 | 2,614.0 | 1.63× faster |
| flip | 3 elements | 348.9 | 213.4 | 1.63× faster |
| frombuffer | 3 elements | 191.1 | 116.8 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,808.0 | 1,105.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,619.5 | 2,212.0 | 1.64× faster |
| Array method: astype | 1,024 elements | 439.8 | 268.2 | 1.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,313.0 | 1,408.0 | 1.64× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 465.1 | 283.1 | 1.64× faster |
| integer add | 1,024 elements, int64 | 432.0 | 262.7 | 1.64× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 515.6 | 313.4 | 1.65× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,538.2 | 934.7 | 1.65× faster |
| atleast 1d | 1,024 elements | 209.8 | 127.4 | 1.65× faster |
| Output reuse: abs | 8 × 3, float64 | 283.1 | 171.9 | 1.65× faster |
| Output reuse: floor | 8 × 3, float64 | 283.1 | 171.9 | 1.65× faster |
| Output reuse: ceil | 8 × 3, float64 | 283.1 | 171.9 | 1.65× faster |
| Output reuse: isinf | 8 × 3, float64 | 283.1 | 171.9 | 1.65× faster |
| Output reuse: isfinite | 8 × 3, float64 | 283.1 | 171.9 | 1.65× faster |
| Output reuse: signbit | 8 × 3, float64 | 283.1 | 171.9 | 1.65× faster |
| Output reuse: invert | 8 × 3, int64 | 283.1 | 171.9 | 1.65× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,408.0 | 854.5 | 1.65× faster |
| Output reuse: positive | 8 × 3, float64 | 283.1 | 171.8 | 1.65× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,818.0 | 1,710.0 | 1.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,128.0 | 3,717.0 | 1.65× faster |
| Output reuse: invert | 512 × 3, int64 | 616.8 | 374.1 | 1.65× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,067.0 | 1,860.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,318.0 | 2,011.0 | 1.65× faster |
| fromiter | 3 elements | 366.0 | 221.8 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,317.1 | 1,402.4 | 1.65× faster |
| integer divmod | 1,024 elements, int64 | 1,793.3 | 1,084.9 | 1.65× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,348.4 | 815.1 | 1.65× faster |
| array split | 1,024 elements | 3,803.6 | 2,297.4 | 1.66× faster |
| Output reuse: sign | 8 × 3, float64 | 293.2 | 176.9 | 1.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,421.0 | 2,063.0 | 1.66× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 369.0 | 222.5 | 1.66× faster |
| atleast 1d | 3 elements | 210.8 | 126.9 | 1.66× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,014.0 | 1,810.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,509.0 | 906.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,006.0 | 604.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,006.0 | 604.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,006.0 | 604.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,006.0 | 604.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,006.0 | 604.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,006.0 | 604.0 | 1.67× faster |
| remainder | 3 elements | 235.7 | 141.5 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,513.0 | 1,508.5 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,258.0 | 755.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,016.0 | 1,810.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,522.0 | 2,113.0 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 252.8 | 151.6 | 1.67× faster |
| in-place right shift | 3 elements | 1,011.0 | 606.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 396.2 | 237.2 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 395.3 | 236.6 | 1.67× faster |
| Array method: copy | 1,024 elements | 313.4 | 187.4 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 398.3 | 238.1 | 1.67× faster |
| integer subtract | 1,024 elements, int64 | 429.8 | 256.8 | 1.67× faster |
| vecdot | 1,024 elements | 753.3 | 450.0 | 1.67× faster |
| integer multiply | 1,024 elements, int64 | 573.9 | 342.8 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,113.0 | 1,258.0 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 401.3 | 238.8 | 1.68× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,599.7 | 3,330.7 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,720.0 | 2,212.0 | 1.68× faster |
| logical not | 1,024 elements | 644.7 | 383.0 | 1.68× faster |
| bitwise xor | 1,024 elements | 451.9 | 268.3 | 1.68× faster |
| Output reuse: take | 8 × 3, float64 | 970.7 | 576.3 | 1.68× faster |
| indices | 32 × 32 | 2,127.5 | 1,262.5 | 1.69× faster |
| exp | 3 elements | 208.8 | 123.9 | 1.69× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 596.5 | 353.9 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,716.5 | 1,610.0 | 1.69× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 546.0 | 323.6 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,717.0 | 1,610.0 | 1.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 273.0 | 161.7 | 1.69× faster |
| greater equal | 1,024 elements | 391.8 | 232.0 | 1.69× faster |
| Arguments: empty like shape | 512 × 3, float64 | 359.0 | 212.3 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,213.0 | 1,308.0 | 1.69× faster |
| sqrt out | 8 elements | 281.5 | 165.9 | 1.70× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,690.5 | 996.2 | 1.70× faster |
| Output reuse: negative | 8 × 3, float64 | 283.1 | 166.8 | 1.70× faster |
| bitwise or | 1,024 elements | 457.8 | 269.3 | 1.70× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,711.0 | 1,006.0 | 1.70× faster |
| bitwise and | 1,024 elements | 456.8 | 268.3 | 1.70× faster |
| Output reuse: fmax | 512 × 3, float64 | 869.5 | 510.6 | 1.70× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,629.0 | 2,717.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,314.5 | 1,358.0 | 1.70× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,629.0 | 2,716.0 | 1.70× faster |
| sign | 1,024 elements | 668.9 | 392.2 | 1.71× faster |
| Output reuse: isnan | 8 × 3, float64 | 293.2 | 171.9 | 1.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 1,709.5 | 1.71× faster |
| copysign | 1,024 elements | 672.9 | 394.4 | 1.71× faster |
| log10 | 3 elements | 224.0 | 130.9 | 1.71× faster |
| arcsinh | 3 elements | 243.2 | 142.1 | 1.71× faster |
| integer absolute | 1,024 elements, int64 | 412.4 | 240.9 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,213.0 | 708.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,208.0 | 705.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,208.0 | 705.0 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,619.5 | 2,112.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,830.0 | 2,818.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,415.0 | 1,409.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,415.0 | 1,409.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,213.5 | 708.0 | 1.71× faster |
| Arguments: take wrap | 8 × 3, float64 | 728.0 | 424.7 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,207.0 | 704.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,620.0 | 2,111.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,207.5 | 704.0 | 1.72× faster |
| Output reuse: right shift | 512 × 3, int64 | 824.0 | 480.3 | 1.72× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,208.0 | 704.0 | 1.72× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,208.0 | 704.0 | 1.72× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,208.0 | 704.0 | 1.72× faster |
| not equal | 1,024 elements | 411.6 | 239.8 | 1.72× faster |
| Arguments: bincount weights | 8 elements | 434.7 | 252.8 | 1.72× faster |
| Output reuse: power | 8 × 3, float64 | 530.8 | 308.4 | 1.72× faster |
| integer abs | 1,024 elements, int64 | 408.7 | 237.4 | 1.72× faster |
| 3D vector component-wise multiplication | pre-existing rows | 243.9 | 141.6 | 1.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,117.0 | 1,809.0 | 1.72× faster |
| random.uniform | 1,024 elements | 4,425.5 | 2,568.1 | 1.72× faster |
| integer not equal | 1,024 elements, int64 | 405.9 | 235.5 | 1.72× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 505.5 | 293.2 | 1.72× faster |
| prod | 1,024 elements | 1,929.8 | 1,118.9 | 1.72× faster |
| arctan | 3 elements | 217.4 | 125.9 | 1.73× faster |
| 2D vector component-wise multiplication | pre-existing rows | 242.9 | 140.5 | 1.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,614.5 | 1,508.0 | 1.73× faster |
| copysign | 3 elements | 263.9 | 152.2 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 461.2 | 265.9 | 1.73× faster |
| operator.xor | 1,024 elements | 458.2 | 264.1 | 1.73× faster |
| logical or | 3 elements | 231.5 | 133.4 | 1.74× faster |
| operator.left shift | 1,024 elements | 520.3 | 299.8 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,315.0 | 1,909.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,318.0 | 1,910.0 | 1.74× faster |
| log2 | 3 elements | 218.9 | 125.9 | 1.74× faster |
| 2D vector subtraction | pre-existing rows | 242.6 | 139.5 | 1.74× faster |
| floor divide | 3 elements | 237.8 | 136.7 | 1.74× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.2 | 273.0 | 1.74× faster |
| invert | 1,024 elements | 419.2 | 240.8 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 452.9 | 260.0 | 1.74× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,715.0 | 1,558.5 | 1.74× faster |
| Output reuse: equal | 512 × 3, float64 | 546.0 | 313.4 | 1.74× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,406.0 | 804.0 | 1.75× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,407.0 | 804.5 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,408.0 | 805.0 | 1.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,408.0 | 805.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,408.0 | 805.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,113.0 | 1,208.0 | 1.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,056.5 | 604.0 | 1.75× faster |
| Output reuse: isnan | 512 × 3, float64 | 495.4 | 283.2 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,408.5 | 805.0 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 283.1 | 161.8 | 1.75× faster |
| 3D vector subtraction | pre-existing rows | 245.7 | 140.4 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,409.0 | 805.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,409.0 | 805.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,409.0 | 805.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,409.0 | 805.0 | 1.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,409.0 | 805.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,409.0 | 805.0 | 1.75× faster |
| arcsin | 3 elements | 226.5 | 129.4 | 1.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,111.0 | 1,206.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,113.0 | 1,207.0 | 1.75× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,406.0 | 803.0 | 1.75× faster |
| 3D vector addition | pre-existing rows | 244.1 | 139.4 | 1.75× faster |
| signbit | 3 elements | 213.4 | 121.8 | 1.75× faster |
| 2D vector addition | pre-existing rows | 242.1 | 138.1 | 1.75× faster |
| bitwise not | 1,024 elements | 415.7 | 237.0 | 1.75× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.3 | 540.9 | 1.76× faster |
| Output reuse: fabs | 8 × 3, float64 | 293.2 | 166.8 | 1.76× faster |
| Output reuse: vecdot | 8 × 3, float64 | 515.6 | 293.2 | 1.76× faster |
| log | 3 elements | 218.9 | 124.4 | 1.76× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,212.0 | 1,257.0 | 1.76× faster |
| Array method: all | 1,024 elements | 732.2 | 415.7 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 592.4 | 336.3 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 374.0 | 212.3 | 1.76× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 311.0 | 176.5 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,368.0 | 1,910.0 | 1.76× faster |
| atleast 2d | 1,024 elements | 347.8 | 197.2 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,017.0 | 1,710.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,019.0 | 1,710.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,019.0 | 1,710.0 | 1.77× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,664.5 | 1,508.0 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,927.0 | 2,220.1 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,314.0 | 1,308.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,314.5 | 1,308.0 | 1.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,228.5 | 3,516.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,921.0 | 2,212.0 | 1.77× faster |
| Output reuse: floor divide | 8 × 3, float64 | 475.2 | 267.9 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,569.5 | 2,011.0 | 1.77× faster |
| log1p | 3 elements | 232.6 | 131.0 | 1.78× faster |
| integer operator.equal | 1,024 elements, int64 | 424.0 | 238.6 | 1.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,830.0 | 2,716.5 | 1.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 8,949.0 | 5,027.0 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 415.5 | 233.4 | 1.78× faster |
| integer operator.add | 1,024 elements, int64 | 460.6 | 258.7 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,367.0 | 6,937.0 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,513.0 | 1,408.0 | 1.78× faster |
| Arguments: take clip | 512 × 3, float64 | 1,931.0 | 1,081.9 | 1.78× faster |
| isfinite | 3 elements | 218.9 | 122.4 | 1.79× faster |
| integer mod | 1,024 elements, int64 | 1,633.6 | 912.8 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,417.5 | 6,937.9 | 1.79× faster |
| argmin | 1,024 elements | 901.5 | 502.6 | 1.79× faster |
| integer greater equal | 1,024 elements, int64 | 404.0 | 225.2 | 1.79× faster |
| float64 | scalar 1,024 | 126.4 | 70.3 | 1.80× faster |
| integer maximum | 1,024 elements, int64 | 418.6 | 232.8 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,715.0 | 1,509.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,619.0 | 2,011.0 | 1.80× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,049.0 | 5,027.0 | 1.80× faster |
| in-place floor divide | 1,024 elements | 1,820.0 | 1,011.0 | 1.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,715.0 | 1,508.0 | 1.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,715.0 | 1,508.0 | 1.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,715.0 | 1,508.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,715.0 | 1,508.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,617.0 | 2,009.0 | 1.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,810.0 | 1,005.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,812.0 | 1,006.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,530.0 | 3,066.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,726.0 | 2,615.0 | 1.81× faster |
| logical xor | 3 elements | 227.4 | 125.6 | 1.81× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 478.1 | 263.9 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,915.0 | 1,609.0 | 1.81× faster |
| fmax | 3 elements | 243.7 | 134.5 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,954.0 | 5,480.0 | 1.82× faster |
| integer equal | 1,024 elements, int64 | 407.5 | 224.3 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,019.0 | 1,660.5 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,022.0 | 2,212.0 | 1.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,564.0 | 1,408.0 | 1.82× faster |
| integer operator.absolute | 1,024 elements, int64 | 427.9 | 234.9 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,351.0 | 5,128.0 | 1.82× faster |
| true divide | 3 elements | 223.2 | 122.3 | 1.83× faster |
| copy | 1,024 elements | 437.3 | 239.1 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,212.0 | 1,207.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,107.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,107.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,107.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,107.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,107.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,107.0 | 604.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,107.0 | 604.0 | 1.83× faster |
| divide | 3 elements | 223.0 | 121.6 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,211.9 | 1,206.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,212.0 | 1,206.0 | 1.83× faster |
| signbit | 1,024 elements | 325.6 | 177.5 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,809.0 | 5,881.5 | 1.84× faster |
| arctan2 | 3 elements | 244.2 | 132.4 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,759.0 | 5,832.0 | 1.84× faster |
| logical or | 1,024 elements | 677.3 | 366.9 | 1.85× faster |
| unique: return counts | 512 elements | 6,213.6 | 3,365.9 | 1.85× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,415.0 | 1,308.0 | 1.85× faster |
| Output reuse: divide | 512 × 3, float64 | 738.1 | 399.4 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,720.0 | 2,011.0 | 1.85× faster |
| ndim | 1,024 elements | 162.8 | 88.0 | 1.85× faster |
| empty like | 3 elements | 180.0 | 97.1 | 1.85× faster |
| size | 3 elements | 172.4 | 93.0 | 1.85× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,306.0 | 703.5 | 1.86× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,614.0 | 1,408.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,921.0 | 2,111.0 | 1.86× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,306.0 | 703.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,715.0 | 1,458.0 | 1.86× faster |
| integer operator.invert | 1,024 elements, int64 | 446.6 | 239.1 | 1.87× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,103.1 | 1,122.3 | 1.87× faster |
| bitwise invert | 1,024 elements | 457.0 | 243.4 | 1.88× faster |
| Output reuse: left shift | 8 × 3, int64 | 475.2 | 252.8 | 1.88× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,274.0 | 677.4 | 1.88× faster |
| operator.divmod | 3 elements | 534.4 | 283.7 | 1.88× faster |
| integer divmod | 3 elements, int64 | 510.3 | 270.6 | 1.89× faster |
| sinh | 3 elements | 225.0 | 119.3 | 1.89× faster |
| split | 1,024 elements | 4,572.1 | 2,418.2 | 1.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,664.5 | 1,408.0 | 1.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,076.7 | 568.5 | 1.89× faster |
| frombuffer | 1,024 elements | 191.6 | 101.1 | 1.90× faster |
| integer greater equal | 3 elements, int64 | 231.1 | 121.9 | 1.90× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,037.4 | 1,071.7 | 1.90× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,911.0 | 1,005.0 | 1.90× faster |
| Array method: astype | 3 elements | 212.5 | 111.3 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,112.0 | 1,106.0 | 1.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,100.6 | 7,906.8 | 1.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,212.0 | 1,156.0 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,312.0 | 1,207.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,157.0 | 604.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,157.0 | 604.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,313.0 | 1,207.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,313.0 | 1,206.5 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 485.3 | 252.8 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,006.3 | 523.3 | 1.92× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.8 | 239.5 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,276.4 | 663.2 | 1.92× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,802.7 | 14,429.6 | 1.93× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,716.0 | 1,409.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,714.5 | 1,408.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,715.0 | 1,408.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,715.0 | 1,408.0 | 1.93× faster |
| empty like | 1,024 elements | 189.6 | 98.1 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,916.0 | 1,508.0 | 1.93× faster |
| diagonal | 32 × 32 | 503.1 | 259.9 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 606.7 | 313.4 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 1,285.4 | 663.4 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,220.0 | 1,660.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,324.0 | 2,212.0 | 1.95× faster |
| sum method: out | 8 × 4 × 3, float64 | 905.7 | 462.9 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,301.4 | 665.0 | 1.96× faster |
| hypot | 3 elements | 229.6 | 117.3 | 1.96× faster |
| less equal | 3 elements | 235.1 | 119.9 | 1.96× faster |
| fabs | 3 elements | 233.1 | 118.8 | 1.96× faster |
| integer floor divide | 3 elements, int64 | 225.1 | 114.7 | 1.96× faster |
| interp.periodic | 1,024 elements | 21,203.9 | 10,788.3 | 1.97× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,324.4 | 672.4 | 1.97× faster |
| Array protocol: pickle | 3 int64 elements | 3,556.1 | 1,805.0 | 1.97× faster |
| integer pow | 3 elements, int64 | 225.2 | 114.3 | 1.97× faster |
| integer power | 3 elements, int64 | 224.5 | 113.9 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,546.0 | 4,324.0 | 1.98× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,622.8 | 819.0 | 1.98× faster |
| ndim | 3 elements | 162.3 | 81.9 | 1.98× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,681.1 | 14,468.6 | 1.98× faster |
| minimum | 3 elements | 234.7 | 118.0 | 1.99× faster |
| logical and | 3 elements | 233.6 | 117.4 | 1.99× faster |
| maximum | 3 elements | 232.5 | 116.8 | 1.99× faster |
| integer true divide | 1,024 elements, int64 | 1,087.4 | 546.2 | 1.99× faster |
| left shift | 3 elements | 228.0 | 114.5 | 1.99× faster |
| integer less | 3 elements, int64 | 229.1 | 114.8 | 2.00× faster |
| ceil | 3 elements | 205.2 | 102.8 | 2.00× faster |
| equal | 3 elements | 231.8 | 116.1 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,616.0 | 1,309.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,207.5 | 604.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,815.0 | 1,408.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 626.9 | 313.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,614.0 | 1,307.1 | 2.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,011.0 | 1,005.5 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,614.0 | 1,307.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,212.0 | 1,106.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,816.0 | 1,408.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,238.5 | 3,119.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,616.5 | 1,308.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,614.5 | 1,307.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,625.0 | 2,312.0 | 2.00× faster |
| Output reuse: divide | 8 × 3, float64 | 404.5 | 202.2 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,419.0 | 1,709.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,419.0 | 1,709.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,313.0 | 1,156.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,013.0 | 1,006.0 | 2.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,011.0 | 1,005.0 | 2.00× faster |
| bitwise xor | 3 elements | 227.8 | 113.5 | 2.01× faster |
| linalg.norm | 1,024 elements | 1,050.1 | 523.1 | 2.01× faster |
| floor | 3 elements | 208.7 | 103.8 | 2.01× faster |
| integer less equal | 3 elements, int64 | 228.9 | 113.7 | 2.01× faster |
| size | 1,024 elements | 179.5 | 89.0 | 2.02× faster |
| isscalar | 1,024 elements | 479.8 | 237.6 | 2.02× faster |
| not equal | 3 elements | 233.5 | 115.4 | 2.02× faster |
| integer not equal | 3 elements, int64 | 225.6 | 111.4 | 2.03× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 389.3 | 192.1 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,670.0 | 1,810.0 | 2.03× faster |
| greater equal | 3 elements | 235.4 | 116.0 | 2.03× faster |
| integer greater | 3 elements, int64 | 231.0 | 113.8 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,270.0 | 1,610.0 | 2.03× faster |
| Output reuse: greater equal | 512 × 3, float64 | 637.0 | 313.4 | 2.03× faster |
| bitwise and | 3 elements | 233.2 | 114.7 | 2.03× faster |
| less | 3 elements | 234.7 | 115.4 | 2.03× faster |
| diagonal | 1 × 3 | 501.0 | 246.2 | 2.03× faster |
| bitwise or | 3 elements | 232.3 | 114.1 | 2.04× faster |
| Arguments: reshape copy | 512 × 3, float64 | 950.4 | 465.1 | 2.04× faster |
| integer equal | 3 elements, int64 | 229.5 | 112.2 | 2.05× faster |
| greater | 3 elements | 233.3 | 114.0 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 374.1 | 182.0 | 2.06× faster |
| sin | 3 elements | 211.8 | 102.9 | 2.06× faster |
| 3D vector component-wise division | pre-existing rows | 239.0 | 115.9 | 2.06× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,318.0 | 1,609.0 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,430.0 | 3,114.0 | 2.06× faster |
| cos | 3 elements | 209.4 | 101.4 | 2.07× faster |
| tan | 3 elements | 211.6 | 102.4 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,918.0 | 1,409.0 | 2.07× faster |
| isnan | 3 elements | 212.9 | 102.6 | 2.08× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,712.0 | 1,306.0 | 2.08× faster |
| integer remainder | 3 elements, int64 | 224.3 | 108.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,715.0 | 1,307.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,715.0 | 1,307.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,715.0 | 1,307.0 | 2.08× faster |
| integer positive | 3 elements, int64 | 206.3 | 99.3 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,373.0 | 6,435.0 | 2.08× faster |
| split | 3 elements | 3,959.3 | 1,904.1 | 2.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,171.5 | 6,334.0 | 2.08× faster |
| integer add | 3 elements, int64 | 225.7 | 108.5 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,514.0 | 1,207.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,514.0 | 1,207.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,514.0 | 1,207.0 | 2.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,514.0 | 1,206.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,514.0 | 1,206.0 | 2.08× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 966.0 | 462.9 | 2.09× faster |
| isinf | 3 elements | 216.4 | 103.6 | 2.09× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,016.5 | 14,369.3 | 2.09× faster |
| integer mod | 3 elements, int64 | 226.8 | 108.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,313.0 | 1,106.0 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 240.1 | 114.8 | 2.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,473.5 | 6,435.0 | 2.09× faster |
| positive | 3 elements | 205.6 | 97.9 | 2.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,113.0 | 1,006.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,111.0 | 1,005.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,112.0 | 1,005.0 | 2.10× faster |
| integer minimum | 3 elements, int64 | 218.0 | 103.7 | 2.10× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,117.1 | 14,313.9 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.4 | 192.2 | 2.10× faster |
| Output reuse: minimum | 8 × 3, float64 | 404.4 | 192.2 | 2.10× faster |
| Output reuse: maximum | 8 × 3, float64 | 404.5 | 192.2 | 2.10× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.4 | 192.1 | 2.11× faster |
| Output reuse: add | 8 × 3, float64 | 404.4 | 192.1 | 2.11× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.4 | 192.1 | 2.11× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.4 | 192.1 | 2.11× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.5 | 192.1 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,910.0 | 905.0 | 2.11× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,911.0 | 904.5 | 2.11× faster |
| integer multiply | 3 elements, int64 | 226.6 | 107.2 | 2.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,620.0 | 1,710.0 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,658.0 | 5,028.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,221.5 | 6,233.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,457.0 | 4,927.0 | 2.12× faster |
| integer divide | 1,024 elements, int64 | 1,160.0 | 546.0 | 2.12× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,419.0 | 1,609.0 | 2.12× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,419.0 | 1,608.0 | 2.13× faster |
| integer subtract | 3 elements, int64 | 243.6 | 114.3 | 2.13× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 409.5 | 192.1 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,218.0 | 1,508.0 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,218.0 | 1,508.0 | 2.13× faster |
| bitwise not | 3 elements | 199.1 | 93.2 | 2.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 475.2 | 222.4 | 2.14× faster |
| arange | 3 elements | 270.3 | 126.3 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,357.0 | 4,827.0 | 2.15× faster |
| bitwise invert | 3 elements | 202.5 | 94.3 | 2.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,667.0 | 1,707.0 | 2.15× faster |
| sign | 3 elements | 209.7 | 97.6 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,162.0 | 1,006.0 | 2.15× faster |
| invert | 3 elements | 205.1 | 95.3 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,815.0 | 1,307.0 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 241.7 | 112.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,123.0 | 1,910.5 | 2.16× faster |
| integer maximum | 3 elements, int64 | 227.3 | 105.3 | 2.16× faster |
| integer negative | 3 elements, int64 | 206.0 | 95.4 | 2.16× faster |
| Output reuse: right shift | 8 × 3, int64 | 545.9 | 252.8 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,715.0 | 1,257.0 | 2.16× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,715.0 | 1,257.0 | 2.16× faster |
| right shift | 3 elements | 222.6 | 102.8 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,614.0 | 1,207.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,614.0 | 1,207.0 | 2.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 394.3 | 182.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,615.0 | 1,207.0 | 2.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,614.0 | 1,206.5 | 2.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,961.0 | 905.0 | 2.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,961.0 | 905.0 | 2.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,961.0 | 905.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,614.0 | 1,206.0 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,614.0 | 1,206.0 | 2.17× faster |
| logical not | 3 elements | 208.3 | 96.1 | 2.17× faster |
| bool | scalar 3 | 161.3 | 74.3 | 2.17× faster |
| Output reuse: take | 512 × 3, float64 | 1,946.3 | 894.9 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,717.0 | 1,707.0 | 2.18× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,182.5 | 542.6 | 2.18× faster |
| sqrt | 3 elements | 201.6 | 92.2 | 2.19× faster |
| operator.floordiv | 3 elements | 243.0 | 111.1 | 2.19× faster |
| integer operator.less | 3 elements, int64 | 247.3 | 112.8 | 2.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 253.1 | 115.2 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,212.0 | 1,006.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,530.0 | 2,514.0 | 2.20× faster |
| integer absolute | 3 elements, int64 | 204.7 | 93.0 | 2.20× faster |
| integer operator.less equal | 3 elements, int64 | 249.2 | 113.1 | 2.20× faster |
| integer operator.greater | 3 elements, int64 | 249.3 | 113.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,665.0 | 1,207.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,223.0 | 1,910.0 | 2.21× faster |
| column stack | 1,024 elements | 1,621.9 | 733.1 | 2.21× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,880.6 | 849.3 | 2.21× faster |
| operator.right shift | 3 elements | 250.3 | 112.9 | 2.22× faster |
| integer operator.greater equal | 3 elements, int64 | 249.9 | 112.7 | 2.22× faster |
| integer abs | 3 elements, int64 | 206.2 | 92.9 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,010.5 | 905.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,011.0 | 905.0 | 2.22× faster |
| integer operator.bitwise and | 3 elements, int64 | 251.8 | 113.2 | 2.22× faster |
| arccos | 3 elements | 214.5 | 96.4 | 2.23× faster |
| operator.left shift | 3 elements | 252.8 | 113.3 | 2.23× faster |
| Output reuse: round | 8 × 3, float64 | 677.4 | 303.3 | 2.23× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,910.0 | 854.5 | 2.24× faster |
| expm1 | 3 elements | 244.2 | 109.2 | 2.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,911.0 | 854.5 | 2.24× faster |
| operator.xor | 3 elements | 248.2 | 110.9 | 2.24× faster |
| abs | 3 elements | 199.3 | 88.9 | 2.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,810.0 | 805.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,810.0 | 805.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,810.0 | 805.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,714.5 | 1,207.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,715.0 | 1,207.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,715.0 | 1,207.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,715.0 | 1,207.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,811.5 | 805.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,811.5 | 805.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,812.0 | 805.0 | 2.25× faster |
| where | 1,024 elements | 1,023.5 | 454.7 | 2.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,810.0 | 804.0 | 2.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,810.0 | 804.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,810.0 | 804.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,810.0 | 804.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,810.0 | 804.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,810.0 | 804.0 | 2.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,810.0 | 804.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,620.0 | 1,608.0 | 2.25× faster |
| rint | 3 elements | 238.1 | 105.7 | 2.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,658.0 | 4,726.0 | 2.26× faster |
| isscalar | 3 elements | 504.1 | 223.5 | 2.26× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,678.4 | 743.1 | 2.26× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,614.0 | 1,156.0 | 2.26× faster |
| squeeze | 1 × 16 × 64 | 234.6 | 103.6 | 2.26× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,418.0 | 1,508.5 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 246.0 | 108.4 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,514.0 | 1,106.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,759.0 | 4,725.5 | 2.28× faster |
| negative | 3 elements | 206.1 | 90.5 | 2.28× faster |
| Output reuse: greater | 8 × 3, float64 | 414.5 | 182.0 | 2.28× faster |
| Output reuse: less | 8 × 3, float64 | 414.6 | 182.0 | 2.28× faster |
| 2D vector absolute value | pre-existing rows | 200.6 | 87.9 | 2.28× faster |
| bool | scalar 1,024 | 166.3 | 72.8 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,748.0 | 3,820.5 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,765.0 | 1,207.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,765.0 | 1,207.0 | 2.29× faster |
| Output reuse: stack | 512 × 3, float64 | 4,838.0 | 2,108.1 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,117.0 | 1,357.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,312.5 | 1,006.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,313.0 | 1,005.0 | 2.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,313.0 | 1,005.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,817.0 | 1,657.5 | 2.30× faster |
| fmin.different | 3 elements | 243.2 | 105.2 | 2.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,862.0 | 805.0 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,860.0 | 804.0 | 2.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,860.0 | 804.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,255.0 | 4,424.0 | 2.32× faster |
| result type | 1,024 elements | 155.8 | 67.2 | 2.32× faster |
| integer operator.subtract | 3 elements, int64 | 248.4 | 107.1 | 2.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,832.0 | 2,514.0 | 2.32× faster |
| vstack | 1,024 elements | 1,550.1 | 667.4 | 2.32× faster |
| integer operator.negative | 3 elements, int64 | 217.4 | 93.6 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 412.3 | 177.5 | 2.32× faster |
| result type | 3 elements | 156.5 | 67.3 | 2.33× faster |
| shape | 3 elements | 169.4 | 72.8 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,815.0 | 1,207.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,815.0 | 1,207.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,815.0 | 1,207.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,816.0 | 1,207.0 | 2.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,631.0 | 2,413.0 | 2.33× faster |
| diag | 3 elements | 686.6 | 294.2 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,223.0 | 1,809.5 | 2.33× faster |
| 2D vector unary plus | pre-existing rows | 219.3 | 93.9 | 2.34× faster |
| 3D vector unary plus | pre-existing rows | 218.8 | 93.6 | 2.34× faster |
| integer operator.add | 3 elements, int64 | 250.0 | 106.8 | 2.34× faster |
| Output reuse: less equal | 8 × 3, float64 | 414.6 | 177.0 | 2.34× faster |
| integer operator.positive | 3 elements, int64 | 222.1 | 94.6 | 2.35× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 359.5 | 153.0 | 2.35× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,354.7 | 576.3 | 2.35× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,010.5 | 854.5 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,011.0 | 854.5 | 2.35× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,614.0 | 1,106.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,614.5 | 1,106.0 | 2.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,614.5 | 1,106.0 | 2.36× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,062.8 | 870.4 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,910.0 | 805.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,910.0 | 805.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,910.0 | 805.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,910.0 | 805.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,910.0 | 805.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,910.0 | 805.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,910.0 | 805.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,910.0 | 805.0 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,910.0 | 805.0 | 2.37× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,910.0 | 805.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,910.0 | 805.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,910.0 | 805.0 | 2.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,910.5 | 805.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,910.5 | 805.0 | 2.37× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,911.0 | 805.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,911.0 | 805.0 | 2.37× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,911.0 | 805.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,911.0 | 805.0 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,911.0 | 805.0 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,910.0 | 804.5 | 2.37× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,910.0 | 804.5 | 2.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,910.0 | 804.5 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,909.0 | 804.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,909.0 | 804.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,909.0 | 804.0 | 2.37× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,909.0 | 804.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,910.5 | 804.5 | 2.37× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,912.0 | 805.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,911.0 | 804.5 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,911.0 | 804.5 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,911.0 | 804.5 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,911.0 | 804.5 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,910.0 | 804.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,910.0 | 804.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,910.0 | 804.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,910.0 | 804.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,909.0 | 803.5 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,910.5 | 804.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,911.0 | 804.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,911.0 | 804.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,911.0 | 804.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,911.0 | 804.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,911.0 | 804.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,911.0 | 804.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,911.0 | 804.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,911.0 | 804.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,911.0 | 804.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,911.0 | 804.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,911.0 | 804.0 | 2.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,982.5 | 2,514.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,117.0 | 1,307.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,117.0 | 1,307.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,117.0 | 1,307.0 | 2.38× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,496.4 | 626.9 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,413.0 | 1,006.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,413.0 | 1,006.0 | 2.40× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,413.0 | 1,005.0 | 2.40× faster |
| absolute | 3 elements | 213.3 | 88.8 | 2.40× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,498.2 | 623.4 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 224.8 | 93.5 | 2.40× faster |
| normalize | 1,024 elements | 2,130.0 | 885.4 | 2.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,535.5 | 2,714.0 | 2.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 414.5 | 171.9 | 2.41× faster |
| Output reuse: equal | 8 × 3, float64 | 414.6 | 171.9 | 2.41× faster |
| Output reuse: not equal | 8 × 3, float64 | 414.6 | 171.9 | 2.41× faster |
| integer operator.positive | 1,024 elements, int64 | 423.2 | 175.0 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 844.2 | 348.8 | 2.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,781.0 | 734.5 | 2.42× faster |
| Array method: min | 3 elements | 339.2 | 139.7 | 2.43× faster |
| repeat | 1,024 elements | 1,685.1 | 693.7 | 2.43× faster |
| copy | 3 elements | 313.5 | 128.9 | 2.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,961.0 | 805.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,960.5 | 804.5 | 2.44× faster |
| Array method: max | 3 elements | 345.0 | 141.5 | 2.44× faster |
| integer operator.absolute | 3 elements, int64 | 224.8 | 92.2 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,961.0 | 804.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,961.0 | 804.0 | 2.44× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,861.1 | 1,172.9 | 2.44× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,714.0 | 1,106.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,714.0 | 1,106.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,714.0 | 1,106.0 | 2.45× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,715.0 | 1,106.0 | 2.45× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,415.4 | 576.3 | 2.46× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 672.3 | 273.0 | 2.46× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,111.0 | 855.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,223.0 | 1,709.5 | 2.47× faster |
| 3D vector negation | pre-existing rows | 220.5 | 89.2 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,614.0 | 1,056.0 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,619.7 | 1,461.0 | 2.48× faster |
| unravel index | 3 elements | 509.1 | 205.3 | 2.48× faster |
| integer operator.not equal | 3 elements, int64 | 281.9 | 113.5 | 2.48× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,523.3 | 613.3 | 2.48× faster |
| 2D vector negation | pre-existing rows | 220.9 | 88.8 | 2.49× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,081.9 | 434.7 | 2.49× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,679.1 | 673.7 | 2.49× faster |
| transpose | 1 × 3 | 291.7 | 116.8 | 2.50× faster |
| Arguments: unique equal nan | 512 elements | 6,036.2 | 2,416.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,011.0 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,011.0 | 805.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,011.0 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,011.0 | 805.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,011.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,011.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,011.0 | 805.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,011.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,011.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,011.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,011.0 | 805.0 | 2.50× faster |
| integer operator.equal | 3 elements, int64 | 282.3 | 113.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,009.0 | 804.0 | 2.50× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,514.0 | 1,006.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,010.5 | 804.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,010.5 | 804.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,010.5 | 804.5 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,010.5 | 804.5 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,009.5 | 804.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,012.0 | 805.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,012.0 | 805.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,011.0 | 804.5 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,011.0 | 804.5 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,011.0 | 804.5 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,011.0 | 804.5 | 2.50× faster |
| Arguments: reshape copy | 8 × 3, float64 | 707.7 | 283.1 | 2.50× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,041.0 | 3,616.0 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,041.0 | 3,616.0 | 2.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,022.0 | 1,608.5 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,011.0 | 804.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,011.0 | 804.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,011.0 | 804.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,011.0 | 804.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,011.0 | 804.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,011.0 | 804.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,011.0 | 804.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,011.0 | 804.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,011.0 | 804.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,011.0 | 804.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,342.0 | 3,717.0 | 2.51× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,343.0 | 3,717.0 | 2.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,334.5 | 2,514.0 | 2.52× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,624.7 | 1,435.7 | 2.52× faster |
| 3D vector absolute value | pre-existing rows | 202.6 | 80.1 | 2.53× faster |
| squared distance | 1,024 elements | 1,120.4 | 440.4 | 2.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,896.8 | 744.6 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,564.0 | 1,006.0 | 2.55× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,312.0 | 905.0 | 2.55× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,313.0 | 905.0 | 2.56× faster |
| full | 1,024 elements | 617.8 | 241.7 | 2.56× faster |
| round.decimals | 3 elements | 1,496.0 | 584.5 | 2.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,435.0 | 2,513.5 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,435.0 | 2,513.0 | 2.56× faster |
| integer operator.multiply | 3 elements, int64 | 268.4 | 104.7 | 2.56× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,011.1 | 394.3 | 2.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,599.9 | 623.8 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,171.5 | 5,128.0 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,171.5 | 5,128.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,810.0 | 704.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,619.0 | 1,407.0 | 2.57× faster |
| intp | scalar 3 | 186.6 | 72.3 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,117.0 | 1,207.0 | 2.58× faster |
| column stack | 3 elements | 1,079.9 | 418.1 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,117.0 | 1,206.0 | 2.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,117.0 | 1,206.0 | 2.58× faster |
| searchsorted | 1,024 elements | 8,374.6 | 3,230.7 | 2.59× faster |
| array equiv | 1,024 elements | 1,234.7 | 475.8 | 2.59× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,620.1 | 623.8 | 2.60× faster |
| amin | 1,024 elements | 966.9 | 372.2 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,614.0 | 1,006.0 | 2.60× faster |
| unravel index | 1,024 elements | 1,740.7 | 669.9 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,615.0 | 1,006.0 | 2.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,614.0 | 1,005.5 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,614.0 | 1,005.0 | 2.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,886.8 | 724.5 | 2.60× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,127.0 | 432.7 | 2.60× faster |
| int64 | scalar 1,024 | 191.1 | 73.3 | 2.61× faster |
| Array method: prod | 3 elements | 386.3 | 148.1 | 2.61× faster |
| int64 | scalar 3 | 194.1 | 74.3 | 2.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,184.0 | 2,363.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,111.0 | 804.5 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,111.0 | 804.5 | 2.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,167.0 | 1,206.5 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,111.0 | 804.0 | 2.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,982.3 | 754.7 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,111.9 | 804.0 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,832.0 | 2,212.0 | 2.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,832.0 | 2,212.0 | 2.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,234.0 | 2,363.0 | 2.64× faster |
| intp | scalar 1,024 | 188.6 | 71.3 | 2.65× faster |
| eye | 32 × 32 | 863.0 | 325.1 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,217.0 | 1,207.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,217.0 | 1,207.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,217.0 | 1,207.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,218.0 | 1,207.0 | 2.67× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,218.0 | 1,207.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,217.0 | 1,206.5 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,217.0 | 1,206.5 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,217.0 | 1,206.5 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,415.0 | 905.5 | 2.67× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,335.0 | 2,363.0 | 2.68× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,966.0 | 1,106.0 | 2.68× faster |
| amax | 1,024 elements | 985.9 | 367.5 | 2.68× faster |
| Output reuse: positive | 512 × 3, float64 | 869.5 | 323.6 | 2.69× faster |
| diag | 32 elements | 927.8 | 344.8 | 2.69× faster |
| Output reuse: clip | 8 × 3, float64 | 1,253.7 | 465.1 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,233.5 | 2,312.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,715.0 | 1,005.5 | 2.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,452.8 | 1,274.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,910.0 | 704.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,910.0 | 704.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,911.0 | 704.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,911.0 | 704.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,909.0 | 703.0 | 2.72× faster |
| Arguments: index range | 512 × 3, float64 | 16,794.2 | 6,177.7 | 2.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,016.5 | 1,106.0 | 2.73× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,614.0 | 955.0 | 2.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,720.5 | 1,357.5 | 2.74× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,338.4 | 488.1 | 2.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,212.0 | 805.0 | 2.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,212.0 | 804.5 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,954.0 | 3,620.0 | 2.75× faster |
| frombuffer.offset | 3 elements | 362.0 | 130.9 | 2.77× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,092.0 | 394.3 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,620.0 | 1,307.0 | 2.77× faster |
| divmod | 3 elements | 511.8 | 184.1 | 2.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,921.0 | 1,408.0 | 2.78× faster |
| around.decimals | 3 elements | 1,512.2 | 542.5 | 2.79× faster |
| vstack | 3 elements | 1,176.5 | 420.7 | 2.80× faster |
| fliplr | 1,024 elements | 260.4 | 93.0 | 2.80× faster |
| array equal | 1,024 elements | 1,039.5 | 370.6 | 2.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,932.5 | 2,112.0 | 2.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,262.0 | 805.0 | 2.81× faster |
| eye | 2 × 2 | 656.3 | 233.1 | 2.82× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 249.8 | 88.7 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,117.0 | 1,106.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,117.0 | 1,106.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,117.0 | 1,106.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,117.0 | 1,106.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,117.0 | 1,106.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,117.0 | 1,106.0 | 2.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,530.5 | 1,960.5 | 2.82× faster |
| full like | 1,024 elements | 736.6 | 260.9 | 2.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,962.2 | 694.3 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,536.0 | 2,312.5 | 2.83× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,779.5 | 2,750.1 | 2.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,418.5 | 1,207.0 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,419.0 | 1,206.0 | 2.83× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,419.0 | 1,206.0 | 2.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,419.0 | 1,206.0 | 2.83× faster |
| trace | 32 × 32 | 712.4 | 250.8 | 2.84× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 546.0 | 192.1 | 2.84× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,092.0 | 384.2 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,720.0 | 1,307.0 | 2.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,731.0 | 2,011.0 | 2.85× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,010.5 | 704.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,032.5 | 2,112.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,011.0 | 704.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,011.0 | 704.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,011.0 | 704.0 | 2.86× faster |
| Arguments: interp period | 512 elements | 8,260.6 | 2,891.7 | 2.86× faster |
| shape | 1,024 elements | 185.0 | 64.7 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,167.0 | 1,106.0 | 2.86× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,636.0 | 2,313.0 | 2.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,636.0 | 2,312.5 | 2.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,631.0 | 1,961.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,312.0 | 805.0 | 2.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,313.0 | 805.0 | 2.87× faster |
| nonzero | 3 elements | 417.1 | 145.1 | 2.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,312.0 | 804.0 | 2.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,312.0 | 804.0 | 2.88× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,658.2 | 576.4 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,635.0 | 5,429.5 | 2.88× faster |
| reshape | 1,024 elements | 486.4 | 168.9 | 2.88× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,083.0 | 2,111.5 | 2.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,972.3 | 684.2 | 2.88× faster |
| nonzero | 1,024 elements | 1,983.4 | 687.6 | 2.88× faster |
| Array protocol: iter | 3 int64 elements | 404.9 | 140.3 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,614.5 | 905.0 | 2.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,916.0 | 1,006.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,832.0 | 2,011.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,916.0 | 1,005.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,916.0 | 1,005.0 | 2.90× faster |
| ones | 1,024 elements | 706.9 | 243.5 | 2.90× faster |
| where(condition): 2d | 512 × 2 | 4,065.3 | 1,398.7 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,217.0 | 1,106.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,473.0 | 4,625.0 | 2.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,519.0 | 1,207.0 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,820.5 | 1,307.0 | 2.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,820.5 | 1,307.0 | 2.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,821.0 | 1,307.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,911.0 | 653.5 | 2.92× faster |
| clip | 1,024 elements | 1,535.8 | 523.6 | 2.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,515.0 | 855.0 | 2.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,696.0 | 7,031.5 | 2.94× faster |
| random.randint | 1,024 elements | 8,421.4 | 2,860.3 | 2.94× faster |
| matmul | 1,024 elements | 763.8 | 259.2 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,932.0 | 2,011.0 | 2.95× faster |
| Output reuse: stack | 8 × 3, float64 | 1,612.7 | 546.0 | 2.95× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,610.0 | 543.4 | 2.96× faster |
| stack | 1,024 elements | 1,692.4 | 570.7 | 2.97× faster |
| array equiv | 3 elements | 1,005.1 | 338.7 | 2.97× faster |
| distance | 1,024 elements | 1,533.4 | 514.8 | 2.98× faster |
| around | 1,024 elements | 845.3 | 282.1 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,016.0 | 1,006.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,411.0 | 804.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,411.0 | 804.0 | 3.00× faster |
| Output reuse: argmax | 8 × 3, float64 | 697.7 | 232.6 | 3.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,921.0 | 1,307.0 | 3.00× faster |
| linspace: dtype=float64 | 512 samples | 2,898.0 | 966.0 | 3.00× faster |
| flatnonzero | 3 elements | 697.2 | 231.6 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,719.0 | 4,223.0 | 3.01× faster |
| Arguments: index range | 8 × 3, float64 | 1,283.9 | 424.7 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,770.0 | 4,223.0 | 3.02× faster |
| matmul | 3 elements | 415.8 | 137.3 | 3.03× faster |
| Arguments: index tuple | 8 × 3, float64 | 920.0 | 303.3 | 3.03× faster |
| Array protocol: iter | 1,024 int64 elements | 20,974.4 | 6,911.3 | 3.03× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,368.0 | 1,106.0 | 3.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,435.0 | 2,111.9 | 3.05× faster |
| fliplr | 3 elements | 278.1 | 91.0 | 3.06× faster |
| Array method: sum | 1,024 elements | 497.1 | 162.6 | 3.06× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,669.1 | 543.0 | 3.07× faster |
| Arguments: std ddof | 512 × 3, float64 | 12,895.1 | 4,190.9 | 3.08× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,183.0 | 384.3 | 3.08× faster |
| Array method: any | 3 elements | 781.6 | 253.8 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,717.0 | 1,205.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,720.5 | 1,206.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,418.0 | 1,106.0 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,419.0 | 1,106.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,419.0 | 1,106.0 | 3.09× faster |
| sort | 3 elements, non-monotonic | 519.2 | 167.9 | 3.09× faster |
| array equal | 3 elements | 741.7 | 239.6 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,631.0 | 1,810.0 | 3.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,881.7 | 603.7 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,512.0 | 804.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,511.0 | 803.5 | 3.13× faster |
| reshape | 3 elements | 479.3 | 153.2 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,938.0 | 2,212.0 | 3.14× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 429.4 | 136.9 | 3.14× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,212.0 | 704.0 | 3.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,318.0 | 1,056.0 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,811.2 | 573.5 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,731.0 | 1,810.0 | 3.17× faster |
| positive | 1,024 elements | 568.2 | 179.2 | 3.17× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,108.1 | 664.1 | 3.17× faster |
| transpose | 16 × 64 | 320.0 | 100.6 | 3.18× faster |
| Arguments: searchsorted right | 512 elements | 707.8 | 222.5 | 3.18× faster |
| Output reuse: argmin | 8 × 3, float64 | 707.8 | 222.5 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,519.0 | 1,106.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,519.0 | 1,106.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,519.5 | 1,106.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,519.5 | 1,106.0 | 3.18× faster |
| outer | 1,024 elements | 6,269.3 | 1,968.8 | 3.18× faster |
| Output reuse: sum | 512 × 3, float64 | 4,797.6 | 1,506.5 | 3.18× faster |
| Array protocol: repr | 1,024 int64 elements | 16,179.5 | 5,063.6 | 3.20× faster |
| nanmin | 1,024 elements, finite/NaN | 1,692.2 | 528.3 | 3.20× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,579.8 | 493.0 | 3.20× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,102.1 | 343.8 | 3.21× faster |
| broadcast arrays | 1,024 elements | 882.3 | 275.0 | 3.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,262.0 | 704.0 | 3.21× faster |
| diff | 1,024 elements | 1,581.5 | 490.9 | 3.22× faster |
| nanmax | 1,024 elements, finite/NaN | 1,704.9 | 528.3 | 3.23× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 717.8 | 222.4 | 3.23× faster |
| all | 1,024 elements | 1,233.2 | 382.0 | 3.23× faster |
| ravel multi index | 3 elements | 564.7 | 174.4 | 3.24× faster |
| linspace: dtype=int64 | 512 samples | 3,491.7 | 1,076.7 | 3.24× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,569.8 | 483.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,921.5 | 1,206.5 | 3.25× faster |
| count nonzero | 3 elements | 227.0 | 69.8 | 3.25× faster |
| stack | 3 elements | 1,229.6 | 378.0 | 3.25× faster |
| isneginf | 1,024 elements | 1,051.1 | 322.6 | 3.26× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 464.0 | 142.4 | 3.26× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 463.3 | 141.8 | 3.27× faster |
| trace | 1 × 3 | 708.8 | 215.4 | 3.29× faster |
| flatnonzero | 1,024 elements | 2,431.4 | 738.7 | 3.29× faster |
| Array method: any | 1,024 elements | 767.5 | 232.6 | 3.30× faster |
| frombuffer.offset | 1,024 elements | 369.1 | 111.7 | 3.30× faster |
| moveaxis | 16 × 64 | 1,881.3 | 567.3 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,340.0 | 2,212.0 | 3.32× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,372.9 | 1,314.4 | 3.33× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 472.5 | 141.9 | 3.33× faster |
| 2D vector addition | indexed row, tuple as right operand | 472.9 | 141.6 | 3.34× faster |
| ix  | 1,024 elements | 1,556.1 | 464.7 | 3.35× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 477.4 | 142.5 | 3.35× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,102.8 | 626.8 | 3.35× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 476.2 | 141.6 | 3.36× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 479.1 | 142.0 | 3.37× faster |
| Output reuse: std | 512 × 3, float64 | 14,347.3 | 4,251.7 | 3.37× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 483.7 | 143.2 | 3.38× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,423.5 | 1,309.4 | 3.38× faster |
| 2D vector addition | indexed row, tuple as left operand | 469.6 | 138.8 | 3.38× faster |
| moveaxis | 1 × 3 | 1,870.7 | 551.6 | 3.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,846.4 | 543.4 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,419.0 | 1,006.0 | 3.40× faster |
| cumprod | 1,024 elements | 3,831.4 | 1,125.1 | 3.41× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 489.4 | 143.3 | 3.42× faster |
| round | 1,024 elements | 818.2 | 239.5 | 3.42× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,498.1 | 437.4 | 3.43× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,468.0 | 1,011.1 | 3.43× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 494.2 | 143.6 | 3.44× faster |
| Arguments: std correction | 512 × 3, float64 | 14,180.5 | 4,074.7 | 3.48× faster |
| 3D vector addition | indexed row, tuple as left operand | 494.2 | 141.4 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,519.0 | 1,006.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,219.0 | 1,205.5 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,871.0 | 1,106.0 | 3.50× faster |
| 2D vector subtraction | existing row, tuple as left operand | 387.6 | 110.7 | 3.50× faster |
| Array method: sum | 3 elements | 349.4 | 99.5 | 3.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,299.3 | 654.1 | 3.52× faster |
| 2D vector addition | existing row, tuple as left operand | 376.6 | 107.0 | 3.52× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,423.2 | 4,089.8 | 3.53× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 380.8 | 107.4 | 3.55× faster |
| broadcast arrays | 3 elements | 877.2 | 247.2 | 3.55× faster |
| meshgrid | two 32-element vectors | 7,220.8 | 2,033.5 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 505.6 | 142.3 | 3.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,726.0 | 1,607.0 | 3.56× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,515.7 | 704.4 | 3.57× faster |
| Output reuse: radians | 512 × 3, float64 | 1,481.3 | 414.6 | 3.57× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,871.6 | 523.3 | 3.58× faster |
| identity | 32 × 32 | 1,253.4 | 350.4 | 3.58× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,418.0 | 955.0 | 3.58× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 377.0 | 105.2 | 3.58× faster |
| ones like | 1,024 elements | 877.2 | 244.7 | 3.58× faster |
| dot | 1,024 elements | 679.5 | 189.3 | 3.59× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,224.1 | 616.8 | 3.61× faster |
| integer true divide | 3 elements, int64 | 496.8 | 137.4 | 3.62× faster |
| diff | 3 elements | 1,279.7 | 353.9 | 3.62× faster |
| vecdot | 3 elements | 353.4 | 97.6 | 3.62× faster |
| take | 3 elements | 638.1 | 175.9 | 3.63× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,022.0 | 1,106.0 | 3.64× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,233.5 | 338.7 | 3.64× faster |
| rollaxis | 16 × 64 | 491.9 | 135.0 | 3.64× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,578.6 | 432.3 | 3.65× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,210.0 | 603.0 | 3.67× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,223.5 | 333.7 | 3.67× faster |
| rollaxis | 1 × 3 | 495.0 | 135.0 | 3.67× faster |
| integer operator.matmul | 3 elements, int64 | 461.5 | 125.8 | 3.67× faster |
| linspace: retstep=True | 512 samples | 2,696.7 | 734.6 | 3.67× faster |
| radians | 1,024 elements | 1,021.9 | 277.8 | 3.68× faster |
| deg2rad | 1,024 elements | 1,020.2 | 276.9 | 3.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,519.0 | 955.0 | 3.68× faster |
| where | 3 elements | 460.6 | 124.9 | 3.69× faster |
| ix  | 3 elements | 1,562.6 | 422.5 | 3.70× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 396.5 | 107.1 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,129.5 | 845.3 | 3.70× faster |
| zeros like: dtype=bool | 8 elements | 714.4 | 191.2 | 3.74× faster |
| expand dims | 1,024 elements | 1,108.8 | 295.8 | 3.75× faster |
| 3D vector addition | existing row, tuple as left operand | 399.6 | 106.6 | 3.75× faster |
| 3D vector addition | indexed row, tuple as right operand | 531.2 | 141.7 | 3.75× faster |
| Arguments: full like shape | 8 × 3, float64 | 909.9 | 242.6 | 3.75× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 381.0 | 101.3 | 3.76× faster |
| operator.matmul | 1,024 elements | 752.3 | 199.7 | 3.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 394.6 | 104.6 | 3.77× faster |
| squared length | 1,024 elements | 707.5 | 187.5 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,418.5 | 905.0 | 3.78× faster |
| broadcast shapes | 3 elements | 844.3 | 221.9 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,223.0 | 1,106.0 | 3.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 402.0 | 105.2 | 3.82× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 407.1 | 106.4 | 3.83× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,435.1 | 633.9 | 3.84× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.7 | 137.7 | 3.85× faster |
| Output reuse: mean | 512 × 3, float64 | 5,768.3 | 1,496.5 | 3.85× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 920.0 | 237.6 | 3.87× faster |
| hstack | 1,024 elements | 1,306.1 | 337.1 | 3.87× faster |
| inner | 1,024 elements | 771.5 | 198.7 | 3.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,519.0 | 905.0 | 3.89× faster |
| integer divide | 3 elements, int64 | 495.0 | 127.2 | 3.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 413.6 | 105.2 | 3.93× faster |
| broadcast shapes | 1,024 elements | 810.5 | 205.8 | 3.94× faster |
| zeros like: dtype=float | 8 elements | 714.4 | 181.1 | 3.94× faster |
| zeros like: dtype=int | 8 elements | 714.5 | 181.1 | 3.95× faster |
| isposinf | 1,024 elements | 1,285.2 | 324.6 | 3.96× faster |
| Array method: all | 3 elements | 572.6 | 143.6 | 3.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 420.6 | 105.4 | 3.99× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.1 | 232.6 | 4.00× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,797.6 | 1,198.1 | 4.00× faster |
| random.rand | 3 elements | 431.6 | 107.5 | 4.01× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,137.5 | 283.1 | 4.02× faster |
| zeros like: dtype=bool | 512 elements | 769.8 | 191.2 | 4.03× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,084.4 | 1,011.1 | 4.04× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,032.6 | 503.1 | 4.04× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,595.4 | 1,132.4 | 4.06× faster |
| Arguments: var correction | 512 × 3, float64 | 13,937.8 | 3,432.7 | 4.06× faster |
| repeat | 3 elements | 575.9 | 141.6 | 4.07× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,465.3 | 603.8 | 4.08× faster |
| 3D vector subtraction | existing row, tuple as left operand | 407.5 | 99.4 | 4.10× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,982.3 | 483.0 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 788.6 | 192.1 | 4.11× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,294.1 | 313.4 | 4.13× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,916.0 | 704.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,916.0 | 704.0 | 4.14× faster |
| 2D vector addition | existing row, tuple as right operand | 398.4 | 96.1 | 4.15× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,857.8 | 684.2 | 4.18× faster |
| identity | 2 × 2 | 1,059.7 | 253.3 | 4.18× faster |
| Arguments: var ddof | 512 × 3, float64 | 12,419.9 | 2,967.6 | 4.19× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,612.6 | 1,577.3 | 4.19× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,701.9 | 1,360.0 | 4.19× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,483.0 | 2,022.2 | 4.19× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,486.3 | 353.9 | 4.20× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 423.1 | 100.7 | 4.20× faster |
| linspace: endpoint=False | 512 samples | 2,505.5 | 593.6 | 4.22× faster |
| degrees | 1,024 elements | 1,017.6 | 240.7 | 4.23× faster |
| 3D vector addition | existing row, tuple as right operand | 414.6 | 97.8 | 4.24× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,755.8 | 884.7 | 4.25× faster |
| Output reuse: amax | 512 × 3, float64 | 8,007.8 | 1,885.7 | 4.25× faster |
| full | 3 elements | 419.6 | 98.6 | 4.26× faster |
| integer operator.true divide | 3 elements, int64 | 523.5 | 122.9 | 4.26× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,120.8 | 3,538.8 | 4.27× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,304.2 | 303.4 | 4.30× faster |
| unique: return index | 512 elements | 7,406.0 | 1,720.7 | 4.30× faster |
| full like | 3 elements | 531.9 | 123.4 | 4.31× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,486.3 | 343.8 | 4.32× faster |
| broadcast to | 1,024 elements | 1,527.9 | 353.4 | 4.32× faster |
| expand dims | 3 elements | 1,095.1 | 251.8 | 4.35× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,096.0 | 2,311.0 | 4.37× faster |
| cumsum | 1,024 elements | 3,826.8 | 870.6 | 4.40× faster |
| operator.matmul | 3 elements | 383.2 | 86.5 | 4.43× faster |
| Output reuse: logical xor | 8 × 3, float64 | 899.9 | 202.2 | 4.45× faster |
| Output reuse: var | 512 × 3, float64 | 13,745.8 | 3,068.6 | 4.48× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,995.5 | 2,211.0 | 4.52× faster |
| broadcast to | 3 elements | 1,507.2 | 333.2 | 4.52× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,064.3 | 6,193.5 | 4.53× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 915.7 | 201.3 | 4.55× faster |
| array | 1,024 elements | 17,464.1 | 3,834.9 | 4.55× faster |
| interp.unordered | 3 elements | 472.2 | 103.6 | 4.56× faster |
| 2D vector cross product | pre-existing rows | 310.9 | 68.2 | 4.56× faster |
| zeros like: dtype=int | 512 elements | 875.5 | 191.2 | 4.58× faster |
| Output reuse: isneginf | 8 × 3, float64 | 788.7 | 171.9 | 4.59× faster |
| Output reuse: logical and | 8 × 3, float64 | 930.2 | 202.2 | 4.60× faster |
| dot | 3 elements | 309.3 | 66.7 | 4.64× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 27,968.7 | 5,997.2 | 4.66× faster |
| zeros like: dtype=float | 512 elements | 895.5 | 191.2 | 4.68× faster |
| meshgrid | two 3-element vectors | 6,486.7 | 1,376.7 | 4.71× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,526.6 | 323.6 | 4.72× faster |
| interp | 3 elements | 491.4 | 103.6 | 4.74× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,857.0 | 2,917.1 | 4.75× faster |
| Output reuse: isposinf | 8 × 3, float64 | 960.6 | 202.2 | 4.75× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,613.4 | 546.0 | 4.79× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,597.4 | 333.7 | 4.79× faster |
| Output reuse: logical or | 8 × 3, float64 | 925.1 | 192.1 | 4.82× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,812.4 | 583.6 | 4.82× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,690.2 | 5,484.9 | 4.87× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,132.3 | 232.5 | 4.87× faster |
| Array method: mean | 1,024 elements | 1,479.4 | 303.3 | 4.88× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 24,134.9 | 4,945.7 | 4.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,678.4 | 343.8 | 4.88× faster |
| std | 1,024 elements | 5,418.4 | 1,105.2 | 4.90× faster |
| 2D vector dot product | pre-existing rows | 332.9 | 67.8 | 4.91× faster |
| argwhere | 1,024 elements | 3,130.4 | 633.0 | 4.95× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,349.6 | 472.9 | 4.97× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,314.4 | 462.9 | 5.00× faster |
| Output reuse: prod | 512 × 3, float64 | 4,322.4 | 859.4 | 5.03× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,425.7 | 283.1 | 5.04× faster |
| Output reuse: sum | 8 × 3, float64 | 1,172.8 | 232.5 | 5.04× faster |
| Output reuse: prod | 8 × 3, float64 | 1,122.4 | 222.4 | 5.05× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,651.0 | 920.1 | 5.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,271.9 | 844.3 | 5.06× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,264.6 | 444.9 | 5.09× faster |
| vector norm: ord=1, axis=0 | 8 elements | 935.8 | 181.1 | 5.17× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,494.3 | 864.5 | 5.20× faster |
| inner | 3 elements | 454.5 | 87.0 | 5.22× faster |
| Output reuse: all | 8 × 3, float64 | 1,162.8 | 222.4 | 5.23× faster |
| cross | 1,024 × 3 | 15,407.7 | 2,913.5 | 5.29× faster |
| 3D vector dot product | pre-existing rows | 365.4 | 68.5 | 5.33× faster |
| diagflat | 32 elements | 2,343.9 | 430.8 | 5.44× faster |
| determinant | 32 × 32 | 5,545.7 | 1,017.1 | 5.45× faster |
| linalg.det | 32 × 32 | 5,585.8 | 1,021.3 | 5.47× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,275.7 | 1,506.5 | 5.49× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,363.7 | 4,769.7 | 5.53× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,494.5 | 4,779.7 | 5.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,133.5 | 1,106.0 | 5.55× faster |
| squared length | 3 elements | 368.8 | 66.4 | 5.55× faster |
| ones | 3 elements | 477.2 | 85.9 | 5.56× faster |
| Output reuse: amin | 8 × 3, float64 | 1,238.6 | 222.5 | 5.57× faster |
| Output reuse: any | 8 × 3, float64 | 1,182.9 | 212.4 | 5.57× faster |
| Array protocol: contains | 1,024 int64 elements | 1,065.9 | 190.8 | 5.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,184.0 | 1,106.0 | 5.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,932.0 | 1,056.0 | 5.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,233.5 | 1,106.0 | 5.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,233.5 | 1,106.0 | 5.64× faster |
| Arguments: unique options | 512 elements | 14,367.5 | 2,548.0 | 5.64× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,137.0 | 201.2 | 5.65× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,648.1 | 4,357.1 | 5.66× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,887.0 | 4,749.5 | 5.66× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,078.2 | 4,749.5 | 5.70× faster |
| Array method: mean | 3 elements | 1,361.0 | 238.6 | 5.70× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,844.3 | 4,352.1 | 5.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,334.5 | 1,106.0 | 5.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,462.4 | 2,173.5 | 5.73× faster |
| 3D vector squared length | pre-existing rows | 369.2 | 64.2 | 5.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,970.7 | 1,559.7 | 5.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,739.2 | 1,519.4 | 5.75× faster |
| hstack | 3 elements | 879.6 | 152.6 | 5.76× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,719.2 | 1,509.4 | 5.78× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,610.8 | 2,525.7 | 5.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,831.0 | 1,005.0 | 5.80× faster |
| Arguments: index memoryview | 8 × 3, float64 | 940.3 | 161.8 | 5.81× faster |
| Output reuse: amax | 8 × 3, float64 | 1,410.5 | 242.7 | 5.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,435.0 | 1,106.0 | 5.82× faster |
| rad2deg | 1,024 elements | 1,242.8 | 213.4 | 5.82× faster |
| isclose | 1,024 elements | 10,556.7 | 1,807.5 | 5.84× faster |
| Output reuse: amin | 512 × 3, float64 | 7,987.6 | 1,365.0 | 5.85× faster |
| 2D vector squared length | pre-existing rows | 366.9 | 62.5 | 5.87× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,535.0 | 1,106.0 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,536.0 | 1,106.0 | 5.91× faster |
| diagflat | 3 elements | 2,079.5 | 350.9 | 5.93× faster |
| linspace: dtype=int64 | 8 samples | 2,862.8 | 483.0 | 5.93× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,804.6 | 303.3 | 5.95× faster |
| unique: return index | 8 elements | 2,404.9 | 402.5 | 5.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,636.0 | 1,106.0 | 6.00× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,006.5 | 4,323.5 | 6.02× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,971.4 | 4,313.4 | 6.02× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,728.8 | 1,112.2 | 6.05× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,112.2 | 182.0 | 6.11× faster |
| isneginf | 3 elements | 741.2 | 120.8 | 6.14× faster |
| linspace: dtype=float64 | 8 samples | 2,500.5 | 402.5 | 6.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,631.0 | 905.0 | 6.22× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,127.0 | 181.1 | 6.22× faster |
| outer | 3 elements | 1,071.3 | 171.9 | 6.23× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,648.5 | 1,708.0 | 6.23× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,769.2 | 283.1 | 6.25× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,699.0 | 1,708.0 | 6.26× faster |
| argmin | 3 elements | 675.0 | 107.7 | 6.27× faster |
| sum | 1,024 elements | 1,050.7 | 167.1 | 6.29× faster |
| argsort | 3 elements, non-monotonic | 740.2 | 117.3 | 6.31× faster |
| nansum | 1,024 elements, finite/NaN | 3,952.2 | 620.4 | 6.37× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,557.1 | 242.6 | 6.42× faster |
| argmax | 3 elements | 678.5 | 105.2 | 6.45× faster |
| linspace: endpoint=False | 8 samples | 2,133.3 | 327.0 | 6.52× faster |
| ones like | 3 elements | 678.5 | 103.6 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,933.0 | 905.0 | 6.56× faster |
| ravel multi index | 1,024 elements | 3,651.4 | 553.1 | 6.60× faster |
| searchsorted | 3 elements | 547.6 | 82.9 | 6.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,982.5 | 905.0 | 6.61× faster |
| zeros like | 1,024 elements | 856.9 | 128.2 | 6.68× faster |
| linspace | 1,024 elements | 2,734.7 | 407.9 | 6.70× faster |
| linspace: retstep=True | 8 samples | 2,294.3 | 342.2 | 6.70× faster |
| linspace: dtype=bool | 8 samples | 2,706.8 | 402.5 | 6.72× faster |
| random.uniform | 3 elements | 979.8 | 145.6 | 6.73× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,238.4 | 182.0 | 6.80× faster |
| around | 3 elements | 688.6 | 101.1 | 6.81× faster |
| round | 3 elements | 631.0 | 92.1 | 6.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,530.0 | 804.0 | 6.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,234.0 | 905.0 | 6.89× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,075.7 | 728.0 | 6.97× faster |
| fabs | 1,024 elements | 1,822.2 | 260.9 | 6.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,335.0 | 905.0 | 7.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,676.0 | 804.0 | 7.06× faster |
| zeros like | 3 elements | 642.4 | 90.8 | 7.07× faster |
| allclose | 1,024 elements | 10,047.1 | 1,416.7 | 7.09× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,726.0 | 804.0 | 7.12× faster |
| indices | 2 × 2 | 1,494.5 | 209.3 | 7.14× faster |
| Arguments: interp period | 8 elements | 5,135.8 | 717.9 | 7.15× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,699.6 | 374.1 | 7.22× faster |
| any | 3 elements | 1,130.5 | 155.7 | 7.26× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,693.5 | 232.6 | 7.28× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,637.8 | 222.4 | 7.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,932.0 | 804.0 | 7.38× faster |
| prod | 3 elements | 939.4 | 125.9 | 7.46× faster |
| tile | 1,024 elements | 2,082.5 | 276.1 | 7.54× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,837.0 | 905.0 | 7.55× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,128.0 | 804.0 | 7.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,938.0 | 905.0 | 7.67× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,571.9 | 1,499.3 | 7.72× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,328.5 | 804.0 | 7.87× faster |
| ptp | 3 elements | 1,210.9 | 153.7 | 7.88× faster |
| any | 1,024 elements | 1,201.3 | 147.6 | 8.14× faster |
| cumprod | 3 elements | 892.4 | 109.6 | 8.14× faster |
| amax | 3 elements | 855.5 | 103.9 | 8.23× faster |
| squared distance | 3 elements | 574.2 | 69.5 | 8.26× faster |
| cumsum | 3 elements | 978.3 | 118.3 | 8.27× faster |
| amin | 3 elements | 853.7 | 103.0 | 8.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,032.6 | 241.5 | 8.42× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,037.6 | 241.5 | 8.44× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,479.2 | 171.1 | 8.65× faster |
| interp.periodic | 3 elements | 4,819.8 | 554.1 | 8.70× faster |
| sum | 3 elements | 908.9 | 104.1 | 8.73× faster |
| clip | 3 elements | 1,225.0 | 139.0 | 8.81× faster |
| interp.unordered | 1,024 elements | 41,188.4 | 4,649.9 | 8.86× faster |
| isposinf | 3 elements | 928.3 | 103.6 | 8.96× faster |
| Output reuse: mean | 8 × 3, float64 | 2,092.9 | 232.6 | 9.00× faster |
| mean | 1,024 elements | 1,757.4 | 192.6 | 9.12× faster |
| 2D vector length (norm) | pre-existing rows | 683.0 | 73.8 | 9.25× faster |
| 2D vector squared distance | pre-existing rows | 580.4 | 62.6 | 9.27× faster |
| 3D vector squared distance | pre-existing rows | 587.0 | 62.6 | 9.38× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,900.9 | 202.2 | 9.40× faster |
| 3D vector length (norm) | pre-existing rows | 696.0 | 74.0 | 9.41× faster |
| linalg.norm | 3 elements | 700.1 | 74.3 | 9.42× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,730.8 | 181.1 | 9.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,421.1 | 764.7 | 9.70× faster |
| 2D vector distance | pre-existing rows | 968.4 | 99.6 | 9.72× faster |
| all | 3 elements | 1,057.1 | 108.2 | 9.77× faster |
| 3D vector distance | pre-existing rows | 971.8 | 99.4 | 9.78× faster |
| roll | 1,024 elements | 4,086.2 | 417.1 | 9.80× faster |
| distance | 3 elements | 906.9 | 90.6 | 10.01× faster |
| mean | 3 elements | 1,576.4 | 157.2 | 10.03× faster |
| Output reuse: any | 512 × 3, float64 | 4,833.0 | 475.2 | 10.17× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,396.3 | 232.5 | 10.31× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,876.6 | 1,625.0 | 10.39× faster |
| nansum | 3 elements, finite/NaN | 2,054.2 | 194.6 | 10.56× faster |
| Output reuse: std | 8 × 3, float64 | 4,782.5 | 434.8 | 11.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,142.0 | 1,438.4 | 11.22× faster |
| Output reuse: var | 8 × 3, float64 | 4,580.2 | 404.4 | 11.33× faster |
| determinant | 3 × 3 | 1,376.1 | 118.4 | 11.62× faster |
| Output reuse: all | 512 × 3, float64 | 5,207.1 | 444.9 | 11.70× faster |
| unique: return counts | 8 elements | 4,357.1 | 367.3 | 11.86× faster |
| normalize | 3 elements | 1,075.7 | 90.4 | 11.90× faster |
| Arguments: unique equal nan | 8 elements | 4,347.2 | 358.9 | 12.11× faster |
| linspace | 3 elements | 2,256.0 | 185.6 | 12.16× faster |
| linalg.det | 3 × 3 | 1,393.1 | 114.5 | 12.17× faster |
| random.randint | 3 elements | 2,306.8 | 189.0 | 12.21× faster |
| 2D vector normalization | pre-existing rows | 1,092.7 | 86.6 | 12.62× faster |
| 3D vector normalization | pre-existing rows | 1,096.5 | 85.3 | 12.85× faster |
| argwhere | 3 elements | 1,433.7 | 110.0 | 13.03× faster |
| roll | 3 elements | 3,832.4 | 293.7 | 13.05× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,837.4 | 523.3 | 13.07× faster |
| unique: axis=0, return counts | 512 × 2 | 128,684.3 | 9,579.5 | 13.43× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,630.3 | 343.8 | 13.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,697.8 | 553.5 | 13.91× faster |
| Arguments: unique options | 8 elements | 7,632.9 | 535.8 | 14.25× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,062.4 | 9,861.2 | 14.41× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,867.9 | 333.6 | 14.59× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,019.5 | 343.8 | 14.60× faster |
| unique: axis=0, return index | 512 × 2 | 134,560.9 | 9,202.2 | 14.62× faster |
| Arguments: var correction | 8 × 3, float64 | 4,650.6 | 313.5 | 14.83× faster |
| Array protocol: contains | 3 int64 elements | 906.7 | 60.3 | 15.04× faster |
| tile | 3 elements | 1,838.3 | 120.8 | 15.22× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,625.3 | 303.3 | 15.25× faster |
| Arguments: std correction | 8 × 3, float64 | 4,989.2 | 323.5 | 15.42× faster |
| nanmax | 3 elements, finite/NaN | 1,550.1 | 97.1 | 15.96× faster |
| nanmin | 3 elements, finite/NaN | 1,592.1 | 93.5 | 17.03× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 183,982.7 | 10,753.0 | 17.11× faster |
| unique | 3 elements | 4,292.0 | 203.9 | 21.05× faster |
| std | 3 elements | 4,762.7 | 216.9 | 21.96× faster |
| isclose | 3 elements | 7,763.8 | 276.6 | 28.07× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,156.4 | 606.7 | 28.28× faster |
| unique: axis=0, return index | 8 × 2 | 13,705.1 | 472.9 | 28.98× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,917.5 | 623.9 | 30.32× faster |
| unique: axis=0, return counts | 8 × 2 | 15,440.9 | 488.0 | 31.64× faster |
| allclose | 3 elements | 8,645.6 | 129.9 | 66.56× faster |
| 3D vector cross product | pre-existing rows | 9,981.8 | 90.3 | 110.54× faster |
| cross | 3 elements | 10,285.3 | 92.3 | 111.43× faster |
| Array protocol: repr | 3 int64 elements | 11,925.6 | 99.1 | 120.34× faster |
| coplanar | 4 points | 13,074.5 | 51.1 | 255.86× faster |
| coplanar | 1,024 points | 614,725.9 | 850.1 | 723.12× faster |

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
