# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-18 09:27 MST on **fred**

Transcendental math: **scalar default**

**4585 benchmark measurements** · **2291 NumPy comparisons**

nvarray faster than NumPy: **2281/2291**
Output reuse at or above 2.0× NumPy: **219/272**
Median nvarray vs NumPy: **2.78× faster** · Average nvarray vs NumPy: **4.67× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D true divide with broadcast output **NumPy wins** | 8 × 3, int64/int64, reversed inputs, strided output | 644.9 | 1,060.3 | 1.64× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 1,818.7 | 2,780.9 | 1.53× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 1,813.5 | 2,728.0 | 1.50× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 10,421.0 | 11,735.9 | 1.13× slower |
| 2D Boolean mask selection **NumPy wins** | 48 × 64 source, int64, contiguous | 4,574.7 | 4,846.6 | 1.06× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 46.7 | 49.0 | 1.05× slower |
| 2D tan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,724.1 | 11,077.4 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 58.9 | 60.4 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.9 | 59.7 | 1.01× slower |
| asarray | 3 elements | 61.4 | 61.4 | same speed |
| Array protocol: len | 3 int64 elements | 46.3 | 46.2 | 1.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,736.1 | 11,635.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,723.9 | 10,572.0 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 8,523.1 | 8,383.3 | 1.02× faster |
| Arguments: asarray copy | 8 × 3, float64 | 95.5 | 93.8 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 69,720.5 | 68,460.4 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,003.9 | 8,823.2 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,814.0 | 9,611.0 | 1.02× faster |
| log10 | 1,024 elements | 4,691.7 | 4,583.1 | 1.02× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 5,535.5 | 5,401.7 | 1.02× faster |
| arctan2 | 1,024 elements | 7,244.0 | 7,067.0 | 1.03× faster |
| arcsinh | 1,024 elements | 5,848.5 | 5,686.7 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,498.0 | 8,245.0 | 1.03× faster |
| sinh | 1,024 elements | 5,648.8 | 5,475.2 | 1.03× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 6,769.7 | 6,556.4 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 192.9 | 186.5 | 1.03× faster |
| arccos | 1,024 elements | 3,936.5 | 3,804.4 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,039.0 | 11,634.0 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 5,498.1 | 5,300.5 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,027.6 | 4,843.1 | 1.04× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,412.5 | 4,249.5 | 1.04× faster |
| sin | 1,024 elements | 3,724.8 | 3,586.1 | 1.04× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,405.3 | 6,157.1 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,117.0 | 9,712.0 | 1.04× faster |
| expm1 | 1,024 elements | 3,309.4 | 3,176.6 | 1.04× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,564.6 | 9,178.6 | 1.04× faster |
| log1p | 1,024 elements | 4,305.7 | 4,118.4 | 1.05× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,514.1 | 5,274.1 | 1.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 11,128.0 | 10,623.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,699.9 | 8,296.0 | 1.05× faster |
| ascontiguousarray | 1,024 elements | 63.2 | 60.2 | 1.05× faster |
| Array method: tolist | 3 elements | 115.2 | 109.7 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,319.5 | 9,813.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,244.5 | 77,174.3 | 1.05× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 961.1 | 910.0 | 1.06× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,881.2 | 5,551.2 | 1.06× faster |
| arcsin | 1,024 elements | 3,719.9 | 3,510.2 | 1.06× faster |
| cos | 1,024 elements | 3,975.4 | 3,748.5 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 149.2 | 139.3 | 1.07× faster |
| arctan | 1,024 elements | 3,108.4 | 2,900.9 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 149.3 | 139.3 | 1.07× faster |
| Array method: tolist | 1,024 elements | 14,530.3 | 13,548.4 | 1.07× faster |
| tan | 1,024 elements | 4,175.9 | 3,884.2 | 1.08× faster |
| Array method: tobytes | 3 elements | 86.2 | 79.1 | 1.09× faster |
| sin out | 512 elements | 1,962.6 | 1,800.8 | 1.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,027.4 | 10,117.0 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,214.0 | 1,113.0 | 1.09× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,158.1 | 2,895.1 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,214.0 | 1,112.9 | 1.09× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,113.0 | 1,012.0 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 95.3 | 86.1 | 1.11× faster |
| Array method: transpose | 3 elements | 175.3 | 158.2 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,421.0 | 59,796.8 | 1.11× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,011.5 | 910.0 | 1.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,012.0 | 910.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,012.0 | 910.0 | 1.11× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,469.5 | 4,907.2 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 123.6 | 110.4 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 910.9 | 809.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 196.6 | 173.6 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,683.6 | 47,952.4 | 1.14× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,646.2 | 4,038.9 | 1.15× faster |
| power | 1,024 elements | 6,298.5 | 5,474.9 | 1.15× faster |
| Array method: reshape | 1,024 elements | 148.6 | 128.6 | 1.16× faster |
| pow | 1,024 elements | 6,346.2 | 5,488.2 | 1.16× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,062.0 | 910.9 | 1.17× faster |
| log2 | 1,024 elements | 3,273.0 | 2,804.3 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,046.8 | 893.1 | 1.17× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 9,161.9 | 7,791.6 | 1.18× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,012.0 | 860.0 | 1.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,308.0 | 7,891.0 | 1.18× faster |
| log | 1,024 elements | 3,149.6 | 2,664.0 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 248.0 | 208.6 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,112.9 | 911.1 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,113.0 | 910.9 | 1.22× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,538.6 | 3,711.4 | 1.22× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,308.0 | 7,588.1 | 1.23× faster |
| Array method: transpose | 1,024 elements | 170.8 | 139.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 108.4 | 87.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 810.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,011.0 | 809.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,011.5 | 809.1 | 1.25× faster |
| exp | 1,024 elements | 2,929.4 | 2,317.4 | 1.26× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,416.1 | 1,113.0 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,416.0 | 1,112.9 | 1.27× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,146.3 | 4,017.2 | 1.28× faster |
| Array method: ravel | 1,024 elements | 101.7 | 79.0 | 1.29× faster |
| Array method: ravel | 3 elements | 102.1 | 79.3 | 1.29× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 319.5 | 247.2 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,315.0 | 1,012.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,315.0 | 1,012.0 | 1.30× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,296.0 | 6,373.5 | 1.30× faster |
| Array method: reshape | 3 elements | 147.3 | 112.8 | 1.31× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,186.1 | 908.1 | 1.31× faster |
| zeros | 1,024 elements | 170.0 | 130.1 | 1.31× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 299.1 | 226.3 | 1.32× faster |
| in-place power | 3 elements | 795.5 | 597.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,214.1 | 911.1 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,214.0 | 910.5 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,214.0 | 910.5 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,498.0 | 6,373.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,214.0 | 910.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,214.0 | 910.0 | 1.33× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,263.7 | 3,150.6 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 189.0 | 139.3 | 1.36× faster |
| integer operator.greater | 3 elements, int64 | 239.1 | 175.7 | 1.36× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 275.9 | 202.6 | 1.36× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,017.6 | 743.7 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,112.9 | 810.0 | 1.37× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 738.7 | 537.4 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,113.0 | 809.6 | 1.37× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,113.0 | 809.0 | 1.38× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 260.2 | 183.2 | 1.42× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,012.0 | 708.0 | 1.43× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 249.7 | 172.5 | 1.45× faster |
| arcsin | 3 elements | 215.5 | 148.6 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 7,821.2 | 5,370.2 | 1.46× faster |
| integer operator.add | 3 elements, int64 | 238.6 | 163.4 | 1.46× faster |
| empty | 1,024 elements | 136.3 | 92.2 | 1.48× faster |
| nvarray | 3 elements | 112.2 | 74.9 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,214.0 | 809.6 | 1.50× faster |
| in-place bitwise or | 3 elements | 895.5 | 597.0 | 1.50× faster |
| in-place bitwise and | 3 elements | 896.0 | 597.0 | 1.50× faster |
| in-place bitwise xor | 3 elements | 896.0 | 597.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 911.1 | 607.0 | 1.50× faster |
| float64 | scalar 3 | 107.1 | 71.2 | 1.50× faster |
| float64 | scalar 1,024 | 107.1 | 71.2 | 1.50× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 275.2 | 181.9 | 1.51× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 233.8 | 154.5 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,332.6 | 3,510.0 | 1.52× faster |
| sin out | 8 elements | 293.4 | 192.2 | 1.53× faster |
| sqrt | 1,024 elements | 525.6 | 343.2 | 1.53× faster |
| nvarray | 1,024 elements | 173.2 | 112.9 | 1.53× faster |
| zeros | 3 elements | 107.2 | 69.5 | 1.54× faster |
| empty | 3 elements | 115.5 | 74.5 | 1.55× faster |
| sqrt out | 512 elements | 445.1 | 283.2 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,112.9 | 708.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,112.9 | 707.9 | 1.57× faster |
| in-place power | 1,024 elements | 1,094.5 | 696.0 | 1.57× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 961.0 | 607.0 | 1.58× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,319.1 | 6,475.0 | 1.59× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 260.2 | 162.8 | 1.60× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,218.0 | 6,374.0 | 1.60× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 239.8 | 148.8 | 1.61× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,316.0 | 809.0 | 1.63× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 294.6 | 180.0 | 1.64× faster |
| sinh | 3 elements | 217.2 | 132.3 | 1.64× faster |
| arcsinh | 3 elements | 219.5 | 133.6 | 1.64× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,669.0 | 1,012.0 | 1.65× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 577.0 | 348.2 | 1.66× faster |
| in-place left shift | 3 elements | 994.0 | 597.0 | 1.66× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,517.0 | 911.0 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,011.0 | 607.0 | 1.67× faster |
| in-place right shift | 3 elements | 994.5 | 597.0 | 1.67× faster |
| in-place floor divide | 3 elements | 995.0 | 597.0 | 1.67× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 239.5 | 143.6 | 1.67× faster |
| log1p | 3 elements | 212.2 | 127.1 | 1.67× faster |
| log10 | 3 elements | 210.2 | 125.8 | 1.67× faster |
| expm1 | 3 elements | 212.5 | 126.8 | 1.68× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 289.4 | 171.5 | 1.69× faster |
| log | 3 elements | 208.7 | 123.1 | 1.70× faster |
| arctan | 3 elements | 208.2 | 122.8 | 1.70× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,680.9 | 4,518.6 | 1.70× faster |
| log2 | 3 elements | 206.5 | 120.9 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,214.0 | 708.0 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,214.0 | 707.9 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,194.0 | 696.0 | 1.72× faster |
| in-place bitwise or | 1,024 elements | 1,194.0 | 696.0 | 1.72× faster |
| in-place right shift | 1,024 elements | 1,194.0 | 696.0 | 1.72× faster |
| in-place left shift | 1,024 elements | 1,194.1 | 696.0 | 1.72× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 301.1 | 175.5 | 1.72× faster |
| in-place bitwise xor | 1,024 elements | 1,194.0 | 695.9 | 1.72× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 7,790.8 | 4,517.8 | 1.72× faster |
| exp | 3 elements | 220.2 | 126.6 | 1.74× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 275.8 | 158.2 | 1.74× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 230.8 | 132.3 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,551.7 | 4,326.9 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,416.0 | 809.0 | 1.75× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 267.0 | 152.4 | 1.75× faster |
| integer greater equal | 1,024 elements, int64 | 367.1 | 207.3 | 1.77× faster |
| iterable | 1,024 elements | 108.4 | 61.2 | 1.77× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,619.0 | 911.1 | 1.78× faster |
| Array method: flatten | 3 elements | 156.5 | 88.0 | 1.78× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 7,643.3 | 4,295.7 | 1.78× faster |
| Column-major output: square | 16 × 8, float64, transposed | 312.9 | 175.3 | 1.78× faster |
| Arguments: empty like shape | 512 × 3, float64 | 338.3 | 189.0 | 1.79× faster |
| logical and | 3 elements | 212.3 | 118.3 | 1.79× faster |
| Array method: copy | 3 elements | 154.5 | 86.0 | 1.80× faster |
| Array method: flatten | 1,024 elements | 308.0 | 171.2 | 1.80× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 338.0 | 187.8 | 1.80× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,139.7 | 1,744.3 | 1.80× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 301.5 | 166.9 | 1.81× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,377.5 | 1,315.0 | 1.81× faster |
| Array method: copy | 1,024 elements | 301.8 | 166.9 | 1.81× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 267.3 | 147.6 | 1.81× faster |
| where(condition): 1d | 8 elements | 293.4 | 161.9 | 1.81× faster |
| Arguments: empty like shape | 8 × 3, float64 | 271.8 | 149.7 | 1.82× faster |
| integer multiply | 1,024 elements, int64 | 545.6 | 300.2 | 1.82× faster |
| iterable | 3 elements | 111.1 | 60.9 | 1.82× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 288.5 | 157.7 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 850.4 | 460.4 | 1.85× faster |
| concatenate | 1,024 elements | 731.1 | 394.5 | 1.85× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 266.7 | 143.7 | 1.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,314.9 | 708.0 | 1.86× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 297.4 | 160.1 | 1.86× faster |
| 3D vector component-wise division | pre-existing rows | 222.2 | 119.5 | 1.86× faster |
| Column-major output: less | 16 × 8, float64, transposed | 311.7 | 167.6 | 1.86× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 306.7 | 164.9 | 1.86× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 333.4 | 179.2 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 167.0 | 89.7 | 1.86× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 300.7 | 161.4 | 1.86× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 308.2 | 165.4 | 1.86× faster |
| Column-major output: add | 16 × 8, float64, transposed | 304.5 | 163.4 | 1.86× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 291.8 | 156.5 | 1.86× faster |
| sqrt out | 8 elements | 283.3 | 151.8 | 1.87× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 304.2 | 162.9 | 1.87× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,694.6 | 906.6 | 1.87× faster |
| frombuffer.writable | 3 elements | 167.3 | 89.4 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,034.9 | 1,619.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,035.1 | 1,619.0 | 1.87× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 269.9 | 143.9 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,035.1 | 1,618.1 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,035.1 | 1,618.1 | 1.88× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 309.7 | 165.1 | 1.88× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,354.1 | 719.4 | 1.88× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 313.1 | 166.3 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,451.9 | 771.0 | 1.88× faster |
| arctan2 | 3 elements | 220.2 | 116.5 | 1.89× faster |
| integer minimum | 1,024 elements, int64 | 392.8 | 207.5 | 1.89× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 304.7 | 160.9 | 1.89× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 294.3 | 155.3 | 1.90× faster |
| Column-major output: add | 16 × 8, int64, transposed | 309.4 | 163.1 | 1.90× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 428.9 | 225.8 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 294.5 | 155.0 | 1.90× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 284.5 | 149.6 | 1.90× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 4,906.5 | 2,579.0 | 1.90× faster |
| true divide | 1,024 elements | 444.3 | 233.2 | 1.91× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 346.2 | 181.7 | 1.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,950.0 | 6,779.0 | 1.91× faster |
| divide | 1,024 elements | 444.8 | 232.7 | 1.91× faster |
| rad2deg | 3 elements | 201.6 | 105.4 | 1.91× faster |
| integer maximum | 1,024 elements, int64 | 405.5 | 211.9 | 1.91× faster |
| deg2rad | 3 elements | 197.9 | 103.4 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 300.9 | 157.2 | 1.91× faster |
| integer operator.multiply | 1,024 elements, int64 | 581.0 | 303.2 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,358.7 | 709.0 | 1.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 7,923.5 | 4,132.1 | 1.92× faster |
| bitwise and | 1,024 elements | 433.2 | 225.9 | 1.92× faster |
| degrees | 3 elements | 202.5 | 105.5 | 1.92× faster |
| greater | 1,024 elements | 379.3 | 197.5 | 1.92× faster |
| concatenate | 3 elements | 400.3 | 208.2 | 1.92× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,189.6 | 2,698.0 | 1.92× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 766.0 | 397.9 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 824.8 | 428.4 | 1.93× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.1 | 151.7 | 1.93× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 311.0 | 161.4 | 1.93× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,240.3 | 2,719.4 | 1.93× faster |
| radians | 3 elements | 201.8 | 104.7 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,732.0 | 1,417.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,732.0 | 1,417.0 | 1.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,033.0 | 4,164.9 | 1.93× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 348.0 | 180.4 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,732.0 | 1,416.1 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,650.3 | 855.2 | 1.93× faster |
| sin | 3 elements | 190.6 | 98.6 | 1.93× faster |
| bitwise or | 1,024 elements | 436.1 | 225.5 | 1.93× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 287.3 | 148.4 | 1.94× faster |
| integer subtract | 1,024 elements, int64 | 438.0 | 226.2 | 1.94× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,486.0 | 1,281.0 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,354.5 | 6,879.9 | 1.94× faster |
| signbit | 3 elements | 203.3 | 104.6 | 1.94× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 294.1 | 151.2 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,410.0 | 724.4 | 1.95× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 4,918.0 | 2,525.3 | 1.95× faster |
| tan | 3 elements | 205.9 | 105.7 | 1.95× faster |
| Array method: astype | 3 elements | 196.7 | 100.9 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 388.0 | 199.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,606.0 | 823.6 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,615.1 | 827.9 | 1.95× faster |
| empty like | 3 elements | 199.5 | 102.1 | 1.95× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 345.2 | 176.0 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 322.1 | 164.2 | 1.96× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,279.5 | 1,669.5 | 1.96× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,178.8 | 4,163.3 | 1.96× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 321.0 | 163.4 | 1.96× faster |
| add | 1,024 elements | 428.7 | 217.8 | 1.97× faster |
| size | 3 elements | 183.5 | 93.1 | 1.97× faster |
| isfinite | 3 elements | 207.2 | 105.1 | 1.97× faster |
| integer minimum | 3 elements, int64 | 201.7 | 102.3 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 210.5 | 106.6 | 1.97× faster |
| fmin | 1,024 elements | 418.9 | 211.5 | 1.98× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 289.0 | 145.9 | 1.98× faster |
| arccos | 3 elements | 206.4 | 104.0 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 208.2 | 104.9 | 1.98× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 419.0 | 211.1 | 1.98× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,325.0 | 4,183.5 | 1.99× faster |
| multiply | 1,024 elements | 425.1 | 213.5 | 1.99× faster |
| in-place mod | 3 elements | 995.0 | 498.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,833.0 | 1,417.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,416.0 | 708.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,214.0 | 607.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,416.1 | 708.0 | 2.00× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 297.6 | 148.7 | 2.00× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 682.9 | 341.1 | 2.00× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 337.2 | 168.4 | 2.00× faster |
| subtract | 1,024 elements | 433.9 | 216.5 | 2.00× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 292.8 | 145.9 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,890.2 | 941.3 | 2.01× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 314.7 | 156.7 | 2.01× faster |
| isnan | 3 elements | 207.7 | 103.4 | 2.01× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 604.2 | 300.7 | 2.01× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 372.6 | 185.4 | 2.01× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 541.0 | 268.9 | 2.01× faster |
| empty like | 1,024 elements | 212.7 | 105.6 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,858.2 | 922.4 | 2.01× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 295.5 | 146.5 | 2.02× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,122.5 | 4,521.4 | 2.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 738.0 | 365.7 | 2.02× faster |
| maximum | 1,024 elements | 429.4 | 212.7 | 2.02× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 4,950.5 | 2,443.7 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 779.8 | 384.9 | 2.03× faster |
| equal | 1,024 elements | 362.8 | 178.9 | 2.03× faster |
| isnan | 1,024 elements | 340.6 | 167.8 | 2.03× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,883.1 | 927.1 | 2.03× faster |
| Output reuse: fmax | 512 × 3, float64 | 653.2 | 321.5 | 2.03× faster |
| integer operator.subtract | 1,024 elements, int64 | 455.1 | 223.7 | 2.03× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 350.7 | 172.3 | 2.04× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 648.5 | 318.5 | 2.04× faster |
| integer equal | 1,024 elements, int64 | 364.8 | 179.1 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 577.0 | 283.0 | 2.04× faster |
| greater equal | 1,024 elements | 381.0 | 186.6 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 560.4 | 274.3 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,510.0 | 4,654.1 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,510.0 | 4,653.0 | 2.04× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 374.3 | 183.1 | 2.04× faster |
| column stack | 1,024 elements | 1,485.2 | 725.9 | 2.05× faster |
| where(condition): 2d | 8 × 2 | 445.1 | 217.5 | 2.05× faster |
| integer less | 1,024 elements, int64 | 368.1 | 179.8 | 2.05× faster |
| isinf | 3 elements | 210.2 | 102.6 | 2.05× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 395.1 | 192.7 | 2.05× faster |
| Output reuse: vecdot | 8 × 3, float64 | 404.7 | 196.8 | 2.06× faster |
| bitwise xor | 1,024 elements | 437.2 | 212.6 | 2.06× faster |
| fmax | 1,024 elements | 427.8 | 207.9 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 296.5 | 144.0 | 2.06× faster |
| square | 3 elements | 205.7 | 99.9 | 2.06× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 340.6 | 165.4 | 2.06× faster |
| integer operator.negative | 1,024 elements, int64 | 371.5 | 180.3 | 2.06× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 301.6 | 146.3 | 2.06× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 351.0 | 170.1 | 2.06× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 301.9 | 146.2 | 2.06× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 689.2 | 333.5 | 2.07× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 655.6 | 316.9 | 2.07× faster |
| integer remainder | 3 elements, int64 | 215.7 | 104.2 | 2.07× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 462.5 | 223.4 | 2.07× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 686.0 | 331.2 | 2.07× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 354.0 | 170.9 | 2.07× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,385.9 | 2,111.9 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,731.9 | 1,315.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,732.0 | 1,314.9 | 2.08× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,433.6 | 2,614.3 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,709.6 | 820.0 | 2.08× faster |
| less | 1,024 elements | 386.8 | 185.5 | 2.09× faster |
| integer mod | 3 elements, int64 | 215.4 | 103.3 | 2.09× faster |
| minimum | 1,024 elements | 440.7 | 211.2 | 2.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 637.4 | 305.1 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 355.7 | 170.0 | 2.09× faster |
| Output reuse: ceil | 512 × 3, float64 | 345.7 | 165.2 | 2.09× faster |
| isinf | 1,024 elements | 341.1 | 163.0 | 2.09× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 7,878.1 | 3,760.5 | 2.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,930.9 | 921.6 | 2.10× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 450.7 | 215.0 | 2.10× faster |
| integer operator.power | 3 elements, int64 | 234.2 | 111.7 | 2.10× faster |
| Column-major output: less | 128 × 256, float64, transposed | 5,524.1 | 2,633.4 | 2.10× faster |
| Output reuse: floor divide | 8 × 3, float64 | 380.3 | 181.2 | 2.10× faster |
| fmin.different | 1,024 elements | 403.2 | 191.8 | 2.10× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 815.8 | 388.0 | 2.10× faster |
| reshape | 1,024 elements | 466.4 | 221.7 | 2.10× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 407.1 | 193.4 | 2.10× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 7,501.7 | 3,563.1 | 2.11× faster |
| less equal | 1,024 elements | 393.4 | 186.7 | 2.11× faster |
| integer less equal | 1,024 elements, int64 | 404.1 | 191.6 | 2.11× faster |
| Output reuse: negative | 512 × 3, float64 | 404.8 | 191.9 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,922.0 | 910.0 | 2.11× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,308.6 | 2,511.8 | 2.11× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 313.7 | 148.3 | 2.12× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,693.0 | 7,891.0 | 2.12× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,246.5 | 2,479.9 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 603.5 | 284.9 | 2.12× faster |
| Output reuse: abs | 512 × 3, float64 | 407.7 | 192.4 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,225.4 | 578.0 | 2.12× faster |
| Output reuse: multiply | 512 × 3, float64 | 494.7 | 233.3 | 2.12× faster |
| operator.divmod | 3 elements | 510.2 | 240.6 | 2.12× faster |
| trunc | 1,024 elements | 366.5 | 172.8 | 2.12× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 283.8 | 133.8 | 2.12× faster |
| fromiter | 3 elements | 400.3 | 188.5 | 2.12× faster |
| Output reuse: add | 32,768 elements, packed float64 | 7,381.9 | 3,475.9 | 2.12× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 492.8 | 232.0 | 2.12× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 597.9 | 281.4 | 2.12× faster |
| Output reuse: rint | 512 × 3, float64 | 340.2 | 160.0 | 2.13× faster |
| Output reuse: divmod | 8 × 3, float64 | 649.4 | 304.9 | 2.13× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 636.7 | 298.5 | 2.13× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,946.0 | 7,942.0 | 2.13× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,572.6 | 1,672.9 | 2.14× faster |
| Output reuse: sign | 512 × 3, float64 | 766.9 | 358.9 | 2.14× faster |
| square | 1,024 elements | 369.8 | 173.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,308.0 | 4,350.0 | 2.14× faster |
| power | 3 elements | 237.8 | 111.1 | 2.14× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,317.5 | 615.1 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 598.3 | 279.0 | 2.14× faster |
| Arguments: tobytes order | 8 × 3, float64 | 233.3 | 108.7 | 2.15× faster |
| result type | 3 elements | 145.6 | 67.8 | 2.15× faster |
| Output reuse: divide | 512 × 3, float64 | 564.0 | 262.2 | 2.15× faster |
| integer divmod | 3 elements, int64 | 489.4 | 227.5 | 2.15× faster |
| hypot | 3 elements | 226.6 | 105.3 | 2.15× faster |
| pow | 3 elements | 238.3 | 110.7 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,832.0 | 1,314.9 | 2.15× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 7,363.9 | 3,416.0 | 2.16× faster |
| isscalar | 1,024 elements | 465.7 | 216.0 | 2.16× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 7,571.0 | 3,508.0 | 2.16× faster |
| Arguments: astype dtype | 512 × 3, float64 | 537.2 | 248.7 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,409.0 | 4,350.0 | 2.16× faster |
| Output reuse: square | 512 × 3, float64 | 363.9 | 168.2 | 2.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,315.0 | 607.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,315.0 | 607.0 | 2.17× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 719.3 | 332.0 | 2.17× faster |
| bitwise not | 3 elements | 200.8 | 92.3 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 603.5 | 277.4 | 2.18× faster |
| not equal | 1,024 elements | 411.2 | 189.0 | 2.18× faster |
| size | 1,024 elements | 171.8 | 78.9 | 2.18× faster |
| integer negative | 3 elements, int64 | 196.3 | 90.1 | 2.18× faster |
| isscalar | 3 elements | 471.2 | 215.8 | 2.18× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,082.5 | 495.7 | 2.18× faster |
| Column-major output: add | 128 × 256, float64, transposed | 7,338.7 | 3,359.6 | 2.18× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 476.0 | 217.9 | 2.18× faster |
| Array method: astype | 1,024 elements | 422.3 | 193.2 | 2.19× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 17,744.0 | 8,115.3 | 2.19× faster |
| integer add | 1,024 elements, int64 | 436.2 | 199.4 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 589.6 | 269.5 | 2.19× faster |
| fabs | 3 elements | 200.0 | 91.4 | 2.19× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,048.6 | 935.6 | 2.19× faster |
| abs | 1,024 elements | 344.5 | 157.3 | 2.19× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 581.7 | 265.6 | 2.19× faster |
| minimum | 3 elements | 224.5 | 102.5 | 2.19× faster |
| Output reuse: add | 1,024 elements, packed float64 | 375.2 | 171.2 | 2.19× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,134.1 | 517.3 | 2.19× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 5,500.5 | 2,508.8 | 2.19× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 4,642.8 | 2,117.4 | 2.19× faster |
| integer operator.less | 1,024 elements, int64 | 386.5 | 176.2 | 2.19× faster |
| result type | 1,024 elements | 137.0 | 62.4 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 584.9 | 266.4 | 2.20× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,164.4 | 985.8 | 2.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 583.3 | 265.6 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,004.0 | 4,097.5 | 2.20× faster |
| array | 3 elements | 198.7 | 90.4 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 476.3 | 216.5 | 2.20× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,140.1 | 971.9 | 2.20× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 7,399.4 | 3,359.8 | 2.20× faster |
| maximum | 3 elements | 224.0 | 101.7 | 2.20× faster |
| Arguments: astype dtype | 8 × 3, float64 | 185.3 | 84.1 | 2.20× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 281.3 | 127.6 | 2.20× faster |
| Array method: min | 1,024 elements | 424.4 | 192.5 | 2.20× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 40,241.9 | 18,251.3 | 2.20× faster |
| integer not equal | 1,024 elements, int64 | 396.7 | 179.9 | 2.21× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 7,631.6 | 3,460.7 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 1,931.7 | 875.7 | 2.21× faster |
| ndim | 1,024 elements | 142.1 | 64.4 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 479.0 | 217.0 | 2.21× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,681.0 | 1,214.0 | 2.21× faster |
| integer operator.equal | 1,024 elements, int64 | 387.3 | 175.3 | 2.21× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 607.8 | 275.1 | 2.21× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 586.9 | 265.6 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 18,109.0 | 8,194.9 | 2.21× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 417.8 | 189.0 | 2.21× faster |
| rint | 3 elements | 203.9 | 92.2 | 2.21× faster |
| isfinite | 1,024 elements | 338.8 | 153.1 | 2.21× faster |
| ndim | 3 elements | 153.6 | 69.4 | 2.21× faster |
| Array method: max | 1,024 elements | 425.3 | 192.1 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 471.7 | 213.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,136.0 | 1,416.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,137.0 | 1,416.0 | 2.22× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,036.4 | 1,369.4 | 2.22× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 213.4 | 96.2 | 2.22× faster |
| integer operator.less equal | 1,024 elements, int64 | 391.8 | 176.6 | 2.22× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 7,505.9 | 3,379.1 | 2.22× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,426.3 | 1,541.8 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,888.6 | 849.7 | 2.22× faster |
| floor | 1,024 elements | 372.4 | 167.5 | 2.22× faster |
| Output reuse: add | 512 × 3, float64 | 484.0 | 217.6 | 2.22× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 281,962.4 | 126,682.5 | 2.23× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 206.6 | 92.7 | 2.23× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,721.1 | 1,668.2 | 2.23× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,514.0 | 8,296.0 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 445.9 | 199.8 | 2.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,322.9 | 2,833.0 | 2.23× faster |
| Output reuse: equal | 512 × 3, float64 | 454.7 | 203.7 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 1,878.7 | 840.2 | 2.24× faster |
| Output reuse: greater | 512 × 3, float64 | 458.9 | 205.2 | 2.24× faster |
| copysign | 3 elements | 234.0 | 104.6 | 2.24× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 626.0 | 279.8 | 2.24× faster |
| Column-major output: add | 128 × 256, int64, transposed | 7,818.5 | 3,494.2 | 2.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 570.6 | 254.9 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 607.0 | 271.1 | 2.24× faster |
| Arguments: bincount weights | 8 elements | 312.1 | 139.3 | 2.24× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 4,484.7 | 2,000.1 | 2.24× faster |
| operator.floordiv | 3 elements | 224.6 | 100.1 | 2.24× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,155.3 | 3,187.1 | 2.25× faster |
| Output reuse: less | 512 × 3, float64 | 454.2 | 202.3 | 2.25× faster |
| Output reuse: less equal | 512 × 3, float64 | 457.4 | 203.7 | 2.25× faster |
| absolute | 1,024 elements | 373.9 | 166.5 | 2.25× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 413,144.2 | 183,954.6 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 584.1 | 260.0 | 2.25× faster |
| integer maximum | 3 elements, int64 | 215.1 | 95.7 | 2.25× faster |
| Output reuse: greater equal | 512 × 3, float64 | 456.9 | 203.2 | 2.25× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 429.7 | 191.1 | 2.25× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,352.3 | 2,379.9 | 2.25× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 481.3 | 214.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,731.0 | 1,214.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,105.1 | 4,047.1 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,928.9 | 857.2 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,731.9 | 1,214.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 1,954.2 | 868.2 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 466.7 | 207.1 | 2.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 649.3 | 288.1 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 647.7 | 287.3 | 2.25× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 10,716.4 | 4,751.9 | 2.26× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 472.3 | 209.4 | 2.26× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,051.0 | 6,663.0 | 2.26× faster |
| Output reuse: degrees | 8 × 3, float64 | 190.2 | 84.2 | 2.26× faster |
| invert | 3 elements | 204.1 | 90.2 | 2.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 332.7 | 147.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 195.4 | 86.3 | 2.26× faster |
| right shift | 1,024 elements | 537.7 | 237.2 | 2.27× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 596.7 | 263.2 | 2.27× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 880.4 | 388.0 | 2.27× faster |
| negative | 1,024 elements | 385.1 | 169.7 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 605.0 | 266.4 | 2.27× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,896.1 | 834.6 | 2.27× faster |
| ceil | 1,024 elements | 393.1 | 173.0 | 2.27× faster |
| Arguments: round decimals | 512 × 3, float64 | 1,989.7 | 875.5 | 2.27× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,530.1 | 1,113.0 | 2.27× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 379,717.4 | 167,027.3 | 2.27× faster |
| rint | 1,024 elements | 367.4 | 161.5 | 2.27× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 7,520.2 | 3,302.9 | 2.28× faster |
| integer operator.greater equal | 1,024 elements, int64 | 376.0 | 165.1 | 2.28× faster |
| Output reuse: isfinite | 512 × 3, float64 | 348.7 | 152.8 | 2.28× faster |
| left shift | 1,024 elements | 492.7 | 215.9 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 308.6 | 135.2 | 2.28× faster |
| sign | 3 elements | 205.9 | 90.2 | 2.28× faster |
| integer absolute | 3 elements, int64 | 197.7 | 86.6 | 2.28× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 248.0 | 108.6 | 2.28× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 412.5 | 180.6 | 2.28× faster |
| signbit | 1,024 elements | 324.6 | 142.1 | 2.28× faster |
| Output reuse: radians | 8 × 3, float64 | 192.2 | 84.0 | 2.29× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 7,330.9 | 3,203.6 | 2.29× faster |
| atleast 1d | 1,024 elements | 209.2 | 91.4 | 2.29× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,124.3 | 6,606.9 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 457.5 | 199.8 | 2.29× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 206.6 | 90.2 | 2.29× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 619.7 | 270.3 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 637.0 | 277.8 | 2.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 311.8 | 135.9 | 2.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 465.4 | 202.8 | 2.29× faster |
| Output reuse: fmin | 512 × 3, float64 | 699.1 | 304.3 | 2.30× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 1,997.7 | 869.4 | 2.30× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 213.7 | 93.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,327.0 | 1,012.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,327.0 | 1,012.0 | 2.30× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,144.1 | 497.4 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,327.0 | 1,011.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,327.0 | 1,011.0 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 629.1 | 273.1 | 2.30× faster |
| copysign | 1,024 elements | 652.6 | 283.2 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 601.1 | 260.8 | 2.30× faster |
| Column-major output: square | 128 × 256, float64, transposed | 5,739.3 | 2,489.1 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 618.9 | 268.3 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,035.1 | 1,315.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,035.1 | 1,315.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,035.1 | 1,314.9 | 2.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,035.1 | 1,314.9 | 2.31× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 465.5 | 201.5 | 2.31× faster |
| atleast 1d | 3 elements | 211.2 | 91.4 | 2.31× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 13,817.7 | 5,979.6 | 2.31× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 13,879.1 | 6,003.3 | 2.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 681.7 | 294.8 | 2.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 479.0 | 207.1 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 601.5 | 260.0 | 2.31× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 470.3 | 203.1 | 2.32× faster |
| Output reuse: isnan | 512 × 3, float64 | 336.2 | 145.1 | 2.32× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 5,634.3 | 2,431.4 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 610.2 | 263.2 | 2.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,580.0 | 1,112.5 | 2.32× faster |
| Output reuse: concatenate | 8 × 3, float64 | 404.5 | 174.3 | 2.32× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,954.1 | 2,564.6 | 2.32× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 492.8 | 211.8 | 2.33× faster |
| Output reuse: subtract | 512 × 3, float64 | 491.7 | 211.3 | 2.33× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 14,760.1 | 6,331.3 | 2.33× faster |
| frombuffer | 3 elements | 197.3 | 84.6 | 2.33× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 5,464.0 | 2,342.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,832.0 | 1,214.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 638.2 | 273.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 451.0 | 193.2 | 2.33× faster |
| integer positive | 3 elements, int64 | 195.4 | 83.7 | 2.33× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 14,593.3 | 6,250.9 | 2.33× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 465.1 | 199.2 | 2.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 599.9 | 256.9 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 646.5 | 276.6 | 2.34× faster |
| unravel index | 3 elements | 450.8 | 192.8 | 2.34× faster |
| atleast 2d | 1,024 elements | 386.8 | 165.3 | 2.34× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 7,662.4 | 3,273.0 | 2.34× faster |
| integer operator.not equal | 1,024 elements, int64 | 412.9 | 176.3 | 2.34× faster |
| column stack | 3 elements | 1,182.0 | 504.4 | 2.34× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 653.6 | 278.6 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,902.0 | 3,793.5 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 477.3 | 203.3 | 2.35× faster |
| around.decimals | 3 elements | 1,345.7 | 573.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,377.5 | 1,012.0 | 2.35× faster |
| positive | 3 elements | 203.7 | 86.7 | 2.35× faster |
| Arguments: reshape copy | 512 × 3, float64 | 935.2 | 397.9 | 2.35× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 684.1 | 290.9 | 2.35× faster |
| operator.right shift | 1,024 elements | 529.3 | 225.0 | 2.35× faster |
| diag | 32 elements | 897.1 | 381.3 | 2.35× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 468.8 | 199.2 | 2.35× faster |
| sqrt | 3 elements | 197.3 | 83.8 | 2.35× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 14,547.3 | 6,178.6 | 2.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 726.2 | 308.4 | 2.35× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 7,397.7 | 3,140.6 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,338.0 | 1,417.0 | 2.36× faster |
| operator.left shift | 1,024 elements | 497.1 | 211.0 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 477.0 | 202.3 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,339.0 | 1,416.0 | 2.36× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 930.8 | 394.6 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 442.9 | 187.7 | 2.36× faster |
| Arguments: fromiter count | 8 Python integers | 453.2 | 191.8 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,630.0 | 1,113.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,629.9 | 1,112.9 | 2.36× faster |
| integer operator.remainder | 3 elements, int64 | 236.6 | 100.1 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,631.0 | 1,113.0 | 2.36× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 5,638.7 | 2,383.9 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,813.5 | 4,148.0 | 2.37× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 321,417.2 | 135,799.9 | 2.37× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 5,624.0 | 2,375.6 | 2.37× faster |
| absolute | 3 elements | 198.4 | 83.8 | 2.37× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 759.3 | 320.4 | 2.37× faster |
| trunc | 3 elements | 238.0 | 100.4 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,475.0 | 2,731.0 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 579.4 | 244.2 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,923.1 | 810.0 | 2.37× faster |
| in-place floor divide | 1,024 elements | 1,890.0 | 795.9 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 492.0 | 207.1 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,922.0 | 809.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,922.0 | 809.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,922.0 | 809.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,922.0 | 809.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,922.0 | 809.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,922.0 | 809.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,922.0 | 809.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,922.0 | 809.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,922.0 | 809.0 | 2.38× faster |
| Array protocol: unpickle | 3 int64 elements | 2,245.9 | 945.1 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,922.5 | 809.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,922.5 | 809.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,922.5 | 809.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,922.5 | 809.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,922.9 | 809.1 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,923.0 | 809.1 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,923.0 | 809.1 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,922.9 | 809.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,923.0 | 809.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,923.0 | 809.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,923.0 | 809.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,923.1 | 809.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,923.1 | 809.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,923.1 | 809.0 | 2.38× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 562.0 | 236.3 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,903.0 | 3,743.0 | 2.38× faster |
| where(condition): 1d | 512 elements | 1,011.7 | 424.9 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 203.5 | 85.4 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 501.1 | 210.2 | 2.38× faster |
| atleast 2d | 3 elements | 391.8 | 164.3 | 2.38× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 5,533.1 | 2,319.8 | 2.39× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 7,793.6 | 3,263.1 | 2.39× faster |
| nanmin | 1,024 elements, finite/NaN | 1,573.3 | 658.2 | 2.39× faster |
| frombuffer | 1,024 elements | 196.3 | 82.1 | 2.39× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 610.6 | 255.3 | 2.39× faster |
| abs | 3 elements | 184.2 | 77.0 | 2.39× faster |
| logical and | 1,024 elements | 668.2 | 279.2 | 2.39× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 844.9 | 353.0 | 2.39× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 338.5 | 141.3 | 2.40× faster |
| negative | 3 elements | 204.9 | 85.5 | 2.40× faster |
| logical xor | 3 elements | 223.3 | 93.1 | 2.40× faster |
| logical not | 3 elements | 204.6 | 85.3 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 629.5 | 262.4 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,428.0 | 1,012.0 | 2.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 470.3 | 196.0 | 2.40× faster |
| fmax | 3 elements | 234.0 | 97.5 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,428.0 | 1,011.5 | 2.40× faster |
| ceil | 3 elements | 204.3 | 85.1 | 2.40× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,066.8 | 6,274.2 | 2.40× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,428.1 | 1,011.0 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,301.6 | 957.1 | 2.40× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 7,434.8 | 3,090.5 | 2.41× faster |
| diagonal | 1 × 3 | 500.6 | 208.0 | 2.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 597.5 | 248.2 | 2.41× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 479.8 | 199.2 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,681.0 | 1,113.0 | 2.41× faster |
| operator.xor | 1,024 elements | 485.9 | 201.7 | 2.41× faster |
| transpose | 16 × 64 | 272.2 | 112.9 | 2.41× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 653.4 | 270.8 | 2.41× faster |
| cos | 3 elements | 233.6 | 96.8 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,801.5 | 3,642.1 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,801.9 | 3,641.9 | 2.42× faster |
| integer greater | 1,024 elements, int64 | 404.6 | 167.4 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 743.3 | 307.5 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 467.1 | 193.2 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 313.8 | 129.6 | 2.42× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,313.2 | 542.2 | 2.42× faster |
| bincount | 3 elements | 262.0 | 108.1 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 641.8 | 264.8 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,813.0 | 4,046.9 | 2.42× faster |
| integer absolute | 1,024 elements, int64 | 405.3 | 167.1 | 2.43× faster |
| shape | 1,024 elements | 174.5 | 71.9 | 2.43× faster |
| bitwise invert | 1,024 elements | 399.5 | 164.6 | 2.43× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 5,863.9 | 2,415.3 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,599.5 | 3,541.0 | 2.43× faster |
| add | 3 elements | 223.0 | 91.8 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 607.4 | 249.8 | 2.43× faster |
| Output reuse: not equal | 512 × 3, float64 | 499.4 | 205.2 | 2.43× faster |
| logical or | 3 elements | 224.5 | 92.2 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,611.0 | 3,945.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,972.5 | 809.6 | 2.44× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,972.9 | 809.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,972.9 | 809.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,973.0 | 809.0 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 635.1 | 260.4 | 2.44× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 526.4 | 215.8 | 2.44× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 1,996.5 | 817.3 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 479.0 | 196.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 1,997.3 | 816.9 | 2.44× faster |
| Output reuse: clip | 512 × 3, float64 | 1,564.1 | 639.7 | 2.45× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 9,192.8 | 3,759.3 | 2.45× faster |
| integer abs | 1,024 elements, int64 | 407.8 | 166.7 | 2.45× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,277.0 | 1,745.3 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 535.9 | 218.5 | 2.45× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 7,740.7 | 3,155.2 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,031.3 | 827.9 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,731.0 | 1,113.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,731.0 | 1,113.0 | 2.45× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 87,324.1 | 35,584.4 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,731.9 | 1,113.0 | 2.45× faster |
| integer operator.negative | 3 elements, int64 | 210.6 | 85.8 | 2.45× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 335.8 | 136.8 | 2.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,467.2 | 1,004.8 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,699.9 | 3,541.0 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 535.9 | 218.1 | 2.46× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 4,630.4 | 1,883.0 | 2.46× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,308.7 | 2,158.3 | 2.46× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,554.6 | 1,445.1 | 2.46× faster |
| integer operator.invert | 3 elements, int64 | 212.4 | 86.3 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,237.0 | 1,315.0 | 2.46× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,170.4 | 881.3 | 2.46× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 11,802.5 | 4,783.4 | 2.47× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 491.6 | 199.2 | 2.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,313.8 | 937.4 | 2.47× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 576.2 | 233.2 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,498.0 | 3,439.0 | 2.47× faster |
| searchsorted | 1,024 elements | 9,179.9 | 3,714.2 | 2.47× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,009.5 | 812.9 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,510.0 | 3,844.5 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,305.5 | 931.9 | 2.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 951.0 | 384.4 | 2.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,044.2 | 422.0 | 2.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 605.4 | 244.2 | 2.48× faster |
| nanmax | 1,024 elements, finite/NaN | 1,615.5 | 651.6 | 2.48× faster |
| integer positive | 1,024 elements, int64 | 405.2 | 163.4 | 2.48× faster |
| unravel index | 1,024 elements | 1,570.3 | 633.2 | 2.48× faster |
| Output reuse: sign | 8 × 3, float64 | 198.4 | 80.0 | 2.48× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 565.5 | 228.0 | 2.48× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 528.4 | 213.0 | 2.48× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,304.7 | 927.5 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 528.4 | 212.6 | 2.49× faster |
| 2D vector component-wise division | pre-existing rows | 261.4 | 105.1 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 605.4 | 243.4 | 2.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,813.0 | 3,945.1 | 2.49× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 7,148.0 | 2,872.4 | 2.49× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 645.3 | 259.2 | 2.49× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,300.0 | 923.6 | 2.49× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 741.2 | 296.8 | 2.50× faster |
| bitwise not | 1,024 elements | 416.1 | 166.6 | 2.50× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 5,739.4 | 2,297.3 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,023.0 | 809.6 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,023.1 | 809.5 | 2.50× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 5,551.6 | 2,221.3 | 2.50× faster |
| Arguments: stack dtype | 512 × 3, float64 | 1,989.7 | 795.9 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,022.9 | 809.1 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,023.1 | 809.1 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,022.9 | 809.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,022.9 | 809.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,022.9 | 809.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,022.9 | 809.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,022.9 | 809.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,022.9 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,022.9 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,022.9 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,022.9 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,022.9 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,022.9 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,022.9 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,022.9 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,022.9 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,022.9 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,022.9 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,022.9 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,022.9 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,022.9 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,023.0 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,023.0 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,023.0 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,023.0 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,023.0 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,023.0 | 809.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,023.0 | 809.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,023.0 | 809.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,023.0 | 809.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,023.0 | 809.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,023.1 | 809.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,023.1 | 809.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,023.1 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,023.1 | 809.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,023.5 | 809.1 | 2.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,023.5 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,024.0 | 809.1 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,024.0 | 809.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,024.0 | 809.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,024.0 | 809.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,024.0 | 809.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,024.0 | 809.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,024.0 | 809.0 | 2.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 529.9 | 211.8 | 2.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 532.3 | 212.6 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 536.7 | 214.2 | 2.51× faster |
| operator.floordiv | 1,024 elements | 1,020.4 | 407.2 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,498.0 | 3,389.0 | 2.51× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 539.8 | 215.0 | 2.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 603.4 | 240.3 | 2.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,915.0 | 3,946.0 | 2.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 363.9 | 144.8 | 2.51× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 9,332.4 | 3,710.8 | 2.51× faster |
| integer operator.positive | 3 elements, int64 | 202.9 | 80.6 | 2.52× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 2,938.2 | 1,166.6 | 2.52× faster |
| divmod | 1,024 elements | 4,519.0 | 1,793.7 | 2.52× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 482.1 | 191.3 | 2.52× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,061.5 | 5,575.2 | 2.52× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 524.4 | 207.9 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 480.6 | 190.5 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,076.3 | 822.8 | 2.52× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 5,942.0 | 2,354.7 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,246.6 | 890.0 | 2.52× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,965.0 | 3,946.0 | 2.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 485.3 | 192.1 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 633.9 | 250.6 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 484.1 | 191.3 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,495.4 | 590.8 | 2.53× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,921.9 | 759.0 | 2.53× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,922.0 | 759.0 | 2.53× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,922.5 | 759.0 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,611.0 | 3,793.9 | 2.53× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,923.0 | 759.0 | 2.53× faster |
| integer greater | 3 elements, int64 | 206.8 | 81.6 | 2.53× faster |
| invert | 1,024 elements | 423.3 | 167.0 | 2.53× faster |
| round.decimals | 3 elements | 1,374.5 | 541.7 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,339.0 | 1,315.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,338.0 | 1,315.0 | 2.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,015.9 | 3,945.0 | 2.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 483.7 | 190.5 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,339.0 | 1,315.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,339.0 | 1,315.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,339.0 | 1,315.0 | 2.54× faster |
| sum method: out | 8 × 4 × 3, float64 | 900.4 | 354.1 | 2.54× faster |
| copy | 1,024 elements | 422.2 | 166.0 | 2.54× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 534.7 | 210.2 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,833.0 | 1,112.9 | 2.55× faster |
| floor | 3 elements | 203.4 | 79.9 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,027.3 | 796.3 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,214.6 | 869.8 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 714.5 | 280.6 | 2.55× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 5,696.6 | 2,236.6 | 2.55× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 5,670.8 | 2,225.9 | 2.55× faster |
| Array method: prod | 3 elements | 403.8 | 158.4 | 2.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,066.5 | 3,945.5 | 2.55× faster |
| full | 1,024 elements | 623.0 | 244.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,327.0 | 910.9 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 476.6 | 186.5 | 2.56× faster |
| fmin | 3 elements | 251.4 | 98.3 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 523.6 | 204.7 | 2.56× faster |
| arange | 3 elements | 244.8 | 95.6 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,148.0 | 1,619.0 | 2.56× faster |
| Output reuse: isnan | 8 × 3, float64 | 188.4 | 73.5 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 662.7 | 258.5 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,074.0 | 809.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,074.0 | 809.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,074.0 | 809.0 | 2.56× faster |
| integer greater equal | 3 elements, int64 | 212.8 | 83.0 | 2.56× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 533.1 | 207.9 | 2.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 357.4 | 139.3 | 2.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 533.5 | 207.9 | 2.57× faster |
| around.decimals | 1,024 elements | 1,938.9 | 755.5 | 2.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,179.0 | 4,350.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,821.0 | 708.5 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,821.0 | 708.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,821.0 | 708.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,821.0 | 708.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,821.1 | 708.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,821.1 | 708.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,821.0 | 707.9 | 2.57× faster |
| greater equal | 3 elements | 224.6 | 87.3 | 2.57× faster |
| integer pow | 3 elements, int64 | 214.6 | 83.4 | 2.57× faster |
| integer power | 3 elements, int64 | 214.2 | 83.2 | 2.57× faster |
| bool | scalar 1,024 | 162.0 | 62.9 | 2.58× faster |
| integer add | 3 elements, int64 | 212.5 | 82.5 | 2.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 975.0 | 378.1 | 2.58× faster |
| 3D vector absolute value | pre-existing rows | 220.5 | 85.5 | 2.58× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 334.8 | 129.8 | 2.58× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,247.8 | 871.0 | 2.58× faster |
| divide | 3 elements | 214.2 | 83.0 | 2.58× faster |
| not equal | 3 elements | 226.6 | 87.8 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 535.9 | 207.5 | 2.58× faster |
| bool | scalar 3 | 162.0 | 62.7 | 2.58× faster |
| equal | 3 elements | 220.6 | 85.3 | 2.59× faster |
| round.decimals | 1,024 elements | 1,922.5 | 743.1 | 2.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,126.9 | 822.0 | 2.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,218.0 | 3,946.0 | 2.59× faster |
| subtract | 3 elements | 228.3 | 88.1 | 2.59× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 497.9 | 192.1 | 2.59× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 492.0 | 189.7 | 2.59× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 490.4 | 188.9 | 2.60× faster |
| integer operator.absolute | 1,024 elements, int64 | 411.1 | 158.3 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,630.0 | 1,012.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,630.0 | 1,012.0 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,630.1 | 1,012.0 | 2.60× faster |
| shape | 3 elements | 163.5 | 62.9 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 536.3 | 206.3 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,630.1 | 1,011.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,631.0 | 1,011.0 | 2.60× faster |
| integer not equal | 3 elements, int64 | 218.6 | 84.0 | 2.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 362.0 | 139.1 | 2.60× faster |
| logical or | 1,024 elements | 701.2 | 269.2 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 3,561.1 | 1,365.8 | 2.61× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 562.8 | 215.8 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 494.8 | 189.7 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 536.3 | 205.5 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,755.0 | 1,821.0 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,755.0 | 1,821.0 | 2.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 182.9 | 70.0 | 2.61× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 549.3 | 210.2 | 2.61× faster |
| operator.divmod | 1,024 elements | 1,713.6 | 655.6 | 2.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,439.0 | 1,315.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,500.9 | 573.8 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 572.6 | 218.9 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,440.0 | 1,315.0 | 2.62× faster |
| true divide | 3 elements | 218.7 | 83.6 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,440.0 | 1,314.9 | 2.62× faster |
| integer equal | 3 elements, int64 | 216.4 | 82.7 | 2.62× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,205.8 | 5,427.2 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 770.2 | 294.0 | 2.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 324.8 | 123.9 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,124.0 | 809.5 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,249.0 | 1,619.0 | 2.62× faster |
| multiply | 3 elements | 228.4 | 87.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,124.0 | 809.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,124.0 | 809.0 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,124.0 | 809.0 | 2.63× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 502.0 | 191.2 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,125.0 | 809.1 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,125.0 | 809.0 | 2.63× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,125.0 | 809.0 | 2.63× faster |
| greater | 3 elements | 227.3 | 86.5 | 2.63× faster |
| integer less equal | 3 elements, int64 | 218.2 | 83.0 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 551.7 | 209.8 | 2.63× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,055.6 | 1,161.6 | 2.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,117.0 | 3,845.0 | 2.63× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 994.9 | 378.0 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,529.5 | 961.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,287.4 | 868.2 | 2.63× faster |
| integer less | 3 elements, int64 | 217.9 | 82.7 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,226.5 | 844.9 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 604.6 | 229.2 | 2.64× faster |
| Array protocol: pickle | 3 int64 elements | 3,357.0 | 1,272.5 | 2.64× faster |
| integer operator.invert | 1,024 elements, int64 | 420.8 | 159.4 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,420.0 | 3,945.9 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 999.8 | 378.0 | 2.64× faster |
| transpose | 1 × 3 | 288.4 | 108.9 | 2.65× faster |
| bitwise or | 3 elements | 221.4 | 83.6 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,681.0 | 1,012.0 | 2.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,681.0 | 1,012.0 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 370.7 | 139.9 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,285.4 | 862.3 | 2.65× faster |
| less equal | 3 elements | 228.6 | 86.2 | 2.65× faster |
| integer operator.add | 1,024 elements, int64 | 497.9 | 187.5 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 489.2 | 184.2 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,027.0 | 4,148.0 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,028.0 | 4,148.0 | 2.66× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,433.6 | 915.3 | 2.66× faster |
| Output reuse: signbit | 8 × 3, float64 | 175.5 | 66.0 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 530.3 | 199.2 | 2.66× faster |
| bitwise and | 3 elements | 220.3 | 82.7 | 2.66× faster |
| floor divide | 3 elements | 231.3 | 86.8 | 2.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,022.9 | 759.0 | 2.67× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,323.8 | 4,997.7 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,521.0 | 3,945.5 | 2.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,024.0 | 759.0 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,522.0 | 3,945.0 | 2.67× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,406.2 | 5,775.2 | 2.67× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,340.9 | 4,249.1 | 2.67× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 10,631.6 | 3,980.7 | 2.67× faster |
| 3D vector unary plus | pre-existing rows | 219.1 | 82.0 | 2.67× faster |
| 2D vector unary plus | pre-existing rows | 218.3 | 81.7 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 433.1 | 162.0 | 2.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,944.6 | 1,101.0 | 2.67× faster |
| integer divmod | 1,024 elements, int64 | 1,721.7 | 643.3 | 2.68× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,055.1 | 767.5 | 2.68× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,618.4 | 604.0 | 2.68× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 564.3 | 210.6 | 2.68× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,089.2 | 4,881.4 | 2.68× faster |
| reshape | 3 elements | 482.2 | 179.8 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,290.5 | 854.0 | 2.68× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 21,042.3 | 7,843.3 | 2.68× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,642.0 | 3,965.8 | 2.68× faster |
| less | 3 elements | 227.6 | 84.8 | 2.68× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,523.1 | 4,289.5 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 628.0 | 233.6 | 2.69× faster |
| Array method: any | 3 elements | 638.5 | 237.5 | 2.69× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,175.0 | 809.0 | 2.69× faster |
| Output reuse: sqrt | 8 × 3, float64 | 203.9 | 75.8 | 2.69× faster |
| fliplr | 1,024 elements | 244.7 | 90.9 | 2.69× faster |
| Output reuse: invert | 512 × 3, int64 | 435.7 | 161.8 | 2.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,731.0 | 1,012.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,731.0 | 1,012.0 | 2.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,731.9 | 1,012.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,732.0 | 1,012.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,732.0 | 1,012.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,732.0 | 1,012.0 | 2.70× faster |
| Output reuse: square | 8 × 3, float64 | 180.9 | 67.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,927.0 | 4,046.9 | 2.70× faster |
| integer operator.positive | 1,024 elements, int64 | 472.4 | 174.4 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,420.5 | 3,845.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,922.0 | 709.1 | 2.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 661.9 | 244.2 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 492.8 | 181.8 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,922.0 | 709.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,921.9 | 708.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,922.0 | 708.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,922.0 | 708.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,922.0 | 708.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,922.0 | 708.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,922.0 | 708.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,922.0 | 708.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,922.0 | 708.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,922.0 | 708.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,922.0 | 708.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,922.0 | 708.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,922.0 | 708.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,922.0 | 708.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,922.0 | 708.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,922.0 | 708.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,922.0 | 708.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,922.0 | 708.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,922.0 | 708.0 | 2.71× faster |
| nonzero | 3 elements | 867.2 | 319.4 | 2.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,922.5 | 708.0 | 2.72× faster |
| integer subtract | 3 elements, int64 | 216.2 | 79.6 | 2.72× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,923.1 | 708.0 | 2.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,923.1 | 708.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,723.9 | 3,946.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,724.0 | 3,946.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,723.5 | 3,945.1 | 2.72× faster |
| 3D vector negation | pre-existing rows | 219.0 | 80.5 | 2.72× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 9,663.2 | 3,550.2 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,117.0 | 777.7 | 2.72× faster |
| Output reuse: divmod | 512 × 3, float64 | 6,706.0 | 2,462.2 | 2.72× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,034.9 | 1,112.9 | 2.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,035.0 | 1,112.9 | 2.73× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,035.1 | 1,112.9 | 2.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,035.5 | 1,113.0 | 2.73× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 255.7 | 93.7 | 2.73× faster |
| integer multiply | 3 elements, int64 | 215.6 | 79.0 | 2.73× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,320.9 | 850.4 | 2.73× faster |
| 2D vector addition | pre-existing rows | 228.7 | 83.7 | 2.73× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,074.0 | 759.0 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,322.1 | 849.7 | 2.73× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 563.9 | 206.3 | 2.73× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 571.8 | 208.7 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,825.0 | 3,946.0 | 2.74× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,164.0 | 5,160.0 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 599.9 | 218.5 | 2.75× faster |
| fmin.different | 3 elements | 217.8 | 79.3 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 566.7 | 206.3 | 2.75× faster |
| Arguments: unique equal nan | 512 elements | 6,068.6 | 2,208.6 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 583.3 | 212.2 | 2.75× faster |
| Array method: min | 3 elements | 323.1 | 117.5 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,225.0 | 809.1 | 2.75× faster |
| 2D vector negation | pre-existing rows | 218.9 | 79.6 | 2.75× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,386.8 | 1,230.0 | 2.75× faster |
| full like | 1,024 elements | 740.6 | 268.9 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,875.5 | 3,946.0 | 2.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,366.0 | 5,210.5 | 2.76× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 575.8 | 208.7 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,868.0 | 2,124.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,623.0 | 3,845.0 | 2.76× faster |
| 2D vector subtraction | pre-existing rows | 242.3 | 87.7 | 2.76× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 572.2 | 207.1 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,623.0 | 3,844.0 | 2.76× faster |
| Arguments: reshape copy | 8 × 3, float64 | 676.5 | 244.5 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,283.0 | 824.4 | 2.77× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,145.4 | 5,829.5 | 2.77× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 582.5 | 210.2 | 2.77× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 597.8 | 215.7 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,085.5 | 1,112.9 | 2.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,053.7 | 379.9 | 2.77× faster |
| right shift | 3 elements | 220.0 | 79.3 | 2.77× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 855.6 | 308.4 | 2.77× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 436.4 | 157.1 | 2.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 535.1 | 192.5 | 2.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,290.5 | 823.6 | 2.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 554.1 | 199.2 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,294.1 | 824.4 | 2.78× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,076.9 | 1,105.7 | 2.78× faster |
| Output reuse: minimum | 512 × 3, float64 | 705.6 | 253.5 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 660.0 | 237.1 | 2.78× faster |
| Array method: max | 3 elements | 323.2 | 116.1 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 635.9 | 228.4 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,972.5 | 708.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,972.9 | 708.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,973.0 | 708.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,973.0 | 707.9 | 2.79× faster |
| Output reuse: maximum | 512 × 3, float64 | 707.1 | 253.7 | 2.79× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 513.0 | 184.0 | 2.79× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 591.7 | 212.2 | 2.79× faster |
| floor divide | 1,024 elements | 4,176.8 | 1,497.2 | 2.79× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 602.5 | 215.7 | 2.79× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,222.2 | 2,226.9 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,291.7 | 820.0 | 2.79× faster |
| left shift | 3 elements | 205.5 | 73.5 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,222.0 | 2,225.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,263.2 | 808.2 | 2.80× faster |
| Output reuse: floor | 8 × 3, float64 | 176.7 | 63.1 | 2.80× faster |
| Output reuse: isinf | 8 × 3, float64 | 198.4 | 70.8 | 2.80× faster |
| bitwise xor | 3 elements | 504.8 | 180.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,926.0 | 3,895.0 | 2.81× faster |
| eye | 32 × 32 | 1,036.5 | 369.3 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 710.6 | 252.9 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 573.0 | 203.9 | 2.81× faster |
| count nonzero | 3 elements | 228.2 | 81.2 | 2.81× faster |
| squeeze | 1 × 3 | 221.2 | 78.7 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,521.0 | 3,743.1 | 2.81× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 567.1 | 201.5 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 596.7 | 211.8 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,136.0 | 1,113.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,136.0 | 1,113.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,136.0 | 1,112.9 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,136.0 | 1,112.9 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,136.0 | 1,112.9 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,136.5 | 1,113.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,137.0 | 1,113.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,137.0 | 1,112.9 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,137.0 | 1,112.9 | 2.82× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,433.2 | 863.2 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,272.0 | 2,225.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,272.5 | 2,225.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,136.0 | 1,112.0 | 2.82× faster |
| mod | 3 elements | 235.4 | 83.4 | 2.82× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,084.8 | 737.5 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 601.5 | 212.6 | 2.83× faster |
| remainder | 3 elements | 233.9 | 82.6 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,580.0 | 910.9 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,304.3 | 813.3 | 2.83× faster |
| all | 1,024 elements | 1,207.1 | 425.9 | 2.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,731.1 | 961.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,285.8 | 803.8 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,743.0 | 1,316.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,743.0 | 1,315.0 | 2.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,743.0 | 1,315.0 | 2.85× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,292.9 | 804.2 | 2.85× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,023.1 | 709.0 | 2.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,022.9 | 708.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,023.1 | 708.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,023.1 | 708.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,023.1 | 708.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,023.1 | 707.9 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,023.5 | 708.0 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 597.1 | 208.7 | 2.86× faster |
| Arguments: bincount weights | 512 elements | 825.8 | 288.6 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 337.1 | 117.8 | 2.86× faster |
| Output reuse: trunc | 8 × 3, float64 | 195.6 | 68.3 | 2.86× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,175.0 | 759.0 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,291.3 | 799.5 | 2.87× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 598.3 | 208.7 | 2.87× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,282.2 | 795.9 | 2.87× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,528.9 | 533.1 | 2.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,513.5 | 1,922.0 | 2.87× faster |
| interp.periodic | 1,024 elements | 21,374.7 | 7,432.9 | 2.88× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 991.4 | 344.0 | 2.88× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 598.3 | 207.5 | 2.88× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,447.0 | 848.5 | 2.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 576.2 | 199.6 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,630.1 | 910.9 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,631.0 | 911.0 | 2.89× faster |
| copy | 3 elements | 289.1 | 100.1 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,631.0 | 910.9 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,631.0 | 910.5 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,630.1 | 910.0 | 2.89× faster |
| integer operator.greater equal | 3 elements, int64 | 223.5 | 77.3 | 2.89× faster |
| Array method: all | 1,024 elements | 691.7 | 239.1 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,564.0 | 1,922.0 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,564.0 | 1,922.0 | 2.89× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,318.4 | 455.0 | 2.90× faster |
| outer | 1,024 elements | 5,627.5 | 1,941.1 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,867.9 | 2,024.0 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 594.8 | 205.1 | 2.90× faster |
| Output reuse: isfinite | 8 × 3, float64 | 183.7 | 63.3 | 2.90× faster |
| Output reuse: abs | 8 × 3, float64 | 210.4 | 72.5 | 2.90× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 396.8 | 136.7 | 2.90× faster |
| diagonal | 32 × 32 | 2,705.2 | 931.8 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,237.0 | 1,113.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,237.5 | 1,112.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,404.3 | 825.5 | 2.91× faster |
| Output reuse: negative | 8 × 3, float64 | 210.8 | 72.3 | 2.92× faster |
| diag | 3 elements | 716.4 | 245.7 | 2.92× faster |
| Output reuse: rint | 8 × 3, float64 | 173.0 | 59.3 | 2.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 799.5 | 273.9 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,844.0 | 1,315.0 | 2.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,294.9 | 784.8 | 2.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,918.5 | 2,023.0 | 2.93× faster |
| flip | 1,024 elements | 309.1 | 105.6 | 2.93× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 640.2 | 218.7 | 2.93× faster |
| normalize | 1,024 elements | 1,657.8 | 566.3 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,432.4 | 829.5 | 2.93× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 589.6 | 200.8 | 2.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 178.2 | 60.6 | 2.94× faster |
| fliplr | 3 elements | 259.4 | 88.1 | 2.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,968.0 | 2,023.1 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,969.0 | 2,023.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,272.5 | 2,125.0 | 2.95× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 611.8 | 207.1 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,576.0 | 2,226.0 | 2.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 243.6 | 82.4 | 2.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 240.3 | 81.2 | 2.96× faster |
| isclose | 128 × 128, strided int64, broadcast column | 43,764.6 | 14,785.6 | 2.96× faster |
| operator.xor | 3 elements | 234.1 | 79.0 | 2.96× faster |
| vstack | 1,024 elements | 1,727.6 | 582.8 | 2.96× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,202.0 | 742.2 | 2.97× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 339.3 | 114.2 | 2.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,626.5 | 2,226.0 | 2.98× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 13,821.8 | 4,635.6 | 2.98× faster |
| Arguments: take clip | 512 × 3, float64 | 1,631.5 | 547.1 | 2.98× faster |
| ones | 1,024 elements | 673.3 | 225.1 | 2.99× faster |
| Output reuse: fabs | 8 × 3, float64 | 208.9 | 69.8 | 2.99× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 13,850.6 | 4,624.8 | 2.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,560.6 | 520.9 | 3.00× faster |
| integer operator.less | 3 elements, int64 | 237.0 | 79.1 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,124.0 | 708.6 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,034.9 | 1,012.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,034.9 | 1,012.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,034.9 | 1,012.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,034.9 | 1,012.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,034.9 | 1,012.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,821.0 | 607.1 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,918.5 | 1,972.9 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,339.0 | 1,113.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,339.0 | 1,113.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,124.0 | 708.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,339.0 | 1,113.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,070.0 | 2,022.9 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,677.0 | 2,224.9 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,731.0 | 910.0 | 3.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,428.0 | 809.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 607.8 | 202.3 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,808.4 | 601.5 | 3.01× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 3,812.0 | 1,265.8 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,404.5 | 4,451.0 | 3.01× faster |
| Arguments: interp period | 512 elements | 8,331.9 | 2,765.7 | 3.01× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,817.9 | 603.4 | 3.01× faster |
| integer operator.less equal | 3 elements, int64 | 240.5 | 79.8 | 3.01× faster |
| integer operator.equal | 3 elements, int64 | 239.8 | 79.5 | 3.02× faster |
| eye | 2 × 2 | 708.9 | 235.0 | 3.02× faster |
| integer operator.not equal | 3 elements, int64 | 239.9 | 79.3 | 3.03× faster |
| random.randint | 1,024 elements | 8,012.4 | 2,648.2 | 3.03× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,102.7 | 364.2 | 3.03× faster |
| intp | scalar 3 | 187.0 | 61.7 | 3.03× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 337.8 | 111.4 | 3.03× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 490.5 | 161.6 | 3.04× faster |
| Output reuse: fmax | 8 × 3, float64 | 291.4 | 96.0 | 3.04× faster |
| int64 | scalar 3 | 186.5 | 61.4 | 3.04× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,022.2 | 664.3 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,556.0 | 4,452.0 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,557.0 | 4,451.0 | 3.05× faster |
| Output reuse: positive | 8 × 3, float64 | 212.6 | 69.8 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,003.1 | 657.6 | 3.05× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,085.5 | 1,012.0 | 3.05× faster |
| sort | 3 elements, non-monotonic | 510.1 | 167.3 | 3.05× faster |
| int64 | scalar 1,024 | 188.2 | 61.7 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,868.0 | 1,922.5 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,565.0 | 1,821.0 | 3.06× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 627.6 | 205.1 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,631.0 | 859.5 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,677.0 | 2,175.5 | 3.07× faster |
| intp | scalar 1,024 | 188.7 | 61.4 | 3.07× faster |
| frombuffer.offset | 3 elements | 364.8 | 118.5 | 3.08× faster |
| integer operator.power | 1,024 elements, int64 | 1,285.4 | 417.2 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,743.5 | 1,214.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,744.0 | 1,214.0 | 3.08× faster |
| operator.left shift | 3 elements | 231.4 | 74.9 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,440.0 | 1,113.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,440.1 | 1,112.9 | 3.09× faster |
| frombuffer.offset | 1,024 elements | 365.4 | 118.2 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,634.3 | 852.0 | 3.09× faster |
| Output reuse: invert | 8 × 3, int64 | 191.5 | 61.9 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,136.0 | 1,012.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,136.0 | 1,012.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,136.0 | 1,012.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,136.0 | 1,012.0 | 3.10× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,408.6 | 3,034.9 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,409.0 | 3,035.0 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,272.9 | 2,023.1 | 3.10× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,105.0 | 2,934.0 | 3.10× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,759.6 | 566.3 | 3.11× faster |
| Output reuse: sum | 512 × 3, float64 | 4,459.2 | 1,435.0 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,817.5 | 1,871.6 | 3.11× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 366.3 | 117.8 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,665.0 | 1,821.6 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,665.5 | 1,821.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,557.0 | 4,350.0 | 3.12× faster |
| flip | 3 elements | 333.8 | 107.1 | 3.12× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 339.5 | 108.9 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,253.1 | 4,249.0 | 3.12× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,911.9 | 933.2 | 3.12× faster |
| integer operator.absolute | 3 elements, int64 | 231.6 | 74.2 | 3.12× faster |
| Output reuse: hypot | 8 × 3, float64 | 352.7 | 112.9 | 3.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,794.0 | 1,214.0 | 3.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,529.0 | 809.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,170.9 | 1,973.0 | 3.13× faster |
| integer operator.subtract | 3 elements, int64 | 234.6 | 74.9 | 3.13× faster |
| arange | 1,024 elements | 551.6 | 175.8 | 3.14× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,608.0 | 1,149.8 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,225.0 | 708.5 | 3.14× faster |
| in-place mod | 1,024 elements | 2,189.0 | 697.0 | 3.14× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 936.5 | 298.1 | 3.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 342.2 | 108.9 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,225.0 | 708.0 | 3.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,225.0 | 708.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,225.0 | 708.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,354.0 | 4,248.9 | 3.14× faster |
| Output reuse: fmin | 8 × 3, float64 | 300.8 | 95.7 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,226.0 | 708.0 | 3.14× faster |
| operator.right shift | 3 elements | 235.3 | 74.8 | 3.15× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,051.0 | 4,148.0 | 3.15× faster |
| integer operator.multiply | 3 elements, int64 | 236.9 | 75.2 | 3.15× faster |
| integer operator.bitwise and | 3 elements, int64 | 238.5 | 75.7 | 3.15× faster |
| integer operator.bitwise or | 3 elements, int64 | 238.6 | 75.7 | 3.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,753.7 | 873.0 | 3.15× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,070.0 | 1,923.0 | 3.16× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,105.1 | 2,883.5 | 3.16× faster |
| trace | 32 × 32 | 1,599.3 | 504.4 | 3.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,456.1 | 774.2 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,215.5 | 698.0 | 3.17× faster |
| Output reuse: copysign | 8 × 3, float64 | 291.1 | 91.7 | 3.17× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,133.0 | 356.7 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,272.5 | 1,973.0 | 3.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,149.4 | 675.4 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,202.5 | 4,148.0 | 3.18× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 7,351.2 | 2,309.1 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,647.8 | 831.5 | 3.18× faster |
| count nonzero | 1,024 elements | 514.9 | 161.3 | 3.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,340.0 | 419.1 | 3.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,237.0 | 1,012.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,238.0 | 1,012.1 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,475.0 | 2,022.9 | 3.20× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,763.6 | 859.9 | 3.21× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 10,434.1 | 3,245.6 | 3.21× faster |
| integer pow | 1,024 elements, int64 | 1,259.8 | 391.7 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,934.0 | 910.9 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,934.0 | 910.9 | 3.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,934.0 | 910.9 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,356.9 | 420.9 | 3.22× faster |
| 3D vector addition | pre-existing rows | 239.2 | 74.1 | 3.23× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,582.9 | 1,419.1 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,248.9 | 1,315.0 | 3.23× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,076.0 | 951.9 | 3.23× faster |
| Output reuse: divide | 8 × 3, float64 | 289.9 | 89.7 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,250.0 | 1,315.0 | 3.23× faster |
| random.rand | 3 elements | 414.2 | 128.1 | 3.23× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 18,535.0 | 5,731.6 | 3.23× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 18,319.5 | 5,663.3 | 3.23× faster |
| take | 1,024 elements | 1,187.0 | 366.9 | 3.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,658.8 | 821.6 | 3.24× faster |
| integer power | 1,024 elements, int64 | 1,264.6 | 390.2 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 15,803.5 | 4,860.5 | 3.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,521.7 | 773.0 | 3.26× faster |
| matmul | 3 elements | 414.3 | 126.9 | 3.26× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 11,762.8 | 3,602.8 | 3.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,662.0 | 814.5 | 3.27× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,984.5 | 911.1 | 3.28× faster |
| diff | 1,024 elements | 1,485.9 | 452.7 | 3.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,823.6 | 859.9 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,326.0 | 708.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,326.4 | 708.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,327.0 | 708.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,665.0 | 1,720.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,338.0 | 1,012.1 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,338.0 | 1,012.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,338.9 | 1,012.0 | 3.30× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,337.0 | 708.2 | 3.30× faster |
| Output reuse: logical not | 512 × 3, float64 | 750.4 | 227.3 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,339.0 | 1,011.0 | 3.30× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,891.9 | 571.6 | 3.31× faster |
| positive | 1,024 elements | 562.4 | 169.8 | 3.31× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 970.8 | 293.1 | 3.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,647.0 | 799.1 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,373.0 | 1,922.5 | 3.31× faster |
| array equal | 1,024 elements | 997.8 | 300.9 | 3.32× faster |
| linspace: dtype=float64 | 512 samples | 2,858.0 | 860.0 | 3.32× faster |
| Output reuse: copysign | 512 × 3, float64 | 947.1 | 284.9 | 3.32× faster |
| Array protocol: iter | 3 int64 elements | 409.3 | 122.9 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,034.9 | 910.9 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,034.9 | 910.9 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,034.9 | 910.0 | 3.34× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,035.1 | 910.0 | 3.34× faster |
| Output reuse: add | 8 × 3, float64 | 290.4 | 87.0 | 3.34× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,782.1 | 832.3 | 3.34× faster |
| fromiter | 1,024 elements | 12,948.2 | 3,870.0 | 3.35× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,647.5 | 491.6 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,774.2 | 826.7 | 3.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,572.7 | 766.3 | 3.36× faster |
| array equiv | 1,024 elements | 1,197.0 | 356.1 | 3.36× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 588.0 | 174.8 | 3.36× faster |
| vstack | 3 elements | 1,255.2 | 372.8 | 3.37× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,273.1 | 675.0 | 3.37× faster |
| isclose | 128 × 128, strided float64, broadcast column | 42,719.8 | 12,659.2 | 3.37× faster |
| sign | 1,024 elements | 986.8 | 291.8 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,451.0 | 1,315.0 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,451.0 | 1,315.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,440.1 | 1,012.0 | 3.40× faster |
| Array method: sum | 1,024 elements | 478.0 | 140.6 | 3.40× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,440.0 | 1,011.5 | 3.40× faster |
| random.rand | 1,024 elements | 3,617.3 | 1,062.6 | 3.40× faster |
| integer mod | 1,024 elements, int64 | 1,431.1 | 420.3 | 3.40× faster |
| cumprod | 1,024 elements | 3,676.5 | 1,079.2 | 3.41× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,623.7 | 475.5 | 3.41× faster |
| allclose | 128 × 128, strided float64, broadcast column | 44,380.9 | 12,995.4 | 3.42× faster |
| Arguments: searchsorted right | 512 elements | 696.4 | 203.9 | 3.42× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 749.4 | 219.2 | 3.42× faster |
| integer remainder | 1,024 elements, int64 | 1,429.8 | 418.1 | 3.42× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 473.4 | 138.3 | 3.42× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,428.0 | 709.0 | 3.42× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 707.2 | 206.5 | 3.42× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 471.9 | 137.5 | 3.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 646.5 | 188.1 | 3.44× faster |
| broadcast arrays | 3 elements | 839.2 | 243.9 | 3.44× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 625.6 | 181.8 | 3.44× faster |
| vecdot | 3 elements | 366.6 | 106.1 | 3.46× faster |
| array equiv | 3 elements | 896.4 | 259.4 | 3.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 631.1 | 182.6 | 3.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,608.6 | 465.4 | 3.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 757.5 | 219.0 | 3.46× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 474.1 | 136.9 | 3.46× faster |
| ones like | 1,024 elements | 873.7 | 252.2 | 3.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 485.3 | 139.9 | 3.47× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 867.9 | 250.1 | 3.47× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 556.8 | 160.4 | 3.47× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 419.5 | 120.7 | 3.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 484.1 | 139.1 | 3.48× faster |
| flatnonzero | 3 elements | 1,579.8 | 451.9 | 3.50× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,778.7 | 3,080.2 | 3.50× faster |
| 2D vector addition | indexed row, tuple as left operand | 458.0 | 130.8 | 3.50× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 662.3 | 188.2 | 3.52× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 485.3 | 137.9 | 3.52× faster |
| divmod | 3 elements | 512.8 | 145.2 | 3.53× faster |
| trace | 1 × 3 | 3,957.1 | 1,119.4 | 3.54× faster |
| identity | 32 × 32 | 1,402.3 | 396.3 | 3.54× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 453.6 | 128.1 | 3.54× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 461.3 | 130.1 | 3.55× faster |
| squared length | 128 values, packed bool | 172.2 | 48.5 | 3.55× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,098.2 | 1,153.9 | 3.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,591.6 | 729.5 | 3.55× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,891.9 | 3,063.8 | 3.56× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,144.1 | 1,727.7 | 3.56× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,856.3 | 521.9 | 3.56× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,010.0 | 564.8 | 3.56× faster |
| argmax | 1,024 elements | 1,068.4 | 300.2 | 3.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,471.7 | 413.3 | 3.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,089.8 | 306.0 | 3.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,515.8 | 705.8 | 3.56× faster |
| Arguments: fromiter count | 512 Python integers | 6,760.1 | 1,895.2 | 3.57× faster |
| logical not | 1,024 elements | 642.2 | 179.8 | 3.57× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 622.8 | 174.3 | 3.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,861.3 | 520.1 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,350.0 | 1,214.0 | 3.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,787.8 | 498.7 | 3.58× faster |
| ix  | 1,024 elements | 1,525.7 | 425.5 | 3.59× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 467.0 | 130.0 | 3.59× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,374.3 | 1,216.8 | 3.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,152.6 | 597.9 | 3.60× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 2,664.5 | 739.5 | 3.60× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,900.1 | 527.2 | 3.60× faster |
| mod | 1,024 elements | 4,215.9 | 1,169.4 | 3.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,972.8 | 546.3 | 3.61× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,124.2 | 1,417.7 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,755.0 | 1,315.0 | 3.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,755.0 | 1,315.0 | 3.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,755.0 | 1,315.0 | 3.62× faster |
| Output reuse: left shift | 512 × 3, int64 | 607.5 | 168.0 | 3.62× faster |
| remainder | 1,024 elements | 4,224.2 | 1,167.2 | 3.62× faster |
| 3D vector addition | indexed row, tuple as left operand | 474.1 | 130.7 | 3.63× faster |
| Output reuse: subtract | 8 × 3, float64 | 295.1 | 81.3 | 3.63× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,923.4 | 1,078.9 | 3.64× faster |
| Array method: prod | 1,024 elements | 1,514.5 | 416.4 | 3.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 2,810.2 | 772.2 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,823.4 | 500.7 | 3.64× faster |
| Output reuse: right shift | 512 × 3, int64 | 608.5 | 167.0 | 3.64× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,263.1 | 895.3 | 3.64× faster |
| where | 1,024 elements | 970.2 | 265.7 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 474.8 | 130.0 | 3.65× faster |
| Arguments: index tuple | 512 × 3, float64 | 945.1 | 258.7 | 3.65× faster |
| integer operator.matmul | 3 elements, int64 | 401.9 | 110.0 | 3.65× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 737.5 | 201.4 | 3.66× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 425.8 | 116.2 | 3.66× faster |
| broadcast arrays | 1,024 elements | 893.1 | 243.7 | 3.66× faster |
| squared length | 16,384 values, packed bool | 690.6 | 188.4 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 479.5 | 130.8 | 3.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,338.1 | 910.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 470.1 | 128.1 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,689.5 | 460.3 | 3.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,767.5 | 753.2 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,629.6 | 714.9 | 3.68× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 151,671.6 | 41,109.8 | 3.69× faster |
| count nonzero | 16,384 values, packed bool | 694.2 | 188.1 | 3.69× faster |
| ravel multi index | 3 elements | 558.6 | 151.3 | 3.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,050.1 | 825.2 | 3.70× faster |
| ix  | 3 elements | 1,513.3 | 409.2 | 3.70× faster |
| array equal | 3 elements | 749.8 | 202.5 | 3.70× faster |
| sort | 16 × 64, bool, strided axis 0 | 10,650.6 | 2,875.2 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 473.1 | 127.7 | 3.70× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,328.6 | 2,787.5 | 3.71× faster |
| Output reuse: minimum | 8 × 3, float64 | 300.3 | 81.0 | 3.71× faster |
| linalg.norm | 1,024 elements | 1,042.8 | 281.0 | 3.71× faster |
| matmul | 1,024 elements | 765.7 | 206.1 | 3.72× faster |
| diff | 3 elements | 1,249.7 | 336.3 | 3.72× faster |
| Array method: any | 1,024 elements | 796.4 | 214.3 | 3.72× faster |
| Arguments: take clip | 8 × 3, float64 | 663.6 | 178.3 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 484.3 | 129.9 | 3.73× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,485.8 | 1,200.6 | 3.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,350.1 | 1,163.5 | 3.74× faster |
| Output reuse: mean | 512 × 3, float64 | 5,438.0 | 1,453.0 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 490.9 | 131.1 | 3.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,035.1 | 809.1 | 3.75× faster |
| Output reuse: maximum | 8 × 3, float64 | 301.3 | 80.3 | 3.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,705.7 | 1,253.5 | 3.75× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 19,204.3 | 5,113.8 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,447.8 | 651.7 | 3.76× faster |
| linspace: dtype=bool | 512 samples | 3,116.0 | 829.6 | 3.76× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,482.6 | 660.4 | 3.76× faster |
| linspace: dtype=int64 | 512 samples | 3,465.0 | 920.7 | 3.76× faster |
| Output reuse: positive | 512 × 3, float64 | 759.9 | 201.9 | 3.76× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 654.8 | 173.9 | 3.77× faster |
| linspace: retstep=True | 512 samples | 2,670.8 | 708.2 | 3.77× faster |
| rollaxis | 1 × 3 | 461.4 | 122.3 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,382.6 | 631.5 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,439.0 | 911.0 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,440.0 | 910.9 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,440.0 | 910.5 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 489.4 | 129.5 | 3.78× faster |
| where | 3 elements | 428.3 | 113.3 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,440.1 | 910.0 | 3.78× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,241.4 | 5,089.5 | 3.78× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 152,038.2 | 40,158.0 | 3.79× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,563.7 | 411.6 | 3.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 526.0 | 138.3 | 3.80× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 547.7 | 143.9 | 3.81× faster |
| identity | 2 × 2 | 1,132.9 | 297.6 | 3.81× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 162.8 | 42.7 | 3.81× faster |
| Arguments: diff order axis | 512 × 3, float64 | 4,969.3 | 1,303.2 | 3.81× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,671.4 | 437.8 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,413.8 | 627.2 | 3.85× faster |
| squared distance | 1,024 elements | 1,089.0 | 282.8 | 3.85× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 167.6 | 43.5 | 3.85× faster |
| full | 3 elements | 416.0 | 107.9 | 3.86× faster |
| 2D vector subtraction | existing row, tuple as left operand | 372.6 | 96.4 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,136.0 | 809.6 | 3.87× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 536.7 | 138.3 | 3.88× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 540.2 | 139.1 | 3.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,540.5 | 911.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,540.4 | 910.9 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.0 | 911.0 | 3.89× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 166.0 | 42.7 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,540.9 | 910.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,541.0 | 910.0 | 3.89× faster |
| zeros like: dtype=bool | 8 elements | 728.4 | 187.1 | 3.89× faster |
| logical xor | 1,024 elements | 886.2 | 227.6 | 3.89× faster |
| 3D vector addition | indexed row, tuple as right operand | 495.7 | 127.2 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,481.4 | 634.3 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,755.0 | 1,214.0 | 3.92× faster |
| rollaxis | 16 × 64 | 454.7 | 115.9 | 3.92× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 167.6 | 42.7 | 3.93× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 549.3 | 139.9 | 3.93× faster |
| Arguments: index tuple | 8 × 3, float64 | 896.6 | 228.1 | 3.93× faster |
| count nonzero | 128 values, packed bool | 170.7 | 43.4 | 3.93× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,974.2 | 2,026.7 | 3.93× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 19,395.1 | 4,929.0 | 3.93× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 631.1 | 159.7 | 3.95× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 381.8 | 96.6 | 3.95× faster |
| random.uniform | 1,024 elements | 4,598.0 | 1,163.1 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 712.3 | 180.1 | 3.96× faster |
| Array method: sum | 3 elements | 321.0 | 81.1 | 3.96× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 7,704.7 | 1,945.0 | 3.96× faster |
| integer divide | 3 elements, int64 | 462.3 | 116.4 | 3.97× faster |
| Output reuse: multiply | 8 × 3, float64 | 313.8 | 79.0 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 633.1 | 159.3 | 3.97× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 551.3 | 138.7 | 3.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 393.3 | 98.9 | 3.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,460.2 | 365.9 | 3.99× faster |
| squared length | 128 values, stepped bool | 195.7 | 49.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,642.1 | 911.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,642.1 | 910.9 | 4.00× faster |
| array | 1,024 elements | 17,017.5 | 4,255.4 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,641.9 | 910.5 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,856.0 | 1,214.0 | 4.00× faster |
| stack | 1,024 elements | 1,626.8 | 406.7 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,751.9 | 437.9 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,641.9 | 910.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 534.7 | 133.6 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 534.7 | 133.6 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 656.4 | 163.6 | 4.01× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,003.9 | 3,241.0 | 4.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,023.8 | 504.3 | 4.01× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,726.6 | 2,423.7 | 4.01× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,502.4 | 374.3 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 555.2 | 138.3 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 452.8 | 112.7 | 4.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,757.0 | 437.1 | 4.02× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 643.0 | 159.7 | 4.03× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 396.2 | 98.3 | 4.03× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 628.0 | 155.7 | 4.03× faster |
| integer true divide | 3 elements, int64 | 466.9 | 115.6 | 4.04× faster |
| argsort | 16 × 64, bool, strided axis 0 | 11,527.3 | 2,851.7 | 4.04× faster |
| Arguments: take wrap | 8 × 3, float64 | 664.8 | 164.4 | 4.04× faster |
| 2D vector cross product | pre-existing rows | 300.1 | 74.2 | 4.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 393.7 | 97.3 | 4.05× faster |
| hstack | 1,024 elements | 1,222.3 | 302.0 | 4.05× faster |
| Arguments: index range | 512 × 3, float64 | 16,037.0 | 3,954.5 | 4.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,220.6 | 547.3 | 4.06× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 508.5 | 125.2 | 4.06× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 12,704.5 | 3,124.2 | 4.07× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 180.2 | 44.3 | 4.07× faster |
| Output reuse: round | 512 × 3, float64 | 788.3 | 193.5 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 396.1 | 97.1 | 4.08× faster |
| Arguments: full like shape | 8 × 3, float64 | 714.3 | 175.1 | 4.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,605.3 | 393.2 | 4.08× faster |
| 2D vector addition | existing row, tuple as right operand | 397.4 | 97.3 | 4.08× faster |
| rad2deg | 1,024 elements | 1,035.0 | 253.0 | 4.09× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 650.1 | 158.9 | 4.09× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,413.9 | 345.2 | 4.10× faster |
| degrees | 1,024 elements | 1,034.3 | 252.1 | 4.10× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,074.2 | 749.3 | 4.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 411.4 | 100.2 | 4.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 605.4 | 147.4 | 4.11× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 51,251.4 | 12,474.1 | 4.11× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 387.2 | 94.2 | 4.11× faster |
| Output reuse: not equal | 8 × 3, float64 | 303.9 | 73.9 | 4.11× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 758.4 | 184.2 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,541.0 | 860.0 | 4.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 648.1 | 157.3 | 4.12× faster |
| interp.unordered | 3 elements | 492.7 | 119.3 | 4.13× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 607.8 | 147.0 | 4.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,272.5 | 1,517.0 | 4.13× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,068.9 | 984.0 | 4.14× faster |
| repeat | 1,024 elements | 1,621.7 | 391.5 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,934.0 | 708.0 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,934.0 | 708.0 | 4.14× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,416.9 | 1,547.0 | 4.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,475.1 | 1,077.3 | 4.15× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,059.1 | 1,214.0 | 4.17× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 22,450.5 | 5,387.3 | 4.17× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 851.3 | 204.2 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as left operand | 408.4 | 97.9 | 4.17× faster |
| full like | 3 elements | 579.5 | 138.8 | 4.18× faster |
| deg2rad | 1,024 elements | 1,037.6 | 248.5 | 4.18× faster |
| zeros like: dtype=float | 8 elements | 718.3 | 172.0 | 4.18× faster |
| interp | 3 elements | 491.9 | 117.7 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 409.3 | 97.9 | 4.18× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 628.4 | 150.2 | 4.18× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 15,691.4 | 3,744.0 | 4.19× faster |
| 3D vector addition | existing row, tuple as left operand | 400.4 | 95.5 | 4.19× faster |
| operator.matmul | 3 elements | 377.8 | 90.1 | 4.19× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 736.2 | 175.5 | 4.19× faster |
| Array protocol: iter | 1,024 int64 elements | 20,384.4 | 4,851.4 | 4.20× faster |
| 3D vector addition | existing row, tuple as right operand | 413.6 | 98.4 | 4.20× faster |
| broadcast shapes | 1,024 elements | 801.3 | 190.5 | 4.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,626.2 | 386.5 | 4.21× faster |
| Array protocol: reversed | 1,024 int64 elements | 20,245.8 | 4,811.7 | 4.21× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 10,595.4 | 2,517.9 | 4.21× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 815.2 | 193.7 | 4.21× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,240.1 | 294.4 | 4.21× faster |
| zeros like: dtype=bool | 512 elements | 768.9 | 182.1 | 4.22× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 631.5 | 149.4 | 4.23× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 412.9 | 97.6 | 4.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,564.0 | 1,315.0 | 4.23× faster |
| zeros like: dtype=int | 8 elements | 728.4 | 172.0 | 4.23× faster |
| radians | 1,024 elements | 1,041.0 | 245.8 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,511.6 | 2,480.6 | 4.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,490.5 | 587.2 | 4.24× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,494.8 | 588.0 | 4.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,104.3 | 495.7 | 4.25× faster |
| 2D vector addition | existing row, tuple as left operand | 380.5 | 89.6 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 174.7 | 41.1 | 4.25× faster |
| zeros like: dtype=int | 512 elements | 860.0 | 202.3 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 405.5 | 95.1 | 4.26× faster |
| Output reuse: equal | 8 × 3, float64 | 298.6 | 70.0 | 4.27× faster |
| Output reuse: logical xor | 512 × 3, float64 | 978.5 | 229.2 | 4.27× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,506.7 | 1,054.5 | 4.27× faster |
| Output reuse: less | 8 × 3, float64 | 304.4 | 71.2 | 4.28× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 89,598.6 | 20,912.1 | 4.28× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 648.5 | 151.0 | 4.29× faster |
| meshgrid | two 32-element vectors | 6,933.0 | 1,613.1 | 4.30× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,035.8 | 2,332.0 | 4.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,665.5 | 1,315.0 | 4.31× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,547.9 | 359.1 | 4.31× faster |
| Output reuse: greater equal | 8 × 3, float64 | 301.9 | 69.9 | 4.32× faster |
| indices | 32 × 32 | 2,054.2 | 474.8 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 660.0 | 152.5 | 4.33× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,349.5 | 310.4 | 4.35× faster |
| zeros like: dtype=float | 512 elements | 880.2 | 202.3 | 4.35× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 8,476.0 | 1,948.0 | 4.35× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,840.5 | 422.8 | 4.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,205.5 | 505.8 | 4.36× faster |
| cumsum | 1,024 elements | 3,788.1 | 867.2 | 4.37× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,058.4 | 699.9 | 4.37× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,065.7 | 930.0 | 4.37× faster |
| Output reuse: greater | 8 × 3, float64 | 307.1 | 70.2 | 4.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,407.2 | 1,004.8 | 4.39× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,452.1 | 1,012.0 | 4.40× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,814.0 | 2,226.0 | 4.41× faster |
| vecdot | 1,024 elements | 735.0 | 166.3 | 4.42× faster |
| linspace: endpoint=False | 512 samples | 2,508.9 | 566.5 | 4.43× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 267.9 | 60.4 | 4.44× faster |
| integer divide | 1,024 elements, int64 | 1,149.9 | 259.2 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,046.9 | 911.1 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,047.0 | 911.1 | 4.44× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 669.5 | 150.7 | 4.44× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,387.7 | 537.2 | 4.44× faster |
| Arguments: ones like shape | 8 × 3, float64 | 740.9 | 166.6 | 4.45× faster |
| around | 1,024 elements | 802.2 | 179.9 | 4.46× faster |
| distance | 1,024 elements | 1,553.6 | 347.8 | 4.47× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 43,910.9 | 9,788.0 | 4.49× faster |
| broadcast shapes | 3 elements | 827.0 | 184.3 | 4.49× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 10,334.9 | 2,299.9 | 4.49× faster |
| integer operator.greater | 1,024 elements, int64 | 868.3 | 193.2 | 4.49× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,641.9 | 810.0 | 4.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,553.0 | 1,012.0 | 4.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,775.5 | 394.6 | 4.50× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 10,801.1 | 2,397.7 | 4.50× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 327.3 | 72.4 | 4.52× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,522.8 | 336.8 | 4.52× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,106.2 | 686.2 | 4.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 2,294.2 | 505.8 | 4.54× faster |
| Output reuse: amax | 512 × 3, float64 | 7,448.3 | 1,640.7 | 4.54× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,117.0 | 2,226.0 | 4.54× faster |
| integer operator.true divide | 3 elements, int64 | 496.9 | 109.3 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,148.1 | 910.0 | 4.56× faster |
| argsort | 64 × 64, bool, strided axis 0 | 24,469.7 | 5,365.0 | 4.56× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,172.9 | 256.5 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,852.5 | 2,153.0 | 4.58× faster |
| Output reuse: less equal | 8 × 3, float64 | 317.9 | 69.4 | 4.58× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 930.7 | 202.3 | 4.60× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,531.9 | 332.3 | 4.61× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,999.1 | 1,084.4 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,198.5 | 910.0 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,274.5 | 708.6 | 4.62× faster |
| hypot | 1,024 elements | 3,657.8 | 789.6 | 4.63× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 331.4 | 71.4 | 4.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 737.8 | 158.5 | 4.65× faster |
| repeat | 3 elements | 569.3 | 122.3 | 4.65× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,507.4 | 323.7 | 4.66× faster |
| moveaxis | 16 × 64 | 1,808.0 | 387.5 | 4.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,174.6 | 677.4 | 4.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,115.7 | 664.3 | 4.69× faster |
| ptp | 1,024 elements | 1,392.8 | 296.6 | 4.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,769.9 | 588.0 | 4.71× faster |
| operator.matmul | 1,024 elements | 745.6 | 157.6 | 4.73× faster |
| clip | 1,024 elements | 1,541.2 | 325.3 | 4.74× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,473.6 | 521.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 617.3 | 130.0 | 4.75× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 39,222.2 | 8,254.2 | 4.75× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 22,450.5 | 4,718.7 | 4.76× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 620.8 | 130.4 | 4.76× faster |
| interp | 1,024 elements | 2,937.7 | 617.0 | 4.76× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 776.1 | 162.8 | 4.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 2,920.4 | 612.5 | 4.77× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 350.1 | 73.4 | 4.77× faster |
| 3D vector dot product | pre-existing rows | 317.3 | 66.5 | 4.77× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 724.6 | 151.7 | 4.78× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 279.8 | 58.5 | 4.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 279.8 | 58.5 | 4.78× faster |
| integer true divide | 1,024 elements, int64 | 1,142.0 | 238.2 | 4.79× faster |
| dot | 1,024 elements | 699.5 | 145.8 | 4.80× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,641.5 | 961.1 | 4.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,035.2 | 420.5 | 4.84× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,008.2 | 414.8 | 4.84× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 637.4 | 131.6 | 4.84× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,267.2 | 261.6 | 4.84× faster |
| argwhere | 1,024 elements | 3,068.9 | 633.2 | 4.85× faster |
| 2D vector dot product | pre-existing rows | 318.5 | 65.7 | 4.85× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,380.0 | 284.1 | 4.86× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 176,797.0 | 36,380.2 | 4.86× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,578.2 | 323.8 | 4.87× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,182.7 | 1,266.3 | 4.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,672.9 | 751.4 | 4.89× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,809.4 | 574.6 | 4.89× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,583.3 | 323.8 | 4.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,390.7 | 691.6 | 4.90× faster |
| Arguments: searchsorted right | 8 elements | 645.7 | 131.6 | 4.91× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,185.8 | 5,129.2 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,341.9 | 883.6 | 4.91× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 21,266.3 | 4,323.2 | 4.92× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,671.0 | 746.1 | 4.92× faster |
| round | 1,024 elements | 805.4 | 163.6 | 4.92× faster |
| inner | 3 elements | 410.8 | 83.4 | 4.93× faster |
| Output reuse: stack | 8 × 3, float64 | 1,423.2 | 288.4 | 4.93× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,699.7 | 344.0 | 4.94× faster |
| dot | 3 elements | 335.4 | 67.8 | 4.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 346.1 | 69.9 | 4.95× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 11,340.2 | 2,290.2 | 4.95× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 351.3 | 70.9 | 4.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 2,955.2 | 595.9 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,359.5 | 675.8 | 4.97× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,912.1 | 384.4 | 4.97× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,529.9 | 307.0 | 4.98× faster |
| Arguments: index range | 8 × 3, float64 | 1,238.8 | 248.5 | 4.99× faster |
| Output reuse: radians | 512 × 3, float64 | 1,414.9 | 283.4 | 4.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,541.0 | 709.0 | 4.99× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,541.0 | 709.0 | 4.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,541.0 | 708.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,541.0 | 708.0 | 5.00× faster |
| unique: return index | 512 elements | 7,638.2 | 1,517.5 | 5.03× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,899.7 | 375.6 | 5.06× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,588.4 | 313.7 | 5.06× faster |
| inner | 1,024 elements | 794.1 | 156.6 | 5.07× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,726.5 | 932.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,591.5 | 708.0 | 5.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 1,994.5 | 392.0 | 5.09× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 11,579.4 | 2,273.2 | 5.09× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,881.7 | 369.3 | 5.10× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 28,146.1 | 5,518.9 | 5.10× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,381.2 | 662.7 | 5.10× faster |
| stack | 3 elements | 1,151.8 | 225.7 | 5.10× faster |
| bincount | 1,024 elements | 1,266.8 | 248.2 | 5.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,526.3 | 690.8 | 5.10× faster |
| Output reuse: argmin | 8 × 3, float64 | 618.5 | 121.1 | 5.11× faster |
| squared length | 1,024 elements | 697.1 | 136.3 | 5.11× faster |
| Output reuse: argmax | 8 × 3, float64 | 612.0 | 119.6 | 5.12× faster |
| prod | 1,024 elements | 1,922.9 | 375.3 | 5.12× faster |
| bitwise invert | 3 elements | 454.1 | 88.6 | 5.13× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,146.8 | 223.7 | 5.13× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 317.4 | 61.9 | 5.13× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,641.9 | 709.0 | 5.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,641.9 | 709.0 | 5.14× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,642.1 | 709.0 | 5.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,674.6 | 5,382.1 | 5.14× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 5,757.1 | 1,117.3 | 5.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,273.0 | 1,214.0 | 5.17× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,382.3 | 845.7 | 5.18× faster |
| moveaxis | 1 × 3 | 1,812.3 | 347.1 | 5.22× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.9 | 182.1 | 5.22× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,381.5 | 456.0 | 5.22× faster |
| Output reuse: prod | 512 × 3, float64 | 3,929.6 | 750.3 | 5.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,231.2 | 426.0 | 5.24× faster |
| broadcast to | 3 elements | 1,512.6 | 288.6 | 5.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,155.2 | 5,331.5 | 5.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,010.1 | 758.8 | 5.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 7,764.7 | 1,468.5 | 5.29× faster |
| linalg.det | 32 × 32 | 5,257.4 | 992.3 | 5.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,339.1 | 629.8 | 5.30× faster |
| determinant | 32 × 32 | 5,261.1 | 989.9 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,249.6 | 235.1 | 5.32× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,447.5 | 1,212.8 | 5.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,369.9 | 445.4 | 5.32× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,488.7 | 465.3 | 5.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,460.5 | 646.7 | 5.35× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,228.0 | 4,896.6 | 5.36× faster |
| broadcast to | 1,024 elements | 1,527.4 | 283.4 | 5.39× faster |
| Array method: mean | 1,024 elements | 1,472.8 | 272.6 | 5.40× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,119.6 | 207.1 | 5.41× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 303.5 | 56.1 | 5.41× faster |
| nonzero | 1,024 elements | 4,800.8 | 886.9 | 5.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,576.1 | 1,214.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 728.3 | 134.4 | 5.42× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,070.2 | 1,118.6 | 5.43× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 775.4 | 142.7 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,518.9 | 279.3 | 5.44× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 301.9 | 55.3 | 5.46× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,382.5 | 435.0 | 5.48× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 669.7 | 122.2 | 5.48× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1,955.8 | 356.5 | 5.49× faster |
| squared length | 3 elements | 343.5 | 62.6 | 5.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 303.5 | 55.3 | 5.49× faster |
| split | 1,024 elements | 4,323.7 | 787.0 | 5.49× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 30,297.1 | 5,511.4 | 5.50× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,779.4 | 2,142.3 | 5.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 15,580.0 | 2,833.0 | 5.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,343.5 | 426.0 | 5.50× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,596.1 | 290.1 | 5.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,707.0 | 490.8 | 5.52× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,245.6 | 225.7 | 5.52× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 177,443.1 | 32,152.2 | 5.52× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 11,366.3 | 2,053.7 | 5.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,172.0 | 1,113.0 | 5.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,172.0 | 1,113.0 | 5.55× faster |
| Output reuse: left shift | 8 × 3, int64 | 372.8 | 67.2 | 5.55× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,124.7 | 202.7 | 5.55× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,123.0 | 202.3 | 5.55× faster |
| Output reuse: right shift | 8 × 3, int64 | 372.0 | 66.9 | 5.56× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,303.4 | 771.8 | 5.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,837.9 | 508.2 | 5.58× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,953.2 | 1,418.7 | 5.61× faster |
| 3D vector squared length | pre-existing rows | 347.6 | 62.0 | 5.61× faster |
| flatnonzero | 1,024 elements | 2,823.8 | 503.4 | 5.61× faster |
| Output reuse: stack | 512 × 3, float64 | 4,450.5 | 793.0 | 5.61× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 738.6 | 131.2 | 5.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,272.5 | 1,113.0 | 5.64× faster |
| 2D vector squared length | pre-existing rows | 349.7 | 62.0 | 5.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,145.6 | 203.1 | 5.64× faster |
| take | 3 elements | 569.0 | 100.6 | 5.66× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,233.8 | 218.1 | 5.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,388.5 | 422.1 | 5.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,759.6 | 485.3 | 5.69× faster |
| array split | 1,024 elements | 3,995.1 | 701.4 | 5.70× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,585.0 | 276.9 | 5.72× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,301.2 | 751.1 | 5.73× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 309.0 | 53.8 | 5.74× faster |
| amin | 1,024 elements | 897.0 | 155.9 | 5.75× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,492.0 | 606.9 | 5.75× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,541.3 | 267.4 | 5.76× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,842.9 | 490.6 | 5.79× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 785.2 | 135.2 | 5.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,361.6 | 406.3 | 5.81× faster |
| Output reuse: take | 512 × 3, float64 | 1,854.0 | 318.9 | 5.81× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,466.9 | 250.9 | 5.85× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 5,908.8 | 1,009.0 | 5.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,830.3 | 483.3 | 5.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,525.5 | 1,113.0 | 5.86× faster |
| meshgrid | two 3-element vectors | 6,268.6 | 1,068.9 | 5.86× faster |
| diagflat | 32 elements | 2,330.4 | 397.0 | 5.87× faster |
| split | 3 elements | 3,751.1 | 637.0 | 5.89× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 795.1 | 134.8 | 5.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,576.1 | 1,113.0 | 5.91× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,376.3 | 740.6 | 5.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,332.0 | 394.5 | 5.91× faster |
| amax | 1,024 elements | 890.1 | 150.5 | 5.91× faster |
| random.uniform | 3 elements | 986.8 | 166.8 | 5.92× faster |
| hstack | 3 elements | 845.5 | 142.3 | 5.94× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,347.1 | 394.6 | 5.95× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 26,259.2 | 4,411.8 | 5.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,626.5 | 1,112.9 | 5.95× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,534.0 | 592.9 | 5.96× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,106.8 | 185.5 | 5.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,380.2 | 398.3 | 5.98× faster |
| array split | 3 elements | 3,426.3 | 572.3 | 5.99× faster |
| isneginf | 1,024 elements | 1,060.9 | 176.8 | 6.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,070.0 | 1,011.0 | 6.00× faster |
| ravel multi index | 1,024 elements | 3,378.4 | 561.9 | 6.01× faster |
| around | 3 elements | 646.3 | 107.1 | 6.03× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 812.1 | 134.0 | 6.06× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,918.4 | 972.1 | 6.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,171.0 | 1,011.5 | 6.10× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,517.6 | 2,377.5 | 6.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,565.0 | 910.0 | 6.12× faster |
| Array protocol: contains | 1,024 int64 elements | 1,070.8 | 175.0 | 6.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,083.0 | 339.9 | 6.13× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,244.6 | 365.9 | 6.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,555.0 | 253.4 | 6.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,132.6 | 184.2 | 6.15× faster |
| isclose | 1,024 elements | 9,256.9 | 1,497.2 | 6.18× faster |
| ones like | 3 elements | 690.7 | 111.1 | 6.22× faster |
| expand dims | 3 elements | 1,045.7 | 167.0 | 6.26× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,774.5 | 1,720.0 | 6.26× faster |
| expand dims | 1,024 elements | 1,074.4 | 171.0 | 6.28× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,068.6 | 965.0 | 6.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,373.5 | 1,011.5 | 6.30× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 4,987.7 | 791.2 | 6.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,374.0 | 1,011.1 | 6.30× faster |
| outer | 3 elements | 941.6 | 148.8 | 6.33× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,454.0 | 229.7 | 6.33× faster |
| searchsorted | 3 elements | 671.8 | 106.1 | 6.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,153.3 | 182.1 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,372.7 | 373.8 | 6.35× faster |
| sort | 64 × 64, bool, strided axis 0 | 21,423.2 | 3,373.1 | 6.35× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,316.4 | 207.1 | 6.36× faster |
| diagflat | 3 elements | 2,040.5 | 318.9 | 6.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 801.4 | 124.9 | 6.42× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,485.5 | 1,940.0 | 6.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,868.0 | 911.1 | 6.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,867.1 | 910.0 | 6.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,868.0 | 910.0 | 6.45× faster |
| Output reuse: std | 512 × 3, float64 | 13,719.1 | 2,119.9 | 6.47× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,589.9 | 399.9 | 6.48× faster |
| argmin | 1,024 elements | 971.3 | 149.9 | 6.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,367.9 | 518.7 | 6.49× faster |
| linspace: dtype=float64 | 8 samples | 2,509.0 | 384.4 | 6.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,969.0 | 911.1 | 6.55× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,267.6 | 955.1 | 6.56× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,458.4 | 374.3 | 6.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,916.0 | 1,204.1 | 6.57× faster |
| Array method: all | 3 elements | 505.5 | 76.8 | 6.58× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 410.4 | 62.3 | 6.59× faster |
| linspace: dtype=int64 | 8 samples | 2,873.2 | 435.0 | 6.61× faster |
| argsort | 3 elements, non-monotonic | 782.8 | 118.2 | 6.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,356.3 | 505.1 | 6.64× faster |
| Arguments: unique options | 512 elements | 14,246.3 | 2,143.9 | 6.65× faster |
| Output reuse: var | 512 × 3, float64 | 13,278.6 | 1,997.0 | 6.65× faster |
| Output reuse: amin | 512 × 3, float64 | 7,583.6 | 1,140.1 | 6.65× faster |
| Array method: mean | 3 elements | 1,327.5 | 199.4 | 6.66× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,774.5 | 1,618.0 | 6.66× faster |
| ones | 3 elements | 501.9 | 75.3 | 6.67× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,492.3 | 222.8 | 6.70× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 4,864.8 | 726.2 | 6.70× faster |
| zeros like | 1,024 elements | 802.4 | 119.7 | 6.70× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 49,063.4 | 7,250.6 | 6.77× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 417,669.6 | 61,283.7 | 6.82× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,075.2 | 890.3 | 6.82× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,987.7 | 2,049.4 | 6.83× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,715.8 | 690.0 | 6.83× faster |
| Arguments: std correction | 512 × 3, float64 | 13,932.9 | 2,029.5 | 6.87× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,818.5 | 2,009.6 | 6.88× faster |
| argmax | 3 elements | 782.6 | 113.8 | 6.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,564.5 | 809.1 | 6.88× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,367.4 | 344.0 | 6.88× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,438.7 | 208.7 | 6.89× faster |
| isneginf | 3 elements | 714.4 | 103.4 | 6.91× faster |
| Arguments: var correction | 512 × 3, float64 | 13,699.2 | 1,974.8 | 6.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 435.2 | 62.7 | 6.94× faster |
| Arguments: argsort descending | 512 × 3, float64 | 6,784.9 | 974.9 | 6.96× faster |
| cumsum | 3 elements | 900.4 | 129.3 | 6.96× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,511.2 | 217.0 | 6.96× faster |
| linspace: retstep=True | 8 samples | 2,326.8 | 333.8 | 6.97× faster |
| linspace: dtype=bool | 8 samples | 2,681.0 | 384.5 | 6.97× faster |
| unique: return index | 8 elements | 2,402.7 | 344.0 | 6.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,374.0 | 911.1 | 7.00× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,325.9 | 2,044.5 | 7.01× faster |
| linspace | 1,024 elements | 2,842.0 | 398.7 | 7.13× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,767.0 | 809.0 | 7.13× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 1,986.6 | 278.2 | 7.14× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,037.0 | 424.4 | 7.16× faster |
| round | 3 elements | 616.8 | 85.9 | 7.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,817.0 | 810.0 | 7.18× faster |
| tile | 1,024 elements | 2,008.0 | 279.4 | 7.19× faster |
| linspace: endpoint=False | 8 samples | 2,144.8 | 298.4 | 7.19× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,495.0 | 2,009.6 | 7.21× faster |
| 3D vector subtraction | pre-existing rows | 554.7 | 76.9 | 7.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,576.0 | 910.9 | 7.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,857.1 | 3,439.7 | 7.23× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,126.2 | 155.4 | 7.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,090.8 | 426.0 | 7.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 415.7 | 56.9 | 7.31× faster |
| 3D vector squared distance | pre-existing rows | 553.5 | 75.7 | 7.31× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 417.3 | 56.9 | 7.33× faster |
| 2D vector squared distance | pre-existing rows | 556.2 | 75.8 | 7.34× faster |
| isposinf | 1,024 elements | 1,309.9 | 177.5 | 7.38× faster |
| allclose | 1,024 elements | 10,399.9 | 1,401.1 | 7.42× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,076.4 | 144.3 | 7.46× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 425.2 | 56.9 | 7.47× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 426.8 | 56.9 | 7.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,767.0 | 759.0 | 7.60× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 696.7 | 91.4 | 7.62× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,509.5 | 197.9 | 7.63× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,172.0 | 809.0 | 7.63× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 436.3 | 56.9 | 7.67× faster |
| zeros like | 3 elements | 590.6 | 77.0 | 7.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 425.2 | 55.3 | 7.69× faster |
| argmin | 3 elements | 737.1 | 95.8 | 7.69× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 23,450.8 | 3,009.8 | 7.79× faster |
| sum | 1,024 elements | 1,083.7 | 138.2 | 7.84× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,652.0 | 210.0 | 7.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,319.3 | 2,964.2 | 7.87× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,374.0 | 809.0 | 7.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,711.8 | 339.9 | 7.98× faster |
| Output reuse: logical or | 8 × 3, float64 | 755.1 | 94.6 | 7.98× faster |
| indices | 2 × 2 | 1,479.6 | 184.7 | 8.01× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 368.2 | 45.9 | 8.02× faster |
| any | 3 elements | 1,028.7 | 128.1 | 8.03× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 368.7 | 45.9 | 8.03× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 33,969.1 | 4,218.1 | 8.05× faster |
| ptp | 3 elements | 1,166.3 | 144.6 | 8.07× faster |
| Output reuse: round | 8 × 3, float64 | 600.5 | 74.2 | 8.09× faster |
| Output reuse: sum | 8 × 3, float64 | 1,100.9 | 135.3 | 8.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,446.7 | 177.1 | 8.17× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,213.6 | 147.8 | 8.21× faster |
| squared distance | 3 elements | 544.5 | 66.1 | 8.24× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,043.6 | 247.9 | 8.24× faster |
| Output reuse: prod | 8 × 3, float64 | 1,023.5 | 124.1 | 8.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,406.9 | 2,954.1 | 8.26× faster |
| Output reuse: amax | 8 × 3, float64 | 1,117.6 | 135.1 | 8.27× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,868.2 | 344.0 | 8.34× faster |
| interp.unordered | 1,024 elements | 37,415.8 | 4,462.1 | 8.39× faster |
| Arguments: index memoryview | 8 × 3, float64 | 906.3 | 107.9 | 8.40× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,725.6 | 2,938.9 | 8.41× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,048.6 | 242.8 | 8.44× faster |
| cumprod | 3 elements | 840.8 | 99.4 | 8.46× faster |
| interp.periodic | 3 elements | 4,854.2 | 573.0 | 8.47× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,495.7 | 176.0 | 8.50× faster |
| isposinf | 3 elements | 884.2 | 103.6 | 8.53× faster |
| prod | 3 elements | 816.0 | 95.4 | 8.55× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 26,025.6 | 3,035.0 | 8.58× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,126.1 | 130.3 | 8.64× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 25,185.8 | 2,903.5 | 8.67× faster |
| Output reuse: logical and | 8 × 3, float64 | 772.8 | 88.9 | 8.69× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,359.3 | 155.8 | 8.72× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,659.7 | 1,335.4 | 8.73× faster |
| Output reuse: logical xor | 8 × 3, float64 | 752.6 | 85.9 | 8.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,157.1 | 2,944.0 | 8.88× faster |
| std | 1,024 elements | 5,190.5 | 580.9 | 8.94× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,193.5 | 133.2 | 8.96× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,269.7 | 141.6 | 8.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,999.0 | 1,001.6 | 8.98× faster |
| var | 1,024 elements | 5,658.2 | 625.6 | 9.04× faster |
| any | 1,024 elements | 1,196.3 | 132.1 | 9.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,746.0 | 961.1 | 9.10× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,139.3 | 124.8 | 9.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,796.5 | 961.1 | 9.15× faster |
| Output reuse: amin | 8 × 3, float64 | 1,134.4 | 123.3 | 9.20× faster |
| mean | 1,024 elements | 1,611.8 | 174.5 | 9.24× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,400.2 | 150.6 | 9.30× faster |
| squared length | 16,384 values, stepped bool | 4,389.0 | 471.2 | 9.31× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,123.4 | 120.6 | 9.32× faster |
| Output reuse: all | 8 × 3, float64 | 1,048.5 | 112.4 | 9.33× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,006.5 | 107.1 | 9.40× faster |
| Arguments: interp period | 8 elements | 5,839.3 | 611.1 | 9.56× faster |
| Output reuse: any | 8 × 3, float64 | 1,098.9 | 114.4 | 9.61× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 883.1 | 91.9 | 9.61× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 968.8 | 100.8 | 9.61× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,750.2 | 182.1 | 9.61× faster |
| 3D vector length (norm) | pre-existing rows | 692.6 | 72.0 | 9.62× faster |
| 2D vector length (norm) | pre-existing rows | 690.3 | 71.7 | 9.63× faster |
| amax | 3 elements | 774.7 | 80.2 | 9.66× faster |
| linalg.norm | 3 elements | 701.9 | 72.6 | 9.67× faster |
| 3D vector distance | pre-existing rows | 929.3 | 95.7 | 9.71× faster |
| cross | 1,024 × 3 | 15,074.8 | 1,547.0 | 9.74× faster |
| roll | 1,024 elements | 3,952.6 | 405.2 | 9.75× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,452.7 | 148.7 | 9.77× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,433.7 | 146.2 | 9.81× faster |
| amin | 3 elements | 902.1 | 91.9 | 9.82× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 3,677.2 | 374.6 | 9.82× faster |
| sum | 3 elements | 834.9 | 85.0 | 9.82× faster |
| distance | 3 elements | 964.2 | 97.9 | 9.85× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,419.7 | 143.3 | 9.91× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,190.0 | 119.8 | 9.93× faster |
| 2D vector distance | pre-existing rows | 923.0 | 92.8 | 9.95× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,459.2 | 144.4 | 10.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,911.3 | 1,632.2 | 10.36× faster |
| Output reuse: take | 8 × 3, float64 | 878.4 | 83.6 | 10.51× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,193.3 | 493.1 | 10.53× faster |
| Output reuse: isneginf | 8 × 3, float64 | 659.4 | 61.9 | 10.65× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 1,836.4 | 171.9 | 10.68× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,503.2 | 233.3 | 10.73× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,428.7 | 133.1 | 10.73× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,344.8 | 672.8 | 10.92× faster |
| clip | 3 elements | 1,342.9 | 122.0 | 11.01× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,178.0 | 106.9 | 11.02× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,540.4 | 137.8 | 11.18× faster |
| 3D vector normalization | pre-existing rows | 1,067.3 | 95.1 | 11.22× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 958.8 | 85.1 | 11.27× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 1,817.5 | 160.8 | 11.30× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,310.7 | 1,432.4 | 11.39× faster |
| all | 3 elements | 1,036.6 | 89.9 | 11.53× faster |
| fabs | 1,024 elements | 1,841.0 | 159.3 | 11.56× faster |
| mean | 3 elements | 1,402.8 | 120.1 | 11.68× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,758.6 | 149.2 | 11.79× faster |
| Output reuse: any | 512 × 3, float64 | 4,415.5 | 372.3 | 11.86× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,912.1 | 160.3 | 11.93× faster |
| Output reuse: clip | 8 × 3, float64 | 1,216.7 | 101.9 | 11.94× faster |
| random.randint | 3 elements | 2,456.7 | 205.2 | 11.97× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,592.3 | 129.3 | 12.31× faster |
| nansum | 1,024 elements, finite/NaN | 3,765.4 | 304.4 | 12.37× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,191.3 | 95.2 | 12.51× faster |
| Output reuse: all | 512 × 3, float64 | 4,559.4 | 364.3 | 12.52× faster |
| determinant | 3 × 3 | 1,302.4 | 103.9 | 12.54× faster |
| Output reuse: isposinf | 8 × 3, float64 | 887.4 | 70.7 | 12.55× faster |
| normalize | 3 elements | 1,056.0 | 82.9 | 12.74× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 83,994.0 | 6,585.9 | 12.75× faster |
| linalg.det | 3 × 3 | 1,328.7 | 103.9 | 12.79× faster |
| linspace | 3 elements | 2,211.2 | 168.0 | 13.16× faster |
| 2D vector normalization | pre-existing rows | 1,079.1 | 81.5 | 13.24× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 101,755.1 | 7,654.7 | 13.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1,914.7 | 143.1 | 13.38× faster |
| Output reuse: mean | 8 × 3, float64 | 1,940.1 | 143.8 | 13.49× faster |
| nanmax | 3 elements, finite/NaN | 1,458.4 | 107.6 | 13.55× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 1,930.9 | 141.5 | 13.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1,941.2 | 141.5 | 13.72× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 24,917.8 | 1,790.7 | 13.92× faster |
| argwhere | 3 elements | 1,425.5 | 102.0 | 13.98× faster |
| unique: return counts | 8 elements | 4,411.0 | 313.7 | 14.06× faster |
| Output reuse: std | 8 × 3, float64 | 4,729.7 | 335.8 | 14.08× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,821.9 | 128.6 | 14.17× faster |
| roll | 3 elements | 3,676.7 | 252.7 | 14.55× faster |
| random.seed | seed value | 1,195.2 | 82.1 | 14.56× faster |
| Output reuse: var | 8 × 3, float64 | 4,430.8 | 300.9 | 14.73× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,874.4 | 465.3 | 14.77× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,478.6 | 2,124.6 | 14.82× faster |
| tile | 3 elements | 1,806.5 | 121.9 | 14.82× faster |
| Array protocol: contains | 3 int64 elements | 894.2 | 60.2 | 14.85× faster |
| sum | 128 values, packed bool | 1,151.5 | 76.8 | 14.99× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,477.2 | 1,821.0 | 15.09× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 48,690.1 | 3,224.3 | 15.10× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 190,326.2 | 12,492.4 | 15.24× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,617.9 | 485.6 | 15.69× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,797.1 | 432.5 | 15.72× faster |
| nanmin | 3 elements, finite/NaN | 1,504.9 | 95.5 | 15.76× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,571.4 | 163.0 | 15.78× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,696.2 | 287.0 | 16.36× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,804.2 | 1,811.0 | 16.46× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,816.2 | 1,689.5 | 16.46× faster |
| Arguments: unique equal nan | 8 elements | 4,360.7 | 243.2 | 17.93× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 25,337.7 | 1,406.3 | 18.02× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,635.2 | 90.4 | 18.09× faster |
| Arguments: var correction | 8 × 3, float64 | 4,643.5 | 251.9 | 18.43× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,659.3 | 144.0 | 18.47× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,293.6 | 1,411.3 | 18.63× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,386.8 | 128.1 | 18.63× faster |
| Arguments: std ddof | 8 × 3, float64 | 4,949.1 | 255.9 | 19.34× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 67,403.4 | 3,460.0 | 19.48× faster |
| unique | 1,024 elements | 6,954.5 | 350.5 | 19.84× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,620.6 | 230.6 | 20.04× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,346.2 | 1,214.0 | 20.05× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,265.2 | 1,203.9 | 20.16× faster |
| nansum | 3 elements, finite/NaN | 1,949.3 | 96.4 | 20.22× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,455.4 | 168.1 | 20.56× faster |
| Arguments: unique options | 8 elements | 8,686.3 | 418.3 | 20.77× faster |
| unique: return counts | 512 elements | 6,323.1 | 303.5 | 20.83× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,690.1 | 1,183.6 | 20.86× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,388.2 | 683.9 | 21.04× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,013.9 | 1,183.7 | 21.13× faster |
| Arguments: std dtype | 8 × 3, float64 | 4,902.6 | 227.8 | 21.52× faster |
| Arguments: std correction | 8 × 3, float64 | 4,913.8 | 228.3 | 21.52× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,372.6 | 527.5 | 21.56× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,244.4 | 148.4 | 21.86× faster |
| linspace: array endpoints, axis=1 | 512 samples | 60,114.3 | 2,549.4 | 23.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 10,322.3 | 433.5 | 23.81× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 20,505.1 | 836.9 | 24.50× faster |
| isclose | 16 × 16, strided float64, broadcast column | 9,984.5 | 401.5 | 24.87× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,415.3 | 388.7 | 26.80× faster |
| unique | 3 elements | 4,506.0 | 147.4 | 30.57× faster |
| std | 3 elements | 5,220.8 | 167.0 | 31.26× faster |
| sum | 16,384 values, packed bool | 6,865.1 | 215.6 | 31.84× faster |
| isclose | 3 elements | 7,259.1 | 225.7 | 32.16× faster |
| unique: axis=0, return index | 8 × 2 | 13,976.4 | 414.8 | 33.69× faster |
| unique: axis=0, return counts | 512 × 2 | 124,386.4 | 3,687.6 | 33.73× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,019.6 | 546.3 | 34.82× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,945.8 | 473.1 | 35.82× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 138,706.8 | 3,844.4 | 36.08× faster |
| unique: axis=0, return counts | 8 × 2 | 15,777.3 | 435.0 | 36.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 175,706.0 | 4,720.5 | 37.22× faster |
| unique: axis=0, return index | 512 × 2 | 128,665.9 | 3,323.4 | 38.72× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 64,405.9 | 1,549.7 | 41.56× faster |
| var | 3 elements | 6,312.1 | 128.9 | 48.97× faster |
| allclose | 3 elements | 8,479.3 | 129.1 | 65.68× faster |
| cross | 3 elements | 10,077.9 | 85.4 | 118.01× faster |
| Array protocol: repr | 3 int64 elements | 11,324.8 | 93.7 | 120.86× faster |
| 3D vector cross product | pre-existing rows | 9,768.8 | 77.8 | 125.56× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 19,155.1 | 132.0 | 145.11× faster |
| coplanar | 4 points | 12,203.5 | 47.5 | 256.92× faster |
| coplanar | 1,024 points | 652,916.4 | 901.6 | 724.18× faster |
| get vector math | Python setting | — | 50.8 | — |
| set vector math | Python setting | — | 52.8 | — |
| vector math | Python setting | — | 869.6 | — |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental and public output-reuse timings use six alternating 200-call batches per backend.
Shape cases reorder or remove axes; sorts use non-monotonic input.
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
