# nvarray full benchmark (aarch64, linux)

**2026-12-16 06:01 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.66× faster** · Average nvarray vs NumPy: **4.19× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 65.5 | 68.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 68.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.5 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 54.4 | 54.5 | 1.00× slower |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 3 int64 elements | 54.7 | 54.5 | 1.00× faster |
| Array method: tolist | 3 elements | 129.1 | 125.2 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,361.5 | 84,273.5 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,285.0 | 15,396.5 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 217.5 | 202.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,100.5 | 66,354.0 | 1.09× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.0 | 201.5 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.7 | 87.5 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,040.5 | 70,219.5 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,482.0 | 52,475.0 | 1.11× faster |
| Array method: transpose | 3 elements | 195.0 | 174.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,414.2 | 1,226.8 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 193.5 | 166.5 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 156.5 | 132.5 | 1.18× faster |
| Array method: reshape | 1,024 elements | 167.4 | 141.5 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,280.5 | 1,069.2 | 1.20× faster |
| Array protocol: reversed | 3 int64 elements | 282.0 | 230.6 | 1.22× faster |
| zeros | 1,024 elements | 204.2 | 166.9 | 1.22× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 750.0 | 600.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,800.0 | 10,950.0 | 1.26× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 640.0 | 1.30× faster |
| random.rand | 1,024 elements | 3,771.0 | 2,894.5 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: ravel | 3 elements | 113.9 | 87.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 114.2 | 87.1 | 1.31× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,135.0 | 10,005.0 | 1.31× faster |
| var | 3 elements | 4,853.0 | 3,685.5 | 1.32× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,980.0 | 10,450.0 | 1.34× faster |
| Array method: reshape | 3 elements | 167.7 | 123.6 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| count nonzero | 1,024 elements | 510.0 | 362.0 | 1.41× faster |
| var | 1,024 elements | 5,664.0 | 4,002.5 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 6,600.0 | 1.42× faster |
| minimum | 1,024 elements | 459.9 | 323.1 | 1.42× faster |
| maximum | 1,024 elements | 460.4 | 322.7 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| empty | 1,024 elements | 159.1 | 111.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 480.0 | 1.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| random.seed | seed value | 1,378.5 | 951.5 | 1.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 6,900.0 | 1.45× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 260.0 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| multiply | 1,024 elements | 452.2 | 307.9 | 1.47× faster |
| isinf | 1,024 elements | 365.0 | 248.0 | 1.47× faster |
| sqrt | 1,024 elements | 592.2 | 402.1 | 1.47× faster |
| empty | 3 elements | 124.3 | 84.3 | 1.47× faster |
| arcsin | 1,024 elements | 4,058.5 | 2,749.0 | 1.48× faster |
| add | 1,024 elements | 438.2 | 295.4 | 1.48× faster |
| isnan | 1,024 elements | 372.0 | 250.5 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,580.0 | 2,400.0 | 1.49× faster |
| nvarray | 1,024 elements | 210.7 | 141.2 | 1.49× faster |
| bincount | 3 elements | 241.0 | 161.0 | 1.50× faster |
| nvarray | 3 elements | 128.9 | 86.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 900.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,320.0 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,769.8 | 1,830.5 | 1.51× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| equal | 1,024 elements | 405.9 | 265.7 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 405.1 | 265.0 | 1.53× faster |
| sqrt out | 512 elements | 490.0 | 320.0 | 1.53× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,180.0 | 1,420.0 | 1.54× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,145.0 | 4,650.0 | 1.54× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,890.0 | 5,110.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,550.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| float64 | scalar 3 | 131.0 | 84.5 | 1.55× faster |
| float64 | scalar 1,024 | 130.5 | 84.0 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,535.0 | 4,200.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,050.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,250.0 | 800.0 | 1.56× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 8,100.0 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,880.0 | 3,750.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 3 elements | 110.0 | 70.0 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 403.9 | 256.5 | 1.57× faster |
| pow | 1,024 elements | 6,855.4 | 4,345.3 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,150.1 | 1.58× faster |
| unravel index | 1,024 elements | 1,891.5 | 1,197.0 | 1.58× faster |
| Array method: flatten | 1,024 elements | 322.7 | 204.2 | 1.58× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 600.0 | 1.58× faster |
| power | 1,024 elements | 7,045.6 | 4,447.2 | 1.58× faster |
| arctan | 1,024 elements | 3,449.5 | 2,173.5 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 404.8 | 254.4 | 1.59× faster |
| radians | 3 elements | 215.8 | 135.4 | 1.59× faster |
| integer less | 1,024 elements, int64 | 405.2 | 253.7 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 482.4 | 301.9 | 1.60× faster |
| integer operator.greater equal | 1,024 elements, int64 | 424.9 | 265.8 | 1.60× faster |
| less | 1,024 elements | 425.8 | 266.3 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| array | 3 elements | 224.0 | 140.0 | 1.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 400.0 | 1.60× faster |
| iterable | 1,024 elements | 112.0 | 70.0 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 404.3 | 252.4 | 1.60× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 580.0 | 1.60× faster |
| zeros | 3 elements | 136.7 | 85.1 | 1.61× faster |
| bitwise xor | 1,024 elements | 476.5 | 296.6 | 1.61× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,835.0 | 3,620.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,157.0 | 1,334.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,545.7 | 1,573.8 | 1.62× faster |
| greater | 1,024 elements | 425.6 | 262.9 | 1.62× faster |
| Arguments: empty like shape | 512 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| fmin | 1,024 elements | 479.5 | 296.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 650.0 | 400.0 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 400.0 | 1.62× faster |
| fmax | 1,024 elements | 483.5 | 297.5 | 1.63× faster |
| greater equal | 1,024 elements | 410.9 | 252.3 | 1.63× faster |
| Array method: all | 1,024 elements | 785.5 | 482.2 | 1.63× faster |
| trunc | 3 elements | 239.5 | 147.0 | 1.63× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,600.0 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| where(condition): 1d | 8 elements | 310.0 | 190.0 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| operator.xor | 1,024 elements | 492.0 | 300.7 | 1.64× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,800.0 | 1.64× faster |
| bitwise or | 1,024 elements | 491.9 | 300.3 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,600.0 | 1.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| around.decimals | 1,024 elements | 2,153.0 | 1,310.0 | 1.64× faster |
| bitwise and | 1,024 elements | 480.3 | 290.9 | 1.65× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 960.0 | 580.0 | 1.66× faster |
| less equal | 1,024 elements | 439.9 | 265.2 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| deg2rad | 3 elements | 216.1 | 129.9 | 1.66× faster |
| take | 1,024 elements | 1,456.5 | 875.5 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 750.0 | 450.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| integer multiply | 1,024 elements, int64 | 619.2 | 370.5 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 422.4 | 252.3 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 422.4 | 252.1 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 428.4 | 255.4 | 1.68× faster |
| Array method: copy | 3 elements | 169.5 | 101.0 | 1.68× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,920.0 | 4,120.0 | 1.68× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| fmin.different | 1,024 elements | 440.0 | 260.5 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| signbit | 1,024 elements | 336.0 | 198.5 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 441.1 | 260.3 | 1.69× faster |
| Array method: copy | 1,024 elements | 348.7 | 205.5 | 1.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 452.2 | 266.3 | 1.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,850.0 | 5,800.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 5,500.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| fmax | 3 elements | 280.0 | 164.5 | 1.70× faster |
| arcsinh | 1,024 elements | 6,916.0 | 4,059.0 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 500.5 | 291.6 | 1.72× faster |
| isfinite | 1,024 elements | 362.5 | 211.0 | 1.72× faster |
| Output reuse: rint | 512 × 3, float64 | 465.0 | 270.0 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 503.7 | 292.1 | 1.72× faster |
| Array method: flatten | 3 elements | 175.3 | 101.5 | 1.73× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 550.0 | 1.73× faster |
| fmin | 3 elements | 281.0 | 162.5 | 1.73× faster |
| floor divide | 1,024 elements | 5,089.0 | 2,941.4 | 1.73× faster |
| integer operator.multiply | 1,024 elements, int64 | 631.6 | 364.7 | 1.73× faster |
| fromiter | 3 elements | 427.0 | 246.5 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 492.2 | 284.1 | 1.73× faster |
| fabs | 3 elements | 236.5 | 136.5 | 1.73× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 490.0 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,355.0 | 2,506.5 | 1.74× faster |
| logical and | 1,024 elements | 800.3 | 459.9 | 1.74× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 270.0 | 1.74× faster |
| indices | 32 × 32 | 2,483.5 | 1,424.5 | 1.74× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 385.0 | 220.0 | 1.75× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 385.0 | 220.0 | 1.75× faster |
| Output reuse: exp | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| rint | 1,024 elements | 399.0 | 228.0 | 1.75× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,060.0 | 1.75× faster |
| Output reuse: ceil | 512 × 3, float64 | 465.0 | 265.0 | 1.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 490.0 | 1.76× faster |
| mod | 3 elements | 266.0 | 151.1 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,200.0 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 740.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 265.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 2,000.0 | 1.77× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| trunc | 1,024 elements | 389.5 | 218.0 | 1.79× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,105.0 | 6,215.0 | 1.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 590.1 | 330.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,950.0 | 1,090.0 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 950.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,050.0 | 1,700.0 | 1.79× faster |
| remainder | 3 elements | 261.7 | 145.6 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,270.0 | 705.0 | 1.80× faster |
| arcsinh | 3 elements | 255.0 | 141.5 | 1.80× faster |
| divide | 3 elements | 238.5 | 132.2 | 1.80× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 310.0 | 1.81× faster |
| logical or | 1,024 elements | 752.1 | 415.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: logical not | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| true divide | 3 elements | 250.2 | 137.8 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| divide | 1,024 elements | 478.5 | 263.0 | 1.82× faster |
| ndim | 3 elements | 159.5 | 87.5 | 1.82× faster |
| true divide | 1,024 elements | 462.0 | 253.4 | 1.82× faster |
| degrees | 3 elements | 217.3 | 119.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.8 | 252.2 | 1.83× faster |
| ndim | 1,024 elements | 160.0 | 87.5 | 1.83× faster |
| concatenate | 1,024 elements | 719.0 | 393.0 | 1.83× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 300.0 | 1.83× faster |
| Output reuse: divmod | 8 × 3, float64 | 845.0 | 460.0 | 1.84× faster |
| square | 1,024 elements | 390.5 | 212.0 | 1.84× faster |
| log10 | 3 elements | 257.0 | 139.5 | 1.84× faster |
| integer add | 1,024 elements, int64 | 497.6 | 269.7 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| sinh | 3 elements | 253.0 | 137.0 | 1.85× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.2 | 119.7 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,400.0 | 1.85× faster |
| integer add | 3 elements, int64 | 244.5 | 132.0 | 1.85× faster |
| random.uniform | 1,024 elements | 4,749.5 | 2,558.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| empty like | 3 elements | 212.0 | 114.0 | 1.86× faster |
| subtract | 1,024 elements | 433.2 | 232.9 | 1.86× faster |
| not equal | 1,024 elements | 494.8 | 265.7 | 1.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,200.0 | 1.87× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,280.0 | 1.87× faster |
| Output reuse: rint | 8 × 3, float64 | 280.0 | 150.0 | 1.87× faster |
| concatenate | 3 elements | 397.5 | 212.5 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,880.0 | 4,210.0 | 1.87× faster |
| rad2deg | 3 elements | 233.6 | 124.8 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 400.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 8,100.0 | 1.88× faster |
| floor divide | 3 elements | 256.2 | 136.2 | 1.88× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 715.0 | 380.0 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| rint | 3 elements | 248.5 | 132.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| logical not | 1,024 elements | 676.1 | 357.4 | 1.89× faster |
| frombuffer.writable | 3 elements | 194.0 | 102.5 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,500.0 | 1.90× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 950.0 | 500.0 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| expm1 | 3 elements | 239.5 | 126.0 | 1.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,050.0 | 1.90× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,560.0 | 820.0 | 1.90× faster |
| unique: return counts | 512 elements | 7,180.0 | 3,770.0 | 1.90× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 315.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| log1p | 3 elements | 258.5 | 135.5 | 1.91× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| integer maximum | 1,024 elements, int64 | 429.1 | 224.4 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,530.0 | 1.92× faster |
| frombuffer.writable | 1,024 elements | 197.0 | 102.5 | 1.92× faster |
| integer true divide | 1,024 elements, int64 | 1,222.6 | 635.8 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| integer minimum | 1,024 elements, int64 | 446.3 | 232.0 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 385.0 | 200.0 | 1.93× faster |
| integer divide | 1,024 elements, int64 | 1,229.7 | 637.6 | 1.93× faster |
| integer multiply | 3 elements, int64 | 245.5 | 127.0 | 1.93× faster |
| arcsin | 3 elements | 245.5 | 127.0 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: isinf | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| arctan2 | 3 elements | 259.6 | 134.1 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,400.0 | 1.94× faster |
| Array method: astype | 3 elements | 219.2 | 113.1 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 500.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 232.0 | 119.5 | 1.94× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 6,000.0 | 1.95× faster |
| exp | 3 elements | 239.0 | 122.5 | 1.95× faster |
| log | 3 elements | 243.0 | 124.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 2,100.0 | 1.95× faster |
| copy | 1,024 elements | 469.0 | 240.0 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| log2 | 3 elements | 258.0 | 131.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,700.0 | 1.96× faster |
| square | 3 elements | 241.0 | 122.5 | 1.97× faster |
| column stack | 1,024 elements | 1,654.0 | 840.0 | 1.97× faster |
| expm1 | 1,024 elements | 3,798.5 | 1,924.0 | 1.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 368.5 | 186.5 | 1.98× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| integer operator.negative | 1,024 elements, int64 | 384.0 | 194.1 | 1.98× faster |
| 2D vector component-wise division | pre-existing rows | 258.1 | 130.3 | 1.98× faster |
| logical xor | 3 elements | 248.4 | 125.3 | 1.98× faster |
| isinf | 3 elements | 241.0 | 121.5 | 1.98× faster |
| integer subtract | 3 elements, int64 | 251.5 | 126.7 | 1.99× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,250.3 | 629.8 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 245.1 | 123.4 | 1.99× faster |
| left shift | 3 elements | 245.3 | 123.4 | 1.99× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,725.0 | 3,880.0 | 1.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 550.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 570.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 650.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 430.0 | 2.00× faster |
| copy | 3 elements | 300.0 | 150.0 | 2.00× faster |
| fmin.different | 3 elements | 250.0 | 125.0 | 2.00× faster |
| tan | 1,024 elements | 4,405.7 | 2,199.2 | 2.00× faster |
| signbit | 3 elements | 243.0 | 121.0 | 2.01× faster |
| integer operator.add | 1,024 elements, int64 | 501.1 | 249.2 | 2.01× faster |
| isnan | 3 elements | 246.5 | 122.5 | 2.01× faster |
| logical or | 3 elements | 259.1 | 128.6 | 2.01× faster |
| abs | 1,024 elements | 372.6 | 184.9 | 2.02× faster |
| empty like | 1,024 elements | 234.0 | 116.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 5,600.0 | 2.02× faster |
| integer negative | 1,024 elements, int64 | 378.4 | 187.5 | 2.02× faster |
| log1p | 1,024 elements | 5,093.0 | 2,521.0 | 2.02× faster |
| operator.divmod | 3 elements | 572.9 | 283.0 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| Output reuse: clip | 512 × 3, float64 | 1,910.0 | 940.0 | 2.03× faster |
| isfinite | 3 elements | 243.0 | 119.5 | 2.03× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 280.0 | 2.04× faster |
| bitwise or | 3 elements | 247.9 | 121.7 | 2.04× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| exp | 1,024 elements | 3,211.5 | 1,576.5 | 2.04× faster |
| 3D vector component-wise division | pre-existing rows | 263.2 | 129.2 | 2.04× faster |
| right shift | 1,024 elements | 541.1 | 264.4 | 2.05× faster |
| integer pow | 3 elements, int64 | 241.9 | 118.0 | 2.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| arctan | 3 elements | 254.5 | 124.0 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| absolute | 1,024 elements | 387.6 | 188.5 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 5,300.0 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 3,865.7 | 1,875.3 | 2.06× faster |
| integer power | 3 elements, int64 | 242.9 | 117.6 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Array method: min | 1,024 elements | 479.7 | 231.9 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| right shift | 3 elements | 255.1 | 123.0 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| floor | 1,024 elements | 377.9 | 181.8 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| negative | 1,024 elements | 405.3 | 194.8 | 2.08× faster |
| integer divmod | 3 elements, int64 | 564.8 | 271.4 | 2.08× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 710.0 | 2.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,550.0 | 6,500.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 310.0 | 2.10× faster |
| left shift | 1,024 elements | 512.3 | 244.3 | 2.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 580.0 | 2.10× faster |
| Array method: max | 1,024 elements | 483.4 | 229.7 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,145.1 | 2,920.0 | 2.10× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 4,805.0 | 2.11× faster |
| hypot | 3 elements | 247.5 | 117.4 | 2.11× faster |
| bitwise and | 3 elements | 243.3 | 115.4 | 2.11× faster |
| integer operator.add | 3 elements, int64 | 263.6 | 124.9 | 2.11× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,500.0 | 5,900.0 | 2.12× faster |
| sign | 1,024 elements | 720.2 | 339.2 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 5,500.0 | 2.13× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 390.0 | 2.13× faster |
| isscalar | 1,024 elements | 532.5 | 250.0 | 2.13× faster |
| isscalar | 3 elements | 530.5 | 248.5 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 835.0 | 390.0 | 2.14× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 835.0 | 390.0 | 2.14× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 200.0 | 2.15× faster |
| operator.right shift | 1,024 elements | 561.5 | 261.1 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| size | 3 elements | 195.5 | 90.5 | 2.16× faster |
| sin | 3 elements | 222.0 | 102.6 | 2.16× faster |
| bitwise xor | 3 elements | 251.7 | 116.3 | 2.16× faster |
| logical and | 3 elements | 260.2 | 120.1 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| logical not | 3 elements | 219.2 | 101.1 | 2.17× faster |
| copysign | 1,024 elements | 702.0 | 323.5 | 2.17× faster |
| integer minimum | 3 elements, int64 | 241.1 | 111.1 | 2.17× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,510.0 | 695.0 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| arccos | 3 elements | 230.8 | 106.0 | 2.18× faster |
| integer operator.multiply | 3 elements, int64 | 265.5 | 121.9 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,550.0 | 5,300.0 | 2.18× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 6,100.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| cos | 3 elements | 221.6 | 101.5 | 2.18× faster |
| tan | 3 elements | 221.8 | 101.2 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,600.0 | 2.20× faster |
| size | 1,024 elements | 201.0 | 91.5 | 2.20× faster |
| integer positive | 3 elements, int64 | 220.2 | 100.2 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,060.0 | 480.0 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| integer operator.subtract | 3 elements, int64 | 267.9 | 121.1 | 2.21× faster |
| arccos | 1,024 elements | 4,356.9 | 1,963.9 | 2.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 3,200.0 | 2.22× faster |
| ceil | 1,024 elements | 391.5 | 176.4 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 270.0 | 2.22× faster |
| integer remainder | 3 elements, int64 | 253.6 | 114.1 | 2.22× faster |
| greater | 3 elements | 251.0 | 112.6 | 2.23× faster |
| bitwise invert | 3 elements | 225.4 | 101.1 | 2.23× faster |
| vstack | 1,024 elements | 1,611.0 | 722.0 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 4,700.0 | 2.23× faster |
| interp.periodic | 1,024 elements | 26,122.0 | 11,686.5 | 2.24× faster |
| integer mod | 3 elements, int64 | 249.5 | 111.5 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| positive | 3 elements | 227.0 | 101.2 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 5,300.0 | 2.25× faster |
| bitwise not | 3 elements | 225.8 | 100.5 | 2.25× faster |
| integer less | 3 elements, int64 | 258.2 | 114.9 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: fabs | 8 × 3, float64 | 315.0 | 140.0 | 2.25× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 235.0 | 2.26× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,910.0 | 1,290.0 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,350.0 | 2.26× faster |
| integer equal | 3 elements, int64 | 244.5 | 108.3 | 2.26× faster |
| integer abs | 1,024 elements, int64 | 437.4 | 193.6 | 2.26× faster |
| invert | 3 elements | 216.2 | 95.6 | 2.26× faster |
| integer less equal | 3 elements, int64 | 243.6 | 107.7 | 2.26× faster |
| less | 3 elements | 266.4 | 117.3 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 5,100.0 | 2.27× faster |
| integer greater equal | 3 elements, int64 | 245.0 | 107.7 | 2.27× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,050.0 | 900.0 | 2.28× faster |
| integer greater | 3 elements, int64 | 245.0 | 107.4 | 2.28× faster |
| atleast 1d | 3 elements | 204.5 | 89.5 | 2.28× faster |
| not equal | 3 elements | 261.8 | 114.5 | 2.29× faster |
| atleast 2d | 3 elements | 375.0 | 164.0 | 2.29× faster |
| Output reuse: vecdot | 8 × 3, float64 | 710.0 | 310.0 | 2.29× faster |
| atleast 2d | 1,024 elements | 377.0 | 164.5 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,400.0 | 2.30× faster |
| integer not equal | 3 elements, int64 | 249.7 | 108.7 | 2.30× faster |
| Array method: astype | 1,024 elements | 490.7 | 213.6 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| operator.floordiv | 3 elements | 267.4 | 116.1 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 4,600.0 | 2.30× faster |
| operator.left shift | 1,024 elements | 530.8 | 230.2 | 2.31× faster |
| operator.right shift | 3 elements | 264.8 | 114.8 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 2,515.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| sqrt | 3 elements | 213.0 | 92.1 | 2.31× faster |
| column stack | 3 elements | 1,127.5 | 487.5 | 2.31× faster |
| operator.left shift | 3 elements | 268.1 | 115.9 | 2.31× faster |
| integer negative | 3 elements, int64 | 221.6 | 95.7 | 2.32× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,250.0 | 2.32× faster |
| sign | 3 elements | 229.5 | 98.9 | 2.32× faster |
| equal | 3 elements | 249.3 | 107.4 | 2.32× faster |
| maximum | 3 elements | 254.2 | 109.5 | 2.32× faster |
| less equal | 3 elements | 262.3 | 112.9 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 340.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| minimum | 3 elements | 257.8 | 110.5 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,015.1 | 4,720.0 | 2.33× faster |
| greater equal | 3 elements | 252.3 | 108.1 | 2.33× faster |
| reshape | 1,024 elements | 504.5 | 216.0 | 2.34× faster |
| integer operator.bitwise or | 3 elements, int64 | 281.5 | 120.4 | 2.34× faster |
| atleast 1d | 1,024 elements | 207.0 | 88.5 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 5,300.0 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,000.0 | 2.34× faster |
| unravel index | 3 elements | 510.5 | 218.0 | 2.34× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 217.5 | 92.6 | 2.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,200.0 | 2.35× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,650.0 | 700.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 550.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| floor | 3 elements | 218.0 | 91.7 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 210.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,770.0 | 2,840.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| operator.xor | 3 elements | 270.1 | 113.1 | 2.39× faster |
| integer positive | 1,024 elements, int64 | 463.8 | 193.9 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,350.0 | 1,400.0 | 2.39× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| integer absolute | 1,024 elements, int64 | 443.0 | 184.4 | 2.40× faster |
| integer operator.less equal | 3 elements, int64 | 264.5 | 110.0 | 2.40× faster |
| abs | 3 elements | 219.0 | 91.0 | 2.41× faster |
| bitwise invert | 1,024 elements | 475.9 | 197.7 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 4,400.0 | 2.41× faster |
| 3D vector unary plus | pre-existing rows | 235.9 | 97.8 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 262.7 | 108.9 | 2.41× faster |
| integer operator.absolute | 1,024 elements, int64 | 458.7 | 190.1 | 2.41× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,600.0 | 2.41× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 430.0 | 2.42× faster |
| nonzero | 3 elements | 412.5 | 170.5 | 2.42× faster |
| integer floor divide | 1,024 elements, int64 | 1,244.3 | 514.3 | 2.42× faster |
| result type | 3 elements | 165.1 | 68.2 | 2.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| integer operator.greater | 3 elements, int64 | 263.1 | 108.5 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 460.7 | 189.9 | 2.43× faster |
| integer operator.equal | 3 elements, int64 | 264.0 | 108.8 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| result type | 1,024 elements | 165.3 | 68.0 | 2.43× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,400.0 | 2.43× faster |
| negative | 3 elements | 219.3 | 90.1 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.less | 3 elements, int64 | 266.3 | 109.2 | 2.44× faster |
| integer absolute | 3 elements, int64 | 227.8 | 93.3 | 2.44× faster |
| integer operator.bitwise and | 3 elements, int64 | 277.3 | 113.5 | 2.44× faster |
| integer operator.not equal | 3 elements, int64 | 265.6 | 108.7 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer operator.power | 3 elements, int64 | 281.3 | 115.0 | 2.45× faster |
| hypot | 1,024 elements | 4,304.4 | 1,756.3 | 2.45× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,400.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| around.decimals | 3 elements | 1,561.0 | 635.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 240.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D vector absolute value | pre-existing rows | 216.7 | 88.0 | 2.46× faster |
| copysign | 3 elements | 281.0 | 114.0 | 2.46× faster |
| repeat | 1,024 elements | 1,864.5 | 756.0 | 2.47× faster |
| integer operator.positive | 3 elements, int64 | 242.4 | 98.2 | 2.47× faster |
| integer abs | 3 elements, int64 | 227.6 | 92.2 | 2.47× faster |
| integer operator.greater equal | 3 elements, int64 | 266.0 | 107.6 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,050.0 | 2.48× faster |
| divmod | 1,024 elements | 5,220.8 | 2,107.3 | 2.48× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,700.0 | 2.48× faster |
| integer maximum | 3 elements, int64 | 256.4 | 103.3 | 2.48× faster |
| bitwise not | 1,024 elements | 471.2 | 189.8 | 2.48× faster |
| frombuffer | 3 elements | 231.0 | 93.0 | 2.48× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,045.0 | 420.0 | 2.49× faster |
| integer operator.absolute | 3 elements, int64 | 235.4 | 94.6 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,850.0 | 3,950.0 | 2.49× faster |
| absolute | 3 elements | 223.3 | 89.4 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| frombuffer | 1,024 elements | 234.0 | 93.5 | 2.50× faster |
| Array method: prod | 3 elements | 438.0 | 175.0 | 2.50× faster |
| log | 1,024 elements | 3,702.5 | 1,477.5 | 2.51× faster |
| integer divmod | 1,024 elements, int64 | 1,913.6 | 763.2 | 2.51× faster |
| searchsorted | 1,024 elements | 9,430.5 | 3,761.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| power | 3 elements | 260.0 | 103.3 | 2.52× faster |
| 2D vector unary plus | pre-existing rows | 246.0 | 97.7 | 2.52× faster |
| ceil | 3 elements | 231.5 | 91.9 | 2.52× faster |
| round.decimals | 3 elements | 1,605.5 | 637.0 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,850.0 | 4,300.0 | 2.52× faster |
| invert | 1,024 elements | 455.5 | 180.1 | 2.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| operator.floordiv | 1,024 elements | 1,235.9 | 488.4 | 2.53× faster |
| array equiv | 1,024 elements | 1,285.5 | 508.0 | 2.53× faster |
| diag | 32 elements | 972.0 | 384.0 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,150.0 | 4,400.0 | 2.53× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,000.0 | 2.55× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,350.0 | 2.55× faster |
| Array method: min | 3 elements | 359.5 | 140.8 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| diag | 3 elements | 747.0 | 291.5 | 2.56× faster |
| arange | 3 elements | 271.3 | 105.8 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,750.0 | 3,800.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| bool | scalar 1,024 | 195.5 | 76.0 | 2.57× faster |
| log2 | 1,024 elements | 3,856.5 | 1,495.0 | 2.58× faster |
| full | 1,024 elements | 731.0 | 282.5 | 2.59× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 4,200.0 | 2.60× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 2,140.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| cos | 1,024 elements | 4,229.1 | 1,625.8 | 2.60× faster |
| integer operator.negative | 3 elements, int64 | 254.8 | 97.9 | 2.60× faster |
| Arguments: unique equal nan | 512 elements | 6,960.0 | 2,670.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 1,400.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 4,100.0 | 2.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 2,130.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| operator.divmod | 1,024 elements | 2,012.4 | 769.4 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,950.0 | 3,800.0 | 2.62× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,140.0 | 435.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,130.0 | 1,575.0 | 2.62× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,060.0 | 2.62× faster |
| integer operator.invert | 1,024 elements, int64 | 460.8 | 175.5 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,050.0 | 4,200.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 3 elements | 182.0 | 69.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| reshape | 3 elements | 519.5 | 196.5 | 2.64× faster |
| bool | scalar 3 | 197.5 | 74.5 | 2.65× faster |
| sinh | 1,024 elements | 6,430.0 | 2,422.5 | 2.65× faster |
| shape | 1,024 elements | 182.0 | 68.5 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,100.0 | 2.66× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 410.0 | 2.66× faster |
| Array method: any | 3 elements | 719.5 | 270.5 | 2.66× faster |
| array equal | 1,024 elements | 1,077.5 | 405.0 | 2.66× faster |
| vstack | 3 elements | 1,310.5 | 492.5 | 2.66× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,570.0 | 590.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,050.0 | 2.67× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 165.0 | 2.67× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,720.0 | 1,395.0 | 2.67× faster |
| pow | 3 elements | 273.9 | 102.7 | 2.67× faster |
| integer operator.invert | 3 elements, int64 | 245.9 | 92.2 | 2.67× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 304.0 | 113.5 | 2.68× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,100.0 | 2.68× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,055.0 | 6,330.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,150.0 | 2.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| eye | 32 × 32 | 1,018.5 | 377.0 | 2.70× faster |
| eye | 2 × 2 | 737.0 | 272.5 | 2.70× faster |
| transpose | 16 × 64 | 312.5 | 115.5 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| arctan2 | 1,024 elements | 8,407.6 | 3,103.6 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 3,800.0 | 2.71× faster |
| 2D vector negation | pre-existing rows | 234.9 | 86.6 | 2.71× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 800.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 4,200.0 | 2.71× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,420.0 | 890.0 | 2.72× faster |
| subtract | 3 elements | 244.2 | 89.8 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| add | 3 elements | 256.5 | 94.1 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,300.0 | 2.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 670.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,500.0 | 2.73× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 6,000.0 | 2.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 730.0 | 2.74× faster |
| sin out | 512 elements | 2,360.0 | 860.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,350.0 | 4,500.0 | 2.74× faster |
| multiply | 3 elements | 256.1 | 93.2 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| sin | 1,024 elements | 3,935.0 | 1,430.2 | 2.75× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,540.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,100.0 | 2.76× faster |
| transpose | 1 × 3 | 316.0 | 114.5 | 2.76× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,250.0 | 1,900.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 820.0 | 2.77× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 2,600.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| diagonal | 1 × 3 | 522.5 | 188.5 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 660.0 | 2.77× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 2,225.0 | 2.77× faster |
| logical xor | 1,024 elements | 856.9 | 308.5 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 1,200.0 | 2.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 450.0 | 2.80× faster |
| 3D vector addition | pre-existing rows | 263.6 | 94.1 | 2.80× faster |
| outer | 1,024 elements | 6,420.0 | 2,288.0 | 2.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,650.0 | 1,300.0 | 2.81× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,630.0 | 580.0 | 2.81× faster |
| diagonal | 32 × 32 | 530.0 | 188.5 | 2.81× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 440.0 | 2.82× faster |
| full like | 1,024 elements | 854.0 | 302.5 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| array equiv | 3 elements | 1,035.5 | 364.5 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 950.0 | 2.84× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,275.0 | 800.0 | 2.84× faster |
| ones | 1,024 elements | 785.1 | 276.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 3D vector negation | pre-existing rows | 248.5 | 87.1 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 4,100.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 280.0 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 4,300.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D vector addition | pre-existing rows | 265.2 | 92.6 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 4,100.0 | 2.87× faster |
| Arguments: reshape copy | 8 × 3, float64 | 835.0 | 290.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,250.0 | 2.88× faster |
| Output reuse: positive | 512 × 3, float64 | 865.0 | 300.0 | 2.88× faster |
| count nonzero | 3 elements | 223.5 | 77.5 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,120.0 | 1,420.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| nanmin | 1,024 elements, finite/NaN | 1,789.5 | 616.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,150.0 | 4,150.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: right shift | 512 × 3, int64 | 820.0 | 280.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 320.0 | 2.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,811.0 | 616.0 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 850.0 | 2.94× faster |
| all | 1,024 elements | 1,302.7 | 442.1 | 2.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.9 | 89.8 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 1,100.0 | 2.95× faster |
| trace | 32 × 32 | 754.0 | 255.0 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,400.0 | 2,500.0 | 2.96× faster |
| sort | 3 elements, non-monotonic | 613.5 | 207.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,750.0 | 4,300.0 | 2.97× faster |
| integer power | 1,024 elements, int64 | 1,503.2 | 503.5 | 2.99× faster |
| Output reuse: sum | 512 × 3, float64 | 5,080.0 | 1,700.0 | 2.99× faster |
| normalize | 1,024 elements | 1,853.4 | 619.6 | 2.99× faster |
| flip | 1,024 elements | 348.5 | 116.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 260.0 | 3.00× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 150.0 | 3.00× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 150.0 | 3.00× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 150.0 | 3.00× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 280.0 | 3.00× faster |
| flip | 3 elements | 350.0 | 116.5 | 3.00× faster |
| Arguments: interp period | 512 elements | 9,560.0 | 3,180.0 | 3.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 381.5 | 126.9 | 3.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.3 | 88.1 | 3.01× faster |
| 3D vector subtraction | pre-existing rows | 267.3 | 88.6 | 3.02× faster |
| Array method: sum | 1,024 elements | 513.1 | 170.0 | 3.02× faster |
| isneginf | 1,024 elements | 1,090.5 | 360.0 | 3.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,250.0 | 3.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,375.0 | 780.0 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,050.0 | 1,000.0 | 3.05× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,135.0 | 700.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 850.0 | 3.06× faster |
| fliplr | 3 elements | 276.0 | 90.0 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,950.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,450.0 | 2,100.0 | 3.07× faster |
| stack | 1,024 elements | 1,772.7 | 576.3 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| squeeze | 1 × 3 | 234.0 | 76.0 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| intp | scalar 3 | 228.5 | 74.0 | 3.09× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 525.0 | 170.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 4,900.0 | 3.10× faster |
| integer pow | 1,024 elements, int64 | 1,571.5 | 506.1 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| int64 | scalar 1,024 | 230.5 | 74.0 | 3.11× faster |
| fliplr | 1,024 elements | 279.0 | 89.5 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| integer operator.power | 1,024 elements, int64 | 1,506.3 | 480.5 | 3.13× faster |
| int64 | scalar 3 | 232.0 | 74.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| array equal | 3 elements | 850.0 | 271.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| frombuffer.offset | 3 elements | 435.5 | 138.5 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| arange | 1,024 elements | 622.7 | 197.4 | 3.15× faster |
| intp | scalar 1,024 | 232.0 | 73.5 | 3.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,200.0 | 3.16× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,494.1 | 472.7 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,150.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,200.0 | 3.17× faster |
| positive | 1,024 elements | 644.7 | 203.4 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 4,700.0 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,710.0 | 4,955.1 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 434.5 | 137.0 | 3.17× faster |
| 2D vector subtraction | pre-existing rows | 264.2 | 83.3 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 850.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,250.0 | 4,800.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 4,700.0 | 3.18× faster |
| Output reuse: clip | 8 × 3, float64 | 1,495.0 | 470.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| random.randint | 1,024 elements | 8,817.0 | 2,764.5 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,000.0 | 3.20× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 640.0 | 200.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 570.0 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| Output reuse: stack | 8 × 3, float64 | 1,770.0 | 550.0 | 3.22× faster |
| divmod | 3 elements | 570.5 | 177.1 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,700.0 | 3.23× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 655.0 | 3.25× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 380.0 | 3.26× faster |
| flatnonzero | 3 elements | 746.0 | 228.5 | 3.26× faster |
| broadcast arrays | 3 elements | 906.5 | 277.5 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,700.0 | 4,800.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 165.0 | 3.27× faster |
| trace | 1 × 3 | 797.0 | 243.5 | 3.27× faster |
| matmul | 3 elements | 458.7 | 139.8 | 3.28× faster |
| random.rand | 3 elements | 433.5 | 132.0 | 3.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,445.0 | 4,700.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 4,500.0 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 454.9 | 138.1 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,200.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,200.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| broadcast arrays | 1,024 elements | 923.0 | 279.5 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,100.0 | 3.31× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Arguments: std correction | 512 × 3, float64 | 15,570.0 | 4,695.0 | 3.32× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 310.0 | 3.32× faster |
| Array method: sum | 3 elements | 351.7 | 105.7 | 3.33× faster |
| moveaxis | 16 × 64 | 2,022.5 | 607.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 900.0 | 3.33× faster |
| Array method: any | 1,024 elements | 872.5 | 261.5 | 3.34× faster |
| diff | 1,024 elements | 1,602.0 | 480.0 | 3.34× faster |
| argmax | 1,024 elements | 1,073.5 | 321.0 | 3.34× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,970.0 | 2,380.0 | 3.35× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 430.0 | 3.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| Array protocol: repr | 1,024 int64 elements | 18,880.0 | 5,634.4 | 3.35× faster |
| linspace: dtype=float64 | 512 samples | 3,285.0 | 980.0 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| Output reuse: std | 512 × 3, float64 | 16,345.0 | 4,855.0 | 3.37× faster |
| Array method: prod | 1,024 elements | 1,669.0 | 495.5 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,085.0 | 2,100.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| integer remainder | 1,024 elements, int64 | 1,666.6 | 493.8 | 3.38× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,723.6 | 509.8 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,100.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Arguments: ones like shape | 8 × 3, float64 | 855.0 | 250.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,020.0 | 590.0 | 3.42× faster |
| diff | 3 elements | 1,355.5 | 395.0 | 3.43× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,065.0 | 600.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 1,900.0 | 3.45× faster |
| meshgrid | two 32-element vectors | 8,249.0 | 2,392.5 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| moveaxis | 1 × 3 | 2,042.5 | 592.0 | 3.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| integer mod | 1,024 elements, int64 | 1,719.8 | 497.6 | 3.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,000.0 | 3.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 620.0 | 3.48× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 350.0 | 3.49× faster |
| log10 | 1,024 elements | 5,629.0 | 1,610.5 | 3.50× faster |
| ix  | 1,024 elements | 1,640.9 | 469.4 | 3.50× faster |
| cumprod | 1,024 elements | 4,619.8 | 1,320.9 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,785.0 | 510.0 | 3.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 280.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 220.0 | 3.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 610.0 | 3.51× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,590.0 | 3.51× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| remainder | 1,024 elements | 4,992.4 | 1,406.7 | 3.55× faster |
| nonzero | 1,024 elements | 2,334.5 | 657.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 500.0 | 3.56× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,035.0 | 290.0 | 3.57× faster |
| Arguments: fromiter count | 512 Python integers | 6,945.0 | 1,940.0 | 3.58× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| identity | 32 × 32 | 1,402.5 | 391.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| mod | 1,024 elements | 5,133.5 | 1,430.4 | 3.59× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.5 | 143.0 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 4,500.0 | 3.60× faster |
| ones like | 1,024 elements | 1,029.5 | 285.0 | 3.61× faster |
| linspace: retstep=True | 512 samples | 3,050.0 | 840.0 | 3.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| take | 3 elements | 691.5 | 190.0 | 3.64× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,770.0 | 485.0 | 3.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 270.0 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 210.0 | 3.67× faster |
| Output reuse: round | 512 × 3, float64 | 1,010.0 | 275.0 | 3.67× faster |
| vecdot | 3 elements | 428.0 | 116.5 | 3.67× faster |
| ix  | 3 elements | 1,740.6 | 472.1 | 3.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,140.0 | 580.0 | 3.69× faster |
| stack | 3 elements | 1,308.9 | 354.5 | 3.69× faster |
| hstack | 1,024 elements | 1,349.8 | 364.8 | 3.70× faster |
| Output reuse: mean | 512 × 3, float64 | 6,295.0 | 1,700.0 | 3.70× faster |
| where | 1,024 elements | 1,059.5 | 284.5 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector addition | indexed row, tuple as left operand | 530.2 | 142.2 | 3.73× faster |
| rollaxis | 1 × 3 | 499.0 | 133.5 | 3.74× faster |
| rollaxis | 16 × 64 | 499.5 | 133.5 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 800.0 | 3.75× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.8 | 136.2 | 3.75× faster |
| isposinf | 1,024 elements | 1,350.5 | 359.5 | 3.76× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 560.0 | 3.77× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 539.8 | 142.6 | 3.79× faster |
| fromiter | 1,024 elements | 13,618.0 | 3,590.0 | 3.79× faster |
| broadcast shapes | 1,024 elements | 886.5 | 233.5 | 3.80× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.1 | 134.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 3D vector addition | indexed row, tuple as left operand | 547.9 | 144.1 | 3.80× faster |
| squared distance | 1,024 elements | 1,260.8 | 331.4 | 3.80× faster |
| linspace: dtype=bool | 512 samples | 3,580.0 | 940.0 | 3.81× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 528.7 | 138.8 | 3.81× faster |
| linalg.norm | 1,024 elements | 1,192.7 | 313.1 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,050.0 | 3.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 800.0 | 3.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| flatnonzero | 1,024 elements | 2,757.0 | 721.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.4 | 132.3 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,450.0 | 900.0 | 3.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,725.0 | 450.0 | 3.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 580.0 | 3.84× faster |
| linspace: dtype=int64 | 512 samples | 4,000.0 | 1,040.0 | 3.85× faster |
| where | 3 elements | 485.8 | 126.1 | 3.85× faster |
| integer divide | 3 elements, int64 | 512.8 | 133.0 | 3.86× faster |
| identity | 2 × 2 | 1,149.0 | 298.0 | 3.86× faster |
| 2D vector subtraction | existing row, tuple as left operand | 431.7 | 111.8 | 3.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 429.7 | 111.1 | 3.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.4 | 136.5 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 534.5 | 137.5 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 527.0 | 134.9 | 3.91× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 430.0 | 3.91× faster |
| broadcast shapes | 3 elements | 917.5 | 234.5 | 3.91× faster |
| integer true divide | 3 elements, int64 | 521.2 | 133.0 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 529.2 | 134.1 | 3.95× faster |
| ravel multi index | 3 elements | 710.5 | 180.0 | 3.95× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 190.0 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 434.6 | 110.0 | 3.95× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,965.0 | 1,760.0 | 3.96× faster |
| 2D vector addition | indexed row, tuple as right operand | 532.2 | 134.3 | 3.96× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 545.4 | 136.9 | 3.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 420.0 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 552.4 | 137.4 | 4.02× faster |
| deg2rad | 1,024 elements | 1,198.3 | 297.8 | 4.02× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 370.0 | 4.03× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| 3D vector subtraction | existing row, tuple as left operand | 456.8 | 112.6 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,000.0 | 1,230.0 | 4.07× faster |
| 3D vector subtraction | existing row, tuple as right operand | 454.2 | 111.7 | 4.07× faster |
| 2D vector addition | existing row, tuple as left operand | 432.0 | 106.1 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,265.0 | 310.0 | 4.08× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 431.5 | 105.7 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,200.0 | 4.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 551.6 | 135.0 | 4.09× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,230.0 | 4.09× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,990.0 | 1,220.0 | 4.09× faster |
| expand dims | 3 elements | 1,186.5 | 290.0 | 4.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,000.0 | 4.10× faster |
| broadcast to | 3 elements | 1,578.0 | 384.5 | 4.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 426.0 | 103.6 | 4.11× faster |
| integer operator.matmul | 3 elements, int64 | 502.0 | 122.0 | 4.11× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,470.0 | 2,300.0 | 4.12× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,070.0 | 1,230.0 | 4.12× faster |
| degrees | 1,024 elements | 1,196.7 | 290.2 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| rad2deg | 1,024 elements | 1,193.3 | 288.9 | 4.13× faster |
| expand dims | 1,024 elements | 1,194.0 | 289.0 | 4.13× faster |
| radians | 1,024 elements | 1,247.9 | 302.0 | 4.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 350.0 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,935.0 | 6,975.0 | 4.15× faster |
| 3D vector addition | existing row, tuple as left operand | 446.9 | 107.5 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 420.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as right operand | 443.4 | 106.2 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| zeros like: dtype=bool | 8 elements | 795.0 | 190.0 | 4.18× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 449.0 | 107.3 | 4.18× faster |
| in-place mod | 1,024 elements | 2,100.0 | 500.0 | 4.20× faster |
| 2D vector addition | existing row, tuple as right operand | 444.1 | 105.6 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,205.0 | 6,940.0 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 449.5 | 106.8 | 4.21× faster |
| broadcast to | 1,024 elements | 1,621.5 | 385.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| ptp | 1,024 elements | 1,658.5 | 392.5 | 4.23× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,565.0 | 840.0 | 4.24× faster |
| bincount | 1,024 elements | 1,258.5 | 296.5 | 4.24× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.0 | 2,000.0 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,225.0 | 3,580.0 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 461.3 | 108.4 | 4.26× faster |
| full like | 3 elements | 606.5 | 142.5 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.0 | 340.0 | 4.26× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,945.0 | 5,137.1 | 4.27× faster |
| integer operator.true divide | 3 elements, int64 | 540.4 | 126.4 | 4.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 900.0 | 4.28× faster |
| Array method: all | 3 elements | 625.4 | 146.0 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,800.0 | 4.29× faster |
| around | 1,024 elements | 911.0 | 212.5 | 4.29× faster |
| matmul | 1,024 elements | 938.4 | 218.2 | 4.30× faster |
| array split | 1,024 elements | 4,396.5 | 1,022.0 | 4.30× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 560.0 | 4.30× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,340.0 | 1,005.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| full | 3 elements | 497.0 | 115.0 | 4.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| unique: return index | 512 elements | 8,660.0 | 1,980.0 | 4.37× faster |
| cumsum | 1,024 elements | 4,441.5 | 1,014.5 | 4.38× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 452.3 | 103.2 | 4.38× faster |
| Array protocol: iter | 1,024 int64 elements | 23,160.0 | 5,279.2 | 4.39× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,950.0 | 900.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,250.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,415.0 | 5,950.0 | 4.44× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 385.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| split | 1,024 elements | 4,917.5 | 1,103.0 | 4.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 850.0 | 4.47× faster |
| Arguments: var correction | 512 × 3, float64 | 15,035.0 | 3,360.0 | 4.47× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,990.0 | 890.0 | 4.48× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,200.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,075.0 | 3,345.0 | 4.51× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 630.0 | 4.51× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 640.0 | 4.52× faster |
| Output reuse: prod | 512 × 3, float64 | 4,295.0 | 950.0 | 4.52× faster |
| zeros like: dtype=int | 512 elements | 950.0 | 210.0 | 4.52× faster |
| operator.matmul | 3 elements | 446.0 | 98.5 | 4.53× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,035.0 | 890.0 | 4.53× faster |
| 3D vector addition | existing row, tuple as right operand | 485.5 | 107.0 | 4.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| array split | 3 elements | 3,898.5 | 856.5 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| Output reuse: var | 512 × 3, float64 | 15,940.0 | 3,495.0 | 4.56× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 700.0 | 4.57× faster |
| round | 1,024 elements | 896.7 | 196.1 | 4.57× faster |
| split | 3 elements | 4,336.5 | 947.5 | 4.58× faster |
| meshgrid | two 3-element vectors | 7,968.0 | 1,738.0 | 4.58× faster |
| clip | 1,024 elements | 1,622.7 | 353.5 | 4.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,560.0 | 6,215.0 | 4.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| interp.unordered | 3 elements | 557.5 | 120.5 | 4.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,020.0 | 4.63× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 170.0 | 4.65× faster |
| repeat | 3 elements | 654.0 | 140.5 | 4.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 500.0 | 4.66× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 180.0 | 4.67× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,180.0 | 1,110.0 | 4.67× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,920.0 | 410.0 | 4.68× faster |
| interp | 3 elements | 555.0 | 118.0 | 4.70× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 170.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| vecdot | 1,024 elements | 914.5 | 193.0 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,950.0 | 2,300.0 | 4.76× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,955.0 | 410.0 | 4.77× faster |
| dot | 3 elements | 353.0 | 73.9 | 4.78× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 380.0 | 4.79× faster |
| interp | 1,024 elements | 3,325.0 | 694.0 | 4.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| 2D vector cross product | pre-existing rows | 371.6 | 77.2 | 4.81× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,350.0 | 280.0 | 4.82× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 310.0 | 4.84× faster |
| argwhere | 1,024 elements | 3,736.3 | 769.5 | 4.86× faster |
| distance | 1,024 elements | 1,755.0 | 360.7 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,765.0 | 360.0 | 4.90× faster |
| operator.matmul | 1,024 elements | 883.0 | 180.0 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 160.0 | 4.94× faster |
| Output reuse: stack | 512 × 3, float64 | 4,990.0 | 1,010.0 | 4.94× faster |
| prod | 1,024 elements | 2,325.5 | 469.5 | 4.95× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,200.0 | 4.95× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| array | 1,024 elements | 18,474.0 | 3,689.4 | 5.01× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 490.0 | 5.02× faster |
| 3D vector dot product | pre-existing rows | 378.6 | 75.1 | 5.04× faster |
| std | 1,024 elements | 6,189.5 | 1,227.5 | 5.04× faster |
| inner | 1,024 elements | 885.0 | 175.5 | 5.04× faster |
| Array method: mean | 1,024 elements | 1,606.0 | 316.5 | 5.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 2,300.0 | 5.09× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 190.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| inner | 3 elements | 471.5 | 92.0 | 5.12× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Output reuse: take | 512 × 3, float64 | 2,160.0 | 420.0 | 5.14× faster |
| Array method: mean | 3 elements | 1,388.5 | 268.0 | 5.18× faster |
| 3D vector squared length | pre-existing rows | 384.4 | 74.1 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: logical xor | 8 × 3, float64 | 940.0 | 180.0 | 5.22× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,720.0 | 900.0 | 5.24× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,049.9 | 200.0 | 5.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| dot | 1,024 elements | 789.6 | 149.3 | 5.29× faster |
| squared length | 1,024 elements | 820.1 | 154.2 | 5.32× faster |
| Array method: max | 3 elements | 806.1 | 151.2 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D vector squared length | pre-existing rows | 389.9 | 72.7 | 5.36× faster |
| 2D vector dot product | pre-existing rows | 398.0 | 74.1 | 5.37× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,365.0 | 440.0 | 5.38× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 320.0 | 5.47× faster |
| amin | 1,024 elements | 1,026.9 | 187.4 | 5.48× faster |
| amax | 1,024 elements | 1,026.4 | 187.0 | 5.49× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,275.0 | 595.0 | 5.50× faster |
| diagflat | 32 elements | 2,571.5 | 467.0 | 5.51× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,430.0 | 440.0 | 5.52× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,480.0 | 1,715.0 | 5.53× faster |
| Output reuse: logical and | 8 × 3, float64 | 995.0 | 180.0 | 5.53× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 360.0 | 5.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| squared length | 3 elements | 386.3 | 69.3 | 5.57× faster |
| determinant | 32 × 32 | 6,789.3 | 1,217.9 | 5.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,280.0 | 1,300.0 | 5.60× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,990.0 | 530.0 | 5.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,550.0 | 800.0 | 5.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 450.0 | 5.69× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,770.0 | 310.0 | 5.71× faster |
| Output reuse: take | 8 × 3, float64 | 1,150.0 | 200.0 | 5.75× faster |
| linalg.det | 32 × 32 | 6,825.3 | 1,185.8 | 5.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,715.0 | 470.0 | 5.78× faster |
| argmin | 1,024 elements | 1,076.5 | 185.5 | 5.80× faster |
| ravel multi index | 1,024 elements | 3,944.5 | 679.5 | 5.81× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,265.0 | 1,250.0 | 5.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 550.0 | 5.82× faster |
| Array protocol: contains | 1,024 int64 elements | 1,196.6 | 205.0 | 5.84× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,500.0 | 940.0 | 5.85× faster |
| Output reuse: logical or | 8 × 3, float64 | 995.0 | 170.0 | 5.85× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 280.0 | 5.86× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 150.0 | 5.93× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,830.0 | 2,820.0 | 5.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,990.0 | 1,840.0 | 5.97× faster |
| hstack | 3 elements | 900.1 | 150.6 | 5.98× faster |
| isclose | 1,024 elements | 10,538.5 | 1,760.0 | 5.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 800.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,495.0 | 1,410.0 | 6.02× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,690.0 | 1,770.0 | 6.04× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 210.0 | 6.05× faster |
| Arguments: unique options | 512 elements | 16,735.0 | 2,765.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| argmin | 3 elements | 833.5 | 137.5 | 6.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,190.0 | 1,670.0 | 6.10× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 280.0 | 6.11× faster |
| Output reuse: amax | 8 × 3, float64 | 1,405.0 | 230.0 | 6.11× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 210.0 | 6.14× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 460.0 | 6.22× faster |
| ones | 3 elements | 540.1 | 86.5 | 6.24× faster |
| Output reuse: amin | 8 × 3, float64 | 1,380.0 | 220.0 | 6.27× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,900.0 | 6.32× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,930.0 | 305.0 | 6.33× faster |
| outer | 3 elements | 1,081.0 | 170.0 | 6.36× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,275.0 | 200.0 | 6.38× faster |
| argmax | 3 elements | 781.5 | 122.5 | 6.38× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 450.0 | 6.49× faster |
| sum | 1,024 elements | 1,129.3 | 174.0 | 6.49× faster |
| linspace | 1,024 elements | 3,134.3 | 479.4 | 6.54× faster |
| ones like | 3 elements | 772.5 | 118.0 | 6.55× faster |
| diagflat | 3 elements | 2,294.5 | 348.5 | 6.58× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,770.0 | 420.0 | 6.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,900.0 | 6.63× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,725.0 | 410.0 | 6.65× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 200.0 | 6.65× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,375.0 | 2,310.0 | 6.66× faster |
| argsort | 3 elements, non-monotonic | 930.0 | 139.5 | 6.67× faster |
| searchsorted | 3 elements | 698.5 | 104.5 | 6.68× faster |
| zeros like | 1,024 elements | 944.7 | 141.3 | 6.69× faster |
| tile | 1,024 elements | 2,229.5 | 330.5 | 6.75× faster |
| around | 3 elements | 816.5 | 119.5 | 6.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 1,000.0 | 6.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 1,000.0 | 6.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,100.0 | 160.0 | 6.88× faster |
| unique: return index | 8 elements | 2,825.0 | 410.0 | 6.89× faster |
| allclose | 1,024 elements | 11,922.5 | 1,723.5 | 6.92× faster |
| random.uniform | 3 elements | 1,259.0 | 181.0 | 6.96× faster |
| linspace: dtype=float64 | 8 samples | 2,865.0 | 410.0 | 6.99× faster |
| ptp | 3 elements | 1,445.0 | 206.0 | 7.01× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,950.0 | 1,700.0 | 7.03× faster |
| isneginf | 3 elements | 851.0 | 121.0 | 7.03× faster |
| round | 3 elements | 662.5 | 94.1 | 7.04× faster |
| any | 3 elements | 1,238.0 | 175.5 | 7.05× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 250.0 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 950.0 | 7.26× faster |
| cumsum | 3 elements | 991.5 | 136.5 | 7.26× faster |
| linspace: dtype=int64 | 8 samples | 3,270.0 | 450.0 | 7.27× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 155.0 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,465.0 | 200.0 | 7.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 360.0 | 7.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 900.0 | 7.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,005.0 | 3,755.0 | 7.46× faster |
| interp.unordered | 1,024 elements | 42,506.5 | 5,684.0 | 7.48× faster |
| linspace: dtype=bool | 8 samples | 3,095.0 | 410.0 | 7.55× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,600.0 | 7.62× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 320.0 | 7.62× faster |
| nansum | 1,024 elements, finite/NaN | 4,547.0 | 593.5 | 7.66× faster |
| prod | 3 elements | 1,017.5 | 131.5 | 7.74× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,329.9 | 430.0 | 7.74× faster |
| 3D vector squared distance | pre-existing rows | 606.4 | 77.0 | 7.88× faster |
| Arguments: interp period | 8 elements | 5,765.0 | 730.0 | 7.90× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,570.0 | 3,420.0 | 8.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,890.0 | 3,450.0 | 8.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| indices | 2 × 2 | 1,802.5 | 221.5 | 8.14× faster |
| zeros like | 3 elements | 712.5 | 87.5 | 8.14× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,385.0 | 170.0 | 8.15× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,410.0 | 3,460.0 | 8.21× faster |
| 2D vector squared distance | pre-existing rows | 607.3 | 73.8 | 8.23× faster |
| any | 1,024 elements | 1,373.0 | 165.5 | 8.30× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,600.0 | 3,440.0 | 8.31× faster |
| cumprod | 3 elements | 970.0 | 115.7 | 8.38× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,845.0 | 3,440.0 | 8.39× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,460.0 | 3,390.0 | 8.40× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,840.0 | 3,410.0 | 8.46× faster |
| mean | 1,024 elements | 1,974.0 | 232.5 | 8.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| interp.periodic | 3 elements | 5,933.5 | 698.0 | 8.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,285.0 | 1,550.0 | 8.57× faster |
| amax | 3 elements | 908.1 | 105.8 | 8.58× faster |
| squared distance | 3 elements | 617.9 | 71.9 | 8.59× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 750.0 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| amin | 3 elements | 913.9 | 104.3 | 8.76× faster |
| sum | 3 elements | 976.8 | 111.2 | 8.78× faster |
| roll | 3 elements | 4,462.0 | 507.5 | 8.79× faster |
| isposinf | 3 elements | 1,074.5 | 119.5 | 8.99× faster |
| cross | 1,024 × 3 | 16,136.0 | 1,793.3 | 9.00× faster |
| Output reuse: vecdot | 512 × 3, float64 | 10,040.0 | 1,100.0 | 9.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 3D vector length (norm) | pre-existing rows | 749.7 | 80.4 | 9.32× faster |
| fabs | 1,024 elements | 2,129.0 | 227.5 | 9.36× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,345.0 | 250.0 | 9.38× faster |
| clip | 3 elements | 1,317.6 | 140.3 | 9.39× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 700.0 | 9.43× faster |
| linalg.norm | 3 elements | 755.5 | 80.0 | 9.44× faster |
| roll | 1,024 elements | 4,878.0 | 510.0 | 9.56× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 510.0 | 9.59× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 190.0 | 9.63× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 170.0 | 9.71× faster |
| 2D vector length (norm) | pre-existing rows | 798.5 | 80.0 | 9.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| distance | 3 elements | 1,038.2 | 101.7 | 10.21× faster |
| all | 3 elements | 1,114.1 | 109.1 | 10.21× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 600.0 | 10.25× faster |
| Output reuse: mean | 8 × 3, float64 | 2,370.0 | 230.0 | 10.30× faster |
| mean | 3 elements | 1,727.0 | 166.0 | 10.40× faster |
| 2D vector distance | pre-existing rows | 1,080.2 | 102.8 | 10.51× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,350.0 | 600.0 | 10.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 600.0 | 10.58× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,778.0 | 1,962.5 | 10.59× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 470.0 | 10.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,410.0 | 775.0 | 10.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,550.0 | 600.0 | 10.92× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,843.5 | 1,787.0 | 11.10× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| 3D vector distance | pre-existing rows | 1,160.5 | 102.4 | 11.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 270.0 | 11.41× faster |
| normalize | 3 elements | 1,148.3 | 100.2 | 11.46× faster |
| 3D vector normalization | pre-existing rows | 1,171.2 | 101.5 | 11.54× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,315.0 | 1,050.0 | 11.73× faster |
| random.randint | 3 elements | 2,717.5 | 229.5 | 11.84× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 600.0 | 12.00× faster |
| 2D vector normalization | pre-existing rows | 1,182.2 | 98.4 | 12.01× faster |
| Output reuse: std | 8 × 3, float64 | 5,810.0 | 480.0 | 12.10× faster |
| determinant | 3 × 3 | 1,503.4 | 122.1 | 12.31× faster |
| nansum | 3 elements, finite/NaN | 2,870.5 | 230.0 | 12.48× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,755.0 | 220.0 | 12.52× faster |
| Output reuse: var | 8 × 3, float64 | 5,555.0 | 440.0 | 12.62× faster |
| linalg.det | 3 × 3 | 1,570.5 | 121.6 | 12.92× faster |
| linspace | 3 elements | 2,546.9 | 195.1 | 13.05× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,420.0 | 2,120.0 | 13.41× faster |
| tile | 3 elements | 1,955.5 | 144.5 | 13.53× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,870.0 | 2,090.0 | 13.81× faster |
| unique: return counts | 8 elements | 5,165.0 | 365.0 | 14.15× faster |
| argwhere | 3 elements | 1,539.7 | 108.5 | 14.19× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,525.0 | 2,130.0 | 14.33× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,875.0 | 2,070.0 | 14.43× faster |
| Arguments: var correction | 8 × 3, float64 | 5,365.0 | 370.0 | 14.50× faster |
| mean method: out | 512 × 4 × 3, float64 | 30,165.0 | 2,080.0 | 14.50× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,835.0 | 2,120.0 | 14.54× faster |
| Arguments: unique equal nan | 8 elements | 5,250.0 | 360.0 | 14.58× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,670.0 | 525.0 | 14.61× faster |
| nanmax | 3 elements, finite/NaN | 1,653.0 | 112.5 | 14.69× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,269.9 | 2,050.0 | 14.77× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 30,549.9 | 2,050.0 | 14.90× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,440.0 | 360.0 | 15.11× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,900.0 | 520.0 | 15.19× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,670.0 | 570.0 | 15.21× faster |
| nanmin | 3 elements, finite/NaN | 1,736.5 | 112.5 | 15.44× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,720.0 | 360.0 | 15.89× faster |
| Arguments: std correction | 8 × 3, float64 | 5,650.0 | 355.0 | 15.92× faster |
| Array protocol: contains | 3 int64 elements | 1,052.9 | 65.2 | 16.15× faster |
| Arguments: unique options | 8 elements | 8,855.0 | 540.0 | 16.40× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,660.0 | 330.0 | 17.15× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,920.0 | 1,570.0 | 17.78× faster |
| sum method: out | 512 × 4 × 3, float64 | 28,060.0 | 1,570.0 | 17.87× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,630.0 | 310.0 | 18.16× faster |
| unique | 1,024 elements | 8,258.0 | 442.5 | 18.66× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,980.0 | 1,530.0 | 18.94× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 30,525.0 | 1,535.0 | 19.89× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,245.1 | 800.0 | 20.31× faster |
| unique | 3 elements | 4,700.0 | 202.4 | 23.22× faster |
| std | 3 elements | 5,350.0 | 225.5 | 23.73× faster |
| unique: axis=0, return counts | 512 × 2 | 133,965.0 | 4,400.0 | 30.45× faster |
| isclose | 3 elements | 8,420.5 | 263.0 | 32.02× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,455.0 | 630.0 | 32.47× faster |
| unique: axis=0, return index | 8 × 2 | 15,985.0 | 490.0 | 32.62× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,529.9 | 4,550.0 | 32.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,065.0 | 650.0 | 33.95× faster |
| unique: axis=0, return counts | 8 × 2 | 18,145.0 | 500.0 | 36.29× faster |
| unique: axis=0, return index | 512 × 2 | 139,570.0 | 3,840.0 | 36.35× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,400.2 | 5,000.0 | 37.48× faster |
| allclose | 3 elements | 9,555.5 | 150.0 | 63.70× faster |
| 3D vector cross product | pre-existing rows | 11,513.0 | 96.9 | 118.81× faster |
| cross | 3 elements | 11,032.5 | 91.8 | 120.18× faster |
| Array protocol: repr | 3 int64 elements | 12,909.0 | 105.1 | 122.83× faster |
| coplanar | 4 points | 13,618.0 | 52.0 | 261.88× faster |
| coplanar | 1,024 points | 691,371.2 | 1,004.0 | 688.62× faster |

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
