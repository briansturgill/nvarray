# nvarray full benchmark (aarch64, linux)

**2026-12-16 16:36 MST** · **4106 benchmark measurements** · **2053 NumPy comparisons**

nvarray faster than NumPy: **2043/2053**
Median nvarray vs NumPy: **2.81× faster** · Average nvarray vs NumPy: **4.42× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Strided predicates: isfinite **NumPy wins** | 128 × 256, float64, transposed | 4,056.5 | 13,506.5 | 3.33× slower |
| Order queries: searchsorted **NumPy wins** | 4,096 int64 values, 32 × 32 queries, strided | 10,986.5 | 12,690.5 | 1.16× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 56.2 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 69.5 | 1.02× slower |
| Strided predicates: isfinite **NumPy wins** | 16 × 8, float64, transposed | 220.0 | 224.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 67.5 | 68.0 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist | 3 elements | 128.8 | 124.7 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 211.8 | 200.4 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,282.0 | 15,405.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,151.0 | 83,381.5 | 1.06× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,981.0 | 69,629.0 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,328.5 | 65,588.5 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.8 | 87.4 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,913.5 | 51,087.5 | 1.13× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 235.0 | 204.5 | 1.15× faster |
| Array method: reshape | 1,024 elements | 167.2 | 142.3 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 264.9 | 225.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 191.5 | 162.0 | 1.18× faster |
| zeros | 1,024 elements | 200.1 | 166.9 | 1.20× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,938.0 | 4,062.5 | 1.22× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,279.0 | 1,035.6 | 1.24× faster |
| Array method: transpose | 3 elements | 196.0 | 158.0 | 1.24× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 167.0 | 129.0 | 1.29× faster |
| empty | 1,024 elements | 141.0 | 108.4 | 1.30× faster |
| Array method: ravel | 1,024 elements | 118.0 | 90.7 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,373.4 | 1,054.7 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 640.0 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,355.0 | 9,920.0 | 1.35× faster |
| Array method: ravel | 3 elements | 118.2 | 86.1 | 1.37× faster |
| Array method: reshape | 3 elements | 172.3 | 124.6 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,840.0 | 9,990.0 | 1.39× faster |
| sqrt | 1,024 elements | 572.4 | 411.2 | 1.39× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,695.9 | 1,924.4 | 1.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,755.0 | 9,810.0 | 1.40× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,239.0 | 1,593.5 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| random.seed | seed value | 1,378.0 | 951.5 | 1.45× faster |
| nvarray | 3 elements | 129.0 | 88.7 | 1.45× faster |
| nvarray | 1,024 elements | 212.1 | 144.3 | 1.47× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,835.0 | 3,920.0 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 5,010.5 | 3,340.0 | 1.50× faster |
| multiply | 1,024 elements | 445.4 | 295.6 | 1.51× faster |
| float64 | scalar 1,024 | 125.0 | 82.0 | 1.52× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,610.5 | 1,056.0 | 1.53× faster |
| float64 | scalar 3 | 124.5 | 81.5 | 1.53× faster |
| zeros | 3 elements | 127.6 | 83.3 | 1.53× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 484.0 | 315.0 | 1.54× faster |
| equal | 1,024 elements | 401.7 | 260.1 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 850.0 | 550.0 | 1.55× faster |
| Output reuse: isfinite | 512 × 3, float64 | 465.0 | 300.0 | 1.55× faster |
| iterable | 1,024 elements | 113.5 | 73.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| random.rand | 1,024 elements | 3,782.5 | 2,424.5 | 1.56× faster |
| sqrt out | 512 elements | 500.0 | 320.0 | 1.56× faster |
| integer subtract | 1,024 elements, int64 | 457.8 | 292.8 | 1.56× faster |
| empty | 3 elements | 130.1 | 83.1 | 1.57× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,204.0 | 7,793.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 3,700.0 | 1.58× faster |
| iterable | 3 elements | 112.0 | 71.0 | 1.58× faster |
| integer greater | 1,024 elements, int64 | 416.1 | 261.5 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,950.0 | 1.59× faster |
| integer less | 1,024 elements, int64 | 414.3 | 259.4 | 1.60× faster |
| arctan | 1,024 elements | 3,471.5 | 2,172.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 394.1 | 246.3 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 418.6 | 261.4 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,550.0 | 9,650.0 | 1.61× faster |
| greater | 1,024 elements | 402.4 | 248.9 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 400.8 | 247.9 | 1.62× faster |
| floor divide | 1,024 elements | 4,858.4 | 3,001.1 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| less | 1,024 elements | 399.7 | 246.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| trunc | 3 elements | 236.0 | 144.5 | 1.63× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,121.5 | 3,742.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,641.5 | 7,079.0 | 1.64× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.0 | 740.0 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 400.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 5,900.0 | 1.65× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,225.0 | 3,160.0 | 1.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,500.0 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| greater equal | 1,024 elements | 407.6 | 246.0 | 1.66× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 410.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| integer operator.less | 1,024 elements, int64 | 433.0 | 260.6 | 1.66× faster |
| integer multiply | 1,024 elements, int64 | 604.0 | 363.1 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| fabs | 3 elements | 232.0 | 139.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 436.7 | 261.4 | 1.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 405.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| bitwise or | 1,024 elements | 493.1 | 292.9 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| Array method: copy | 1,024 elements | 314.4 | 186.2 | 1.69× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,412.5 | 1,425.4 | 1.69× faster |
| deg2rad | 3 elements | 214.2 | 126.4 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 10,000.0 | 5,900.0 | 1.69× faster |
| operator.xor | 1,024 elements | 488.3 | 288.0 | 1.70× faster |
| Output reuse: isinf | 512 × 3, float64 | 475.0 | 280.0 | 1.70× faster |
| less equal | 1,024 elements | 439.7 | 258.9 | 1.70× faster |
| mod | 3 elements | 252.3 | 148.5 | 1.70× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,977.5 | 7,047.5 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| sin out | 8 elements | 340.0 | 200.0 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| isinf | 1,024 elements | 383.5 | 225.5 | 1.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 421.3 | 247.5 | 1.70× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,390.0 | 1.71× faster |
| isnan | 1,024 elements | 389.5 | 227.5 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| arcsinh | 1,024 elements | 6,959.5 | 4,059.0 | 1.71× faster |
| array | 3 elements | 226.3 | 131.6 | 1.72× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 215.0 | 1.72× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 540.0 | 1.72× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 740.0 | 1.73× faster |
| Array method: all | 1,024 elements | 823.6 | 475.7 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 429.5 | 247.5 | 1.74× faster |
| integer equal | 1,024 elements, int64 | 443.7 | 254.7 | 1.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 659.8 | 378.0 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 503.4 | 288.1 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,151.9 | 2,373.0 | 1.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 480.0 | 1.75× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| integer add | 3 elements, int64 | 240.2 | 137.2 | 1.75× faster |
| Output reuse: exp | 512 × 3, float64 | 4,625.0 | 2,640.0 | 1.75× faster |
| fromiter | 3 elements | 435.0 | 248.0 | 1.75× faster |
| Array method: copy | 3 elements | 170.1 | 96.4 | 1.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 513.1 | 290.5 | 1.77× faster |
| bitwise and | 1,024 elements | 497.8 | 281.6 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| radians | 3 elements | 224.6 | 126.3 | 1.78× faster |
| remainder | 3 elements | 263.6 | 148.2 | 1.78× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 320.0 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 275.0 | 1.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| not equal | 1,024 elements | 463.9 | 259.7 | 1.79× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 493.9 | 276.4 | 1.79× faster |
| bitwise xor | 1,024 elements | 526.0 | 293.8 | 1.79× faster |
| logical and | 1,024 elements | 781.2 | 435.1 | 1.80× faster |
| logical or | 1,024 elements | 752.1 | 418.2 | 1.80× faster |
| Array method: flatten | 1,024 elements | 336.7 | 187.2 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 1,000.0 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,075.0 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 410.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| divide | 1,024 elements | 452.3 | 249.7 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 725.0 | 400.0 | 1.81× faster |
| arcsinh | 3 elements | 255.0 | 140.5 | 1.81× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| ndim | 1,024 elements | 160.5 | 88.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| ndim | 3 elements | 161.0 | 88.0 | 1.83× faster |
| integer not equal | 1,024 elements, int64 | 454.3 | 247.9 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 600.0 | 1.83× faster |
| Array method: flatten | 3 elements | 184.9 | 100.8 | 1.83× faster |
| concatenate | 1,024 elements | 720.0 | 391.5 | 1.84× faster |
| true divide | 1,024 elements | 486.7 | 263.8 | 1.84× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| concatenate | 3 elements | 388.0 | 209.5 | 1.85× faster |
| unique: return counts | 512 elements | 7,165.0 | 3,860.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,100.0 | 5,970.1 | 1.86× faster |
| empty like | 3 elements | 212.0 | 114.0 | 1.86× faster |
| sinh | 3 elements | 255.0 | 137.0 | 1.86× faster |
| true divide | 3 elements | 257.9 | 138.3 | 1.86× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 635.0 | 340.0 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| subtract | 1,024 elements | 438.1 | 234.1 | 1.87× faster |
| integer minimum | 1,024 elements, int64 | 420.2 | 224.3 | 1.87× faster |
| divide | 3 elements | 235.7 | 125.8 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 464.3 | 247.4 | 1.88× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,256.5 | 4,396.0 | 1.88× faster |
| sqrt out | 8 elements | 310.0 | 165.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| trunc | 1,024 elements | 413.0 | 219.5 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| logical not | 1,024 elements | 673.5 | 357.2 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,880.0 | 1.89× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 470.0 | 1.89× faster |
| Arguments: take clip | 512 × 3, float64 | 1,970.0 | 1,040.0 | 1.89× faster |
| arcsin | 3 elements | 244.5 | 129.0 | 1.90× faster |
| random.uniform | 1,024 elements | 4,736.5 | 2,499.0 | 1.90× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 205.0 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| rad2deg | 3 elements | 215.5 | 113.1 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 97.5 | 1.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| exp | 3 elements | 236.0 | 123.5 | 1.91× faster |
| log1p | 3 elements | 251.5 | 131.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,150.0 | 1.91× faster |
| exp | 1,024 elements | 3,226.5 | 1,684.5 | 1.92× faster |
| log10 | 3 elements | 250.0 | 130.5 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 360.0 | 1.92× faster |
| expm1 | 3 elements | 244.5 | 127.5 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 235.5 | 122.5 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| integer maximum | 1,024 elements, int64 | 433.0 | 224.5 | 1.93× faster |
| arctan | 3 elements | 243.5 | 126.0 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 155.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| frombuffer.writable | 3 elements | 187.5 | 96.5 | 1.94× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| maximum | 1,024 elements | 426.6 | 219.0 | 1.95× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| fmax | 1,024 elements | 478.0 | 245.0 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,200.0 | 1.95× faster |
| integer subtract | 3 elements, int64 | 242.8 | 124.3 | 1.95× faster |
| integer multiply | 3 elements, int64 | 243.2 | 124.5 | 1.95× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| log2 | 3 elements | 240.0 | 122.5 | 1.96× faster |
| ceil | 1,024 elements | 357.6 | 182.1 | 1.96× faster |
| copy | 1,024 elements | 470.5 | 239.0 | 1.97× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| Output reuse: sign | 8 × 3, float64 | 325.0 | 165.0 | 1.97× faster |
| minimum | 1,024 elements | 424.0 | 215.0 | 1.97× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 395.0 | 1.97× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 430.0 | 1.98× faster |
| right shift | 3 elements | 243.6 | 123.2 | 1.98× faster |
| fmin | 1,024 elements | 478.5 | 242.0 | 1.98× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 455.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 2,600.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 6,300.0 | 1.98× faster |
| Output reuse: greater | 512 × 3, float64 | 635.0 | 320.0 | 1.98× faster |
| add | 1,024 elements | 427.4 | 215.3 | 1.99× faster |
| arctan2 | 3 elements | 256.7 | 129.3 | 1.99× faster |
| log | 3 elements | 242.5 | 122.0 | 1.99× faster |
| Array method: min | 1,024 elements | 453.2 | 228.0 | 1.99× faster |
| Array method: max | 1,024 elements | 465.0 | 233.4 | 1.99× faster |
| degrees | 3 elements | 225.4 | 113.1 | 1.99× faster |
| log1p | 1,024 elements | 5,022.5 | 2,517.5 | 2.00× faster |
| Array protocol: pickle | 3 int64 elements | 3,971.4 | 1,988.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 450.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.0 | 810.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 540.0 | 270.0 | 2.00× faster |
| Output reuse: equal | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 315.0 | 2.00× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,382.5 | 1,688.5 | 2.00× faster |
| operator.divmod | 3 elements | 563.4 | 280.2 | 2.01× faster |
| logical xor | 3 elements | 243.5 | 120.8 | 2.02× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 500.0 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 382.0 | 189.0 | 2.02× faster |
| expm1 | 1,024 elements | 3,897.5 | 1,928.0 | 2.02× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Array method: astype | 3 elements | 219.9 | 108.5 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 1,500.0 | 2.03× faster |
| Output reuse: signbit | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| 3D vector component-wise division | pre-existing rows | 260.7 | 128.2 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,700.0 | 2.04× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,501.5 | 1,224.5 | 2.04× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| column stack | 1,024 elements | 1,732.0 | 845.0 | 2.05× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| abs | 1,024 elements | 378.7 | 184.4 | 2.05× faster |
| Array method: astype | 1,024 elements | 451.2 | 219.7 | 2.05× faster |
| copy | 3 elements | 302.0 | 147.0 | 2.05× faster |
| Output reuse: isnan | 8 × 3, float64 | 320.0 | 155.0 | 2.06× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| 2D vector component-wise division | pre-existing rows | 266.5 | 128.4 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| integer pow | 3 elements, int64 | 250.9 | 120.8 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,270.0 | 1,090.0 | 2.08× faster |
| sign | 1,024 elements | 697.5 | 334.8 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| square | 1,024 elements | 421.0 | 202.0 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 590.0 | 2.08× faster |
| floor divide | 3 elements | 262.5 | 125.5 | 2.09× faster |
| Arguments: astype dtype | 512 × 3, float64 | 565.0 | 270.0 | 2.09× faster |
| rint | 1,024 elements | 428.0 | 204.5 | 2.09× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,630.0 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,930.0 | 2.10× faster |
| signbit | 3 elements | 236.0 | 112.5 | 2.10× faster |
| integer operator.add | 3 elements, int64 | 264.0 | 125.8 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,550.0 | 6,450.0 | 2.10× faster |
| fmin.different | 1,024 elements | 443.5 | 211.0 | 2.10× faster |
| integer divmod | 3 elements, int64 | 563.5 | 267.7 | 2.10× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 241.3 | 114.4 | 2.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 450.0 | 2.11× faster |
| hypot | 3 elements | 242.9 | 114.8 | 2.12× faster |
| sin | 3 elements | 219.0 | 103.5 | 2.12× faster |
| integer negative | 1,024 elements, int64 | 405.9 | 191.8 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| negative | 1,024 elements | 390.5 | 184.1 | 2.12× faster |
| isfinite | 3 elements | 243.0 | 114.5 | 2.12× faster |
| square | 3 elements | 240.0 | 113.0 | 2.12× faster |
| isnan | 3 elements | 244.5 | 115.0 | 2.13× faster |
| rint | 3 elements | 244.5 | 115.0 | 2.13× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 21,233.5 | 9,971.0 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| isinf | 3 elements | 246.5 | 115.5 | 2.13× faster |
| isscalar | 3 elements | 533.0 | 249.0 | 2.14× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| size | 3 elements | 198.5 | 92.5 | 2.15× faster |
| empty like | 1,024 elements | 241.5 | 112.5 | 2.15× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| bitwise invert | 3 elements | 212.8 | 98.9 | 2.15× faster |
| integer operator.multiply | 3 elements, int64 | 265.1 | 123.2 | 2.15× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,800.0 | 2.15× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 701.0 | 325.5 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| isfinite | 1,024 elements | 371.0 | 172.0 | 2.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,250.0 | 2.16× faster |
| absolute | 1,024 elements | 370.3 | 171.4 | 2.16× faster |
| left shift | 3 elements | 245.9 | 113.7 | 2.16× faster |
| size | 1,024 elements | 199.0 | 92.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| tan | 3 elements | 218.7 | 100.8 | 2.17× faster |
| bitwise not | 3 elements | 211.8 | 97.2 | 2.18× faster |
| logical or | 3 elements | 258.9 | 118.8 | 2.18× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 220.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 550.0 | 2.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 550.0 | 2.18× faster |
| greater | 3 elements | 248.7 | 113.6 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,050.0 | 2.19× faster |
| bitwise or | 3 elements | 244.6 | 111.6 | 2.19× faster |
| arccos | 3 elements | 218.4 | 99.6 | 2.19× faster |
| Output reuse: power | 512 × 3, float64 | 10,670.0 | 4,860.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,000.0 | 2.20× faster |
| floor | 1,024 elements | 388.4 | 176.3 | 2.20× faster |
| integer operator.negative | 1,024 elements, int64 | 395.9 | 179.5 | 2.21× faster |
| signbit | 1,024 elements | 353.0 | 160.0 | 2.21× faster |
| invert | 3 elements | 218.6 | 99.0 | 2.21× faster |
| bitwise xor | 3 elements | 256.9 | 116.1 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| bitwise and | 3 elements | 244.8 | 110.6 | 2.21× faster |
| integer maximum | 3 elements, int64 | 240.4 | 108.6 | 2.21× faster |
| integer power | 3 elements, int64 | 254.3 | 114.7 | 2.22× faster |
| interp.periodic | 1,024 elements | 24,703.0 | 11,127.0 | 2.22× faster |
| logical and | 3 elements | 260.6 | 117.3 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 450.0 | 2.22× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,500.0 | 675.0 | 2.22× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 270.0 | 2.22× faster |
| left shift | 1,024 elements | 512.3 | 230.5 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer minimum | 3 elements, int64 | 241.3 | 108.1 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,050.0 | 4,950.0 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| arccos | 1,024 elements | 4,269.2 | 1,902.5 | 2.24× faster |
| arcsin | 1,024 elements | 4,124.0 | 1,837.5 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| integer absolute | 3 elements, int64 | 214.0 | 95.1 | 2.25× faster |
| integer remainder | 3 elements, int64 | 244.7 | 108.7 | 2.25× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 382.0 | 169.5 | 2.25× faster |
| integer not equal | 3 elements, int64 | 255.2 | 113.2 | 2.25× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 470.0 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,850.0 | 2.26× faster |
| integer less equal | 3 elements, int64 | 242.7 | 107.4 | 2.26× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,101.0 | 928.5 | 2.26× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer less | 3 elements, int64 | 243.8 | 107.7 | 2.26× faster |
| integer operator.add | 1,024 elements, int64 | 489.1 | 215.9 | 2.27× faster |
| minimum | 3 elements | 247.0 | 108.9 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| array equiv | 1,024 elements | 1,484.0 | 652.0 | 2.28× faster |
| less | 3 elements | 248.1 | 108.8 | 2.28× faster |
| integer mod | 3 elements, int64 | 248.1 | 108.8 | 2.28× faster |
| integer greater | 3 elements, int64 | 256.6 | 112.5 | 2.28× faster |
| greater equal | 3 elements | 260.7 | 114.2 | 2.28× faster |
| integer negative | 3 elements, int64 | 214.6 | 94.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,050.0 | 4,400.0 | 2.28× faster |
| copysign | 1,024 elements | 732.5 | 320.5 | 2.29× faster |
| integer greater equal | 3 elements, int64 | 246.4 | 107.8 | 2.29× faster |
| maximum | 3 elements | 258.9 | 113.2 | 2.29× faster |
| integer add | 1,024 elements, int64 | 480.7 | 210.1 | 2.29× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 5,900.0 | 2.29× faster |
| copysign | 3 elements | 261.0 | 114.0 | 2.29× faster |
| not equal | 3 elements | 261.9 | 114.1 | 2.30× faster |
| integer equal | 3 elements, int64 | 246.8 | 107.5 | 2.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,540.0 | 670.0 | 2.30× faster |
| 2D vector absolute value | pre-existing rows | 216.1 | 94.0 | 2.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| diag | 32 elements | 971.5 | 422.0 | 2.30× faster |
| integer operator.subtract | 3 elements, int64 | 280.0 | 121.5 | 2.30× faster |
| sign | 3 elements | 229.1 | 99.4 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 206.0 | 89.0 | 2.31× faster |
| cos | 3 elements | 230.9 | 99.7 | 2.32× faster |
| right shift | 1,024 elements | 573.3 | 247.3 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 266.0 | 114.7 | 2.32× faster |
| equal | 3 elements | 250.5 | 107.9 | 2.32× faster |
| integer abs | 3 elements, int64 | 213.0 | 91.7 | 2.32× faster |
| operator.left shift | 1,024 elements | 532.9 | 228.9 | 2.33× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 233.0 | 99.9 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 538.0 | 230.5 | 2.33× faster |
| integer operator.power | 3 elements, int64 | 262.1 | 111.9 | 2.34× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 8,700.0 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,050.0 | 1,300.0 | 2.35× faster |
| integer operator.greater equal | 3 elements, int64 | 270.0 | 114.9 | 2.35× faster |
| vstack | 1,024 elements | 1,649.5 | 701.5 | 2.35× faster |
| column stack | 3 elements | 1,153.5 | 490.0 | 2.35× faster |
| absolute | 3 elements | 218.7 | 92.9 | 2.35× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,100.0 | 2.35× faster |
| atleast 1d | 3 elements | 208.5 | 88.5 | 2.36× faster |
| fmin | 3 elements | 266.5 | 113.0 | 2.36× faster |
| operator.right shift | 1,024 elements | 575.5 | 244.0 | 2.36× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 195.0 | 2.36× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 195.0 | 2.36× faster |
| integer positive | 3 elements, int64 | 214.3 | 90.7 | 2.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 780.0 | 330.0 | 2.36× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.9 | 113.6 | 2.37× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 995.0 | 420.0 | 2.37× faster |
| atleast 2d | 3 elements | 382.0 | 161.0 | 2.37× faster |
| operator.left shift | 3 elements | 269.6 | 113.6 | 2.37× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 981.5 | 413.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 950.0 | 400.0 | 2.38× faster |
| integer positive | 1,024 elements, int64 | 444.3 | 186.4 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| reshape | 1,024 elements | 521.0 | 218.0 | 2.39× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 255.0 | 2.39× faster |
| Array method: min | 3 elements | 355.4 | 148.4 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,550.0 | 2.40× faster |
| operator.right shift | 3 elements | 267.6 | 111.7 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| ceil | 3 elements | 216.0 | 90.0 | 2.40× faster |
| less equal | 3 elements | 260.8 | 108.4 | 2.41× faster |
| positive | 3 elements | 228.4 | 94.9 | 2.41× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,650.0 | 1,100.0 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 220.0 | 2.41× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 770.0 | 319.5 | 2.41× faster |
| fmax | 3 elements | 269.0 | 111.5 | 2.41× faster |
| sqrt | 3 elements | 214.1 | 88.7 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| logical not | 3 elements | 216.8 | 89.7 | 2.42× faster |
| power | 3 elements | 259.1 | 107.2 | 2.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 430.0 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 217.3 | 89.8 | 2.42× faster |
| atleast 2d | 1,024 elements | 389.5 | 160.5 | 2.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,800.0 | 4,450.0 | 2.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,100.0 | 2.43× faster |
| result type | 1,024 elements | 165.1 | 68.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,400.0 | 2.43× faster |
| pow | 1,024 elements | 7,163.8 | 2,948.0 | 2.43× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.4 | 109.8 | 2.44× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,340.0 | 550.0 | 2.44× faster |
| integer operator.invert | 3 elements, int64 | 232.2 | 95.3 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 450.0 | 2.44× faster |
| divmod | 1,024 elements | 5,196.7 | 2,123.8 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,650.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,200.0 | 2.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,190.0 | 2.45× faster |
| power | 1,024 elements | 7,227.5 | 2,944.7 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| operator.divmod | 1,024 elements | 1,902.1 | 774.3 | 2.46× faster |
| searchsorted | 1,024 elements | 9,329.5 | 3,796.5 | 2.46× faster |
| unravel index | 3 elements | 553.0 | 225.0 | 2.46× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,605.0 | 4,720.0 | 2.46× faster |
| bool | scalar 3 | 182.0 | 74.0 | 2.46× faster |
| frombuffer | 3 elements | 219.0 | 89.0 | 2.46× faster |
| integer abs | 1,024 elements, int64 | 444.8 | 180.7 | 2.46× faster |
| integer operator.remainder | 3 elements, int64 | 263.2 | 106.8 | 2.46× faster |
| frombuffer | 1,024 elements | 219.5 | 89.0 | 2.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,140.0 | 2.47× faster |
| result type | 3 elements | 167.6 | 67.9 | 2.47× faster |
| operator.floordiv | 3 elements | 278.1 | 112.6 | 2.47× faster |
| integer operator.less equal | 3 elements, int64 | 282.2 | 114.1 | 2.47× faster |
| vstack | 3 elements | 1,246.0 | 503.5 | 2.47× faster |
| integer operator.greater | 3 elements, int64 | 267.0 | 107.8 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,400.0 | 2.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,254.9 | 506.4 | 2.48× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 460.0 | 2.48× faster |
| log | 1,024 elements | 3,677.0 | 1,483.5 | 2.48× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,130.0 | 2.48× faster |
| arange | 3 elements | 285.3 | 115.0 | 2.48× faster |
| nanmax | 1,024 elements, finite/NaN | 1,802.0 | 726.0 | 2.48× faster |
| operator.xor | 3 elements | 283.9 | 114.2 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,450.0 | 3,800.0 | 2.49× faster |
| integer operator.equal | 3 elements, int64 | 269.9 | 108.5 | 2.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,700.5 | 4,700.0 | 2.49× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,535.0 | 2,620.0 | 2.49× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,345.0 | 2.49× faster |
| bool | scalar 1,024 | 183.5 | 73.5 | 2.50× faster |
| unravel index | 1,024 elements | 1,907.0 | 763.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,750.0 | 4,300.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,435.0 | 2,970.0 | 2.50× faster |
| Array method: prod | 3 elements | 443.5 | 177.0 | 2.51× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,090.0 | 435.0 | 2.51× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,138.0 | 4,441.0 | 2.51× faster |
| floor | 3 elements | 228.5 | 91.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| round.decimals | 1,024 elements | 2,194.5 | 873.5 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| around.decimals | 3 elements | 1,571.0 | 624.0 | 2.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,850.0 | 4,700.0 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,150.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 950.0 | 2.53× faster |
| operator.floordiv | 1,024 elements | 1,206.7 | 477.4 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,400.0 | 2.53× faster |
| eye | 32 × 32 | 999.5 | 395.0 | 2.53× faster |
| integer divmod | 1,024 elements, int64 | 1,907.2 | 752.8 | 2.53× faster |
| bincount | 3 elements | 279.0 | 110.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| abs | 3 elements | 228.7 | 89.9 | 2.54× faster |
| around.decimals | 1,024 elements | 2,200.0 | 864.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| nanmin | 1,024 elements, finite/NaN | 1,815.5 | 713.0 | 2.55× faster |
| integer absolute | 1,024 elements, int64 | 464.0 | 182.1 | 2.55× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 930.0 | 2.55× faster |
| bitwise not | 1,024 elements | 463.4 | 181.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| reshape | 3 elements | 505.0 | 197.5 | 2.56× faster |
| negative | 3 elements | 228.1 | 89.2 | 2.56× faster |
| round.decimals | 3 elements | 1,584.5 | 617.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| Array method: max | 3 elements | 360.0 | 140.0 | 2.57× faster |
| pow | 3 elements | 261.6 | 101.7 | 2.57× faster |
| log2 | 1,024 elements | 3,673.5 | 1,423.5 | 2.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 310.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 4,300.0 | 2.58× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 610.0 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 235.5 | 90.9 | 2.59× faster |
| bitwise invert | 1,024 elements | 449.9 | 173.6 | 2.59× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,482.0 | 4,429.0 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.not equal | 3 elements, int64 | 280.0 | 107.6 | 2.60× faster |
| shape | 3 elements | 184.0 | 70.5 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| 3D vector negation | pre-existing rows | 236.5 | 90.3 | 2.62× faster |
| full | 1,024 elements | 737.5 | 281.5 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 160.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,800.0 | 2.63× faster |
| transpose | 16 × 64 | 308.0 | 117.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 3,600.0 | 2.64× faster |
| shape | 1,024 elements | 183.5 | 69.5 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| invert | 1,024 elements | 458.3 | 173.1 | 2.65× faster |
| array equal | 1,024 elements | 1,090.0 | 411.5 | 2.65× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,000.0 | 2.65× faster |
| add | 3 elements | 242.5 | 91.5 | 2.65× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 610.0 | 2.66× faster |
| nonzero | 3 elements | 408.5 | 153.5 | 2.66× faster |
| transpose | 1 × 3 | 311.5 | 117.0 | 2.66× faster |
| 2D vector unary plus | pre-existing rows | 233.9 | 87.8 | 2.66× faster |
| integer operator.absolute | 1,024 elements, int64 | 475.0 | 178.2 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| in-place mod | 3 elements | 800.0 | 300.0 | 2.67× faster |
| in-place left shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Array method: any | 3 elements | 703.0 | 263.5 | 2.67× faster |
| where(condition): 2d | 512 × 2 | 4,150.0 | 1,550.0 | 2.68× faster |
| integer operator.absolute | 3 elements, int64 | 250.5 | 93.4 | 2.68× faster |
| diag | 3 elements | 787.5 | 293.0 | 2.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| integer operator.positive | 1,024 elements, int64 | 486.0 | 179.9 | 2.70× faster |
| 3D vector unary plus | pre-existing rows | 235.7 | 87.2 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 17,070.0 | 6,310.0 | 2.71× faster |
| sinh | 1,024 elements | 6,541.5 | 2,416.5 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,100.0 | 2.71× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,115.0 | 780.0 | 2.71× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,980.0 | 730.0 | 2.71× faster |
| sin out | 512 elements | 2,360.0 | 870.0 | 2.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D vector negation | pre-existing rows | 244.0 | 89.8 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 4,300.0 | 2.72× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 288.5 | 106.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,450.0 | 4,200.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,100.0 | 4,800.0 | 2.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 950.0 | 2.74× faster |
| integer operator.positive | 3 elements, int64 | 238.2 | 87.0 | 2.74× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,495.0 | 2,730.0 | 2.75× faster |
| subtract | 3 elements | 241.9 | 88.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| multiply | 3 elements | 255.2 | 92.6 | 2.76× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,130.0 | 410.0 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 660.0 | 2.76× faster |
| diagonal | 1 × 3 | 523.0 | 189.5 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 4,200.0 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Arguments: unique equal nan | 512 elements | 7,220.0 | 2,610.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,420.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| diagonal | 32 × 32 | 528.5 | 190.0 | 2.78× faster |
| Output reuse: positive | 512 × 3, float64 | 835.0 | 300.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| arctan2 | 1,024 elements | 8,378.5 | 3,001.1 | 2.79× faster |
| count nonzero | 3 elements | 228.0 | 81.5 | 2.80× faster |
| integer operator.invert | 1,024 elements, int64 | 477.9 | 170.7 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,600.0 | 4,500.0 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 750.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,900.0 | 4,600.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,350.0 | 2.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,500.0 | 4,100.0 | 2.80× faster |
| outer | 1,024 elements | 6,409.0 | 2,284.0 | 2.81× faster |
| ones | 1,024 elements | 772.3 | 274.7 | 2.81× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 775.0 | 2.81× faster |
| full like | 1,024 elements | 862.5 | 306.5 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 650.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 850.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,165.0 | 410.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,100.0 | 6,000.0 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,100.0 | 2.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 800.0 | 2.86× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 440.0 | 2.86× faster |
| eye | 2 × 2 | 777.5 | 271.5 | 2.86× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 970.0 | 2.87× faster |
| Output reuse: std | 512 × 3, float64 | 14,760.0 | 5,135.0 | 2.87× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 160.0 | 2.88× faster |
| array equiv | 3 elements | 1,034.0 | 359.5 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,800.0 | 4,100.0 | 2.88× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,250.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,400.0 | 4,300.0 | 2.88× faster |
| flip | 1,024 elements | 349.0 | 121.0 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 450.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 790.0 | 2.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,150.0 | 4,200.0 | 2.89× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.0 | 3,550.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 4,300.0 | 2.91× faster |
| flip | 3 elements | 349.5 | 120.0 | 2.91× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| trace | 32 × 32 | 761.5 | 261.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 1,300.0 | 2.92× faster |
| Output reuse: sum | 512 × 3, float64 | 5,000.0 | 1,710.0 | 2.92× faster |
| Array method: sum | 1,024 elements | 515.4 | 176.1 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 48,134.5 | 16,433.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,300.0 | 2.93× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| fmin.different | 3 elements | 238.0 | 81.0 | 2.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 3,800.0 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 950.0 | 2.95× faster |
| 3D vector addition | pre-existing rows | 265.5 | 90.0 | 2.95× faster |
| int64 | scalar 3 | 212.5 | 72.0 | 2.95× faster |
| intp | scalar 1,024 | 215.5 | 73.0 | 2.95× faster |
| int64 | scalar 1,024 | 214.5 | 72.5 | 2.96× faster |
| Output reuse: logical not | 512 × 3, float64 | 980.0 | 330.0 | 2.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 505.0 | 170.0 | 2.97× faster |
| logical xor | 1,024 elements | 852.0 | 286.8 | 2.97× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 3,600.0 | 2.97× faster |
| intp | scalar 3 | 215.5 | 72.5 | 2.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 4,200.0 | 2.98× faster |
| arange | 1,024 elements | 624.1 | 209.6 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,150.0 | 2,400.0 | 2.98× faster |
| squeeze | 1 × 3 | 229.5 | 77.0 | 2.98× faster |
| sort | 3 elements, non-monotonic | 579.0 | 194.0 | 2.98× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,662.5 | 556.5 | 2.99× faster |
| 2D vector addition | pre-existing rows | 266.2 | 88.9 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| integer operator.power | 1,024 elements, int64 | 1,502.8 | 497.4 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.0 | 2,100.0 | 3.02× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 165.0 | 3.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,650.0 | 1,200.0 | 3.04× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 377.0 | 123.8 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| Arguments: interp period | 512 elements | 9,580.0 | 3,140.0 | 3.05× faster |
| take | 1,024 elements | 1,456.5 | 474.5 | 3.07× faster |
| fliplr | 3 elements | 282.5 | 92.0 | 3.07× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 550.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,000.0 | 5,200.0 | 3.08× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,985.0 | 4,870.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 5,000.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| fliplr | 1,024 elements | 277.5 | 90.0 | 3.08× faster |
| trace | 1 × 3 | 746.5 | 242.0 | 3.08× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 780.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| divmod | 3 elements | 537.3 | 172.6 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 414.0 | 132.5 | 3.12× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.0 | 1,200.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| integer power | 1,024 elements, int64 | 1,494.9 | 478.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| Arguments: std correction | 512 × 3, float64 | 14,750.0 | 4,710.0 | 3.13× faster |
| frombuffer.offset | 3 elements | 413.5 | 132.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,350.6 | 429.5 | 3.14× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 760.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,800.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,700.0 | 3.17× faster |
| normalize | 1,024 elements | 2,010.2 | 633.9 | 3.17× faster |
| all | 1,024 elements | 1,402.1 | 441.1 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 5,000.0 | 3.18× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,380.0 | 3.18× faster |
| Output reuse: clip | 8 × 3, float64 | 1,495.0 | 470.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,210.0 | 380.0 | 3.18× faster |
| count nonzero | 1,024 elements | 514.5 | 161.5 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| array equal | 3 elements | 873.0 | 273.5 | 3.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| stack | 1,024 elements | 1,819.9 | 568.7 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 570.0 | 3.21× faster |
| broadcast arrays | 3 elements | 929.5 | 289.5 | 3.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,205.1 | 4,710.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| random.rand | 3 elements | 435.5 | 134.5 | 3.24× faster |
| integer pow | 1,024 elements, int64 | 1,568.2 | 484.3 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| integer remainder | 1,024 elements, int64 | 1,629.0 | 501.5 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| isneginf | 1,024 elements | 1,143.0 | 351.5 | 3.25× faster |
| positive | 1,024 elements | 606.0 | 186.0 | 3.26× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 650.0 | 3.26× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.6 | 84.4 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 550.0 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,160.0 | 660.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 17,752.5 | 5,423.8 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.5 | 85.0 | 3.28× faster |
| cumprod | 1,024 elements | 4,498.7 | 1,373.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 4,500.0 | 3.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D vector subtraction | pre-existing rows | 276.8 | 83.8 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.0 | 2,100.0 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 4,700.0 | 3.32× faster |
| 3D vector subtraction | pre-existing rows | 280.1 | 84.2 | 3.33× faster |
| moveaxis | 16 × 64 | 2,013.5 | 605.0 | 3.33× faster |
| Array method: any | 1,024 elements | 866.0 | 260.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,050.0 | 3.37× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 950.0 | 3.37× faster |
| random.randint | 1,024 elements | 9,236.5 | 2,739.0 | 3.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| diff | 3 elements | 1,358.5 | 401.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| argmax | 1,024 elements | 1,114.0 | 328.5 | 3.39× faster |
| ix  | 1,024 elements | 1,652.6 | 486.7 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| diff | 1,024 elements | 1,656.0 | 486.0 | 3.41× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 2,035.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| moveaxis | 1 × 3 | 2,025.0 | 592.0 | 3.42× faster |
| broadcast arrays | 1,024 elements | 995.5 | 291.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 950.0 | 3.42× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 280.0 | 3.43× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 300.0 | 3.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| Arguments: index range | 8 × 3, float64 | 1,445.0 | 420.0 | 3.44× faster |
| flatnonzero | 3 elements | 759.0 | 220.5 | 3.44× faster |
| identity | 32 × 32 | 1,365.0 | 396.5 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 900.0 | 3.44× faster |
| integer mod | 1,024 elements, int64 | 1,637.3 | 475.0 | 3.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,450.0 | 1,000.0 | 3.45× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,632.9 | 472.7 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.0 | 2,590.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| meshgrid | two 32-element vectors | 7,938.5 | 2,282.0 | 3.48× faster |
| matmul | 3 elements | 460.8 | 132.1 | 3.49× faster |
| linspace: dtype=float64 | 512 samples | 3,350.0 | 960.0 | 3.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 510.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| linalg.norm | 1,024 elements | 1,172.8 | 334.5 | 3.51× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 225.0 | 3.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,450.0 | 2,120.0 | 3.51× faster |
| Array protocol: iter | 3 int64 elements | 467.3 | 132.7 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,250.0 | 1,200.0 | 3.54× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 590.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| log10 | 1,024 elements | 5,295.0 | 1,493.0 | 3.55× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,260.0 | 355.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D vector addition | indexed row, tuple as left operand | 504.3 | 142.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 610.0 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| Output reuse: argmin | 8 × 3, float64 | 820.0 | 230.0 | 3.57× faster |
| Output reuse: argmax | 8 × 3, float64 | 820.0 | 230.0 | 3.57× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 280.0 | 3.57× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 280.0 | 3.57× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,675.5 | 469.0 | 3.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 498.5 | 139.2 | 3.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| mod | 1,024 elements | 5,139.1 | 1,433.9 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 815.5 | 227.0 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 4,700.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| ones like | 1,024 elements | 1,022.5 | 284.0 | 3.60× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,020.0 | 1,390.0 | 3.61× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 290.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 800.0 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: mean | 512 × 3, float64 | 6,225.0 | 1,710.0 | 3.64× faster |
| remainder | 1,024 elements | 5,067.5 | 1,391.1 | 3.64× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,040.0 | 560.0 | 3.64× faster |
| where | 3 elements | 489.8 | 134.3 | 3.65× faster |
| linspace: retstep=True | 512 samples | 3,065.0 | 840.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,000.0 | 3.65× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 908.0 | 248.5 | 3.65× faster |
| 3D vector addition | indexed row, tuple as left operand | 523.0 | 143.0 | 3.66× faster |
| stack | 3 elements | 1,329.9 | 363.4 | 3.66× faster |
| identity | 2 × 2 | 1,106.0 | 302.0 | 3.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| in-place mod | 1,024 elements | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,050.0 | 1,100.0 | 3.68× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,900.0 | 1,600.0 | 3.69× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,810.0 | 490.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,000.0 | 3.70× faster |
| ix  | 3 elements | 1,651.0 | 445.8 | 3.70× faster |
| Array method: sum | 3 elements | 393.6 | 106.1 | 3.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 590.0 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,200.0 | 590.0 | 3.73× faster |
| vecdot | 3 elements | 409.0 | 109.5 | 3.74× faster |
| rollaxis | 16 × 64 | 499.0 | 133.5 | 3.74× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 230.0 | 3.74× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| rollaxis | 1 × 3 | 500.0 | 133.0 | 3.76× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 506.5 | 134.4 | 3.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,735.0 | 460.0 | 3.77× faster |
| ravel multi index | 3 elements | 673.5 | 178.5 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.7 | 140.3 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| take | 3 elements | 707.0 | 187.0 | 3.78× faster |
| fromiter | 1,024 elements | 13,483.5 | 3,564.0 | 3.78× faster |
| squared distance | 1,024 elements | 1,322.2 | 348.9 | 3.79× faster |
| broadcast shapes | 1,024 elements | 885.0 | 233.5 | 3.79× faster |
| expand dims | 1,024 elements | 1,240.5 | 326.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 904.5 | 238.0 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 454.7 | 119.2 | 3.81× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 880.0 | 230.0 | 3.83× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 230.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,697.0 | 1,221.5 | 3.85× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,300.0 | 3.85× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 1,030.0 | 3.85× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| broadcast shapes | 3 elements | 899.5 | 233.0 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector addition | indexed row, tuple as right operand | 521.4 | 134.5 | 3.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 551.1 | 142.1 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 509.2 | 131.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 526.5 | 135.2 | 3.89× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 533.2 | 136.6 | 3.90× faster |
| where | 1,024 elements | 1,069.0 | 273.5 | 3.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 550.0 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 535.4 | 136.9 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 462.5 | 118.0 | 3.92× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,705.0 | 1,200.0 | 3.92× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 160.0 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 190.0 | 3.95× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 531.5 | 134.1 | 3.96× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 424.5 | 107.0 | 3.97× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,985.0 | 1,760.0 | 3.97× faster |
| hstack | 1,024 elements | 1,367.4 | 344.3 | 3.97× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 570.0 | 3.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 536.9 | 134.8 | 3.98× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.9 | 134.3 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 537.0 | 133.7 | 4.02× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,070.0 | 1,260.0 | 4.02× faster |
| Output reuse: var | 512 × 3, float64 | 14,875.0 | 3,695.0 | 4.03× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 370.0 | 4.03× faster |
| Array method: all | 3 elements | 614.1 | 152.4 | 4.03× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,550.0 | 7,315.0 | 4.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,850.0 | 1,200.0 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.1 | 110.7 | 4.05× faster |
| deg2rad | 1,024 elements | 1,177.8 | 290.7 | 4.05× faster |
| 2D vector addition | existing row, tuple as right operand | 429.1 | 105.9 | 4.05× faster |
| radians | 1,024 elements | 1,180.9 | 290.8 | 4.06× faster |
| isscalar | 1,024 elements | 1,017.5 | 250.5 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,250.0 | 800.0 | 4.06× faster |
| repeat | 1,024 elements | 1,874.0 | 461.0 | 4.07× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,255.0 | 3,013.0 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as left operand | 429.9 | 105.6 | 4.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D vector addition | existing row, tuple as left operand | 432.6 | 106.2 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| matmul | 1,024 elements | 885.3 | 216.5 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 551.0 | 134.7 | 4.09× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 436.1 | 106.6 | 4.09× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,760.0 | 430.0 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,000.0 | 4.10× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,420.5 | 4,243.0 | 4.11× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,065.0 | 1,230.0 | 4.12× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.9 | 107.5 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| integer divide | 1,024 elements, int64 | 1,211.5 | 293.3 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| isposinf | 1,024 elements | 1,449.0 | 350.5 | 4.13× faster |
| 3D vector addition | existing row, tuple as left operand | 441.1 | 106.6 | 4.14× faster |
| rad2deg | 1,024 elements | 1,180.3 | 285.2 | 4.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| integer divide | 3 elements, int64 | 520.4 | 125.5 | 4.15× faster |
| Array method: prod | 1,024 elements | 2,087.0 | 503.0 | 4.15× faster |
| 3D vector addition | existing row, tuple as right operand | 441.6 | 106.2 | 4.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,500.0 | 3,000.0 | 4.17× faster |
| full | 3 elements | 479.5 | 115.0 | 4.17× faster |
| Output reuse: amax | 512 × 3, float64 | 8,930.0 | 2,140.0 | 4.17× faster |
| expand dims | 3 elements | 1,193.5 | 286.0 | 4.17× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,600.0 | 2,300.0 | 4.17× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 61,763.5 | 14,790.5 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| full like | 3 elements | 611.0 | 145.5 | 4.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 449.6 | 106.7 | 4.21× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 420.0 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,695.0 | 7,280.0 | 4.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,300.0 | 4.23× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 456.3 | 107.7 | 4.24× faster |
| clip | 1,024 elements | 1,634.3 | 385.2 | 4.24× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| degrees | 1,024 elements | 1,183.4 | 278.4 | 4.25× faster |
| unique: return index | 512 elements | 8,550.0 | 2,010.0 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 479.3 | 112.5 | 4.26× faster |
| Arguments: var correction | 512 × 3, float64 | 14,290.0 | 3,350.0 | 4.27× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,000.0 | 4.27× faster |
| broadcast to | 1,024 elements | 1,599.5 | 374.0 | 4.28× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,245.0 | 3,330.0 | 4.28× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,680.0 | 860.0 | 4.28× faster |
| vecdot | 1,024 elements | 844.0 | 197.0 | 4.28× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,716.5 | 5,300.8 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| broadcast to | 3 elements | 1,613.0 | 374.0 | 4.31× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 461.6 | 106.6 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 900.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,200.0 | 4.33× faster |
| integer true divide | 1,024 elements, int64 | 1,213.8 | 279.5 | 4.34× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.1 | 109.6 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 21,509.0 | 4,948.4 | 4.35× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 390.0 | 4.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,228.6 | 281.4 | 4.37× faster |
| integer operator.true divide | 3 elements, int64 | 541.9 | 124.1 | 4.37× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 830.0 | 4.37× faster |
| repeat | 3 elements | 636.5 | 145.5 | 4.37× faster |
| array split | 1,024 elements | 4,442.0 | 1,014.0 | 4.38× faster |
| ptp | 1,024 elements | 1,729.5 | 394.0 | 4.39× faster |
| cumsum | 1,024 elements | 4,464.5 | 1,016.5 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,255.0 | 285.0 | 4.40× faster |
| operator.matmul | 3 elements | 431.0 | 97.5 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,335.0 | 5,940.0 | 4.43× faster |
| around | 1,024 elements | 889.0 | 200.5 | 4.43× faster |
| indices | 32 × 32 | 2,426.0 | 544.5 | 4.46× faster |
| integer true divide | 3 elements, int64 | 561.7 | 126.0 | 4.46× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.5 | 103.9 | 4.46× faster |
| argwhere | 1,024 elements | 3,454.6 | 771.4 | 4.48× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,990.0 | 890.0 | 4.48× faster |
| Output reuse: prod | 512 × 3, float64 | 4,535.0 | 1,010.0 | 4.49× faster |
| array split | 3 elements | 3,864.0 | 860.5 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| split | 1,024 elements | 4,927.5 | 1,090.0 | 4.52× faster |
| meshgrid | two 3-element vectors | 7,534.0 | 1,661.5 | 4.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,300.0 | 4.54× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 330.0 | 4.55× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,280.0 | 500.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,425.0 | 3,370.0 | 4.58× faster |
| 2D vector cross product | pre-existing rows | 331.0 | 72.3 | 4.58× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 620.0 | 4.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,985.0 | 5,890.0 | 4.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 500.0 | 4.60× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 420.0 | 4.62× faster |
| 3D vector subtraction | existing row, tuple as right operand | 484.7 | 104.8 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,875.0 | 620.0 | 4.64× faster |
| hypot | 1,024 elements | 4,220.0 | 909.6 | 4.64× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 385.0 | 4.65× faster |
| dot | 3 elements | 345.0 | 74.2 | 4.65× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 180.0 | 4.67× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 180.0 | 4.67× faster |
| split | 3 elements | 4,354.5 | 932.0 | 4.67× faster |
| distance | 1,024 elements | 1,700.1 | 362.6 | 4.69× faster |
| Output reuse: stack | 512 × 3, float64 | 4,740.0 | 1,010.0 | 4.69× faster |
| round | 1,024 elements | 850.7 | 181.2 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 850.0 | 4.71× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,590.0 | 975.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,537.0 | 326.0 | 4.71× faster |
| linspace: dtype=bool | 512 samples | 4,390.0 | 930.0 | 4.72× faster |
| 3D vector dot product | pre-existing rows | 349.8 | 74.1 | 4.72× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,780.0 | 1,010.0 | 4.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,600.0 | 2,450.0 | 4.73× faster |
| operator.matmul | 1,024 elements | 866.5 | 183.0 | 4.73× faster |
| zeros like: dtype=bool | 512 elements | 900.0 | 190.0 | 4.74× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,770.0 | 1,005.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| interp.unordered | 3 elements | 560.5 | 118.0 | 4.75× faster |
| zeros like: dtype=bool | 8 elements | 860.0 | 180.0 | 4.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 1,500.0 | 4.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,550.0 | 2,400.0 | 4.81× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,235.0 | 880.0 | 4.81× faster |
| interp | 1,024 elements | 3,334.5 | 691.5 | 4.82× faster |
| array | 1,024 elements | 18,503.0 | 3,812.5 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| interp | 3 elements | 559.5 | 114.5 | 4.89× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,250.0 | 1,480.0 | 4.90× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,000.0 | 1,020.0 | 4.90× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 210.0 | 4.90× faster |
| Output reuse: round | 8 × 3, float64 | 785.0 | 160.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| Array method: mean | 1,024 elements | 1,576.5 | 320.0 | 4.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 750.0 | 4.93× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 1,900.0 | 4.95× faster |
| dot | 1,024 elements | 818.6 | 165.4 | 4.95× faster |
| prod | 1,024 elements | 2,315.5 | 467.5 | 4.95× faster |
| 2D vector dot product | pre-existing rows | 362.3 | 72.7 | 4.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,800.0 | 5.00× faster |
| Output reuse: take | 512 × 3, float64 | 2,120.0 | 420.0 | 5.05× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,920.0 | 380.0 | 5.05× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 33,082.5 | 6,534.5 | 5.06× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,675.0 | 330.0 | 5.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 2,400.0 | 5.08× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 480.0 | 5.08× faster |
| inner | 3 elements | 494.5 | 97.0 | 5.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,660.0 | 520.0 | 5.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,025.0 | 200.0 | 5.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,425.0 | 470.0 | 5.16× faster |
| linalg.det | 32 × 32 | 6,200.6 | 1,200.4 | 5.17× faster |
| zeros like: dtype=float | 512 elements | 1,040.0 | 200.0 | 5.20× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,770.0 | 340.0 | 5.21× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,770.0 | 340.0 | 5.21× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.0 | 240.0 | 5.21× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,300.0 | 5.22× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 450.0 | 5.24× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| bincount | 1,024 elements | 1,328.5 | 251.5 | 5.28× faster |
| Array method: mean | 3 elements | 1,389.5 | 263.0 | 5.28× faster |
| squared length | 1,024 elements | 810.6 | 153.4 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,960.0 | 560.0 | 5.29× faster |
| 2D vector squared length | pre-existing rows | 381.1 | 71.9 | 5.30× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,940.0 | 930.0 | 5.31× faster |
| inner | 1,024 elements | 991.5 | 186.0 | 5.33× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,020.0 | 190.0 | 5.37× faster |
| squared length | 3 elements | 375.7 | 69.9 | 5.37× faster |
| nonzero | 1,024 elements | 2,292.5 | 425.5 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| determinant | 32 × 32 | 6,482.5 | 1,198.3 | 5.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,100.0 | 5.45× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 35,475.0 | 6,490.0 | 5.47× faster |
| flatnonzero | 1,024 elements | 2,693.0 | 490.5 | 5.49× faster |
| amin | 1,024 elements | 1,026.0 | 185.9 | 5.52× faster |
| argmin | 1,024 elements | 1,115.0 | 202.0 | 5.52× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 1,700.0 | 5.53× faster |
| amax | 1,024 elements | 1,027.9 | 185.6 | 5.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 450.0 | 5.56× faster |
| Output reuse: sum | 8 × 3, float64 | 1,390.0 | 250.0 | 5.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 280.0 | 5.57× faster |
| 3D vector squared length | pre-existing rows | 392.5 | 70.4 | 5.58× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,290.0 | 590.0 | 5.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,295.0 | 230.0 | 5.63× faster |
| diagflat | 32 elements | 2,508.0 | 443.0 | 5.66× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 450.0 | 5.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 800.0 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 800.0 | 5.75× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,035.0 | 180.0 | 5.75× faster |
| Output reuse: prod | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 190.0 | 5.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,635.0 | 2,870.0 | 5.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 325.0 | 5.82× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 250.0 | 5.84× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 700.0 | 5.86× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,148.5 | 1,219.0 | 5.86× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 155.0 | 5.87× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| Arguments: unique options | 512 elements | 16,475.0 | 2,790.0 | 5.91× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 1,700.0 | 5.94× faster |
| Output reuse: amin | 512 × 3, float64 | 8,920.0 | 1,490.0 | 5.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,315.0 | 1,720.0 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 800.0 | 6.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 750.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| argmax | 3 elements | 812.5 | 135.0 | 6.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,000.0 | 6.05× faster |
| zeros like | 1,024 elements | 913.3 | 150.0 | 6.09× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,670.0 | 1,740.0 | 6.13× faster |
| Array protocol: contains | 1,024 int64 elements | 1,249.7 | 203.0 | 6.16× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,660.0 | 1,730.0 | 6.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,800.0 | 6.17× faster |
| ravel multi index | 1,024 elements | 3,967.5 | 643.0 | 6.17× faster |
| isclose | 1,024 elements | 11,732.5 | 1,899.5 | 6.18× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,850.0 | 460.0 | 6.20× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 29,666.5 | 4,783.5 | 6.20× faster |
| Output reuse: all | 8 × 3, float64 | 1,365.0 | 220.0 | 6.20× faster |
| argmin | 3 elements | 829.0 | 133.5 | 6.21× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,910.0 | 1,110.0 | 6.23× faster |
| ones | 3 elements | 538.1 | 86.3 | 6.24× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,241.5 | 199.0 | 6.24× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 1,800.0 | 6.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,395.0 | 2,450.0 | 6.28× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 270.0 | 6.30× faster |
| around | 3 elements | 759.5 | 120.5 | 6.30× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.0 | 230.0 | 6.30× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,245.0 | 830.0 | 6.32× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 600.0 | 6.33× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| searchsorted | 3 elements | 696.0 | 109.5 | 6.36× faster |
| hstack | 3 elements | 945.7 | 148.5 | 6.37× faster |
| random.uniform | 3 elements | 1,119.5 | 175.5 | 6.38× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,975.0 | 1,250.0 | 6.38× faster |
| Output reuse: amin | 8 × 3, float64 | 1,470.0 | 230.0 | 6.39× faster |
| diagflat | 3 elements | 2,258.0 | 352.5 | 6.41× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| Output reuse: any | 8 × 3, float64 | 1,430.0 | 220.0 | 6.50× faster |
| ones like | 3 elements | 767.0 | 118.0 | 6.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 1,850.0 | 6.54× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 420.0 | 6.55× faster |
| sum | 1,024 elements | 1,113.5 | 169.3 | 6.58× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,105.0 | 470.0 | 6.61× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,850.0 | 430.0 | 6.63× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,260.0 | 190.0 | 6.63× faster |
| argsort | 3 elements, non-monotonic | 892.5 | 134.5 | 6.64× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,055.0 | 4,060.0 | 6.66× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,195.0 | 4,040.0 | 6.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,450.0 | 1,100.0 | 6.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| ptp | 3 elements | 1,440.5 | 211.5 | 6.81× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,650.0 | 1,700.0 | 6.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 550.0 | 6.91× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,670.0 | 1,110.0 | 6.91× faster |
| cumsum | 3 elements | 996.5 | 144.0 | 6.92× faster |
| unique: return index | 8 elements | 2,770.0 | 400.0 | 6.92× faster |
| outer | 3 elements | 1,172.5 | 169.0 | 6.94× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,600.0 | 1,800.0 | 7.00× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,125.0 | 160.0 | 7.03× faster |
| linspace | 1,024 elements | 3,297.2 | 468.7 | 7.03× faster |
| allclose | 1,024 elements | 12,370.0 | 1,757.5 | 7.04× faster |
| tile | 1,024 elements | 2,283.0 | 321.5 | 7.10× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,719.5 | 241.5 | 7.12× faster |
| round | 3 elements | 663.6 | 92.9 | 7.14× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,360.0 | 190.0 | 7.16× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,900.0 | 1,100.0 | 7.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,370.0 | 190.0 | 7.21× faster |
| interp.unordered | 1,024 elements | 43,259.5 | 5,994.5 | 7.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| isneginf | 3 elements | 878.0 | 119.0 | 7.38× faster |
| linspace: dtype=int64 | 8 samples | 3,325.0 | 450.0 | 7.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,436.5 | 193.5 | 7.42× faster |
| any | 3 elements | 1,210.5 | 163.0 | 7.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,670.0 | 3,450.0 | 7.44× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,870.0 | 250.0 | 7.48× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,695.0 | 3,420.0 | 7.51× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,550.0 | 1,000.0 | 7.55× faster |
| prod | 3 elements | 995.0 | 131.0 | 7.60× faster |
| linspace: dtype=bool | 8 samples | 3,200.0 | 420.0 | 7.62× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 320.0 | 7.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,000.0 | 7.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,415.0 | 3,410.0 | 7.75× faster |
| linspace: dtype=float64 | 8 samples | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 240.0 | 7.79× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 340.0 | 7.79× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,450.0 | 3,390.0 | 7.80× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,600.0 | 7.81× faster |
| Arguments: interp period | 8 elements | 5,720.0 | 730.0 | 7.84× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,340.0 | 425.0 | 7.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 800.0 | 7.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 500.0 | 7.90× faster |
| squared distance | 3 elements | 601.4 | 76.0 | 7.91× faster |
| zeros like | 3 elements | 685.8 | 85.9 | 7.98× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,480.0 | 3,440.0 | 7.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 500.0 | 8.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,450.0 | 180.0 | 8.06× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,755.5 | 217.5 | 8.07× faster |
| indices | 2 × 2 | 1,691.0 | 209.5 | 8.07× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,600.0 | 3,410.0 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 3D vector squared distance | pre-existing rows | 601.2 | 73.7 | 8.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 800.0 | 8.19× faster |
| 2D vector squared distance | pre-existing rows | 601.0 | 73.1 | 8.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,910.0 | 230.0 | 8.30× faster |
| cumprod | 3 elements | 946.3 | 112.5 | 8.41× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,860.0 | 220.0 | 8.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| any | 1,024 elements | 1,480.0 | 172.5 | 8.58× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,320.0 | 270.0 | 8.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,120.0 | 1,640.0 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| amax | 3 elements | 903.9 | 104.6 | 8.64× faster |
| amin | 3 elements | 949.9 | 108.8 | 8.73× faster |
| mean | 1,024 elements | 2,000.0 | 229.0 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,500.0 | 170.5 | 8.80× faster |
| var | 1,024 elements | 5,966.0 | 673.5 | 8.86× faster |
| sum | 3 elements | 1,000.1 | 112.1 | 8.92× faster |
| cross | 1,024 × 3 | 16,019.0 | 1,785.3 | 8.97× faster |
| isposinf | 3 elements | 1,003.0 | 111.5 | 9.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,980.0 | 220.0 | 9.00× faster |
| std | 1,024 elements | 6,463.5 | 716.5 | 9.02× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 540.0 | 9.07× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,248.5 | 137.5 | 9.08× faster |
| 2D vector length (norm) | pre-existing rows | 733.0 | 80.7 | 9.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,582.0 | 2,154.0 | 9.09× faster |
| interp.periodic | 3 elements | 5,989.5 | 656.5 | 9.12× faster |
| roll | 1,024 elements | 4,568.0 | 500.5 | 9.13× faster |
| 3D vector length (norm) | pre-existing rows | 738.5 | 80.8 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| linalg.norm | 3 elements | 734.0 | 79.9 | 9.19× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,508.0 | 163.5 | 9.22× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 2,314.0 | 243.0 | 9.52× faster |
| clip | 3 elements | 1,330.5 | 137.1 | 9.70× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 170.0 | 9.71× faster |
| sin | 1,024 elements | 3,997.5 | 410.8 | 9.73× faster |
| fabs | 1,024 elements | 2,149.5 | 220.0 | 9.77× faster |
| 2D vector distance | pre-existing rows | 1,018.2 | 104.1 | 9.78× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,812.5 | 588.0 | 9.89× faster |
| 3D vector distance | pre-existing rows | 1,021.7 | 102.7 | 9.95× faster |
| distance | 3 elements | 1,026.8 | 102.7 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,930.0 | 190.0 | 10.16× faster |
| Output reuse: mean | 8 × 3, float64 | 2,460.0 | 240.0 | 10.25× faster |
| tan | 1,024 elements | 4,397.2 | 425.6 | 10.33× faster |
| cos | 1,024 elements | 4,178.7 | 401.9 | 10.40× faster |
| Output reuse: all | 512 × 3, float64 | 5,275.0 | 500.0 | 10.55× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,467.5 | 232.5 | 10.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| all | 3 elements | 1,163.7 | 109.0 | 10.68× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,950.0 | 650.0 | 10.69× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,550.0 | 600.0 | 10.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,950.0 | 815.0 | 10.98× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,600.0 | 600.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,980.0 | 180.0 | 11.00× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,775.5 | 159.0 | 11.17× faster |
| mean | 3 elements | 1,819.5 | 161.5 | 11.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,034.5 | 1,673.0 | 11.38× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,672.5 | 146.0 | 11.46× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,930.0 | 1,120.0 | 11.54× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,100.0 | 600.0 | 11.83× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 270.0 | 12.00× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 93,612.0 | 7,736.5 | 12.10× faster |
| random.randint | 3 elements | 2,755.5 | 226.5 | 12.17× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,900.0 | 235.0 | 12.34× faster |
| Output reuse: std | 8 × 3, float64 | 5,835.0 | 470.0 | 12.41× faster |
| nansum | 1,024 elements, finite/NaN | 4,465.0 | 357.5 | 12.49× faster |
| determinant | 3 × 3 | 1,466.1 | 116.8 | 12.55× faster |
| Output reuse: var | 8 × 3, float64 | 5,530.0 | 440.0 | 12.57× faster |
| linalg.det | 3 × 3 | 1,474.4 | 116.6 | 12.64× faster |
| argwhere | 3 elements | 1,526.4 | 120.2 | 12.70× faster |
| linspace | 3 elements | 2,428.7 | 191.2 | 12.70× faster |
| 2D vector normalization | pre-existing rows | 1,184.9 | 92.3 | 12.84× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,920.0 | 147.5 | 13.02× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,220.0 | 2,120.0 | 13.31× faster |
| normalize | 3 elements | 1,226.2 | 92.1 | 13.31× faster |
| 3D vector normalization | pre-existing rows | 1,173.5 | 87.8 | 13.37× faster |
| Arguments: unique equal nan | 8 elements | 4,960.0 | 370.0 | 13.41× faster |
| unique: return counts | 8 elements | 5,010.0 | 370.0 | 13.54× faster |
| tile | 3 elements | 1,940.5 | 142.5 | 13.62× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,710.0 | 2,095.0 | 13.70× faster |
| roll | 3 elements | 4,389.0 | 317.0 | 13.85× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,415.0 | 380.0 | 14.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,090.0 | 2,030.0 | 14.33× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,635.0 | 1,925.0 | 14.36× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,510.0 | 2,110.0 | 14.46× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,735.0 | 2,100.0 | 14.64× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,885.0 | 1,900.0 | 14.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,020.0 | 530.0 | 15.13× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 57,904.5 | 3,820.5 | 15.16× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,615.0 | 500.0 | 15.23× faster |
| nanmax | 3 elements, finite/NaN | 1,694.0 | 110.0 | 15.40× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,335.0 | 1,890.0 | 15.52× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,610.0 | 360.0 | 15.58× faster |
| Array protocol: contains | 3 int64 elements | 1,008.8 | 64.6 | 15.62× faster |
| Arguments: var correction | 8 × 3, float64 | 5,775.0 | 365.0 | 15.82× faster |
| nanmin | 3 elements, finite/NaN | 1,692.0 | 106.0 | 15.96× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,330.0 | 330.0 | 16.15× faster |
| Arguments: unique options | 8 elements | 8,580.0 | 530.0 | 16.19× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,695.0 | 350.0 | 16.27× faster |
| Arguments: std correction | 8 × 3, float64 | 5,665.0 | 330.0 | 17.17× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,710.0 | 560.0 | 17.34× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,195.0 | 910.0 | 17.80× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,964.0 | 164.5 | 18.02× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,740.0 | 1,420.0 | 18.13× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,955.0 | 1,420.0 | 18.28× faster |
| unique | 1,024 elements | 8,115.0 | 427.4 | 18.99× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,480.0 | 1,390.0 | 19.05× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,540.0 | 1,390.0 | 19.09× faster |
| nansum | 3 elements, finite/NaN | 2,468.0 | 110.0 | 22.44× faster |
| unique | 3 elements | 4,700.0 | 199.3 | 23.58× faster |
| unique: axis=0, return counts | 512 × 2 | 133,935.1 | 4,500.0 | 29.76× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,405.0 | 650.0 | 29.85× faster |
| unique: axis=0, return index | 8 × 2 | 16,065.0 | 480.0 | 33.47× faster |
| std | 3 elements | 5,632.5 | 164.0 | 34.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,160.0 | 660.0 | 35.09× faster |
| isclose | 3 elements | 10,370.5 | 286.0 | 36.26× faster |
| unique: axis=0, return counts | 8 × 2 | 18,060.0 | 480.0 | 37.62× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 180,635.0 | 4,560.0 | 39.61× faster |
| var | 3 elements | 4,857.5 | 121.5 | 39.98× faster |
| unique: axis=0, return index | 512 × 2 | 163,700.1 | 3,815.0 | 42.91× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 241,170.1 | 4,995.0 | 48.28× faster |
| allclose | 3 elements | 10,125.0 | 158.5 | 63.88× faster |
| 3D vector cross product | pre-existing rows | 10,992.0 | 90.4 | 121.59× faster |
| cross | 3 elements | 11,100.0 | 90.9 | 122.11× faster |
| Array protocol: repr | 3 int64 elements | 13,708.0 | 102.8 | 133.35× faster |
| coplanar | 4 points | 13,697.0 | 51.5 | 265.96× faster |
| coplanar | 1,024 points | 709,363.6 | 979.0 | 724.58× faster |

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
