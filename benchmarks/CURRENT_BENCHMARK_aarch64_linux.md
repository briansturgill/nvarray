# nvarray full benchmark (aarch64, linux)

**2026-12-16 07:46 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.71× faster** · Average nvarray vs NumPy: **4.28× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 71.0 | 75.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.5 | 74.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 70.0 | 72.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 70.0 | 72.5 | 1.04× slower |
| Array protocol: len | 1,024 int64 elements | 53.6 | 53.6 | same speed |
| Array protocol: len | 3 int64 elements | 53.6 | 53.4 | 1.00× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,331.7 | 68,282.7 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 214.9 | 205.1 | 1.05× faster |
| Array method: tolist | 3 elements | 132.5 | 125.9 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,858.3 | 80,411.2 | 1.06× faster |
| Array method: transpose | 3 elements | 187.0 | 176.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,052.1 | 15,142.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,357.2 | 63,696.7 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 155.0 | 140.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 155.0 | 140.0 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,266.7 | 50,486.2 | 1.13× faster |
| Array method: tobytes | 3 elements | 99.8 | 87.9 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,411.1 | 1,229.2 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,238.4 | 1,075.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 287.9 | 243.5 | 1.18× faster |
| Array method: reshape | 1,024 elements | 178.3 | 149.5 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 149.0 | 123.5 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 196.5 | 161.5 | 1.22× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: tolist.rows | 3 × 3 float64 | 254.0 | 202.0 | 1.26× faster |
| Array method: ravel | 3 elements | 113.7 | 90.4 | 1.26× faster |
| Array method: ravel | 1,024 elements | 113.6 | 90.1 | 1.26× faster |
| zeros | 1,024 elements | 227.8 | 175.4 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: reshape | 3 elements | 177.3 | 129.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,125.0 | 9,495.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,405.0 | 9,670.0 | 1.39× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,530.0 | 5,420.1 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,169.9 | 9,320.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 6,600.0 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,700.0 | 1.42× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 390.0 | 275.0 | 1.42× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 310.0 | 1.42× faster |
| nvarray | 1,024 elements | 218.7 | 153.2 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,030.0 | 3,510.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| empty | 1,024 elements | 172.8 | 119.5 | 1.45× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 770.0 | 530.0 | 1.45× faster |
| nvarray | 3 elements | 143.4 | 98.6 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,180.1 | 4,900.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| vstack | 3 elements | 1,234.0 | 839.0 | 1.47× faster |
| arcsin | 1,024 elements | 4,085.0 | 2,751.5 | 1.48× faster |
| multiply | 1,024 elements | 470.6 | 316.0 | 1.49× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,325.0 | 1.49× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| isnan | 1,024 elements | 362.5 | 241.5 | 1.50× faster |
| bincount | 3 elements | 242.5 | 161.5 | 1.50× faster |
| sqrt | 1,024 elements | 627.1 | 417.6 | 1.50× faster |
| float64 | scalar 1,024 | 126.5 | 84.0 | 1.51× faster |
| isinf | 1,024 elements | 366.5 | 242.5 | 1.51× faster |
| float64 | scalar 3 | 126.5 | 83.5 | 1.51× faster |
| Output reuse: isnan | 512 × 3, float64 | 455.0 | 300.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,933.1 | 1,926.1 | 1.52× faster |
| floor divide | 1,024 elements | 4,883.6 | 3,195.4 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 850.0 | 1.53× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 430.0 | 1.53× faster |
| Arguments: bincount weights | 8 elements | 430.0 | 280.0 | 1.54× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| empty | 3 elements | 160.0 | 103.7 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 850.0 | 550.0 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| iterable | 3 elements | 114.5 | 74.0 | 1.55× faster |
| zeros | 3 elements | 148.6 | 96.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| iterable | 1,024 elements | 114.5 | 73.5 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.0 | 3,990.1 | 1.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,050.0 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,600.0 | 1.56× faster |
| arctan | 1,024 elements | 3,413.5 | 2,183.0 | 1.56× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 415.0 | 265.0 | 1.57× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 675.0 | 430.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| less | 1,024 elements | 425.7 | 269.6 | 1.58× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| fmax | 1,024 elements | 446.5 | 282.0 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,980.0 | 3,760.0 | 1.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| random.rand | 1,024 elements | 3,874.5 | 2,420.5 | 1.60× faster |
| fmin | 1,024 elements | 452.0 | 282.0 | 1.60× faster |
| Arguments: bincount weights | 512 elements | 1,010.0 | 630.0 | 1.60× faster |
| mod | 3 elements | 269.3 | 167.6 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,200.0 | 1.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 650.0 | 1.62× faster |
| radians | 3 elements | 233.3 | 144.3 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 3,400.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,400.0 | 1.62× faster |
| array | 3 elements | 236.1 | 145.7 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| integer equal | 1,024 elements, int64 | 440.7 | 271.8 | 1.62× faster |
| trunc | 3 elements | 242.5 | 149.5 | 1.62× faster |
| indices | 32 × 32 | 2,382.0 | 1,465.5 | 1.63× faster |
| take | 1,024 elements | 1,328.5 | 814.5 | 1.63× faster |
| Array method: copy | 1,024 elements | 324.9 | 199.1 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| remainder | 3 elements | 273.4 | 166.9 | 1.64× faster |
| integer subtract | 1,024 elements, int64 | 492.1 | 300.1 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,556.2 | 1,558.8 | 1.64× faster |
| greater equal | 1,024 elements | 425.3 | 259.2 | 1.64× faster |
| Output reuse: maximum | 512 × 3, float64 | 870.0 | 530.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| integer less | 1,024 elements, int64 | 447.4 | 270.2 | 1.66× faster |
| less equal | 1,024 elements | 425.8 | 257.0 | 1.66× faster |
| deg2rad | 3 elements | 237.2 | 143.1 | 1.66× faster |
| equal | 1,024 elements | 446.8 | 269.2 | 1.66× faster |
| integer greater equal | 1,024 elements, int64 | 430.8 | 259.5 | 1.66× faster |
| Output reuse: minimum | 512 × 3, float64 | 880.0 | 530.0 | 1.66× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,010.0 | 3,610.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| sqrt out | 512 elements | 500.0 | 300.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Array method: all | 1,024 elements | 811.9 | 485.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,399.5 | 5,600.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| integer greater | 1,024 elements, int64 | 434.9 | 258.7 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,330.0 | 4,360.0 | 1.68× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,280.0 | 760.0 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 471.0 | 278.3 | 1.69× faster |
| integer less equal | 1,024 elements, int64 | 437.5 | 258.5 | 1.69× faster |
| random.seed | seed value | 1,700.0 | 1,004.0 | 1.69× faster |
| concatenate | 3 elements | 383.0 | 226.0 | 1.69× faster |
| trunc | 1,024 elements | 378.0 | 223.0 | 1.70× faster |
| integer operator.subtract | 1,024 elements, int64 | 510.8 | 301.2 | 1.70× faster |
| isfinite | 1,024 elements | 350.5 | 206.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,000.0 | 1.70× faster |
| Array method: copy | 3 elements | 182.2 | 107.1 | 1.70× faster |
| arcsinh | 1,024 elements | 6,913.0 | 4,057.5 | 1.70× faster |
| fmin.different | 1,024 elements | 417.5 | 245.0 | 1.70× faster |
| integer multiply | 1,024 elements, int64 | 632.9 | 371.4 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 440.0 | 1.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,199.5 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.8 | 258.6 | 1.72× faster |
| Array method: flatten | 1,024 elements | 341.7 | 198.6 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| integer operator.less | 1,024 elements, int64 | 468.4 | 271.4 | 1.73× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 550.0 | 1.73× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 485.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| fromiter | 3 elements | 424.0 | 244.0 | 1.74× faster |
| rint | 1,024 elements | 377.0 | 216.5 | 1.74× faster |
| greater | 1,024 elements | 453.0 | 260.1 | 1.74× faster |
| signbit | 1,024 elements | 337.0 | 193.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| fabs | 3 elements | 248.0 | 141.5 | 1.75× faster |
| fmin | 3 elements | 273.5 | 156.0 | 1.75× faster |
| concatenate | 1,024 elements | 728.5 | 415.5 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 514.9 | 293.4 | 1.75× faster |
| fmax | 3 elements | 269.5 | 153.5 | 1.76× faster |
| integer operator.equal | 1,024 elements, int64 | 455.1 | 259.0 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 668.7 | 379.7 | 1.76× faster |
| exp | 1,024 elements | 3,153.5 | 1,786.5 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 5,970.1 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| bitwise or | 1,024 elements | 517.6 | 292.4 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,105.0 | 4,575.1 | 1.77× faster |
| Array method: flatten | 3 elements | 198.7 | 112.1 | 1.77× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 1,020.0 | 1.77× faster |
| empty like | 3 elements | 209.5 | 118.0 | 1.78× faster |
| bitwise and | 1,024 elements | 514.5 | 289.6 | 1.78× faster |
| operator.xor | 1,024 elements | 535.8 | 301.5 | 1.78× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 640.0 | 360.0 | 1.78× faster |
| integer operator.greater equal | 1,024 elements, int64 | 478.7 | 269.2 | 1.78× faster |
| integer not equal | 1,024 elements, int64 | 464.3 | 261.1 | 1.78× faster |
| bitwise xor | 1,024 elements | 515.2 | 288.9 | 1.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,020.0 | 1,130.0 | 1.79× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 518.3 | 289.6 | 1.79× faster |
| not equal | 1,024 elements | 465.7 | 260.2 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| copy | 1,024 elements | 451.0 | 251.0 | 1.80× faster |
| arcsinh | 3 elements | 258.0 | 143.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.3 | 127.8 | 1.81× faster |
| Output reuse: tan | 512 × 3, float64 | 5,830.0 | 3,220.0 | 1.81× faster |
| log10 | 3 elements | 260.0 | 143.5 | 1.81× faster |
| sinh | 3 elements | 257.5 | 142.0 | 1.81× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| divide | 3 elements | 253.5 | 139.4 | 1.82× faster |
| floor divide | 3 elements | 267.8 | 147.0 | 1.82× faster |
| true divide | 1,024 elements | 480.9 | 263.9 | 1.82× faster |
| log1p | 3 elements | 258.0 | 141.5 | 1.82× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| Output reuse: greater | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 230.0 | 1.83× faster |
| Arguments: fromiter count | 8 Python integers | 640.0 | 350.0 | 1.83× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 530.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,099.5 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| true divide | 3 elements | 255.4 | 139.3 | 1.83× faster |
| logical and | 1,024 elements | 775.3 | 422.0 | 1.84× faster |
| logical or | 1,024 elements | 810.7 | 441.2 | 1.84× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 2,510.0 | 1.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,200.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| divide | 1,024 elements | 475.5 | 257.5 | 1.85× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| rint | 3 elements | 240.0 | 129.5 | 1.85× faster |
| ndim | 3 elements | 167.0 | 90.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| integer operator.not equal | 1,024 elements, int64 | 511.6 | 274.0 | 1.87× faster |
| Arguments: take clip | 512 × 3, float64 | 2,000.0 | 1,070.0 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,477.2 | 2,395.3 | 1.87× faster |
| Arguments: astype dtype | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| ndim | 1,024 elements | 166.5 | 88.5 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| log | 3 elements | 252.5 | 134.0 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 350.0 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 97.0 | 1.90× faster |
| rad2deg | 3 elements | 233.9 | 123.3 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 300.0 | 1.90× faster |
| arcsin | 3 elements | 250.0 | 131.5 | 1.90× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 610.0 | 1.90× faster |
| arctan | 3 elements | 244.5 | 128.5 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| subtract | 1,024 elements | 454.0 | 237.9 | 1.91× faster |
| Array method: min | 1,024 elements | 487.3 | 255.3 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.0 | 220.0 | 1.91× faster |
| Arguments: empty like shape | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,150.0 | 1.91× faster |
| random.uniform | 1,024 elements | 4,789.5 | 2,502.5 | 1.91× faster |
| Array method: astype | 3 elements | 236.4 | 123.5 | 1.91× faster |
| degrees | 3 elements | 234.9 | 122.7 | 1.91× faster |
| frombuffer.writable | 3 elements | 183.0 | 95.5 | 1.92× faster |
| exp | 3 elements | 240.5 | 125.5 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| operator.divmod | 3 elements | 599.3 | 311.0 | 1.93× faster |
| unique: return counts | 512 elements | 7,375.0 | 3,820.0 | 1.93× faster |
| expm1 | 3 elements | 253.0 | 131.0 | 1.93× faster |
| integer maximum | 1,024 elements, int64 | 460.3 | 238.0 | 1.93× faster |
| arctan2 | 3 elements | 277.7 | 143.5 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| integer minimum | 1,024 elements, int64 | 456.2 | 235.6 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 490.0 | 1.94× faster |
| Array protocol: pickle | 3 int64 elements | 3,990.9 | 2,057.1 | 1.94× faster |
| logical or | 3 elements | 263.9 | 136.0 | 1.94× faster |
| integer negative | 1,024 elements, int64 | 391.2 | 201.6 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: power | 512 × 3, float64 | 10,170.0 | 5,230.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 120.0 | 1.95× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,440.0 | 740.0 | 1.95× faster |
| log1p | 1,024 elements | 4,969.0 | 2,553.5 | 1.95× faster |
| integer true divide | 1,024 elements, int64 | 1,259.8 | 647.3 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| square | 1,024 elements | 401.5 | 206.0 | 1.95× faster |
| log2 | 3 elements | 260.5 | 133.5 | 1.95× faster |
| integer add | 3 elements, int64 | 268.0 | 137.3 | 1.95× faster |
| integer subtract | 3 elements, int64 | 257.5 | 131.8 | 1.95× faster |
| logical xor | 3 elements | 260.8 | 132.8 | 1.96× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,240.0 | 630.0 | 1.97× faster |
| Output reuse: sign | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,600.0 | 1.97× faster |
| empty like | 1,024 elements | 233.5 | 118.5 | 1.97× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 750.0 | 380.0 | 1.97× faster |
| column stack | 1,024 elements | 1,661.5 | 841.5 | 1.97× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 420.0 | 1.98× faster |
| fmin.different | 3 elements | 238.5 | 120.5 | 1.98× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,335.0 | 3,690.0 | 1.99× faster |
| logical not | 1,024 elements | 692.6 | 347.7 | 1.99× faster |
| expm1 | 1,024 elements | 3,844.0 | 1,924.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 850.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| sqrt out | 8 elements | 320.0 | 160.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 250.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 940.0 | 470.0 | 2.00× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,400.0 | 1,200.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 150.0 | 2.00× faster |
| integer multiply | 3 elements, int64 | 264.6 | 132.2 | 2.00× faster |
| copy | 3 elements | 309.0 | 154.0 | 2.01× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 380.0 | 188.5 | 2.02× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,300.0 | 1,140.0 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,800.0 | 2.02× faster |
| Array method: max | 1,024 elements | 492.6 | 243.4 | 2.02× faster |
| add | 1,024 elements | 452.6 | 223.6 | 2.02× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 410.0 | 2.02× faster |
| integer divide | 1,024 elements, int64 | 1,315.0 | 647.3 | 2.03× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| 2D vector component-wise division | pre-existing rows | 279.8 | 137.3 | 2.04× faster |
| integer divmod | 3 elements, int64 | 599.5 | 294.0 | 2.04× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 410.0 | 2.05× faster |
| right shift | 3 elements | 260.6 | 127.1 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 185.0 | 2.05× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 180.0 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 330.0 | 2.06× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 290.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| minimum | 1,024 elements | 480.8 | 232.1 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| square | 3 elements | 239.5 | 115.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,336.3 | 641.3 | 2.08× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,710.0 | 820.0 | 2.09× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 960.0 | 460.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| integer power | 3 elements, int64 | 261.1 | 124.7 | 2.09× faster |
| negative | 1,024 elements | 428.2 | 204.5 | 2.09× faster |
| isinf | 3 elements | 244.0 | 116.5 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,845.0 | 2,790.0 | 2.09× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 6,100.0 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,050.0 | 500.0 | 2.10× faster |
| in-place power | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 200.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| Arguments: astype dtype | 512 × 3, float64 | 610.0 | 290.0 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| abs | 1,024 elements | 394.0 | 187.0 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 263.7 | 124.9 | 2.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 500.0 | 2.12× faster |
| absolute | 1,024 elements | 398.9 | 187.8 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 800.0 | 2.12× faster |
| in-place bitwise and | 3 elements | 850.0 | 400.0 | 2.12× faster |
| in-place bitwise or | 3 elements | 850.0 | 400.0 | 2.12× faster |
| sign | 1,024 elements | 723.6 | 340.5 | 2.13× faster |
| bitwise xor | 3 elements | 259.4 | 121.8 | 2.13× faster |
| signbit | 3 elements | 243.0 | 114.0 | 2.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| maximum | 1,024 elements | 475.6 | 222.3 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| left shift | 3 elements | 278.4 | 130.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,720.0 | 800.0 | 2.15× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,550.0 | 720.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| copysign | 1,024 elements | 704.5 | 327.0 | 2.15× faster |
| size | 1,024 elements | 201.5 | 93.5 | 2.16× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| isscalar | 3 elements | 546.0 | 253.0 | 2.16× faster |
| isscalar | 1,024 elements | 544.0 | 252.0 | 2.16× faster |
| size | 3 elements | 203.0 | 94.0 | 2.16× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 250.0 | 2.16× faster |
| hypot | 3 elements | 265.9 | 122.9 | 2.16× faster |
| bitwise or | 3 elements | 272.5 | 125.9 | 2.16× faster |
| logical and | 3 elements | 263.0 | 121.4 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| isnan | 3 elements | 246.0 | 113.5 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 281.6 | 129.9 | 2.17× faster |
| isfinite | 3 elements | 249.5 | 115.0 | 2.17× faster |
| bitwise and | 3 elements | 262.0 | 120.6 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,699.5 | 2.18× faster |
| copysign | 3 elements | 259.5 | 118.5 | 2.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,099.5 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer operator.add | 3 elements, int64 | 290.1 | 131.6 | 2.20× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 145.0 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.1 | 2,500.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 4,800.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| right shift | 1,024 elements | 592.2 | 267.3 | 2.22× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| sin | 3 elements | 239.5 | 107.6 | 2.23× faster |
| floor | 1,024 elements | 415.2 | 186.5 | 2.23× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,050.1 | 4,960.0 | 2.23× faster |
| interp.periodic | 1,024 elements | 24,684.6 | 11,077.5 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,899.5 | 1,300.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,299.5 | 2.23× faster |
| integer maximum | 3 elements, int64 | 264.1 | 118.3 | 2.23× faster |
| integer mod | 3 elements, int64 | 261.9 | 117.3 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,300.0 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| integer not equal | 3 elements, int64 | 260.9 | 116.3 | 2.24× faster |
| cos | 3 elements | 250.3 | 111.5 | 2.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,100.0 | 1,380.0 | 2.25× faster |
| equal | 3 elements | 264.5 | 117.7 | 2.25× faster |
| integer operator.multiply | 3 elements, int64 | 296.4 | 131.8 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place mod | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise xor | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,750.0 | 2.25× faster |
| integer minimum | 3 elements, int64 | 265.4 | 117.8 | 2.25× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,105.0 | 489.9 | 2.26× faster |
| ceil | 1,024 elements | 405.2 | 179.4 | 2.26× faster |
| tan | 3 elements | 252.2 | 111.2 | 2.27× faster |
| integer operator.subtract | 3 elements, int64 | 289.5 | 127.4 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| integer equal | 3 elements, int64 | 271.7 | 119.5 | 2.27× faster |
| atleast 1d | 3 elements | 210.5 | 92.5 | 2.28× faster |
| atleast 1d | 1,024 elements | 210.5 | 92.5 | 2.28× faster |
| maximum | 3 elements | 266.2 | 116.9 | 2.28× faster |
| integer positive | 3 elements, int64 | 244.4 | 107.3 | 2.28× faster |
| Array method: astype | 1,024 elements | 500.2 | 219.5 | 2.28× faster |
| not equal | 3 elements | 266.8 | 117.0 | 2.28× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,440.0 | 1,070.0 | 2.28× faster |
| operator.xor | 3 elements | 290.7 | 127.4 | 2.28× faster |
| integer operator.negative | 1,024 elements, int64 | 428.1 | 187.6 | 2.28× faster |
| less | 3 elements | 265.3 | 116.1 | 2.29× faster |
| integer add | 1,024 elements, int64 | 500.6 | 218.9 | 2.29× faster |
| arccos | 3 elements | 241.0 | 105.2 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,350.0 | 4,500.0 | 2.30× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| integer greater equal | 3 elements, int64 | 278.0 | 120.7 | 2.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,800.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| integer remainder | 3 elements, int64 | 272.1 | 117.8 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,500.0 | 2.31× faster |
| column stack | 3 elements | 1,129.0 | 488.5 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| greater equal | 3 elements | 267.5 | 115.5 | 2.32× faster |
| greater | 3 elements | 281.5 | 121.5 | 2.32× faster |
| reshape | 1,024 elements | 507.5 | 218.5 | 2.32× faster |
| integer operator.power | 3 elements, int64 | 281.7 | 121.2 | 2.32× faster |
| integer less equal | 3 elements, int64 | 266.7 | 114.7 | 2.33× faster |
| integer pow | 3 elements, int64 | 328.0 | 140.9 | 2.33× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,705.1 | 1,160.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer negative | 3 elements, int64 | 232.6 | 99.5 | 2.34× faster |
| atleast 2d | 1,024 elements | 389.5 | 166.5 | 2.34× faster |
| bitwise invert | 3 elements | 235.5 | 100.6 | 2.34× faster |
| integer less | 3 elements, int64 | 270.4 | 115.4 | 2.34× faster |
| operator.right shift | 1,024 elements | 592.5 | 252.6 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,050.0 | 3,000.0 | 2.35× faster |
| operator.floordiv | 3 elements | 286.3 | 121.7 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| invert | 3 elements | 235.5 | 99.8 | 2.36× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,110.0 | 470.0 | 2.36× faster |
| integer greater | 3 elements, int64 | 272.2 | 115.2 | 2.36× faster |
| diag | 32 elements | 957.0 | 404.0 | 2.37× faster |
| pow | 1,024 elements | 6,847.3 | 2,890.3 | 2.37× faster |
| operator.right shift | 3 elements | 292.2 | 123.1 | 2.37× faster |
| minimum | 3 elements | 275.9 | 116.2 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| sign | 3 elements | 238.4 | 100.3 | 2.38× faster |
| negative | 3 elements | 238.5 | 100.0 | 2.39× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,445.0 | 2,700.0 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| operator.left shift | 1,024 elements | 589.0 | 246.5 | 2.39× faster |
| divmod | 1,024 elements | 5,234.8 | 2,190.1 | 2.39× faster |
| result type | 1,024 elements | 178.1 | 74.5 | 2.39× faster |
| hypot | 1,024 elements | 4,293.8 | 1,791.2 | 2.40× faster |
| unravel index | 3 elements | 511.0 | 213.0 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 3,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| in-place left shift | 1,024 elements | 1,200.0 | 500.0 | 2.40× faster |
| power | 1,024 elements | 6,857.8 | 2,854.0 | 2.40× faster |
| sqrt | 3 elements | 227.8 | 94.8 | 2.40× faster |
| less equal | 3 elements | 280.3 | 116.6 | 2.40× faster |
| left shift | 1,024 elements | 569.4 | 236.8 | 2.40× faster |
| operator.divmod | 1,024 elements | 1,954.6 | 812.3 | 2.41× faster |
| 3D vector absolute value | pre-existing rows | 237.0 | 98.4 | 2.41× faster |
| positive | 3 elements | 247.6 | 102.7 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,850.0 | 4,500.0 | 2.41× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: power | 8 × 3, float64 | 605.0 | 250.0 | 2.42× faster |
| atleast 2d | 3 elements | 405.5 | 167.5 | 2.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,300.0 | 2.42× faster |
| searchsorted | 1,024 elements | 9,111.0 | 3,762.0 | 2.42× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 355.0 | 2.42× faster |
| integer operator.remainder | 3 elements, int64 | 279.5 | 115.3 | 2.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,140.0 | 470.0 | 2.43× faster |
| integer absolute | 3 elements, int64 | 232.9 | 96.0 | 2.43× faster |
| integer positive | 1,024 elements, int64 | 478.3 | 197.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 350.0 | 2.43× faster |
| nonzero | 3 elements | 412.0 | 169.5 | 2.43× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,070.0 | 440.0 | 2.43× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 185.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| integer absolute | 1,024 elements, int64 | 457.8 | 187.7 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,550.0 | 2.44× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| logical not | 3 elements | 235.6 | 96.3 | 2.45× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,725.1 | 705.0 | 2.45× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,420.0 | 580.0 | 2.45× faster |
| result type | 3 elements | 174.1 | 71.1 | 2.45× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 490.0 | 200.0 | 2.45× faster |
| round.decimals | 1,024 elements | 2,184.0 | 890.5 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| operator.left shift | 3 elements | 300.4 | 122.1 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,100.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,100.0 | 2.46× faster |
| bitwise not | 3 elements | 310.9 | 125.9 | 2.47× faster |
| integer abs | 1,024 elements, int64 | 463.9 | 187.8 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| integer operator.not equal | 3 elements, int64 | 287.4 | 116.2 | 2.47× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| integer operator.bitwise or | 3 elements, int64 | 307.1 | 124.1 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| Array method: prod | 3 elements | 443.5 | 179.0 | 2.48× faster |
| arccos | 1,024 elements | 4,543.3 | 1,832.3 | 2.48× faster |
| integer operator.add | 1,024 elements, int64 | 536.1 | 216.2 | 2.48× faster |
| integer divmod | 1,024 elements, int64 | 1,942.7 | 782.6 | 2.48× faster |
| array equiv | 1,024 elements | 1,345.0 | 541.5 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,700.0 | 3,900.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,500.0 | 2.49× faster |
| integer operator.less equal | 3 elements, int64 | 290.5 | 116.3 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 500.0 | 200.0 | 2.50× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| integer floor divide | 1,024 elements, int64 | 1,221.8 | 488.4 | 2.50× faster |
| operator.floordiv | 1,024 elements | 1,242.5 | 496.6 | 2.50× faster |
| frombuffer | 3 elements | 219.0 | 87.5 | 2.50× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 2,110.0 | 2.51× faster |
| bool | scalar 1,024 | 187.0 | 74.5 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,565.0 | 1,420.0 | 2.51× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,695.0 | 675.0 | 2.51× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,300.0 | 2,110.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| round.decimals | 3 elements | 1,609.5 | 640.0 | 2.51× faster |
| frombuffer | 1,024 elements | 219.0 | 87.0 | 2.52× faster |
| unravel index | 1,024 elements | 1,788.0 | 710.0 | 2.52× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,150.0 | 2.52× faster |
| log2 | 1,024 elements | 3,841.0 | 1,520.5 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 949.5 | 2.53× faster |
| floor | 3 elements | 243.1 | 96.1 | 2.53× faster |
| integer abs | 3 elements, int64 | 240.9 | 95.2 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,950.0 | 2.53× faster |
| integer operator.greater | 3 elements, int64 | 308.7 | 121.9 | 2.53× faster |
| integer operator.greater equal | 3 elements, int64 | 308.9 | 121.9 | 2.53× faster |
| integer operator.equal | 3 elements, int64 | 293.3 | 115.7 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| diag | 3 elements | 752.5 | 296.0 | 2.54× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,145.0 | 450.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| log | 1,024 elements | 3,853.5 | 1,513.0 | 2.55× faster |
| bool | scalar 3 | 190.0 | 74.5 | 2.55× faster |
| shape | 3 elements | 189.0 | 74.0 | 2.55× faster |
| absolute | 3 elements | 238.3 | 93.3 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| integer operator.positive | 1,024 elements, int64 | 509.4 | 199.2 | 2.56× faster |
| abs | 3 elements | 242.8 | 94.8 | 2.56× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,250.0 | 4,000.0 | 2.56× faster |
| diagonal | 32 × 32 | 496.5 | 193.5 | 2.57× faster |
| around.decimals | 1,024 elements | 2,179.5 | 847.5 | 2.57× faster |
| invert | 1,024 elements | 466.6 | 181.4 | 2.57× faster |
| power | 3 elements | 281.5 | 109.4 | 2.57× faster |
| integer operator.bitwise and | 3 elements, int64 | 307.9 | 119.6 | 2.57× faster |
| 2D vector absolute value | pre-existing rows | 237.7 | 92.3 | 2.58× faster |
| pow | 3 elements | 279.0 | 108.2 | 2.58× faster |
| full | 1,024 elements | 721.0 | 279.5 | 2.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,600.0 | 2.59× faster |
| shape | 1,024 elements | 189.0 | 73.0 | 2.59× faster |
| integer operator.less | 3 elements, int64 | 300.2 | 115.9 | 2.59× faster |
| diagonal | 1 × 3 | 501.5 | 193.5 | 2.59× faster |
| integer operator.absolute | 1,024 elements, int64 | 517.1 | 199.5 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,200.0 | 2.60× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,945.0 | 1,520.0 | 2.60× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,220.0 | 470.0 | 2.60× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,760.0 | 2.60× faster |
| bitwise invert | 1,024 elements | 474.9 | 182.9 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| array equal | 1,024 elements | 1,070.0 | 410.0 | 2.61× faster |
| integer operator.invert | 3 elements, int64 | 269.4 | 103.2 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,700.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 5,870.0 | 2,230.0 | 2.63× faster |
| integer operator.absolute | 3 elements, int64 | 262.1 | 99.5 | 2.63× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,100.0 | 2.64× faster |
| Output reuse: sum | 512 × 3, float64 | 4,750.0 | 1,800.0 | 2.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| arange | 3 elements | 313.9 | 118.6 | 2.65× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,850.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 200.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,700.0 | 4,400.0 | 2.66× faster |
| Arguments: unique equal nan | 512 elements | 7,555.1 | 2,840.0 | 2.66× faster |
| sinh | 1,024 elements | 6,411.5 | 2,409.0 | 2.66× faster |
| integer operator.positive | 3 elements, int64 | 275.8 | 103.6 | 2.66× faster |
| Array method: max | 3 elements | 396.4 | 148.8 | 2.66× faster |
| transpose | 16 × 64 | 306.5 | 115.0 | 2.67× faster |
| around.decimals | 3 elements | 1,659.5 | 622.5 | 2.67× faster |
| bitwise not | 1,024 elements | 520.7 | 195.3 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| integer operator.invert | 1,024 elements, int64 | 508.8 | 190.8 | 2.67× faster |
| reshape | 3 elements | 528.5 | 197.5 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,149.5 | 800.0 | 2.69× faster |
| Arguments: reshape copy | 8 × 3, float64 | 860.0 | 320.0 | 2.69× faster |
| 2D vector unary plus | pre-existing rows | 264.9 | 98.5 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 18,075.0 | 6,715.1 | 2.69× faster |
| add | 3 elements | 260.6 | 96.8 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| Array method: min | 3 elements | 396.9 | 147.2 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 810.0 | 300.0 | 2.70× faster |
| transpose | 1 × 3 | 310.5 | 115.0 | 2.70× faster |
| Array method: any | 3 elements | 717.0 | 265.5 | 2.70× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,270.0 | 470.0 | 2.70× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| ceil | 3 elements | 247.7 | 91.4 | 2.71× faster |
| integer operator.negative | 3 elements, int64 | 266.1 | 98.1 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,600.0 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,400.0 | 2.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 830.0 | 2.73× faster |
| 3D vector unary plus | pre-existing rows | 267.8 | 97.9 | 2.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 950.0 | 2.74× faster |
| sin out | 512 elements | 2,300.0 | 840.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 4,600.0 | 2.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,350.0 | 2.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,275.0 | 830.0 | 2.74× faster |
| arctan2 | 1,024 elements | 8,474.4 | 3,091.5 | 2.74× faster |
| eye | 32 × 32 | 1,037.0 | 377.5 | 2.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| count nonzero | 3 elements | 223.0 | 81.0 | 2.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,900.0 | 690.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 4,500.0 | 2.76× faster |
| eye | 2 × 2 | 761.0 | 276.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 4,200.0 | 2.76× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 340.0 | 2.76× faster |
| array equiv | 3 elements | 1,065.0 | 385.0 | 2.77× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 4,100.0 | 2.78× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,950.0 | 1,060.0 | 2.78× faster |
| random.randint | 1,024 elements | 9,298.0 | 3,338.5 | 2.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,650.0 | 950.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| divmod | 3 elements | 588.9 | 210.4 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 750.0 | 2.80× faster |
| flip | 1,024 elements | 343.0 | 122.5 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,935.0 | 690.0 | 2.80× faster |
| sort | 3 elements, non-monotonic | 562.0 | 200.0 | 2.81× faster |
| Output reuse: positive | 512 × 3, float64 | 815.0 | 290.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,250.0 | 800.0 | 2.81× faster |
| outer | 1,024 elements | 6,754.5 | 2,400.0 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,549.5 | 4,100.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,400.0 | 4,400.0 | 2.82× faster |
| full like | 1,024 elements | 854.5 | 303.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,150.0 | 4,300.0 | 2.83× faster |
| Output reuse: right shift | 512 × 3, int64 | 820.0 | 290.0 | 2.83× faster |
| flip | 3 elements | 345.0 | 122.0 | 2.83× faster |
| 2D vector negation | pre-existing rows | 258.0 | 91.1 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| Arguments: take clip | 8 × 3, float64 | 850.0 | 300.0 | 2.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,400.0 | 1,900.0 | 2.84× faster |
| 3D vector negation | pre-existing rows | 261.2 | 91.9 | 2.84× faster |
| multiply | 3 elements | 260.2 | 91.5 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,250.0 | 4,300.0 | 2.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,000.0 | 2.85× faster |
| trace | 32 × 32 | 737.5 | 258.5 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 5,700.0 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 302.0 | 105.5 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| subtract | 3 elements | 267.7 | 93.3 | 2.87× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,530.0 | 880.0 | 2.88× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,950.0 | 4,150.0 | 2.88× faster |
| intp | scalar 1,024 | 215.0 | 74.5 | 2.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,109.9 | 730.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,150.0 | 4,200.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,200.0 | 2.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,470.0 | 850.0 | 2.91× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 4,300.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| vstack | 1,024 elements | 2,013.5 | 692.0 | 2.91× faster |
| all | 1,024 elements | 1,367.7 | 469.5 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| int64 | scalar 3 | 217.5 | 74.5 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| logical xor | 1,024 elements | 875.9 | 299.6 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: std | 512 × 3, float64 | 15,085.1 | 5,145.0 | 2.93× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| int64 | scalar 1,024 | 217.5 | 74.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 850.0 | 2.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,470.4 | 499.6 | 2.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,824.0 | 619.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,800.0 | 4,000.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,400.0 | 2.96× faster |
| stack | 1,024 elements | 1,831.3 | 619.0 | 2.96× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,850.0 | 1,300.0 | 2.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 4,100.0 | 2.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,350.0 | 4,150.0 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,150.0 | 2,400.0 | 2.98× faster |
| normalize | 1,024 elements | 1,930.3 | 643.8 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 480.0 | 160.0 | 3.00× faster |
| intp | scalar 3 | 219.5 | 73.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,950.0 | 4,300.0 | 3.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 4,000.0 | 3.02× faster |
| ones | 1,024 elements | 865.8 | 285.7 | 3.03× faster |
| 3D vector addition | pre-existing rows | 295.0 | 97.2 | 3.03× faster |
| Output reuse: stack | 8 × 3, float64 | 1,730.0 | 570.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,650.0 | 1,200.0 | 3.04× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 1,200.0 | 3.04× faster |
| isneginf | 1,024 elements | 1,087.5 | 357.5 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| trace | 1 × 3 | 756.5 | 248.5 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| Output reuse: clip | 8 × 3, float64 | 1,450.0 | 475.0 | 3.05× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 850.0 | 3.06× faster |
| frombuffer.offset | 3 elements | 410.0 | 134.0 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,000.0 | 3.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 412.1 | 134.3 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| integer operator.power | 1,024 elements, int64 | 1,539.2 | 500.4 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 760.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,849.5 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| Arguments: interp period | 512 elements | 10,360.0 | 3,360.0 | 3.08× faster |
| squeeze | 1 × 3 | 233.0 | 75.5 | 3.09× faster |
| fliplr | 3 elements | 278.0 | 90.0 | 3.09× faster |
| frombuffer.offset | 1,024 elements | 411.0 | 133.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| fliplr | 1,024 elements | 278.5 | 90.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 5,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,150.0 | 2,300.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| Array protocol: iter | 3 int64 elements | 467.7 | 150.2 | 3.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,399.5 | 3.13× faster |
| 3D vector subtraction | pre-existing rows | 290.7 | 92.9 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| count nonzero | 1,024 elements | 509.5 | 162.0 | 3.15× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,300.0 | 730.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| arange | 1,024 elements | 684.7 | 217.0 | 3.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,150.0 | 4,800.0 | 3.16× faster |
| integer power | 1,024 elements, int64 | 1,526.0 | 482.9 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,500.0 | 4,900.0 | 3.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,899.5 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| array equal | 3 elements | 901.5 | 284.0 | 3.17× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.1 | 2,230.0 | 3.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,905.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Arguments: index range | 8 × 3, float64 | 1,560.1 | 490.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D vector component-wise multiplication | pre-existing rows | 294.1 | 92.1 | 3.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| integer pow | 1,024 elements, int64 | 1,617.9 | 504.6 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 4,800.0 | 3.21× faster |
| stack | 3 elements | 1,343.3 | 418.4 | 3.21× faster |
| positive | 1,024 elements | 628.7 | 195.8 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,300.0 | 3.22× faster |
| flatnonzero | 3 elements | 760.5 | 236.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,550.0 | 1,100.0 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 600.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,700.0 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| argmax | 1,024 elements | 1,062.5 | 328.0 | 3.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,205.1 | 4,980.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,300.0 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 4,900.0 | 3.27× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,250.0 | 1,300.0 | 3.27× faster |
| Array method: sum | 1,024 elements | 551.0 | 168.4 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 550.0 | 3.27× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| Array method: any | 1,024 elements | 859.5 | 262.0 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,950.0 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,600.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,290.1 | 4,950.0 | 3.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 17,959.5 | 5,427.8 | 3.31× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 290.0 | 3.31× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,130.0 | 340.0 | 3.32× faster |
| broadcast arrays | 1,024 elements | 919.0 | 276.5 | 3.32× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,230.0 | 370.0 | 3.32× faster |
| broadcast arrays | 3 elements | 917.0 | 275.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D vector addition | pre-existing rows | 308.4 | 92.5 | 3.33× faster |
| Arguments: std correction | 512 × 3, float64 | 16,585.1 | 4,965.0 | 3.34× faster |
| ix  | 1,024 elements | 1,722.6 | 514.9 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| Array method: prod | 1,024 elements | 1,667.0 | 497.5 | 3.35× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,590.0 | 2,260.0 | 3.36× faster |
| diff | 3 elements | 1,361.0 | 405.0 | 3.36× faster |
| moveaxis | 16 × 64 | 2,001.0 | 595.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| diff | 1,024 elements | 1,616.0 | 479.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| Output reuse: mean | 512 × 3, float64 | 6,095.0 | 1,805.0 | 3.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 660.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,150.0 | 340.0 | 3.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,165.0 | 640.0 | 3.38× faster |
| 2D vector subtraction | pre-existing rows | 304.9 | 90.0 | 3.39× faster |
| cumprod | 1,024 elements | 4,432.1 | 1,307.0 | 3.39× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,671.9 | 492.9 | 3.39× faster |
| moveaxis | 1 × 3 | 2,015.5 | 594.0 | 3.39× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 645.0 | 190.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| linspace: dtype=float64 | 512 samples | 3,460.0 | 1,010.0 | 3.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| Output reuse: right shift | 8 × 3, int64 | 550.0 | 160.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| ix  | 3 elements | 1,736.1 | 503.3 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 2,200.0 | 3.45× faster |
| integer remainder | 1,024 elements, int64 | 1,681.1 | 486.6 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,320.0 | 380.0 | 3.47× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,130.0 | 610.0 | 3.49× faster |
| log10 | 1,024 elements | 5,551.0 | 1,587.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,090.0 | 310.0 | 3.52× faster |
| random.rand | 3 elements | 455.5 | 129.5 | 3.52× faster |
| matmul | 3 elements | 504.7 | 143.1 | 3.53× faster |
| mod | 1,024 elements | 4,884.9 | 1,382.2 | 3.53× faster |
| meshgrid | two 32-element vectors | 7,892.0 | 2,231.0 | 3.54× faster |
| ones like | 1,024 elements | 1,020.0 | 288.0 | 3.54× faster |
| identity | 32 × 32 | 1,424.0 | 401.5 | 3.55× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 530.0 | 3.55× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,100.0 | 310.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 556.0 | 156.3 | 3.56× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 530.0 | 3.57× faster |
| nanmin | 1,024 elements, finite/NaN | 2,198.0 | 616.0 | 3.57× faster |
| integer divide | 3 elements, int64 | 545.2 | 152.7 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 605.0 | 3.59× faster |
| ravel multi index | 3 elements | 614.5 | 171.0 | 3.59× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| integer mod | 1,024 elements, int64 | 1,738.1 | 482.1 | 3.61× faster |
| 3D vector component-wise multiplication | pre-existing rows | 323.5 | 89.6 | 3.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,050.0 | 3.62× faster |
| take | 3 elements | 650.0 | 179.5 | 3.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: full like shape | 8 × 3, float64 | 980.0 | 270.0 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,915.0 | 525.0 | 3.65× faster |
| remainder | 1,024 elements | 5,055.4 | 1,384.2 | 3.65× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 576.2 | 157.2 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 3D vector addition | indexed row, tuple as left operand | 588.6 | 160.5 | 3.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,980.0 | 1,630.0 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 545.5 | 148.6 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 578.3 | 157.5 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,100.0 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,750.0 | 475.0 | 3.68× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 960.0 | 260.0 | 3.69× faster |
| Arguments: searchsorted right | 512 elements | 850.0 | 230.0 | 3.70× faster |
| identity | 2 × 2 | 1,105.0 | 298.5 | 3.70× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,035.0 | 2,435.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,399.5 | 3.72× faster |
| integer true divide | 3 elements, int64 | 548.5 | 147.5 | 3.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: radians | 512 × 3, float64 | 1,700.0 | 455.0 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 558.5 | 149.4 | 3.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,340.0 | 625.0 | 3.74× faster |
| Output reuse: argmax | 8 × 3, float64 | 805.0 | 215.0 | 3.74× faster |
| fromiter | 1,024 elements | 13,440.5 | 3,588.5 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 561.7 | 149.3 | 3.76× faster |
| 2D vector addition | indexed row, tuple as left operand | 566.2 | 150.3 | 3.77× faster |
| Output reuse: argmin | 8 × 3, float64 | 810.0 | 215.0 | 3.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 560.9 | 148.5 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 575.3 | 152.2 | 3.78× faster |
| integer operator.matmul | 3 elements, int64 | 503.0 | 132.9 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 950.0 | 3.79× faster |
| Array method: sum | 3 elements | 399.5 | 105.3 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 562.5 | 148.2 | 3.80× faster |
| rollaxis | 1 × 3 | 497.5 | 131.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,000.0 | 3.80× faster |
| hstack | 1,024 elements | 1,379.0 | 362.6 | 3.80× faster |
| rollaxis | 16 × 64 | 501.0 | 131.5 | 3.81× faster |
| broadcast shapes | 1,024 elements | 889.0 | 233.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 573.0 | 150.0 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 562.2 | 147.1 | 3.82× faster |
| linalg.norm | 1,024 elements | 1,218.6 | 318.1 | 3.83× faster |
| Arguments: fromiter count | 512 Python integers | 7,930.0 | 2,070.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 570.0 | 3.86× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,780.0 | 460.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: ones like shape | 8 × 3, float64 | 990.0 | 255.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| isposinf | 1,024 elements | 1,376.5 | 353.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector addition | indexed row, tuple as right operand | 583.1 | 149.5 | 3.90× faster |
| linspace: retstep=True | 512 samples | 3,255.0 | 830.0 | 3.92× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 580.7 | 148.0 | 3.92× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 350.0 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 597.0 | 151.4 | 3.94× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,420.0 | 360.0 | 3.94× faster |
| linspace: dtype=bool | 512 samples | 3,830.0 | 970.0 | 3.95× faster |
| Arguments: searchsorted right | 8 elements | 810.0 | 205.0 | 3.95× faster |
| squared distance | 1,024 elements | 1,314.7 | 332.5 | 3.95× faster |
| linspace: dtype=int64 | 512 samples | 4,235.0 | 1,070.0 | 3.96× faster |
| where | 3 elements | 556.1 | 140.4 | 3.96× faster |
| broadcast shapes | 3 elements | 925.0 | 233.5 | 3.96× faster |
| Output reuse: var | 512 × 3, float64 | 14,685.1 | 3,700.0 | 3.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,530.1 | 1,890.0 | 3.98× faster |
| where | 1,024 elements | 1,130.7 | 283.1 | 3.99× faster |
| cumsum | 1,024 elements | 4,492.5 | 1,123.5 | 4.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,250.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 850.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 800.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,400.0 | 600.0 | 4.00× faster |
| vecdot | 3 elements | 436.0 | 108.5 | 4.02× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,110.1 | 4.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,375.0 | 1,330.0 | 4.04× faster |
| repeat | 1,024 elements | 1,858.5 | 458.5 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 480.9 | 118.6 | 4.05× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,400.0 | 345.0 | 4.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,449.5 | 850.0 | 4.06× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,440.0 | 600.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| expand dims | 1,024 elements | 1,171.0 | 286.0 | 4.09× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| deg2rad | 1,024 elements | 1,280.5 | 311.5 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,349.5 | 1,300.0 | 4.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,350.0 | 1,300.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,445.0 | 1,320.0 | 4.12× faster |
| matmul | 1,024 elements | 928.3 | 224.9 | 4.13× faster |
| rad2deg | 1,024 elements | 1,206.4 | 292.2 | 4.13× faster |
| integer operator.true divide | 3 elements, int64 | 573.6 | 138.9 | 4.13× faster |
| broadcast to | 3 elements | 1,578.5 | 381.5 | 4.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 870.1 | 210.0 | 4.14× faster |
| ptp | 1,024 elements | 1,570.0 | 378.0 | 4.15× faster |
| degrees | 1,024 elements | 1,212.1 | 291.8 | 4.15× faster |
| expand dims | 3 elements | 1,189.5 | 286.0 | 4.16× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,035.0 | 6,980.0 | 4.16× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 485.8 | 116.7 | 4.16× faster |
| 3D vector subtraction | existing row, tuple as right operand | 495.0 | 118.8 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 495.5 | 118.7 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| radians | 1,024 elements | 1,268.3 | 303.4 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,810.0 | 910.0 | 4.19× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,720.0 | 410.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| broadcast to | 1,024 elements | 1,601.5 | 381.0 | 4.20× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 466.3 | 110.9 | 4.20× faster |
| around | 1,024 elements | 893.5 | 212.5 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,324.9 | 6,940.0 | 4.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 477.8 | 113.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,570.0 | 370.0 | 4.24× faster |
| 2D vector subtraction | existing row, tuple as right operand | 501.6 | 118.2 | 4.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,835.0 | 430.0 | 4.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,305.0 | 1,005.0 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,800.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 950.0 | 4.32× faster |
| Output reuse: prod | 512 × 3, float64 | 4,360.0 | 1,010.0 | 4.32× faster |
| 3D vector addition | existing row, tuple as left operand | 493.5 | 114.3 | 4.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,750.0 | 1,100.0 | 4.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| 2D vector addition | existing row, tuple as right operand | 482.4 | 111.6 | 4.32× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,330.0 | 1,000.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,820.0 | 420.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 485.3 | 111.9 | 4.34× faster |
| Array method: all | 3 elements | 656.4 | 151.3 | 4.34× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,910.0 | 440.0 | 4.34× faster |
| 3D vector subtraction | existing row, tuple as left operand | 490.9 | 112.8 | 4.35× faster |
| bincount | 1,024 elements | 1,253.5 | 288.0 | 4.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| full | 3 elements | 489.0 | 112.0 | 4.37× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 300.0 | 4.37× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,795.0 | 640.0 | 4.37× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,930.0 | 670.0 | 4.37× faster |
| unique: return index | 512 elements | 8,660.0 | 1,980.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,685.0 | 3,570.0 | 4.39× faster |
| zeros like: dtype=bool | 8 elements | 835.0 | 190.0 | 4.39× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,620.1 | 1,050.0 | 4.40× faster |
| array split | 1,024 elements | 4,442.5 | 1,009.5 | 4.40× faster |
| interp | 3 elements | 573.0 | 130.0 | 4.41× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 472.3 | 106.9 | 4.42× faster |
| meshgrid | two 3-element vectors | 7,202.5 | 1,627.0 | 4.43× faster |
| Arguments: var correction | 512 × 3, float64 | 15,760.0 | 3,560.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,365.0 | 5,955.0 | 4.43× faster |
| full like | 3 elements | 626.5 | 141.5 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector addition | existing row, tuple as left operand | 500.5 | 112.6 | 4.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,700.0 | 380.0 | 4.47× faster |
| repeat | 3 elements | 653.0 | 145.5 | 4.49× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,380.0 | 530.0 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,980.0 | 440.0 | 4.50× faster |
| 3D vector addition | existing row, tuple as right operand | 526.5 | 116.9 | 4.50× faster |
| split | 1,024 elements | 4,937.5 | 1,096.0 | 4.51× faster |
| interp.unordered | 3 elements | 575.0 | 127.5 | 4.51× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,985.0 | 440.0 | 4.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 512.8 | 113.6 | 4.51× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,875.1 | 3,515.0 | 4.52× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 490.7 | 107.9 | 4.55× faster |
| split | 3 elements | 4,343.5 | 952.5 | 4.56× faster |
| array split | 3 elements | 3,914.5 | 857.5 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,110.0 | 5,920.0 | 4.58× faster |
| Output reuse: stack | 512 × 3, float64 | 4,810.0 | 1,050.0 | 4.58× faster |
| round | 1,024 elements | 860.4 | 187.8 | 4.58× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,610.0 | 350.0 | 4.60× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 180.0 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 180.0 | 4.67× faster |
| vecdot | 1,024 elements | 845.5 | 181.0 | 4.67× faster |
| operator.matmul | 3 elements | 458.5 | 98.0 | 4.68× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 190.0 | 4.68× faster |
| linspace: endpoint=False | 512 samples | 3,020.0 | 640.0 | 4.72× faster |
| argmin | 1,024 elements | 1,040.5 | 219.0 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 2,350.0 | 4.77× faster |
| interp | 1,024 elements | 3,488.5 | 731.5 | 4.77× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,860.0 | 390.0 | 4.77× faster |
| clip | 1,024 elements | 1,741.4 | 364.7 | 4.77× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 2,100.0 | 4.81× faster |
| distance | 1,024 elements | 1,779.7 | 369.4 | 4.82× faster |
| argwhere | 1,024 elements | 3,563.6 | 737.8 | 4.83× faster |
| Output reuse: take | 512 × 3, float64 | 2,060.0 | 425.0 | 4.85× faster |
| inner | 3 elements | 458.0 | 94.0 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| prod | 1,024 elements | 2,215.0 | 450.0 | 4.92× faster |
| array | 1,024 elements | 19,353.1 | 3,926.0 | 4.93× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,420.0 | 490.0 | 4.94× faster |
| Array method: mean | 1,024 elements | 1,561.5 | 316.0 | 4.94× faster |
| operator.matmul | 1,024 elements | 892.5 | 180.5 | 4.94× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,400.0 | 2,300.0 | 4.96× faster |
| inner | 1,024 elements | 895.5 | 180.0 | 4.97× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,540.0 | 510.0 | 4.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| dot | 3 elements | 384.4 | 76.7 | 5.01× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,050.0 | 1,800.1 | 5.03× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,920.0 | 380.0 | 5.05× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,380.0 | 470.0 | 5.06× faster |
| linalg.det | 32 × 32 | 6,361.4 | 1,251.6 | 5.08× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,730.1 | 930.0 | 5.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 2,300.0 | 5.09× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,990.0 | 980.0 | 5.09× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 200.0 | 5.10× faster |
| dot | 1,024 elements | 816.5 | 160.0 | 5.10× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,320.0 | 650.0 | 5.11× faster |
| determinant | 32 × 32 | 6,407.0 | 1,251.3 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| Output reuse: round | 8 × 3, float64 | 770.0 | 150.0 | 5.13× faster |
| nonzero | 1,024 elements | 2,289.0 | 445.5 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 1,035.0 | 200.0 | 5.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,813.9 | 5,142.4 | 5.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,095.0 | 210.0 | 5.21× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,890.0 | 360.0 | 5.25× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,900.0 | 360.0 | 5.28× faster |
| diagflat | 32 elements | 2,523.5 | 476.0 | 5.30× faster |
| flatnonzero | 1,024 elements | 2,705.5 | 508.5 | 5.32× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,250.0 | 610.0 | 5.33× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 2,400.0 | 5.33× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,110.0 | 1,330.0 | 5.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| Array protocol: iter | 1,024 int64 elements | 26,859.9 | 4,979.3 | 5.39× faster |
| 3D vector dot product | pre-existing rows | 398.6 | 73.8 | 5.40× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,835.0 | 710.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D vector cross product | pre-existing rows | 393.2 | 72.3 | 5.44× faster |
| Array method: mean | 3 elements | 1,404.0 | 257.0 | 5.46× faster |
| amin | 1,024 elements | 1,077.3 | 197.0 | 5.47× faster |
| amax | 1,024 elements | 1,079.2 | 197.3 | 5.47× faster |
| squared length | 1,024 elements | 853.5 | 155.8 | 5.48× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,740.0 | 500.0 | 5.48× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D vector dot product | pre-existing rows | 402.9 | 73.0 | 5.52× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,410.0 | 255.0 | 5.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 290.0 | 5.66× faster |
| Output reuse: amin | 512 × 3, float64 | 8,510.0 | 1,500.0 | 5.67× faster |
| Output reuse: sum | 8 × 3, float64 | 1,365.0 | 240.0 | 5.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 800.0 | 5.75× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 2,000.0 | 5.75× faster |
| isclose | 1,024 elements | 10,303.0 | 1,781.5 | 5.78× faster |
| hstack | 3 elements | 1,009.0 | 174.4 | 5.79× faster |
| 2D vector squared length | pre-existing rows | 412.9 | 71.3 | 5.79× faster |
| ravel multi index | 1,024 elements | 3,736.0 | 643.5 | 5.81× faster |
| Output reuse: amax | 8 × 3, float64 | 1,400.0 | 240.0 | 5.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,084.9 | 2,909.9 | 5.87× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| Arguments: unique options | 512 elements | 17,830.1 | 3,020.0 | 5.90× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,100.0 | 5.90× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,080.0 | 350.0 | 5.94× faster |
| Output reuse: prod | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| squared length | 3 elements | 417.5 | 70.0 | 5.96× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,460.0 | 1,750.0 | 5.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 750.0 | 6.00× faster |
| around | 3 elements | 746.0 | 124.0 | 6.02× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,244.9 | 1,700.0 | 6.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,225.0 | 1,690.0 | 6.05× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,920.0 | 480.0 | 6.08× faster |
| Output reuse: all | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,750.0 | 450.0 | 6.11× faster |
| argmax | 3 elements | 794.5 | 129.5 | 6.14× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| Output reuse: amin | 8 × 3, float64 | 1,420.0 | 230.0 | 6.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| Output reuse: any | 8 × 3, float64 | 1,360.0 | 220.0 | 6.18× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,970.0 | 480.0 | 6.19× faster |
| Array protocol: contains | 1,024 int64 elements | 1,279.6 | 205.6 | 6.22× faster |
| argmin | 3 elements | 775.0 | 124.5 | 6.22× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 880.0 | 6.25× faster |
| 3D vector squared length | pre-existing rows | 435.7 | 69.7 | 6.25× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 180.0 | 6.28× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,135.0 | 180.0 | 6.31× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,900.0 | 6.32× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,780.0 | 440.0 | 6.32× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.1 | 140.0 | 6.36× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 800.0 | 6.38× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,150.0 | 180.0 | 6.39× faster |
| Output reuse: take | 8 × 3, float64 | 1,150.0 | 180.0 | 6.39× faster |
| diagflat | 3 elements | 2,291.5 | 355.5 | 6.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,100.0 | 6.45× faster |
| sum | 1,024 elements | 1,169.7 | 181.2 | 6.46× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,875.0 | 290.0 | 6.47× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,900.0 | 6.47× faster |
| outer | 3 elements | 1,168.5 | 180.5 | 6.47× faster |
| zeros like | 1,024 elements | 967.9 | 149.3 | 6.48× faster |
| unique: return index | 8 elements | 2,919.9 | 450.0 | 6.49× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,630.1 | 1,330.0 | 6.49× faster |
| argsort | 3 elements, non-monotonic | 952.5 | 146.0 | 6.52× faster |
| ones | 3 elements | 601.7 | 92.1 | 6.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,860.0 | 1,190.0 | 6.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,900.0 | 6.63× faster |
| searchsorted | 3 elements | 644.0 | 96.5 | 6.67× faster |
| tile | 1,024 elements | 2,249.0 | 335.5 | 6.70× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,345.0 | 200.0 | 6.72× faster |
| random.uniform | 3 elements | 1,176.0 | 174.0 | 6.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| allclose | 1,024 elements | 11,416.0 | 1,649.0 | 6.92× faster |
| ones like | 3 elements | 847.0 | 122.0 | 6.94× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 17,360.1 | 2,500.0 | 6.94× faster |
| any | 3 elements | 1,212.5 | 174.0 | 6.97× faster |
| ptp | 3 elements | 1,387.5 | 199.0 | 6.97× faster |
| linspace | 1,024 elements | 3,501.3 | 501.5 | 6.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 1,000.0 | 7.00× faster |
| linspace: dtype=int64 | 8 samples | 3,520.0 | 500.0 | 7.04× faster |
| var | 1,024 elements | 5,519.5 | 782.5 | 7.05× faster |
| cumsum | 3 elements | 1,009.5 | 142.5 | 7.08× faster |
| linspace: dtype=float64 | 8 samples | 3,050.0 | 430.0 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,449.5 | 1,050.0 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| isneginf | 3 elements | 833.0 | 115.0 | 7.24× faster |
| round | 3 elements | 702.7 | 96.1 | 7.31× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,450.0 | 1,700.0 | 7.32× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,665.1 | 1,310.0 | 7.38× faster |
| linspace: dtype=bool | 8 samples | 3,395.0 | 460.0 | 7.38× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 150.0 | 7.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,734.9 | 3,460.0 | 7.44× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,339.9 | 180.0 | 7.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 900.0 | 7.44× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,799.9 | 3,450.0 | 7.48× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| prod | 3 elements | 984.5 | 131.0 | 7.52× faster |
| Arguments: interp period | 8 elements | 6,435.1 | 850.0 | 7.57× faster |
| any | 1,024 elements | 1,357.0 | 179.0 | 7.58× faster |
| linspace: retstep=True | 8 samples | 2,820.0 | 370.0 | 7.62× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,830.0 | 240.0 | 7.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,370.0 | 440.0 | 7.66× faster |
| nansum | 1,024 elements, finite/NaN | 4,360.5 | 567.5 | 7.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,545.0 | 3,440.0 | 7.72× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,019.9 | 3,495.0 | 7.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,585.0 | 3,415.0 | 7.78× faster |
| zeros like | 3 elements | 740.4 | 94.8 | 7.81× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,304.9 | 3,480.0 | 7.85× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,415.0 | 180.0 | 7.86× faster |
| linspace: endpoint=False | 8 samples | 2,595.0 | 330.0 | 7.86× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,500.0 | 190.0 | 7.89× faster |
| indices | 2 × 2 | 1,652.5 | 208.0 | 7.94× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,589.9 | 3,470.0 | 7.95× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,830.0 | 230.0 | 7.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 800.0 | 8.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,689.9 | 3,440.0 | 8.05× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,500.0 | 8.13× faster |
| mean | 1,024 elements | 1,853.5 | 223.5 | 8.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,150.0 | 850.0 | 8.41× faster |
| cumprod | 3 elements | 987.7 | 117.4 | 8.41× faster |
| interp.periodic | 3 elements | 5,683.5 | 669.5 | 8.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,634.9 | 1,605.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,965.0 | 230.0 | 8.54× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,945.0 | 1,030.0 | 8.68× faster |
| 3D vector squared distance | pre-existing rows | 670.5 | 76.6 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,050.0 | 800.0 | 8.81× faster |
| std | 1,024 elements | 5,925.0 | 672.0 | 8.82× faster |
| isposinf | 3 elements | 1,006.0 | 114.0 | 8.82× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,855.1 | 210.0 | 8.83× faster |
| interp.unordered | 1,024 elements | 47,729.1 | 5,356.0 | 8.91× faster |
| amin | 3 elements | 965.0 | 108.2 | 8.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 700.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| amax | 3 elements | 1,001.8 | 110.9 | 9.03× faster |
| sum | 3 elements | 995.0 | 109.7 | 9.07× faster |
| cross | 1,024 × 3 | 16,470.6 | 1,811.9 | 9.09× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,960.0 | 215.0 | 9.12× faster |
| Output reuse: any | 512 × 3, float64 | 4,925.1 | 540.0 | 9.12× faster |
| 2D vector squared distance | pre-existing rows | 700.6 | 76.7 | 9.13× faster |
| squared distance | 3 elements | 699.3 | 76.5 | 9.14× faster |
| roll | 1,024 elements | 4,560.0 | 489.5 | 9.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 800.0 | 9.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| clip | 3 elements | 1,369.6 | 145.1 | 9.44× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 180.0 | 9.72× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,470.0 | 250.0 | 9.88× faster |
| linalg.norm | 3 elements | 786.8 | 79.6 | 9.88× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,475.0 | 250.0 | 9.90× faster |
| 3D vector length (norm) | pre-existing rows | 793.7 | 79.5 | 9.98× faster |
| sin | 1,024 elements | 3,960.9 | 396.1 | 10.00× faster |
| 2D vector length (norm) | pre-existing rows | 788.3 | 78.7 | 10.02× faster |
| nansum | 3 elements, finite/NaN | 2,334.5 | 226.0 | 10.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,998.1 | 2,010.5 | 10.44× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| distance | 3 elements | 1,096.4 | 104.3 | 10.51× faster |
| 2D vector distance | pre-existing rows | 1,090.3 | 103.7 | 10.51× faster |
| Output reuse: mean | 8 × 3, float64 | 2,420.0 | 230.0 | 10.52× faster |
| fabs | 1,024 elements | 2,553.5 | 242.5 | 10.53× faster |
| cos | 1,024 elements | 4,298.1 | 407.3 | 10.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,775.0 | 830.0 | 10.57× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,090.1 | 290.0 | 10.66× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 600.0 | 10.67× faster |
| all | 3 elements | 1,230.1 | 114.0 | 10.79× faster |
| tan | 1,024 elements | 4,614.4 | 427.6 | 10.79× faster |
| mean | 3 elements | 1,720.5 | 159.0 | 10.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 600.0 | 11.00× faster |
| 3D vector distance | pre-existing rows | 1,145.6 | 103.8 | 11.04× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,214.9 | 190.0 | 11.66× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,549.9 | 1,070.0 | 11.73× faster |
| Output reuse: all | 512 × 3, float64 | 5,895.0 | 500.0 | 11.79× faster |
| Output reuse: var | 8 × 3, float64 | 5,500.0 | 460.0 | 11.96× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,099.1 | 1,761.0 | 11.98× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 600.0 | 12.00× faster |
| linalg.det | 3 × 3 | 1,570.4 | 130.2 | 12.06× faster |
| random.randint | 3 elements | 2,754.5 | 225.0 | 12.24× faster |
| determinant | 3 × 3 | 1,677.5 | 136.4 | 12.30× faster |
| Output reuse: std | 8 × 3, float64 | 5,790.0 | 470.0 | 12.32× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,855.0 | 230.0 | 12.41× faster |
| linspace | 3 elements | 2,626.1 | 210.0 | 12.51× faster |
| unique: return counts | 8 elements | 5,250.0 | 410.0 | 12.80× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,849.9 | 2,300.0 | 12.98× faster |
| normalize | 3 elements | 1,222.3 | 93.9 | 13.02× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,589.9 | 2,109.9 | 13.08× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,484.9 | 2,095.0 | 13.12× faster |
| tile | 3 elements | 1,959.5 | 148.5 | 13.20× faster |
| roll | 3 elements | 4,258.0 | 322.0 | 13.22× faster |
| Arguments: unique equal nan | 8 elements | 5,440.0 | 410.0 | 13.27× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,819.9 | 2,070.0 | 13.44× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,889.9 | 2,070.0 | 13.47× faster |
| 2D vector normalization | pre-existing rows | 1,248.7 | 92.0 | 13.57× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,365.0 | 2,130.0 | 13.79× faster |
| 3D vector normalization | pre-existing rows | 1,327.5 | 92.0 | 14.43× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,794.9 | 2,130.0 | 14.46× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,395.0 | 580.0 | 14.47× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,155.0 | 560.0 | 14.56× faster |
| Arguments: var ddof | 8 × 3, float64 | 6,015.0 | 410.0 | 14.67× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,170.0 | 625.0 | 14.67× faster |
| argwhere | 3 elements | 1,717.4 | 117.0 | 14.68× faster |
| nanmax | 3 elements, finite/NaN | 1,726.5 | 116.5 | 14.82× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,504.9 | 2,170.0 | 14.98× faster |
| nanmin | 3 elements, finite/NaN | 1,707.0 | 112.0 | 15.24× faster |
| Arguments: var correction | 8 × 3, float64 | 5,920.0 | 375.0 | 15.79× faster |
| Arguments: unique options | 8 elements | 9,750.0 | 610.0 | 15.98× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,350.1 | 395.0 | 16.08× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,950.0 | 1,600.0 | 16.22× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,190.0 | 370.0 | 16.73× faster |
| Arguments: std correction | 8 × 3, float64 | 6,285.0 | 375.0 | 16.76× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,880.1 | 350.0 | 16.80× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,070.0 | 1,605.0 | 16.87× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,674.9 | 1,580.0 | 16.88× faster |
| Array protocol: contains | 3 int64 elements | 1,094.4 | 64.8 | 16.89× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,500.0 | 1,565.0 | 16.93× faster |
| unique | 1,024 elements | 8,425.9 | 488.1 | 17.26× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,255.0 | 860.0 | 18.90× faster |
| unique | 3 elements | 5,000.0 | 223.9 | 22.33× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,980.0 | 720.0 | 29.14× faster |
| unique: axis=0, return index | 8 × 2 | 16,355.0 | 530.0 | 30.86× faster |
| std | 3 elements | 5,125.5 | 165.0 | 31.06× faster |
| isclose | 3 elements | 8,363.5 | 267.5 | 31.27× faster |
| unique: axis=0, return counts | 512 × 2 | 143,874.7 | 4,520.0 | 31.83× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,699.9 | 740.0 | 32.03× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,364.7 | 4,580.0 | 33.27× faster |
| unique: axis=0, return index | 512 × 2 | 140,829.7 | 4,060.0 | 34.69× faster |
| unique: axis=0, return counts | 8 × 2 | 19,554.9 | 560.0 | 34.92× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 205,120.6 | 5,310.1 | 38.63× faster |
| var | 3 elements | 4,798.5 | 122.0 | 39.33× faster |
| allclose | 3 elements | 9,642.5 | 154.5 | 62.41× faster |
| 3D vector cross product | pre-existing rows | 11,174.0 | 94.2 | 118.62× faster |
| cross | 3 elements | 11,322.5 | 94.9 | 119.31× faster |
| Array protocol: repr | 3 int64 elements | 13,051.0 | 108.8 | 119.95× faster |
| coplanar | 4 points | 15,347.5 | 51.0 | 300.93× faster |
| coplanar | 1,024 points | 688,864.6 | 981.0 | 702.21× faster |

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
