# nvarray full benchmark (aarch64, linux)

**2026-12-16 07:34 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.70× faster** · Average nvarray vs NumPy: **4.26× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 70.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.0 | 70.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 55.6 | 56.5 | 1.02× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 86,486.0 | 87,491.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Array method: tolist | 3 elements | 128.7 | 124.4 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 211.6 | 203.8 | 1.04× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,901.5 | 66,986.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,178.0 | 15,185.5 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,652.5 | 72,081.5 | 1.09× faster |
| Array method: tobytes | 3 elements | 97.0 | 88.0 | 1.10× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,381.0 | 51,215.0 | 1.12× faster |
| Array method: transpose | 1,024 elements | 196.0 | 173.0 | 1.13× faster |
| Array method: transpose | 3 elements | 196.5 | 171.5 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,401.8 | 1,223.0 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.5 | 132.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,232.9 | 1,072.2 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.5 | 192.5 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 268.5 | 226.2 | 1.19× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: ravel | 1,024 elements | 113.4 | 91.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| zeros | 1,024 elements | 210.2 | 165.4 | 1.27× faster |
| Array method: reshape | 1,024 elements | 181.0 | 141.6 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 640.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: ravel | 3 elements | 113.2 | 86.2 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: reshape | 3 elements | 167.8 | 123.2 | 1.36× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,985.0 | 9,420.0 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,100.0 | 9,320.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,305.0 | 9,415.0 | 1.41× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 6,900.0 | 1.43× faster |
| random.seed | seed value | 1,379.5 | 951.0 | 1.45× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,835.0 | 5,390.0 | 1.45× faster |
| sqrt | 1,024 elements | 576.4 | 396.5 | 1.45× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| nvarray | 1,024 elements | 202.5 | 138.5 | 1.46× faster |
| zeros | 3 elements | 130.5 | 89.2 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,400.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,789.6 | 1,903.8 | 1.47× faster |
| empty | 1,024 elements | 152.5 | 103.5 | 1.47× faster |
| empty | 3 elements | 124.6 | 84.1 | 1.48× faster |
| bincount | 3 elements | 244.0 | 164.5 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 310.0 | 1.48× faster |
| arcsin | 1,024 elements | 4,084.5 | 2,744.0 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 460.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,980.0 | 3,315.0 | 1.50× faster |
| nvarray | 3 elements | 129.0 | 85.6 | 1.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 6,600.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| isnan | 1,024 elements | 369.0 | 243.0 | 1.52× faster |
| float64 | scalar 3 | 124.0 | 81.5 | 1.52× faster |
| isinf | 1,024 elements | 370.0 | 243.0 | 1.52× faster |
| iterable | 3 elements | 111.5 | 73.0 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 850.0 | 1.53× faster |
| bitwise and | 1,024 elements | 474.9 | 310.2 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,145.0 | 4,660.0 | 1.53× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| float64 | scalar 1,024 | 124.0 | 80.5 | 1.54× faster |
| iterable | 1,024 elements | 112.5 | 73.0 | 1.54× faster |
| multiply | 1,024 elements | 460.9 | 298.9 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 550.0 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| random.rand | 1,024 elements | 3,842.0 | 2,478.0 | 1.55× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 3,750.0 | 1.55× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.0 | 4,200.0 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 250.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| indices | 32 × 32 | 2,376.0 | 1,520.0 | 1.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,160.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| arctan | 1,024 elements | 3,441.0 | 2,187.5 | 1.57× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,970.0 | 4,410.0 | 1.58× faster |
| sqrt out | 512 elements | 475.0 | 300.0 | 1.58× faster |
| fmax | 1,024 elements | 444.5 | 280.5 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| greater equal | 1,024 elements | 424.5 | 267.6 | 1.59× faster |
| radians | 3 elements | 215.7 | 135.1 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 395.8 | 247.8 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| Array method: all | 1,024 elements | 778.8 | 487.4 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 400.0 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 415.1 | 258.3 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,835.0 | 3,610.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| fromiter | 3 elements | 436.0 | 269.0 | 1.62× faster |
| integer greater | 1,024 elements, int64 | 415.5 | 256.3 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 482.1 | 296.5 | 1.63× faster |
| array | 3 elements | 215.6 | 132.3 | 1.63× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| greater | 1,024 elements | 426.0 | 260.2 | 1.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 407.1 | 247.8 | 1.64× faster |
| less | 1,024 elements | 425.3 | 258.7 | 1.64× faster |
| less equal | 1,024 elements | 430.1 | 261.1 | 1.65× faster |
| trunc | 3 elements | 241.5 | 146.5 | 1.65× faster |
| deg2rad | 3 elements | 214.7 | 129.8 | 1.65× faster |
| Output reuse: maximum | 512 × 3, float64 | 830.0 | 500.0 | 1.66× faster |
| Output reuse: minimum | 512 × 3, float64 | 830.0 | 500.0 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 300.0 | 1.67× faster |
| in-place power | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 5,600.0 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 5,600.0 | 1.67× faster |
| fmin | 1,024 elements | 464.5 | 278.0 | 1.67× faster |
| take | 1,024 elements | 1,355.5 | 811.0 | 1.67× faster |
| fabs | 3 elements | 234.5 | 140.0 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 436.7 | 260.7 | 1.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,520.0 | 6,280.0 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 418.8 | 249.6 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 705.0 | 420.0 | 1.68× faster |
| integer operator.less | 1,024 elements, int64 | 417.3 | 247.3 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 421.1 | 249.2 | 1.69× faster |
| integer multiply | 1,024 elements, int64 | 647.2 | 382.9 | 1.69× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,500.0 | 1.69× faster |
| Array method: copy | 1,024 elements | 323.5 | 191.2 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Array method: copy | 3 elements | 172.0 | 101.4 | 1.70× faster |
| arcsinh | 1,024 elements | 6,875.0 | 4,046.5 | 1.70× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| Array method: flatten | 1,024 elements | 347.0 | 203.7 | 1.70× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 423.6 | 247.9 | 1.71× faster |
| equal | 1,024 elements | 420.8 | 246.2 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| integer less | 1,024 elements, int64 | 427.0 | 248.4 | 1.72× faster |
| fmax | 3 elements | 266.5 | 155.0 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 490.6 | 284.1 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 505.1 | 292.3 | 1.73× faster |
| fmin.different | 1,024 elements | 420.5 | 243.0 | 1.73× faster |
| trunc | 1,024 elements | 388.5 | 224.0 | 1.73× faster |
| bitwise or | 1,024 elements | 524.7 | 302.5 | 1.73× faster |
| bitwise xor | 1,024 elements | 513.9 | 296.2 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,387.7 | 2,527.1 | 1.74× faster |
| operator.xor | 1,024 elements | 502.2 | 289.0 | 1.74× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,910.0 | 4,545.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,500.0 | 1.75× faster |
| fmin | 3 elements | 269.0 | 154.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| in-place bitwise or | 1,024 elements | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 480.0 | 1.75× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 491.3 | 280.4 | 1.75× faster |
| Arguments: bincount weights | 512 elements | 1,000.0 | 570.0 | 1.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 642.5 | 366.2 | 1.75× faster |
| divide | 3 elements | 238.6 | 135.6 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| mod | 3 elements | 264.2 | 149.4 | 1.77× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 700.0 | 1.77× faster |
| frombuffer.writable | 3 elements | 187.0 | 105.5 | 1.77× faster |
| frombuffer.writable | 1,024 elements | 187.0 | 105.5 | 1.77× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| not equal | 1,024 elements | 464.9 | 260.8 | 1.78× faster |
| remainder | 3 elements | 265.3 | 148.8 | 1.78× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,320.0 | 740.0 | 1.78× faster |
| true divide | 1,024 elements | 469.0 | 262.9 | 1.78× faster |
| concatenate | 1,024 elements | 704.0 | 394.5 | 1.78× faster |
| Array method: flatten | 3 elements | 190.7 | 106.8 | 1.79× faster |
| isfinite | 1,024 elements | 367.0 | 205.5 | 1.79× faster |
| Array protocol: unpickle | 3 int64 elements | 2,669.0 | 1,493.2 | 1.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,085.0 | 1.79× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| floor divide | 1,024 elements | 5,672.3 | 3,157.2 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 3,400.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 1,000.0 | 1.80× faster |
| true divide | 3 elements | 249.3 | 138.4 | 1.80× faster |
| signbit | 1,024 elements | 337.0 | 187.0 | 1.80× faster |
| empty like | 3 elements | 206.5 | 114.5 | 1.80× faster |
| arcsinh | 3 elements | 254.5 | 141.0 | 1.80× faster |
| ndim | 1,024 elements | 161.0 | 89.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| logical or | 1,024 elements | 790.7 | 436.9 | 1.81× faster |
| logical and | 1,024 elements | 787.8 | 434.7 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| log2 | 3 elements | 237.5 | 131.0 | 1.81× faster |
| rint | 1,024 elements | 383.5 | 211.5 | 1.81× faster |
| ndim | 3 elements | 160.5 | 88.5 | 1.81× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.6 | 252.7 | 1.81× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| sinh | 3 elements | 253.0 | 139.0 | 1.82× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| divide | 1,024 elements | 456.0 | 249.9 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| integer not equal | 1,024 elements, int64 | 452.0 | 247.4 | 1.83× faster |
| rad2deg | 3 elements | 214.5 | 117.4 | 1.83× faster |
| log10 | 3 elements | 245.0 | 134.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 385.0 | 210.0 | 1.83× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,650.0 | 1.83× faster |
| concatenate | 3 elements | 391.0 | 213.0 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 431.5 | 234.4 | 1.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,200.0 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| arctan | 3 elements | 238.5 | 129.0 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| exp | 1,024 elements | 3,202.0 | 1,729.5 | 1.85× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| copy | 1,024 elements | 454.0 | 244.5 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| subtract | 1,024 elements | 466.1 | 250.7 | 1.86× faster |
| rint | 3 elements | 235.5 | 126.0 | 1.87× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| integer minimum | 1,024 elements, int64 | 436.4 | 232.9 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,000.0 | 1.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.3 | 116.6 | 1.88× faster |
| integer true divide | 1,024 elements, int64 | 1,198.1 | 636.6 | 1.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,100.0 | 1.88× faster |
| integer add | 3 elements, int64 | 245.6 | 130.2 | 1.89× faster |
| integer subtract | 3 elements, int64 | 248.7 | 131.6 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,100.0 | 1.89× faster |
| arcsin | 3 elements | 248.0 | 131.0 | 1.89× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| log1p | 3 elements | 248.5 | 130.5 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| Output reuse: fabs | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| log | 3 elements | 239.5 | 125.5 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| expm1 | 3 elements | 244.5 | 128.0 | 1.91× faster |
| degrees | 3 elements | 226.9 | 118.5 | 1.91× faster |
| integer multiply | 3 elements, int64 | 252.5 | 131.8 | 1.92× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 600.0 | 1.92× faster |
| integer divide | 1,024 elements, int64 | 1,218.5 | 635.6 | 1.92× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.0 | 310.0 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| exp | 3 elements | 238.5 | 124.0 | 1.92× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 379.0 | 197.0 | 1.92× faster |
| unique: return counts | 512 elements | 7,255.0 | 3,770.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| random.uniform | 1,024 elements | 4,834.5 | 2,503.5 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 310.0 | 160.0 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: less equal | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 360.0 | 1.94× faster |
| arctan2 | 3 elements | 269.1 | 138.2 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 430.0 | 1.95× faster |
| abs | 1,024 elements | 366.0 | 187.3 | 1.95× faster |
| integer divmod | 3 elements, int64 | 542.7 | 277.6 | 1.95× faster |
| logical not | 1,024 elements | 673.0 | 344.0 | 1.96× faster |
| operator.divmod | 3 elements | 568.7 | 290.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,200.0 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 234.5 | 119.5 | 1.96× faster |
| minimum | 1,024 elements | 465.6 | 237.1 | 1.96× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,240.6 | 630.8 | 1.97× faster |
| expm1 | 1,024 elements | 3,796.0 | 1,930.0 | 1.97× faster |
| Output reuse: invert | 8 × 3, int64 | 305.0 | 155.0 | 1.97× faster |
| square | 1,024 elements | 402.5 | 204.5 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| column stack | 1,024 elements | 1,658.0 | 842.0 | 1.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 3,915.0 | 1.97× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 420.0 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 364.6 | 184.3 | 1.98× faster |
| copy | 3 elements | 299.0 | 151.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 2,600.0 | 1.98× faster |
| Output reuse: power | 512 × 3, float64 | 10,110.0 | 5,100.0 | 1.98× faster |
| add | 1,024 elements | 429.8 | 216.7 | 1.98× faster |
| logical xor | 3 elements | 259.2 | 130.6 | 1.98× faster |
| Array method: max | 1,024 elements | 449.2 | 225.7 | 1.99× faster |
| where(condition): 1d | 512 elements | 1,135.0 | 570.0 | 1.99× faster |
| empty like | 1,024 elements | 232.5 | 116.5 | 2.00× faster |
| fmin.different | 3 elements | 239.5 | 120.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 850.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 300.0 | 2.00× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 315.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| absolute | 1,024 elements | 396.8 | 197.4 | 2.01× faster |
| floor divide | 3 elements | 260.6 | 129.4 | 2.01× faster |
| Array method: min | 1,024 elements | 449.3 | 223.0 | 2.01× faster |
| log1p | 1,024 elements | 5,031.5 | 2,495.0 | 2.02× faster |
| right shift | 3 elements | 252.9 | 125.4 | 2.02× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 500.0 | 2.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,945.0 | 2,940.0 | 2.02× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 410.0 | 2.02× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 410.0 | 2.02× faster |
| logical or | 3 elements | 258.1 | 127.4 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,650.0 | 7,700.0 | 2.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,680.0 | 820.0 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 200.0 | 2.05× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 200.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 3,878.3 | 1,890.5 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| integer power | 3 elements, int64 | 251.4 | 121.9 | 2.06× faster |
| maximum | 1,024 elements | 470.0 | 227.7 | 2.06× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| sign | 1,024 elements | 701.4 | 338.9 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,350.0 | 2.07× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| Output reuse: log10 | 8 × 3, float64 | 415.0 | 200.0 | 2.08× faster |
| signbit | 3 elements | 233.5 | 112.5 | 2.08× faster |
| square | 3 elements | 233.5 | 112.5 | 2.08× faster |
| hypot | 3 elements | 257.5 | 124.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| isscalar | 1,024 elements | 534.0 | 257.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| Array method: astype | 3 elements | 230.0 | 110.5 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| integer pow | 3 elements, int64 | 241.7 | 116.0 | 2.08× faster |
| left shift | 3 elements | 256.3 | 123.0 | 2.08× faster |
| isscalar | 3 elements | 532.5 | 255.5 | 2.08× faster |
| bitwise xor | 3 elements | 259.5 | 124.2 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 3,200.0 | 2.09× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,800.0 | 2.10× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 290.0 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,090.0 | 2.11× faster |
| floor | 1,024 elements | 365.8 | 173.2 | 2.11× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer operator.multiply | 3 elements, int64 | 269.1 | 127.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,235.0 | 580.0 | 2.13× faster |
| isnan | 3 elements | 244.0 | 114.5 | 2.13× faster |
| logical and | 3 elements | 257.7 | 120.9 | 2.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,650.5 | 6,400.0 | 2.13× faster |
| Array method: astype | 1,024 elements | 451.6 | 211.2 | 2.14× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 920.0 | 430.0 | 2.14× faster |
| size | 1,024 elements | 199.0 | 93.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| negative | 1,024 elements | 393.4 | 183.6 | 2.14× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| cos | 3 elements | 218.8 | 101.7 | 2.15× faster |
| ceil | 1,024 elements | 382.9 | 177.8 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| minimum | 3 elements | 257.7 | 119.6 | 2.15× faster |
| bitwise or | 3 elements | 257.4 | 119.4 | 2.16× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,000.0 | 2.16× faster |
| integer not equal | 3 elements, int64 | 243.3 | 112.4 | 2.16× faster |
| right shift | 1,024 elements | 568.5 | 262.6 | 2.16× faster |
| bitwise and | 3 elements | 244.7 | 113.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 250.7 | 115.7 | 2.17× faster |
| 3D vector component-wise division | pre-existing rows | 272.9 | 125.3 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,100.0 | 2.18× faster |
| isinf | 3 elements | 244.5 | 112.0 | 2.18× faster |
| integer minimum | 3 elements, int64 | 241.5 | 110.6 | 2.18× faster |
| tan | 3 elements | 219.9 | 100.7 | 2.18× faster |
| size | 3 elements | 200.0 | 91.5 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,750.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 4,700.0 | 2.19× faster |
| maximum | 3 elements | 257.8 | 117.6 | 2.19× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 260.0 | 2.19× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 670.0 | 2.19× faster |
| integer maximum | 3 elements, int64 | 241.2 | 109.9 | 2.19× faster |
| integer operator.negative | 1,024 elements, int64 | 400.5 | 182.3 | 2.20× faster |
| Output reuse: cos | 512 × 3, float64 | 5,800.0 | 2,640.0 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,250.5 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 195.0 | 2.21× faster |
| copysign | 1,024 elements | 711.0 | 322.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 480.0 | 2.21× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| equal | 3 elements | 257.7 | 116.4 | 2.21× faster |
| interp.periodic | 1,024 elements | 24,764.5 | 11,167.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| vstack | 1,024 elements | 1,593.0 | 715.5 | 2.23× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 220.0 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 480.0 | 2.23× faster |
| bitwise not | 3 elements | 212.8 | 95.3 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| integer positive | 3 elements, int64 | 215.0 | 96.1 | 2.24× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 420.0 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| invert | 3 elements | 212.3 | 94.7 | 2.24× faster |
| copysign | 3 elements | 259.0 | 115.5 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,500.0 | 2.24× faster |
| arccos | 3 elements | 224.5 | 100.0 | 2.24× faster |
| sign | 3 elements | 218.3 | 97.2 | 2.25× faster |
| operator.left shift | 1,024 elements | 534.8 | 237.9 | 2.25× faster |
| bitwise invert | 3 elements | 214.3 | 95.3 | 2.25× faster |
| integer remainder | 3 elements, int64 | 243.4 | 108.2 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| integer operator.add | 3 elements, int64 | 280.5 | 124.4 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,350.0 | 2.26× faster |
| integer mod | 3 elements, int64 | 244.0 | 108.1 | 2.26× faster |
| integer less | 3 elements, int64 | 242.3 | 107.1 | 2.26× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer less equal | 3 elements, int64 | 243.3 | 107.4 | 2.27× faster |
| positive | 3 elements | 228.0 | 100.6 | 2.27× faster |
| integer add | 1,024 elements, int64 | 482.6 | 212.5 | 2.27× faster |
| left shift | 1,024 elements | 549.7 | 242.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,400.0 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,100.0 | 2.27× faster |
| integer greater equal | 3 elements, int64 | 245.3 | 107.7 | 2.28× faster |
| not equal | 3 elements | 259.6 | 113.8 | 2.28× faster |
| in-place bitwise or | 3 elements | 800.0 | 350.0 | 2.29× faster |
| in-place left shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| greater | 3 elements | 261.8 | 114.5 | 2.29× faster |
| operator.right shift | 1,024 elements | 563.8 | 246.5 | 2.29× faster |
| atleast 2d | 1,024 elements | 376.5 | 164.5 | 2.29× faster |
| less | 3 elements | 261.6 | 114.1 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| isfinite | 3 elements | 257.0 | 112.0 | 2.29× faster |
| 2D vector absolute value | pre-existing rows | 216.4 | 94.3 | 2.29× faster |
| integer negative | 3 elements, int64 | 215.8 | 94.0 | 2.30× faster |
| sin | 3 elements | 229.9 | 100.1 | 2.30× faster |
| atleast 1d | 1,024 elements | 204.5 | 89.0 | 2.30× faster |
| operator.right shift | 3 elements | 266.9 | 116.1 | 2.30× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,270.0 | 2.30× faster |
| integer greater | 3 elements, int64 | 248.1 | 107.9 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 438.7 | 190.4 | 2.30× faster |
| greater equal | 3 elements | 264.0 | 114.5 | 2.31× faster |
| integer equal | 3 elements, int64 | 247.1 | 107.1 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,570.0 | 680.0 | 2.31× faster |
| integer absolute | 3 elements, int64 | 214.8 | 93.0 | 2.31× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,160.0 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 261.8 | 113.3 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| atleast 1d | 3 elements | 207.0 | 89.5 | 2.31× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| less equal | 3 elements | 264.3 | 114.0 | 2.32× faster |
| atleast 2d | 3 elements | 381.0 | 164.0 | 2.32× faster |
| integer operator.add | 1,024 elements, int64 | 509.3 | 219.2 | 2.32× faster |
| frombuffer | 1,024 elements | 221.5 | 95.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,010.0 | 4,720.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,310.0 | 990.0 | 2.33× faster |
| integer operator.positive | 1,024 elements, int64 | 454.1 | 194.6 | 2.33× faster |
| integer absolute | 1,024 elements, int64 | 437.8 | 187.4 | 2.34× faster |
| frombuffer | 3 elements | 221.5 | 94.5 | 2.34× faster |
| 2D vector component-wise division | pre-existing rows | 306.5 | 130.6 | 2.35× faster |
| reshape | 1,024 elements | 509.5 | 217.0 | 2.35× faster |
| logical not | 3 elements | 216.3 | 92.1 | 2.35× faster |
| column stack | 3 elements | 1,151.5 | 490.0 | 2.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,200.0 | 2.35× faster |
| integer abs | 3 elements, int64 | 226.9 | 96.4 | 2.35× faster |
| integer operator.subtract | 3 elements, int64 | 281.9 | 119.6 | 2.36× faster |
| arccos | 1,024 elements | 4,282.9 | 1,813.4 | 2.36× faster |
| ceil | 3 elements | 217.1 | 91.9 | 2.36× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 950.0 | 2.37× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 400.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 440.0 | 185.1 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,775.0 | 2,850.0 | 2.38× faster |
| bitwise invert | 1,024 elements | 446.5 | 187.5 | 2.38× faster |
| operator.floordiv | 1,024 elements | 1,221.5 | 512.6 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 216.7 | 90.9 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 3D vector unary plus | pre-existing rows | 236.0 | 98.8 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| hypot | 1,024 elements | 4,461.6 | 1,867.2 | 2.39× faster |
| unravel index | 3 elements | 507.5 | 212.0 | 2.39× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| floor | 3 elements | 216.8 | 90.3 | 2.40× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 440.0 | 2.41× faster |
| result type | 1,024 elements | 165.8 | 68.7 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.less equal | 3 elements, int64 | 268.3 | 111.0 | 2.42× faster |
| operator.left shift | 3 elements | 285.8 | 118.2 | 2.42× faster |
| pow | 1,024 elements | 7,213.3 | 2,982.4 | 2.42× faster |
| integer operator.bitwise or | 3 elements, int64 | 280.9 | 116.1 | 2.42× faster |
| power | 1,024 elements | 7,212.4 | 2,979.6 | 2.42× faster |
| negative | 3 elements | 216.9 | 89.6 | 2.42× faster |
| nonzero | 3 elements | 413.0 | 170.5 | 2.42× faster |
| absolute | 3 elements | 229.2 | 94.6 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| invert | 1,024 elements | 439.9 | 181.3 | 2.43× faster |
| result type | 3 elements | 166.7 | 68.7 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| operator.floordiv | 3 elements | 275.9 | 113.5 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| integer operator.less | 3 elements, int64 | 264.0 | 108.4 | 2.44× faster |
| vstack | 3 elements | 1,234.0 | 506.5 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D vector unary plus | pre-existing rows | 244.2 | 100.1 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,050.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer operator.remainder | 3 elements, int64 | 263.3 | 107.7 | 2.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,193.8 | 487.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| array equiv | 1,024 elements | 1,248.5 | 508.5 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,050.0 | 4,500.0 | 2.46× faster |
| divmod | 1,024 elements | 5,449.2 | 2,217.8 | 2.46× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 175.0 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 231.4 | 94.1 | 2.46× faster |
| diag | 32 elements | 962.0 | 391.0 | 2.46× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.7 | 110.8 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,850.0 | 4,000.0 | 2.46× faster |
| integer operator.greater | 3 elements, int64 | 265.0 | 107.5 | 2.47× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 7,700.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| Output reuse: add | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| full | 1,024 elements | 712.5 | 288.0 | 2.47× faster |
| integer operator.equal | 3 elements, int64 | 266.2 | 107.6 | 2.47× faster |
| bitwise not | 1,024 elements | 450.0 | 181.5 | 2.48× faster |
| power | 3 elements | 270.8 | 109.1 | 2.48× faster |
| integer operator.negative | 3 elements, int64 | 232.9 | 93.5 | 2.49× faster |
| Array method: max | 3 elements | 355.0 | 142.4 | 2.49× faster |
| integer operator.greater equal | 3 elements, int64 | 269.9 | 108.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.0 | 3,900.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,350.0 | 540.0 | 2.50× faster |
| abs | 3 elements | 224.5 | 89.8 | 2.50× faster |
| integer operator.invert | 3 elements, int64 | 236.2 | 94.4 | 2.50× faster |
| arange | 3 elements | 270.5 | 108.1 | 2.50× faster |
| around.decimals | 1,024 elements | 2,256.0 | 901.5 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,350.0 | 2.51× faster |
| operator.xor | 3 elements | 278.9 | 111.1 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,550.0 | 4,200.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| bool | scalar 1,024 | 183.5 | 73.0 | 2.51× faster |
| round.decimals | 1,024 elements | 2,258.0 | 898.0 | 2.51× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,600.0 | 4,200.0 | 2.52× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 2,200.0 | 2.53× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 455.0 | 180.0 | 2.53× faster |
| searchsorted | 1,024 elements | 9,443.5 | 3,734.5 | 2.53× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,150.5 | 2.53× faster |
| bool | scalar 3 | 186.0 | 73.5 | 2.53× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 454.8 | 179.2 | 2.54× faster |
| around.decimals | 3 elements | 1,700.5 | 669.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 2,175.0 | 2.56× faster |
| unravel index | 1,024 elements | 1,817.0 | 710.5 | 2.56× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,760.0 | 1,470.0 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,750.0 | 3,800.0 | 2.57× faster |
| Array method: min | 3 elements | 358.1 | 139.5 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,200.0 | 2.57× faster |
| Array method: prod | 3 elements | 448.0 | 174.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,650.0 | 2.58× faster |
| sqrt | 3 elements | 230.4 | 89.3 | 2.58× faster |
| integer operator.not equal | 3 elements, int64 | 278.9 | 108.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 4,100.0 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,450.0 | 3,650.0 | 2.59× faster |
| log | 1,024 elements | 3,652.0 | 1,410.5 | 2.59× faster |
| add | 3 elements | 241.4 | 93.0 | 2.60× faster |
| array equal | 1,024 elements | 1,072.5 | 413.0 | 2.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,650.0 | 2.60× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 165.0 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,950.0 | 4,200.0 | 2.61× faster |
| Output reuse: sin | 512 × 3, float64 | 6,160.0 | 2,360.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| integer divmod | 1,024 elements, int64 | 1,986.6 | 760.4 | 2.61× faster |
| diagonal | 1 × 3 | 499.5 | 191.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| transpose | 1 × 3 | 311.5 | 119.0 | 2.62× faster |
| eye | 32 × 32 | 1,004.0 | 383.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| diag | 3 elements | 770.5 | 293.5 | 2.63× faster |
| log2 | 1,024 elements | 3,654.5 | 1,392.0 | 2.63× faster |
| reshape | 3 elements | 517.5 | 197.0 | 2.63× faster |
| Output reuse: sum | 512 × 3, float64 | 4,705.0 | 1,790.0 | 2.63× faster |
| shape | 1,024 elements | 184.0 | 70.0 | 2.63× faster |
| Arguments: unique equal nan | 512 elements | 6,980.0 | 2,655.0 | 2.63× faster |
| operator.divmod | 1,024 elements | 2,055.0 | 781.3 | 2.63× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,605.0 | 610.0 | 2.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 950.0 | 2.63× faster |
| shape | 3 elements | 184.5 | 70.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,570.0 | 2.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,200.0 | 2.64× faster |
| pow | 3 elements | 286.7 | 108.4 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| diagonal | 32 × 32 | 508.5 | 192.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| transpose | 16 × 64 | 309.0 | 116.5 | 2.65× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,115.0 | 420.0 | 2.65× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,105.0 | 415.0 | 2.66× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 281.0 | 105.5 | 2.66× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,050.0 | 2.67× faster |
| in-place bitwise and | 3 elements | 800.0 | 300.0 | 2.67× faster |
| sinh | 1,024 elements | 6,414.0 | 2,398.5 | 2.67× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,850.0 | 2.68× faster |
| integer operator.invert | 1,024 elements, int64 | 473.3 | 176.7 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,250.0 | 4,200.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,250.0 | 4,200.0 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 4,400.0 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 4,100.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 3,800.0 | 2.68× faster |
| outer | 1,024 elements | 6,386.0 | 2,377.0 | 2.69× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,395.0 | 890.0 | 2.69× faster |
| round.decimals | 3 elements | 1,828.0 | 679.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,150.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 17,055.0 | 6,310.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.absolute | 3 elements, int64 | 244.3 | 89.9 | 2.72× faster |
| Output reuse: less equal | 8 × 3, float64 | 435.0 | 160.0 | 2.72× faster |
| Output reuse: greater | 8 × 3, float64 | 435.0 | 160.0 | 2.72× faster |
| 3D vector negation | pre-existing rows | 237.8 | 87.3 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,300.0 | 2.73× faster |
| sin out | 512 elements | 2,240.0 | 820.0 | 2.73× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 4,300.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,500.0 | 2.73× faster |
| multiply | 3 elements | 256.2 | 93.7 | 2.73× faster |
| array equiv | 3 elements | 1,027.0 | 374.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: right shift | 512 × 3, int64 | 825.0 | 300.0 | 2.75× faster |
| full like | 1,024 elements | 852.0 | 309.5 | 2.75× faster |
| squeeze | 1 × 3 | 235.5 | 85.5 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,500.0 | 2.76× faster |
| subtract | 3 elements | 255.7 | 92.7 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 4,200.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 4,200.0 | 2.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 5,900.0 | 2.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,450.0 | 4,500.0 | 2.77× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,020.0 | 730.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| ones | 1,024 elements | 778.0 | 280.9 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 660.0 | 2.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,650.0 | 4,200.0 | 2.77× faster |
| arctan2 | 1,024 elements | 8,440.4 | 3,039.9 | 2.78× faster |
| fliplr | 1,024 elements | 286.0 | 103.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| eye | 2 × 2 | 753.0 | 271.0 | 2.78× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 780.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,950.0 | 4,650.0 | 2.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| count nonzero | 3 elements | 220.5 | 79.0 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 650.0 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 750.0 | 2.80× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,175.0 | 1,490.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,050.0 | 4,300.0 | 2.80× faster |
| Array method: any | 3 elements | 763.0 | 272.0 | 2.81× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 1,800.0 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,650.0 | 1,300.0 | 2.81× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 990.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,150.0 | 4,300.0 | 2.83× faster |
| Output reuse: left shift | 512 × 3, int64 | 820.0 | 290.0 | 2.83× faster |
| 2D vector negation | pre-existing rows | 247.4 | 87.4 | 2.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 800.0 | 2.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 760.0 | 2.84× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 450.0 | 2.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,950.0 | 4,200.0 | 2.85× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,255.0 | 440.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: std | 512 × 3, float64 | 14,690.0 | 5,110.0 | 2.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| flip | 3 elements | 352.0 | 122.0 | 2.89× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 4,400.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 450.0 | 2.89× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 270.0 | 2.89× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 325.0 | 2.89× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,275.0 | 3,550.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 950.0 | 2.89× faster |
| flip | 1,024 elements | 347.5 | 120.0 | 2.90× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| sort | 3 elements, non-monotonic | 567.5 | 195.0 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,781.0 | 611.0 | 2.91× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,665.0 | 570.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 270.0 | 2.93× faster |
| 3D vector subtraction | pre-existing rows | 266.1 | 90.9 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 700.0 | 2.93× faster |
| 2D vector addition | pre-existing rows | 264.2 | 89.7 | 2.95× faster |
| Output reuse: positive | 512 × 3, float64 | 855.0 | 290.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,000.0 | 2.95× faster |
| intp | scalar 1,024 | 214.5 | 72.5 | 2.96× faster |
| 3D vector addition | pre-existing rows | 264.4 | 89.3 | 2.96× faster |
| intp | scalar 3 | 215.5 | 72.5 | 2.97× faster |
| trace | 32 × 32 | 759.5 | 255.5 | 2.97× faster |
| integer pow | 1,024 elements, int64 | 1,495.5 | 501.8 | 2.98× faster |
| logical xor | 1,024 elements | 904.9 | 302.7 | 2.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| integer operator.power | 1,024 elements, int64 | 1,509.6 | 503.1 | 3.00× faster |
| int64 | scalar 1,024 | 215.0 | 71.5 | 3.01× faster |
| divmod | 3 elements | 582.3 | 192.8 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| int64 | scalar 3 | 217.5 | 72.0 | 3.02× faster |
| normalize | 1,024 elements | 1,967.7 | 650.4 | 3.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 391.6 | 129.4 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,050.0 | 4,300.0 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 5,000.0 | 3.04× faster |
| all | 1,024 elements | 1,424.1 | 467.7 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| Array method: sum | 1,024 elements | 532.4 | 174.6 | 3.05× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.8 | 87.4 | 3.05× faster |
| array equal | 3 elements | 844.5 | 276.5 | 3.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 850.0 | 3.06× faster |
| Output reuse: right shift | 8 × 3, int64 | 520.0 | 170.0 | 3.06× faster |
| Output reuse: clip | 8 × 3, float64 | 1,470.0 | 480.0 | 3.06× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| trace | 1 × 3 | 753.0 | 243.5 | 3.09× faster |
| frombuffer.offset | 1,024 elements | 413.0 | 133.5 | 3.09× faster |
| 2D vector subtraction | pre-existing rows | 280.2 | 90.5 | 3.10× faster |
| frombuffer.offset | 3 elements | 413.5 | 133.5 | 3.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.9 | 433.8 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,150.0 | 5,200.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 170.0 | 3.12× faster |
| Arguments: interp period | 512 elements | 9,750.0 | 3,120.0 | 3.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,695.0 | 4,690.0 | 3.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 200.0 | 3.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,300.0 | 3.15× faster |
| Arguments: std correction | 512 × 3, float64 | 14,830.0 | 4,700.0 | 3.16× faster |
| stack | 1,024 elements | 1,889.4 | 597.9 | 3.16× faster |
| count nonzero | 1,024 elements | 508.0 | 160.5 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 720.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| isneginf | 1,024 elements | 1,109.5 | 350.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,900.0 | 4,700.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.4 | 87.6 | 3.18× faster |
| broadcast arrays | 1,024 elements | 912.5 | 286.5 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 4,800.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,040.0 | 4,710.0 | 3.19× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| random.randint | 1,024 elements | 8,810.0 | 2,750.0 | 3.20× faster |
| random.rand | 3 elements | 437.5 | 136.5 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,400.0 | 3.21× faster |
| integer power | 1,024 elements, int64 | 1,568.9 | 489.0 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 570.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 4,700.0 | 3.21× faster |
| fliplr | 3 elements | 286.0 | 89.0 | 3.21× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.0 | 4,600.0 | 3.23× faster |
| Output reuse: stack | 8 × 3, float64 | 1,780.0 | 550.0 | 3.24× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 2,340.0 | 3.24× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 290.0 | 3.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| positive | 1,024 elements | 614.8 | 189.1 | 3.25× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 380.0 | 3.26× faster |
| argmax | 1,024 elements | 1,056.0 | 323.5 | 3.26× faster |
| arange | 1,024 elements | 639.2 | 195.4 | 3.27× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 550.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,160.0 | 660.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 17,845.0 | 5,449.5 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| nanmin | 1,024 elements, finite/NaN | 2,014.5 | 614.5 | 3.28× faster |
| Output reuse: left shift | 8 × 3, int64 | 525.0 | 160.0 | 3.28× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,135.0 | 650.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| Output reuse: mean | 512 × 3, float64 | 5,910.0 | 1,790.0 | 3.30× faster |
| moveaxis | 1 × 3 | 2,004.0 | 605.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| flatnonzero | 3 elements | 768.5 | 232.0 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,230.0 | 370.0 | 3.32× faster |
| integer mod | 1,024 elements, int64 | 1,622.5 | 487.4 | 3.33× faster |
| Array protocol: iter | 3 int64 elements | 455.0 | 136.6 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| Array method: sum | 3 elements | 366.1 | 109.8 | 3.33× faster |
| matmul | 3 elements | 451.3 | 134.5 | 3.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,085.0 | 2,110.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,800.0 | 3.36× faster |
| integer remainder | 1,024 elements, int64 | 1,629.0 | 484.4 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 970.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,727.3 | 509.3 | 3.39× faster |
| moveaxis | 16 × 64 | 2,053.5 | 605.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Array method: prod | 1,024 elements | 1,688.5 | 495.0 | 3.41× faster |
| diff | 1,024 elements | 1,629.0 | 477.5 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| cumprod | 1,024 elements | 4,525.6 | 1,312.5 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| broadcast arrays | 3 elements | 959.5 | 278.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,900.0 | 550.0 | 3.45× faster |
| Array method: any | 1,024 elements | 965.0 | 278.5 | 3.46× faster |
| stack | 3 elements | 1,307.8 | 376.6 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,000.0 | 3.48× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 590.0 | 3.49× faster |
| identity | 32 × 32 | 1,465.5 | 419.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 300.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.0 | 1,750.0 | 3.51× faster |
| diff | 3 elements | 1,385.5 | 393.5 | 3.52× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 495.7 | 140.6 | 3.53× faster |
| Arguments: index range | 8 × 3, float64 | 1,500.0 | 425.0 | 3.53× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 600.0 | 3.53× faster |
| meshgrid | two 32-element vectors | 7,828.5 | 2,215.5 | 3.53× faster |
| log10 | 1,024 elements | 5,256.5 | 1,487.5 | 3.53× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| ix  | 1,024 elements | 1,688.1 | 474.7 | 3.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 610.0 | 3.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 800.0 | 3.56× faster |
| remainder | 1,024 elements | 5,113.9 | 1,433.9 | 3.57× faster |
| ones like | 1,024 elements | 1,024.5 | 287.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 290.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,795.0 | 500.0 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,000.0 | 3.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,055.0 | 570.0 | 3.61× faster |
| mod | 1,024 elements | 5,144.6 | 1,426.7 | 3.61× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,675.0 | 1,290.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| linalg.norm | 1,024 elements | 1,203.1 | 329.8 | 3.65× faster |
| ravel multi index | 3 elements | 622.0 | 170.0 | 3.66× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,125.0 | 580.0 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| in-place mod | 1,024 elements | 2,200.0 | 600.0 | 3.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.1 | 270.0 | 3.67× faster |
| Arguments: fromiter count | 512 Python integers | 7,340.0 | 2,000.0 | 3.67× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,745.0 | 1,290.0 | 3.68× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 529.1 | 143.8 | 3.68× faster |
| ix  | 3 elements | 1,704.0 | 462.0 | 3.69× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 230.0 | 3.70× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,430.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,000.0 | 3.70× faster |
| identity | 2 × 2 | 1,100.5 | 297.0 | 3.71× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 506.6 | 135.5 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.5 | 136.6 | 3.76× faster |
| fromiter | 1,024 elements | 13,526.5 | 3,598.0 | 3.76× faster |
| vecdot | 3 elements | 417.5 | 111.0 | 3.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,615.0 | 1,490.0 | 3.77× faster |
| 2D vector addition | indexed row, tuple as left operand | 514.5 | 136.4 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| integer operator.matmul | 3 elements, int64 | 456.9 | 120.6 | 3.79× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 950.0 | 3.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 215.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 516.1 | 135.1 | 3.82× faster |
| 3D vector addition | indexed row, tuple as left operand | 521.8 | 136.3 | 3.83× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.8 | 134.4 | 3.83× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.0 | 132.3 | 3.83× faster |
| broadcast shapes | 1,024 elements | 899.5 | 234.5 | 3.84× faster |
| rollaxis | 1 × 3 | 499.5 | 130.0 | 3.84× faster |
| integer true divide | 3 elements, int64 | 523.6 | 136.2 | 3.84× faster |
| 2D vector subtraction | existing row, tuple as left operand | 431.5 | 112.1 | 3.85× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,810.0 | 470.0 | 3.85× faster |
| linspace: dtype=int64 | 512 samples | 3,950.0 | 1,025.0 | 3.85× faster |
| Output reuse: var | 512 × 3, float64 | 14,185.0 | 3,680.0 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,890.0 | 490.0 | 3.86× faster |
| linspace: dtype=bool | 512 samples | 3,590.0 | 930.0 | 3.86× faster |
| 2D vector addition | indexed row, tuple as right operand | 522.7 | 135.4 | 3.86× faster |
| take | 3 elements | 704.0 | 182.0 | 3.87× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 790.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 270.0 | 3.89× faster |
| full | 3 elements | 477.0 | 122.5 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 190.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| isposinf | 1,024 elements | 1,369.0 | 351.0 | 3.90× faster |
| where | 1,024 elements | 1,060.4 | 271.8 | 3.90× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 529.3 | 135.5 | 3.91× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 530.5 | 135.7 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| degrees | 1,024 elements | 1,181.1 | 301.4 | 3.92× faster |
| rollaxis | 16 × 64 | 513.5 | 131.0 | 3.92× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.2 | 135.4 | 3.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 529.9 | 134.8 | 3.93× faster |
| squared distance | 1,024 elements | 1,261.3 | 319.8 | 3.94× faster |
| where | 3 elements | 495.3 | 125.5 | 3.95× faster |
| broadcast shapes | 3 elements | 922.0 | 233.5 | 3.95× faster |
| matmul | 1,024 elements | 885.5 | 224.1 | 3.95× faster |
| deg2rad | 1,024 elements | 1,184.3 | 299.6 | 3.95× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,965.0 | 1,760.0 | 3.96× faster |
| hstack | 1,024 elements | 1,371.0 | 346.1 | 3.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 444.6 | 112.2 | 3.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.4 | 111.4 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,000.0 | 4.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 900.0 | 4.00× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,840.0 | 460.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 380.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 530.0 | 4.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 426.7 | 106.4 | 4.01× faster |
| integer divide | 3 elements, int64 | 539.4 | 134.3 | 4.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 450.7 | 112.2 | 4.02× faster |
| Output reuse: amax | 512 × 3, float64 | 8,485.0 | 2,110.0 | 4.02× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 440.0 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 534.9 | 132.7 | 4.03× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 600.0 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as right operand | 428.1 | 106.0 | 4.04× faster |
| 3D vector addition | existing row, tuple as left operand | 452.5 | 112.0 | 4.04× faster |
| repeat | 1,024 elements | 1,844.5 | 456.5 | 4.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 18,600.0 | 4,600.0 | 4.04× faster |
| expand dims | 1,024 elements | 1,179.5 | 291.0 | 4.05× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,878.0 | 5,383.1 | 4.06× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 423.3 | 104.1 | 4.07× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,200.0 | 3,000.0 | 4.07× faster |
| 2D vector addition | existing row, tuple as right operand | 434.3 | 106.6 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 553.4 | 135.5 | 4.08× faster |
| 3D vector subtraction | existing row, tuple as left operand | 457.0 | 111.8 | 4.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| 2D vector addition | existing row, tuple as left operand | 436.2 | 106.2 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 900.0 | 4.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,550.0 | 1,350.0 | 4.11× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 1,060.0 | 4.11× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,060.0 | 1,230.0 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 850.0 | 4.12× faster |
| ptp | 1,024 elements | 1,559.5 | 377.5 | 4.13× faster |
| rad2deg | 1,024 elements | 1,180.5 | 285.4 | 4.14× faster |
| expand dims | 3 elements | 1,192.5 | 288.0 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,935.0 | 6,970.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.9 | 104.9 | 4.17× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,100.0 | 1,220.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,465.0 | 350.0 | 4.19× faster |
| radians | 1,024 elements | 1,251.1 | 298.8 | 4.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,750.0 | 2,800.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| operator.matmul | 3 elements | 433.0 | 103.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 2,900.0 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 446.2 | 105.9 | 4.21× faster |
| broadcast to | 1,024 elements | 1,599.0 | 379.5 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| full like | 3 elements | 611.5 | 145.0 | 4.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 3D vector addition | existing row, tuple as right operand | 449.0 | 106.0 | 4.24× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 420.0 | 4.24× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,750.0 | 2,300.0 | 4.24× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 850.0 | 200.0 | 4.25× faster |
| Arguments: var correction | 512 × 3, float64 | 14,295.0 | 3,360.0 | 4.25× faster |
| Array method: all | 3 elements | 616.7 | 144.9 | 4.26× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,495.0 | 6,930.0 | 4.26× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.0 | 340.0 | 4.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,525.0 | 3,390.0 | 4.28× faster |
| broadcast to | 3 elements | 1,645.5 | 384.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,330.0 | 310.0 | 4.29× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.8 | 102.9 | 4.29× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 1,000.0 | 4.30× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 453.6 | 105.2 | 4.31× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,770.0 | 410.0 | 4.32× faster |
| around | 1,024 elements | 899.5 | 208.0 | 4.32× faster |
| bincount | 1,024 elements | 1,270.5 | 293.5 | 4.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| clip | 1,024 elements | 1,648.5 | 379.4 | 4.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,485.0 | 3,325.0 | 4.36× faster |
| cumsum | 1,024 elements | 4,434.0 | 1,013.5 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| array split | 1,024 elements | 4,401.5 | 1,005.0 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| integer operator.true divide | 3 elements, int64 | 549.7 | 124.5 | 4.42× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,370.0 | 5,960.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| round | 1,024 elements | 841.9 | 190.0 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,290.0 | 290.0 | 4.45× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 550.0 | 4.45× faster |
| zeros like: dtype=bool | 8 elements | 805.0 | 180.0 | 4.47× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,990.0 | 890.0 | 4.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| array split | 3 elements | 3,843.5 | 852.5 | 4.51× faster |
| interp.unordered | 3 elements | 550.5 | 122.0 | 4.51× faster |
| interp | 3 elements | 546.0 | 121.0 | 4.51× faster |
| unique: return index | 512 elements | 8,670.0 | 1,920.0 | 4.52× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,100.0 | 4.52× faster |
| repeat | 3 elements | 637.5 | 140.5 | 4.54× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,270.0 | 500.0 | 4.54× faster |
| 2D vector cross product | pre-existing rows | 330.3 | 72.6 | 4.55× faster |
| meshgrid | two 3-element vectors | 7,457.5 | 1,637.5 | 4.55× faster |
| split | 1,024 elements | 4,911.5 | 1,077.0 | 4.56× faster |
| array | 1,024 elements | 18,508.0 | 4,054.1 | 4.57× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,835.0 | 620.0 | 4.57× faster |
| vecdot | 1,024 elements | 847.5 | 185.0 | 4.58× faster |
| Array protocol: iter | 1,024 int64 elements | 22,588.0 | 4,920.0 | 4.59× faster |
| linspace: endpoint=False | 512 samples | 2,860.0 | 620.0 | 4.61× faster |
| operator.matmul | 1,024 elements | 872.5 | 189.0 | 4.62× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 210.0 | 4.62× faster |
| dot | 3 elements | 356.5 | 77.1 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: stack | 512 × 3, float64 | 5,000.0 | 1,080.0 | 4.63× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,475.0 | 5,910.0 | 4.65× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,860.0 | 400.0 | 4.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 380.0 | 4.66× faster |
| 3D vector dot product | pre-existing rows | 345.2 | 74.1 | 4.66× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,840.0 | 820.0 | 4.68× faster |
| split | 3 elements | 4,377.0 | 932.5 | 4.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,045.0 | 435.0 | 4.70× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 170.0 | 4.71× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 380.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 180.0 | 4.72× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| Output reuse: take | 512 × 3, float64 | 2,155.0 | 450.0 | 4.79× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,660.0 | 970.0 | 4.80× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,245.0 | 880.0 | 4.82× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| 2D vector dot product | pre-existing rows | 353.1 | 73.1 | 4.83× faster |
| interp | 1,024 elements | 3,358.0 | 694.0 | 4.84× faster |
| distance | 1,024 elements | 1,789.7 | 369.6 | 4.84× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,550.0 | 320.0 | 4.84× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,200.0 | 2,300.0 | 4.87× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,850.0 | 1,200.0 | 4.88× faster |
| Array method: mean | 1,024 elements | 1,562.5 | 320.5 | 4.88× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,900.0 | 4.89× faster |
| prod | 1,024 elements | 2,211.0 | 451.0 | 4.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,100.0 | 4.91× faster |
| dot | 1,024 elements | 789.7 | 160.1 | 4.93× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,885.0 | 380.0 | 4.96× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Output reuse: round | 8 × 3, float64 | 800.0 | 160.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,800.0 | 5.00× faster |
| inner | 3 elements | 455.0 | 91.0 | 5.00× faster |
| argwhere | 1,024 elements | 3,688.2 | 733.2 | 5.03× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,950.0 | 980.0 | 5.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,550.0 | 900.0 | 5.06× faster |
| inner | 1,024 elements | 889.0 | 175.5 | 5.07× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,465.0 | 480.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| determinant | 32 × 32 | 6,439.4 | 1,249.9 | 5.15× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,275.0 | 440.0 | 5.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,680.0 | 900.0 | 5.20× faster |
| nonzero | 1,024 elements | 2,279.5 | 437.5 | 5.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 190.0 | 5.21× faster |
| Output reuse: logical xor | 8 × 3, float64 | 990.0 | 190.0 | 5.21× faster |
| squared length | 3 elements | 388.9 | 74.6 | 5.21× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,890.0 | 1,320.0 | 5.22× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 450.0 | 5.22× faster |
| squared length | 1,024 elements | 818.0 | 156.4 | 5.23× faster |
| zeros like: dtype=float | 512 elements | 995.0 | 190.0 | 5.24× faster |
| linalg.det | 32 × 32 | 6,310.4 | 1,203.8 | 5.24× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,200.5 | 5.27× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D vector squared length | pre-existing rows | 392.7 | 73.9 | 5.31× faster |
| amax | 1,024 elements | 1,056.9 | 198.6 | 5.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 7,100.0 | 1,300.0 | 5.46× faster |
| flatnonzero | 1,024 elements | 2,730.5 | 499.5 | 5.47× faster |
| amin | 1,024 elements | 1,022.8 | 186.2 | 5.49× faster |
| diagflat | 32 elements | 2,558.5 | 464.0 | 5.51× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,600.0 | 290.0 | 5.52× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,660.0 | 480.0 | 5.54× faster |
| 3D vector squared length | pre-existing rows | 395.6 | 71.3 | 5.55× faster |
| argmin | 1,024 elements | 1,051.5 | 189.5 | 5.55× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 590.0 | 5.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,690.0 | 660.0 | 5.59× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| Array protocol: contains | 1,024 int64 elements | 1,226.7 | 217.2 | 5.65× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 450.0 | 5.69× faster |
| Array method: mean | 3 elements | 1,459.0 | 256.0 | 5.70× faster |
| Output reuse: prod | 8 × 3, float64 | 1,265.0 | 220.0 | 5.75× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Output reuse: amin | 512 × 3, float64 | 8,510.0 | 1,480.0 | 5.75× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 320.0 | 5.81× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| ravel multi index | 1,024 elements | 3,762.0 | 643.0 | 5.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 800.0 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| isclose | 1,024 elements | 10,363.5 | 1,759.5 | 5.89× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,870.0 | 315.0 | 5.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 800.0 | 5.94× faster |
| Arguments: unique options | 512 elements | 16,660.0 | 2,780.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,900.0 | 6.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 215.0 | 6.00× faster |
| Output reuse: take | 8 × 3, float64 | 1,140.0 | 190.0 | 6.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,325.0 | 220.0 | 6.02× faster |
| around | 3 elements | 736.0 | 122.0 | 6.03× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,075.0 | 1,670.0 | 6.03× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,325.0 | 1,710.0 | 6.04× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,140.0 | 520.0 | 6.04× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,025.0 | 2,815.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| Output reuse: amin | 8 × 3, float64 | 1,395.0 | 230.0 | 6.07× faster |
| Output reuse: isneginf | 8 × 3, float64 | 910.0 | 150.0 | 6.07× faster |
| argmin | 3 elements | 776.5 | 127.0 | 6.11× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,880.0 | 470.0 | 6.13× faster |
| hstack | 3 elements | 924.7 | 150.9 | 6.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,135.0 | 1,650.0 | 6.14× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,800.0 | 6.17× faster |
| zeros like | 1,024 elements | 909.7 | 147.4 | 6.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| argmax | 3 elements | 783.5 | 126.0 | 6.22× faster |
| ones | 3 elements | 547.9 | 87.4 | 6.27× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,810.0 | 445.0 | 6.31× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,275.0 | 200.0 | 6.38× faster |
| outer | 3 elements | 1,100.0 | 172.5 | 6.38× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,745.0 | 430.0 | 6.38× faster |
| diagflat | 3 elements | 2,299.0 | 355.0 | 6.48× faster |
| random.uniform | 3 elements | 1,157.0 | 177.5 | 6.52× faster |
| sum | 1,024 elements | 1,180.7 | 181.1 | 6.52× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 1,900.0 | 6.53× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,265.0 | 1,110.0 | 6.55× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 260.0 | 6.58× faster |
| searchsorted | 3 elements | 677.5 | 103.0 | 6.58× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,415.0 | 820.0 | 6.60× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,060.0 | 310.0 | 6.65× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,495.0 | 2,330.0 | 6.65× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,800.0 | 6.67× faster |
| ones like | 3 elements | 790.0 | 118.5 | 6.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| tile | 1,024 elements | 2,231.5 | 331.0 | 6.74× faster |
| argsort | 3 elements, non-monotonic | 922.5 | 136.5 | 6.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| linspace | 1,024 elements | 3,173.7 | 465.6 | 6.82× faster |
| ptp | 3 elements | 1,372.0 | 200.0 | 6.86× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,830.0 | 410.0 | 6.90× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 160.0 | 6.94× faster |
| unique: return index | 8 elements | 2,860.0 | 410.0 | 6.98× faster |
| allclose | 1,024 elements | 11,484.5 | 1,646.0 | 6.98× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,100.0 | 7.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| round | 3 elements | 661.7 | 93.1 | 7.11× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| linspace: dtype=int64 | 8 samples | 3,285.0 | 460.0 | 7.14× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,700.0 | 7.18× faster |
| any | 3 elements | 1,202.5 | 167.5 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: dtype=float64 | 8 samples | 2,860.0 | 395.0 | 7.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.0 | 1,000.0 | 7.25× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,450.0 | 200.0 | 7.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 950.0 | 7.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| interp.unordered | 1,024 elements | 47,972.5 | 6,556.5 | 7.32× faster |
| cumsum | 3 elements | 1,010.0 | 137.5 | 7.35× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,105.0 | 150.0 | 7.37× faster |
| isneginf | 3 elements | 817.5 | 110.5 | 7.40× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 240.0 | 7.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 1,600.0 | 7.47× faster |
| linspace: dtype=bool | 8 samples | 3,070.0 | 410.0 | 7.49× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,165.0 | 3,440.0 | 7.61× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,090.0 | 3,420.0 | 7.63× faster |
| prod | 3 elements | 950.5 | 124.5 | 7.63× faster |
| zeros like | 3 elements | 677.3 | 88.5 | 7.65× faster |
| nansum | 1,024 elements, finite/NaN | 4,342.5 | 564.0 | 7.70× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 345.0 | 7.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,805.0 | 3,580.0 | 7.77× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 315.0 | 7.78× faster |
| 2D vector squared distance | pre-existing rows | 609.3 | 77.9 | 7.82× faster |
| 3D vector squared distance | pre-existing rows | 608.8 | 77.6 | 7.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,215.0 | 3,440.0 | 7.91× faster |
| indices | 2 × 2 | 1,690.5 | 212.5 | 7.96× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,460.0 | 3,440.0 | 7.98× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 415.0 | 8.02× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,605.0 | 3,405.0 | 8.11× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,755.0 | 3,420.0 | 8.12× faster |
| Arguments: interp period | 8 elements | 5,855.0 | 720.0 | 8.13× faster |
| any | 1,024 elements | 1,350.5 | 166.0 | 8.14× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,290.0 | 3,470.0 | 8.15× faster |
| mean | 1,024 elements | 1,828.5 | 222.0 | 8.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| squared distance | 3 elements | 612.4 | 74.1 | 8.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,650.0 | 800.0 | 8.31× faster |
| interp.periodic | 3 elements | 5,537.5 | 663.5 | 8.35× faster |
| sum | 3 elements | 945.2 | 112.5 | 8.40× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,870.0 | 220.0 | 8.50× faster |
| amax | 3 elements | 917.4 | 107.3 | 8.55× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,460.0 | 170.0 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| var | 1,024 elements | 5,521.5 | 633.5 | 8.72× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,425.0 | 1,540.0 | 8.72× faster |
| cumprod | 3 elements | 1,019.4 | 116.6 | 8.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 210.0 | 8.76× faster |
| std | 1,024 elements | 5,894.0 | 670.5 | 8.79× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,050.0 | 800.0 | 8.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 260.0 | 8.96× faster |
| roll | 1,024 elements | 4,565.0 | 508.5 | 8.98× faster |
| amin | 3 elements | 957.2 | 105.4 | 9.08× faster |
| cross | 1,024 × 3 | 16,473.0 | 1,803.7 | 9.13× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 535.0 | 9.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 650.0 | 9.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| fabs | 1,024 elements | 2,134.5 | 229.0 | 9.32× faster |
| 3D vector length (norm) | pre-existing rows | 753.6 | 80.4 | 9.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 800.0 | 9.38× faster |
| linalg.norm | 3 elements | 758.9 | 80.8 | 9.39× faster |
| isposinf | 3 elements | 1,053.5 | 111.5 | 9.45× faster |
| 2D vector length (norm) | pre-existing rows | 762.0 | 80.4 | 9.48× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,620.0 | 170.0 | 9.53× faster |
| Output reuse: mean | 8 × 3, float64 | 2,335.0 | 240.0 | 9.73× faster |
| sin | 1,024 elements | 3,977.3 | 408.7 | 9.73× faster |
| 3D vector distance | pre-existing rows | 1,060.8 | 108.3 | 9.80× faster |
| cos | 1,024 elements | 4,208.5 | 428.7 | 9.82× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 650.0 | 9.85× faster |
| clip | 3 elements | 1,394.0 | 141.2 | 9.87× faster |
| tan | 1,024 elements | 4,344.1 | 429.8 | 10.11× faster |
| distance | 3 elements | 1,054.0 | 104.1 | 10.12× faster |
| 2D vector distance | pre-existing rows | 1,105.9 | 107.6 | 10.28× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 600.0 | 10.33× faster |
| all | 3 elements | 1,189.0 | 114.9 | 10.35× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,250.0 | 600.0 | 10.42× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 190.0 | 10.47× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 290.0 | 10.59× faster |
| mean | 3 elements | 1,670.0 | 157.5 | 10.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,717.0 | 1,834.0 | 10.75× faster |
| nansum | 3 elements, finite/NaN | 2,377.0 | 221.0 | 10.76× faster |
| Output reuse: all | 512 × 3, float64 | 5,360.0 | 495.0 | 10.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,435.0 | 760.0 | 11.10× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,725.5 | 1,635.5 | 11.45× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 240.0 | 11.46× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 600.0 | 11.58× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,305.0 | 1,030.0 | 11.95× faster |
| Output reuse: var | 8 × 3, float64 | 5,525.0 | 460.0 | 12.01× faster |
| Output reuse: std | 8 × 3, float64 | 5,810.0 | 480.0 | 12.10× faster |
| normalize | 3 elements | 1,168.3 | 93.7 | 12.47× faster |
| random.randint | 3 elements | 2,743.5 | 220.0 | 12.47× faster |
| determinant | 3 × 3 | 1,512.6 | 118.0 | 12.82× faster |
| linalg.det | 3 × 3 | 1,511.7 | 117.1 | 12.91× faster |
| roll | 3 elements | 4,213.5 | 324.0 | 13.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,535.0 | 2,090.0 | 13.17× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,560.0 | 2,090.0 | 13.19× faster |
| 3D vector normalization | pre-existing rows | 1,191.7 | 90.0 | 13.24× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,230.0 | 2,125.0 | 13.28× faster |
| linspace | 3 elements | 2,548.6 | 190.4 | 13.39× faster |
| 2D vector normalization | pre-existing rows | 1,212.5 | 89.4 | 13.56× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,865.0 | 2,050.0 | 13.59× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,955.0 | 2,050.0 | 13.64× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,490.0 | 2,210.0 | 13.80× faster |
| tile | 3 elements | 2,011.0 | 144.0 | 13.97× faster |
| unique: return counts | 8 elements | 5,180.0 | 370.0 | 14.00× faster |
| argwhere | 3 elements | 1,546.6 | 108.4 | 14.27× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,630.0 | 2,130.0 | 14.38× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,845.0 | 2,100.0 | 14.69× faster |
| nanmax | 3 elements, finite/NaN | 1,664.0 | 112.0 | 14.86× faster |
| Arguments: unique equal nan | 8 elements | 5,300.0 | 355.0 | 14.93× faster |
| Array protocol: contains | 3 int64 elements | 991.4 | 66.3 | 14.95× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,695.0 | 510.0 | 15.09× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,760.0 | 580.0 | 15.10× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,450.0 | 360.0 | 15.14× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,890.0 | 520.0 | 15.17× faster |
| Arguments: var correction | 8 × 3, float64 | 5,380.0 | 345.0 | 15.59× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,915.0 | 1,640.0 | 15.80× faster |
| nanmin | 3 elements, finite/NaN | 1,715.0 | 108.0 | 15.88× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,750.0 | 360.0 | 15.97× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,550.0 | 1,630.0 | 16.29× faster |
| Arguments: unique options | 8 elements | 8,910.0 | 540.0 | 16.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,040.0 | 1,560.0 | 16.69× faster |
| Arguments: std correction | 8 × 3, float64 | 5,605.0 | 330.0 | 16.98× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,995.0 | 1,630.0 | 17.17× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,930.0 | 340.0 | 17.44× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,670.0 | 310.0 | 18.29× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,180.0 | 840.0 | 19.26× faster |
| unique | 1,024 elements | 8,236.8 | 426.7 | 19.30× faster |
| unique | 3 elements | 4,900.0 | 205.1 | 23.89× faster |
| unique: axis=0, return counts | 512 × 2 | 137,400.0 | 4,290.0 | 32.03× faster |
| isclose | 3 elements | 8,509.0 | 265.0 | 32.11× faster |
| std | 3 elements | 5,134.0 | 158.0 | 32.49× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,965.0 | 670.0 | 32.78× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,440.0 | 620.0 | 32.97× faster |
| unique: axis=0, return index | 8 × 2 | 16,070.0 | 470.0 | 34.19× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,370.0 | 4,445.0 | 35.18× faster |
| unique: axis=0, return index | 512 × 2 | 140,670.0 | 3,840.0 | 36.63× faster |
| unique: axis=0, return counts | 8 × 2 | 18,310.0 | 480.0 | 38.15× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 204,300.0 | 5,000.0 | 40.86× faster |
| var | 3 elements | 4,792.0 | 116.5 | 41.13× faster |
| allclose | 3 elements | 9,517.5 | 151.0 | 63.03× faster |
| 3D vector cross product | pre-existing rows | 11,085.0 | 92.2 | 120.23× faster |
| Array protocol: repr | 3 int64 elements | 12,979.0 | 105.7 | 122.79× faster |
| cross | 3 elements | 11,706.5 | 93.8 | 124.80× faster |
| coplanar | 4 points | 13,476.5 | 53.0 | 254.27× faster |
| coplanar | 1,024 points | 694,579.6 | 980.0 | 708.75× faster |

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
