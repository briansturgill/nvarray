# nvarray full benchmark (aarch64, linux)

**2026-12-16 14:55 MST** · **4022 benchmark measurements** · **2011 NumPy comparisons**

nvarray faster than NumPy: **2006/2011**
Median nvarray vs NumPy: **2.76× faster** · Average nvarray vs NumPy: **4.34× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 71.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 70.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 69.0 | 71.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.5 | 71.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.8 | 54.3 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 55.4 | 54.1 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,360.0 | 86,248.5 | 1.04× faster |
| Array method: tolist | 1,024 elements | 15,953.0 | 15,108.5 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 220.6 | 208.2 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolist | 3 elements | 135.2 | 126.0 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,261.0 | 73,312.5 | 1.08× faster |
| Array method: transpose | 1,024 elements | 191.5 | 173.5 | 1.10× faster |
| Array method: tobytes | 3 elements | 95.9 | 86.7 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,751.0 | 65,961.5 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 244.0 | 218.0 | 1.12× faster |
| Array method: reshape | 1,024 elements | 166.9 | 148.5 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 269.0 | 236.1 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,245.5 | 51,878.5 | 1.16× faster |
| Array method: transpose | 3 elements | 192.0 | 165.0 | 1.16× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 150.5 | 125.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,272.0 | 1,049.6 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,368.4 | 1,111.4 | 1.23× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 640.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 112.8 | 88.9 | 1.27× faster |
| zeros | 1,024 elements | 200.2 | 157.5 | 1.27× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: ravel | 3 elements | 119.5 | 89.0 | 1.34× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,070.0 | 9,720.0 | 1.34× faster |
| Array method: reshape | 3 elements | 167.0 | 123.9 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,010.0 | 9,525.1 | 1.37× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,615.0 | 1,148.5 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 600.0 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| empty | 1,024 elements | 149.5 | 104.2 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| random.seed | seed value | 1,378.0 | 951.5 | 1.45× faster |
| sqrt | 1,024 elements | 578.2 | 398.0 | 1.45× faster |
| nvarray | 1,024 elements | 206.8 | 142.3 | 1.45× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,778.9 | 1,897.9 | 1.46× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,030.0 | 9,520.0 | 1.47× faster |
| empty | 3 elements | 124.9 | 84.6 | 1.48× faster |
| nvarray | 3 elements | 132.0 | 89.3 | 1.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| integer less | 1,024 elements, int64 | 395.8 | 262.8 | 1.51× faster |
| multiply | 1,024 elements | 459.9 | 304.2 | 1.51× faster |
| float64 | scalar 3 | 124.0 | 82.0 | 1.51× faster |
| arctan | 1,024 elements | 3,398.5 | 2,227.5 | 1.53× faster |
| iterable | 3 elements | 111.5 | 73.0 | 1.53× faster |
| float64 | scalar 1,024 | 124.0 | 81.0 | 1.53× faster |
| iterable | 1,024 elements | 112.0 | 73.0 | 1.53× faster |
| array | 3 elements | 216.6 | 139.5 | 1.55× faster |
| zeros | 3 elements | 133.7 | 86.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,170.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 394.1 | 249.7 | 1.58× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,132.0 | 7,044.0 | 1.58× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,125.0 | 7,035.5 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 3,690.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 950.0 | 600.0 | 1.58× faster |
| integer operator.greater equal | 1,024 elements, int64 | 414.4 | 261.5 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| random.rand | 1,024 elements | 3,926.0 | 2,474.5 | 1.59× faster |
| sqrt out | 512 elements | 500.0 | 315.0 | 1.59× faster |
| less equal | 1,024 elements | 401.7 | 251.5 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 400.0 | 1.60× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,160.0 | 3,840.0 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 467.7 | 291.3 | 1.61× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 9,200.0 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.0 | 5,900.0 | 1.61× faster |
| mod | 3 elements | 249.1 | 154.6 | 1.61× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,084.5 | 3,762.5 | 1.62× faster |
| isinf | 1,024 elements | 366.5 | 225.5 | 1.63× faster |
| Array method: all | 1,024 elements | 781.7 | 479.9 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| equal | 1,024 elements | 426.3 | 260.9 | 1.63× faster |
| isnan | 1,024 elements | 368.0 | 225.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,850.0 | 1.64× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,900.0 | 1.64× faster |
| less | 1,024 elements | 408.8 | 248.6 | 1.64× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 850.0 | 1.65× faster |
| integer greater equal | 1,024 elements, int64 | 432.6 | 262.6 | 1.65× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| integer operator.greater | 1,024 elements, int64 | 414.0 | 250.8 | 1.65× faster |
| integer greater | 1,024 elements, int64 | 416.3 | 252.0 | 1.65× faster |
| integer equal | 1,024 elements, int64 | 411.8 | 249.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,600.0 | 5,800.0 | 1.66× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| trunc | 3 elements | 242.5 | 146.5 | 1.66× faster |
| Array method: copy | 1,024 elements | 317.4 | 191.3 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 501.0 | 301.2 | 1.66× faster |
| integer multiply | 1,024 elements, int64 | 643.4 | 386.8 | 1.66× faster |
| radians | 3 elements | 212.6 | 127.8 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| greater equal | 1,024 elements | 424.8 | 254.5 | 1.67× faster |
| fabs | 3 elements | 236.5 | 141.5 | 1.67× faster |
| deg2rad | 3 elements | 213.3 | 127.6 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,850.0 | 2,900.0 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 418.0 | 249.8 | 1.67× faster |
| bitwise and | 1,024 elements | 492.5 | 294.2 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 2,455.2 | 1,464.7 | 1.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 6,280.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| fromiter | 3 elements | 414.5 | 246.0 | 1.68× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 480.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 422.8 | 249.9 | 1.69× faster |
| arcsinh | 1,024 elements | 7,247.0 | 4,282.5 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| greater | 1,024 elements | 422.7 | 248.8 | 1.70× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Array method: flatten | 1,024 elements | 340.8 | 199.9 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| Array method: copy | 3 elements | 170.4 | 99.6 | 1.71× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 3,400.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 360.0 | 210.0 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 503.0 | 293.2 | 1.72× faster |
| floor divide | 1,024 elements | 5,061.9 | 2,946.7 | 1.72× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| logical or | 1,024 elements | 744.1 | 432.4 | 1.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 550.0 | 1.73× faster |
| integer not equal | 1,024 elements, int64 | 430.6 | 249.0 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,550.0 | 1.73× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 710.0 | 1.73× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,650.0 | 1.74× faster |
| remainder | 3 elements | 250.2 | 143.8 | 1.74× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,600.0 | 5,500.0 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 492.7 | 281.7 | 1.75× faster |
| bitwise or | 1,024 elements | 488.0 | 278.9 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| divide | 3 elements | 237.4 | 135.3 | 1.75× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 535.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,250.0 | 1.76× faster |
| Array method: flatten | 3 elements | 175.7 | 99.8 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| integer operator.less | 1,024 elements, int64 | 440.8 | 250.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| concatenate | 1,024 elements | 699.5 | 394.5 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 550.0 | 310.0 | 1.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,920.0 | 1,080.0 | 1.78× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 450.0 | 1.78× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 270.0 | 1.78× faster |
| bitwise xor | 1,024 elements | 502.7 | 282.1 | 1.78× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 688.5 | 385.5 | 1.79× faster |
| trunc | 1,024 elements | 400.0 | 223.5 | 1.79× faster |
| arcsinh | 3 elements | 265.0 | 148.0 | 1.79× faster |
| integer multiply | 3 elements, int64 | 240.3 | 134.1 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 390.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| ndim | 1,024 elements | 159.5 | 88.5 | 1.80× faster |
| integer operator.not equal | 1,024 elements, int64 | 476.9 | 264.2 | 1.81× faster |
| operator.xor | 1,024 elements | 511.2 | 282.3 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| sinh | 3 elements | 253.0 | 139.5 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 5,400.0 | 1.81× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| ndim | 3 elements | 162.0 | 89.0 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| true divide | 1,024 elements | 465.3 | 255.1 | 1.82× faster |
| divide | 1,024 elements | 479.2 | 262.4 | 1.83× faster |
| unique: return counts | 512 elements | 7,155.0 | 3,910.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 5,400.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,166.8 | 2,269.2 | 1.84× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,345.0 | 730.0 | 1.84× faster |
| Output reuse: invert | 8 × 3, int64 | 295.0 | 160.0 | 1.84× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,400.0 | 1.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,400.0 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| degrees | 3 elements | 223.0 | 120.1 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 421.0 | 226.7 | 1.86× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| not equal | 1,024 elements | 463.0 | 249.1 | 1.86× faster |
| integer add | 3 elements, int64 | 243.8 | 131.1 | 1.86× faster |
| integer operator.multiply | 1,024 elements, int64 | 667.6 | 358.8 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| add | 1,024 elements | 428.2 | 229.7 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 820.0 | 1.87× faster |
| logical not | 1,024 elements | 669.5 | 358.1 | 1.87× faster |
| true divide | 3 elements | 236.3 | 126.3 | 1.87× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 475.0 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| fmin | 1,024 elements | 456.5 | 243.0 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,250.0 | 1.88× faster |
| fmax | 1,024 elements | 456.0 | 242.5 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| exp | 1,024 elements | 3,368.5 | 1,788.5 | 1.88× faster |
| copy | 1,024 elements | 454.0 | 241.0 | 1.88× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 960.0 | 1.89× faster |
| subtract | 1,024 elements | 433.7 | 229.8 | 1.89× faster |
| log1p | 3 elements | 256.0 | 135.5 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 3,885.0 | 1.89× faster |
| logical and | 1,024 elements | 790.1 | 418.1 | 1.89× faster |
| integer minimum | 1,024 elements, int64 | 430.3 | 227.6 | 1.89× faster |
| arcsin | 3 elements | 254.5 | 134.5 | 1.89× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 190.0 | 1.89× faster |
| empty like | 3 elements | 209.5 | 110.5 | 1.90× faster |
| arctan | 3 elements | 248.5 | 131.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 210.0 | 1.90× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Output reuse: isnan | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| floor divide | 3 elements | 249.7 | 130.9 | 1.91× faster |
| Arguments: take clip | 512 × 3, float64 | 1,890.0 | 990.0 | 1.91× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 1,700.0 | 1.91× faster |
| frombuffer.writable | 1,024 elements | 188.5 | 98.5 | 1.91× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 360.0 | 1.92× faster |
| log10 | 3 elements | 260.0 | 135.5 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| random.uniform | 1,024 elements | 4,864.0 | 2,523.5 | 1.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| Output reuse: sign | 512 × 3, float64 | 965.0 | 500.0 | 1.93× faster |
| concatenate | 3 elements | 408.5 | 211.5 | 1.93× faster |
| expm1 | 3 elements | 258.0 | 133.5 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| maximum | 1,024 elements | 428.1 | 220.2 | 1.94× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 270.0 | 1.94× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| arctan2 | 3 elements | 256.6 | 131.5 | 1.95× faster |
| log2 | 3 elements | 250.0 | 128.0 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,700.0 | 1.96× faster |
| frombuffer.writable | 3 elements | 191.5 | 97.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 320.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,600.0 | 1.97× faster |
| fmin.different | 1,024 elements | 422.5 | 213.5 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 570.0 | 1.98× faster |
| Array method: astype | 3 elements | 219.3 | 110.6 | 1.98× faster |
| log1p | 1,024 elements | 5,265.5 | 2,648.5 | 1.99× faster |
| log | 3 elements | 254.5 | 128.0 | 1.99× faster |
| minimum | 1,024 elements | 430.9 | 216.7 | 1.99× faster |
| square | 1,024 elements | 404.0 | 203.0 | 1.99× faster |
| rad2deg | 3 elements | 227.1 | 113.7 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 140.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 200.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,920.0 | 2.00× faster |
| Output reuse: fmax | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: greater | 512 × 3, float64 | 640.0 | 320.0 | 2.00× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 315.0 | 2.00× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 395.0 | 2.00× faster |
| squeeze | 1 × 16 × 64 | 236.0 | 118.0 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 395.5 | 197.5 | 2.00× faster |
| rint | 1,024 elements | 380.5 | 190.0 | 2.00× faster |
| isfinite | 1,024 elements | 355.5 | 177.5 | 2.00× faster |
| operator.divmod | 3 elements | 566.1 | 282.6 | 2.00× faster |
| exp | 3 elements | 258.5 | 129.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 795.0 | 395.0 | 2.01× faster |
| integer negative | 1,024 elements, int64 | 373.5 | 185.3 | 2.02× faster |
| column stack | 1,024 elements | 1,694.5 | 839.5 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,800.0 | 2.02× faster |
| expm1 | 1,024 elements | 4,098.5 | 2,029.0 | 2.02× faster |
| right shift | 3 elements | 240.6 | 119.1 | 2.02× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,000.0 | 2.02× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| Array method: min | 1,024 elements | 459.9 | 225.2 | 2.04× faster |
| rint | 3 elements | 228.0 | 111.5 | 2.04× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 215.0 | 2.05× faster |
| integer subtract | 3 elements, int64 | 255.3 | 124.5 | 2.05× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| Array method: max | 1,024 elements | 459.1 | 223.8 | 2.05× faster |
| empty like | 1,024 elements | 236.0 | 115.0 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| logical or | 3 elements | 247.5 | 120.5 | 2.05× faster |
| signbit | 1,024 elements | 333.0 | 162.0 | 2.06× faster |
| where(condition): 1d | 8 elements | 330.0 | 160.0 | 2.06× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| logical and | 3 elements | 247.0 | 119.6 | 2.07× faster |
| ceil | 1,024 elements | 358.4 | 173.5 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| integer power | 3 elements, int64 | 240.5 | 116.3 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 3,819.3 | 1,846.2 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| integer pow | 3 elements, int64 | 253.2 | 121.9 | 2.08× faster |
| sign | 1,024 elements | 698.3 | 335.5 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,270.0 | 1,090.0 | 2.08× faster |
| integer minimum | 3 elements, int64 | 240.6 | 115.5 | 2.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| integer equal | 3 elements, int64 | 240.3 | 115.3 | 2.08× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,045.0 | 500.0 | 2.09× faster |
| integer not equal | 3 elements, int64 | 241.2 | 115.4 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| bitwise xor | 3 elements | 252.4 | 120.7 | 2.09× faster |
| copy | 3 elements | 309.5 | 148.0 | 2.09× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 430.0 | 2.09× faster |
| 2D vector component-wise division | pre-existing rows | 260.1 | 124.2 | 2.09× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| bitwise or | 3 elements | 240.8 | 114.9 | 2.10× faster |
| logical xor | 3 elements | 254.3 | 121.3 | 2.10× faster |
| integer operator.negative | 1,024 elements, int64 | 383.0 | 182.6 | 2.10× faster |
| 3D vector component-wise division | pre-existing rows | 259.6 | 123.7 | 2.10× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,630.0 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| negative | 1,024 elements | 367.0 | 174.2 | 2.11× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 765.5 | 363.0 | 2.11× faster |
| signbit | 3 elements | 237.5 | 112.5 | 2.11× faster |
| sin | 3 elements | 218.5 | 103.4 | 2.11× faster |
| integer divmod | 3 elements, int64 | 567.1 | 268.1 | 2.12× faster |
| left shift | 1,024 elements | 514.1 | 243.0 | 2.12× faster |
| square | 3 elements | 236.0 | 111.5 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 3,400.0 | 2.12× faster |
| greater equal | 3 elements | 248.4 | 116.6 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| floor | 1,024 elements | 370.4 | 173.5 | 2.13× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 220.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| integer operator.add | 3 elements, int64 | 283.6 | 132.3 | 2.14× faster |
| isscalar | 1,024 elements | 535.0 | 249.5 | 2.14× faster |
| bitwise and | 3 elements | 241.9 | 112.7 | 2.15× faster |
| isinf | 3 elements | 244.0 | 113.5 | 2.15× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| abs | 1,024 elements | 367.4 | 170.6 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 320.0 | 2.16× faster |
| integer operator.multiply | 3 elements, int64 | 262.3 | 121.6 | 2.16× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| isfinite | 3 elements | 244.0 | 113.0 | 2.16× faster |
| isscalar | 3 elements | 528.0 | 244.5 | 2.16× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,250.0 | 2.16× faster |
| integer less | 3 elements, int64 | 240.1 | 111.1 | 2.16× faster |
| size | 3 elements | 199.0 | 92.0 | 2.16× faster |
| cos | 3 elements | 219.1 | 101.2 | 2.17× faster |
| left shift | 3 elements | 254.3 | 117.4 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| hypot | 3 elements | 249.6 | 115.2 | 2.17× faster |
| size | 1,024 elements | 199.5 | 92.0 | 2.17× faster |
| integer maximum | 3 elements, int64 | 239.3 | 110.3 | 2.17× faster |
| arccos | 3 elements | 219.0 | 100.7 | 2.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 550.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,100.0 | 2.18× faster |
| Output reuse: log10 | 8 × 3, float64 | 415.0 | 190.0 | 2.18× faster |
| minimum | 3 elements | 245.0 | 112.1 | 2.19× faster |
| isnan | 3 elements | 246.0 | 112.5 | 2.19× faster |
| integer mod | 3 elements, int64 | 240.6 | 110.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 252.7 | 115.5 | 2.19× faster |
| greater | 3 elements | 255.4 | 116.7 | 2.19× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 265.0 | 2.19× faster |
| absolute | 1,024 elements | 395.5 | 180.6 | 2.19× faster |
| integer less equal | 3 elements, int64 | 255.5 | 116.6 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 4,700.0 | 2.19× faster |
| copysign | 1,024 elements | 707.0 | 322.0 | 2.20× faster |
| integer operator.subtract | 3 elements, int64 | 265.7 | 121.0 | 2.20× faster |
| less equal | 3 elements | 260.9 | 118.7 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| interp.periodic | 1,024 elements | 25,193.5 | 11,446.0 | 2.20× faster |
| integer add | 1,024 elements, int64 | 475.4 | 215.9 | 2.20× faster |
| integer greater | 3 elements, int64 | 241.9 | 109.0 | 2.22× faster |
| equal | 3 elements | 259.3 | 116.6 | 2.22× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 2,790.0 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,100.0 | 2.23× faster |
| arcsin | 1,024 elements | 4,318.0 | 1,938.0 | 2.23× faster |
| not equal | 3 elements | 259.8 | 116.5 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,300.0 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,900.0 | 2.24× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,117.0 | 942.5 | 2.25× faster |
| copysign | 3 elements | 258.5 | 115.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Array method: astype | 1,024 elements | 473.9 | 210.4 | 2.25× faster |
| atleast 1d | 3 elements | 205.0 | 91.0 | 2.25× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,435.0 | 2,850.0 | 2.26× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,525.0 | 675.0 | 2.26× faster |
| integer negative | 3 elements, int64 | 214.5 | 94.8 | 2.26× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,250.0 | 550.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 437.4 | 192.4 | 2.27× faster |
| integer remainder | 3 elements, int64 | 250.6 | 109.9 | 2.28× faster |
| vstack | 1,024 elements | 1,613.5 | 707.5 | 2.28× faster |
| power | 1,024 elements | 6,795.0 | 2,978.7 | 2.28× faster |
| operator.xor | 3 elements | 267.8 | 117.2 | 2.28× faster |
| in-place left shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| right shift | 1,024 elements | 578.0 | 252.8 | 2.29× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,555.0 | 680.0 | 2.29× faster |
| tan | 3 elements | 228.8 | 100.0 | 2.29× faster |
| atleast 1d | 1,024 elements | 206.0 | 90.0 | 2.29× faster |
| bitwise invert | 3 elements | 227.2 | 99.1 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| integer operator.greater equal | 3 elements, int64 | 263.6 | 114.9 | 2.29× faster |
| integer operator.greater | 3 elements, int64 | 264.9 | 115.3 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 4,600.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 4,600.0 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,150.0 | 4,400.0 | 2.31× faster |
| integer greater equal | 3 elements, int64 | 256.3 | 111.0 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 258.5 | 111.8 | 2.31× faster |
| operator.right shift | 1,024 elements | 568.3 | 245.5 | 2.31× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer positive | 3 elements, int64 | 213.1 | 91.8 | 2.32× faster |
| integer operator.bitwise or | 3 elements, int64 | 268.3 | 115.5 | 2.32× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 235.3 | 101.2 | 2.33× faster |
| integer absolute | 3 elements, int64 | 213.9 | 91.8 | 2.33× faster |
| column stack | 3 elements | 1,133.5 | 486.0 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,700.0 | 2.33× faster |
| logical not | 3 elements | 228.1 | 97.6 | 2.34× faster |
| fmin | 3 elements | 266.5 | 114.0 | 2.34× faster |
| integer absolute | 1,024 elements, int64 | 457.1 | 195.4 | 2.34× faster |
| operator.left shift | 1,024 elements | 531.6 | 227.1 | 2.34× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| atleast 2d | 1,024 elements | 390.0 | 166.5 | 2.34× faster |
| maximum | 3 elements | 256.0 | 109.2 | 2.34× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,345.0 | 1,000.0 | 2.35× faster |
| integer operator.less | 3 elements, int64 | 260.8 | 111.1 | 2.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,150.0 | 2.35× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.7 | 113.9 | 2.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 435.0 | 185.0 | 2.35× faster |
| less | 3 elements | 260.0 | 110.5 | 2.35× faster |
| round.decimals | 1,024 elements | 2,154.5 | 915.0 | 2.35× faster |
| integer operator.equal | 3 elements, int64 | 277.8 | 117.9 | 2.36× faster |
| atleast 2d | 3 elements | 390.0 | 165.5 | 2.36× faster |
| searchsorted | 1,024 elements | 9,152.0 | 3,883.0 | 2.36× faster |
| integer operator.less equal | 3 elements, int64 | 263.5 | 111.7 | 2.36× faster |
| frombuffer | 1,024 elements | 222.0 | 94.0 | 2.36× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| integer abs | 1,024 elements, int64 | 435.3 | 184.1 | 2.36× faster |
| positive | 3 elements | 216.6 | 91.5 | 2.37× faster |
| invert | 3 elements | 228.0 | 96.3 | 2.37× faster |
| integer operator.not equal | 3 elements, int64 | 265.1 | 111.9 | 2.37× faster |
| sqrt | 3 elements | 216.1 | 91.1 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| bincount | 3 elements | 248.5 | 104.5 | 2.38× faster |
| sign | 3 elements | 228.8 | 96.2 | 2.38× faster |
| fmax | 3 elements | 269.0 | 113.0 | 2.38× faster |
| integer operator.add | 1,024 elements, int64 | 517.8 | 217.5 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| operator.left shift | 3 elements | 272.7 | 114.2 | 2.39× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 540.0 | 2.39× faster |
| arccos | 1,024 elements | 4,312.1 | 1,803.1 | 2.39× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,000.0 | 2.40× faster |
| unravel index | 3 elements | 516.0 | 215.0 | 2.40× faster |
| around.decimals | 1,024 elements | 2,236.5 | 931.5 | 2.40× faster |
| negative | 3 elements | 218.3 | 90.8 | 2.40× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| operator.right shift | 3 elements | 279.2 | 115.3 | 2.42× faster |
| result type | 3 elements | 164.7 | 68.0 | 2.42× faster |
| pow | 3 elements | 260.0 | 107.2 | 2.43× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 217.0 | 89.3 | 2.43× faster |
| pow | 1,024 elements | 6,816.4 | 2,804.8 | 2.43× faster |
| vstack | 3 elements | 1,219.0 | 501.0 | 2.43× faster |
| bool | scalar 3 | 182.5 | 75.0 | 2.43× faster |
| reshape | 1,024 elements | 526.0 | 216.0 | 2.44× faster |
| abs | 3 elements | 219.1 | 89.9 | 2.44× faster |
| Arguments: tobytes order | 512 × 3, float64 | 805.0 | 330.0 | 2.44× faster |
| bitwise not | 3 elements | 230.0 | 94.2 | 2.44× faster |
| integer abs | 3 elements, int64 | 224.2 | 91.8 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| divmod | 1,024 elements | 5,466.8 | 2,234.2 | 2.45× faster |
| absolute | 3 elements | 219.7 | 89.7 | 2.45× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,200.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,610.0 | 4,730.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,090.0 | 2.46× faster |
| floor | 3 elements | 228.7 | 92.8 | 2.46× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,140.0 | 2.47× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,140.0 | 2.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,184.1 | 479.8 | 2.47× faster |
| diag | 32 elements | 958.5 | 388.0 | 2.47× faster |
| bool | scalar 1,024 | 183.0 | 74.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 232.4 | 93.8 | 2.48× faster |
| operator.floordiv | 3 elements | 281.8 | 113.6 | 2.48× faster |
| array equiv | 1,024 elements | 1,259.5 | 506.5 | 2.49× faster |
| arange | 3 elements | 268.9 | 107.9 | 2.49× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,345.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 160.0 | 2.50× faster |
| Array method: min | 3 elements | 354.2 | 141.2 | 2.51× faster |
| integer operator.negative | 3 elements, int64 | 244.4 | 97.3 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 4,650.0 | 2.52× faster |
| power | 3 elements | 256.3 | 101.8 | 2.52× faster |
| operator.divmod | 1,024 elements | 1,894.3 | 751.3 | 2.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,400.0 | 2.52× faster |
| ceil | 3 elements | 220.8 | 87.5 | 2.52× faster |
| invert | 1,024 elements | 437.3 | 173.2 | 2.52× faster |
| Output reuse: sum | 512 × 3, float64 | 4,700.0 | 1,860.0 | 2.53× faster |
| integer operator.remainder | 3 elements, int64 | 273.3 | 108.1 | 2.53× faster |
| Array method: prod | 3 elements | 469.0 | 185.5 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,400.0 | 2.53× faster |
| add | 3 elements | 242.0 | 95.6 | 2.53× faster |
| around.decimals | 3 elements | 1,635.0 | 644.5 | 2.54× faster |
| Array method: max | 3 elements | 359.1 | 141.5 | 2.54× faster |
| operator.floordiv | 1,024 elements | 1,218.9 | 480.2 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| frombuffer | 3 elements | 226.0 | 89.0 | 2.54× faster |
| nonzero | 3 elements | 416.5 | 164.0 | 2.54× faster |
| bitwise not | 1,024 elements | 461.9 | 181.8 | 2.54× faster |
| 3D vector unary plus | pre-existing rows | 236.3 | 93.0 | 2.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,025.0 | 1,190.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,400.0 | 2.55× faster |
| shape | 1,024 elements | 182.0 | 71.5 | 2.55× faster |
| integer operator.absolute | 1,024 elements, int64 | 452.6 | 177.6 | 2.55× faster |
| 2D vector absolute value | pre-existing rows | 228.0 | 89.4 | 2.55× faster |
| Arguments: unique equal nan | 512 elements | 6,990.0 | 2,740.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| result type | 1,024 elements | 173.9 | 68.1 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,150.0 | 2.55× faster |
| shape | 3 elements | 181.5 | 71.0 | 2.56× faster |
| diag | 3 elements | 747.0 | 292.0 | 2.56× faster |
| log2 | 1,024 elements | 3,851.0 | 1,502.5 | 2.56× faster |
| unravel index | 1,024 elements | 1,812.5 | 705.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,200.0 | 2.57× faster |
| full | 1,024 elements | 719.5 | 279.5 | 2.57× faster |
| log | 1,024 elements | 3,858.0 | 1,498.5 | 2.57× faster |
| round.decimals | 3 elements | 1,587.0 | 616.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,800.0 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 4,300.0 | 2.58× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| array equal | 1,024 elements | 1,062.5 | 411.5 | 2.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 4,400.0 | 2.59× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,450.0 | 2,870.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 610.0 | 2.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: multiply | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| integer operator.absolute | 3 elements, int64 | 232.1 | 88.8 | 2.61× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| integer divmod | 1,024 elements, int64 | 1,932.8 | 736.3 | 2.63× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.0 | 460.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,800.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,800.0 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 950.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| integer operator.positive | 3 elements, int64 | 232.9 | 88.3 | 2.64× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 580.0 | 2.64× faster |
| transpose | 1 × 3 | 307.5 | 116.5 | 2.64× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,155.0 | 2,710.0 | 2.64× faster |
| array equiv | 3 elements | 1,020.0 | 386.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| bitwise invert | 1,024 elements | 457.1 | 172.9 | 2.64× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| integer operator.positive | 1,024 elements, int64 | 474.4 | 179.1 | 2.65× faster |
| 2D vector negation | pre-existing rows | 232.4 | 87.7 | 2.65× faster |
| where(condition): 2d | 512 × 2 | 4,150.0 | 1,560.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| in-place floor divide | 3 elements | 800.0 | 300.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 300.0 | 2.67× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 165.0 | 2.67× faster |
| sinh | 1,024 elements | 6,425.0 | 2,406.0 | 2.67× faster |
| integer operator.invert | 1,024 elements, int64 | 451.6 | 168.6 | 2.68× faster |
| diagonal | 32 × 32 | 502.5 | 187.5 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,250.0 | 2.68× faster |
| transpose | 16 × 64 | 312.5 | 116.5 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 3,800.0 | 2.68× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,900.0 | 2.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,190.0 | 815.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,040.0 | 6,340.0 | 2.69× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 290.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,200.0 | 2.69× faster |
| 3D vector negation | pre-existing rows | 238.0 | 88.3 | 2.70× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 288.5 | 107.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,165.0 | 800.0 | 2.71× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| reshape | 3 elements | 528.0 | 195.0 | 2.71× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,410.0 | 890.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,815.0 | 670.0 | 2.71× faster |
| sin out | 512 elements | 2,360.0 | 870.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,150.0 | 4,100.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,150.0 | 4,100.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,450.0 | 900.0 | 2.72× faster |
| integer operator.invert | 3 elements, int64 | 247.5 | 90.9 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,100.0 | 770.0 | 2.73× faster |
| diagonal | 1 × 3 | 507.5 | 186.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 1,300.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,570.0 | 2.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 4,500.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,500.0 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 300.0 | 2.73× faster |
| eye | 2 × 2 | 743.5 | 272.0 | 2.73× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 270.0 | 2.74× faster |
| subtract | 3 elements | 254.7 | 92.9 | 2.74× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 670.0 | 2.75× faster |
| outer | 1,024 elements | 6,868.0 | 2,498.5 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 810.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,500.0 | 2.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 450.0 | 2.76× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,095.0 | 5,465.0 | 2.76× faster |
| full like | 1,024 elements | 849.5 | 307.5 | 2.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,100.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 900.0 | 2.78× faster |
| arctan2 | 1,024 elements | 8,371.9 | 3,006.8 | 2.78× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 4,200.0 | 2.79× faster |
| count nonzero | 3 elements | 226.0 | 81.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,450.0 | 4,100.0 | 2.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,410.0 | 2.79× faster |
| ones | 1,024 elements | 770.0 | 275.3 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,050.0 | 1,800.0 | 2.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 4,200.0 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,170.0 | 415.0 | 2.82× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 1,700.0 | 2.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,650.0 | 2,700.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,190.0 | 420.0 | 2.83× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 980.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,300.0 | 2.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,350.0 | 6,100.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,300.0 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,850.0 | 4,100.0 | 2.89× faster |
| 2D vector addition | pre-existing rows | 264.8 | 91.5 | 2.89× faster |
| multiply | 3 elements | 272.1 | 94.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,190.0 | 410.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,300.0 | 2.91× faster |
| flip | 3 elements | 347.0 | 119.0 | 2.92× faster |
| flip | 1,024 elements | 348.5 | 119.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| in-place floor divide | 1,024 elements | 1,750.0 | 600.0 | 2.92× faster |
| Array method: any | 3 elements | 826.5 | 283.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 3,800.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 3D vector addition | pre-existing rows | 269.9 | 92.3 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,700.0 | 3,650.0 | 2.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 750.0 | 2.93× faster |
| fmin.different | 3 elements | 242.0 | 82.5 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,150.0 | 2.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 4,150.0 | 2.94× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 850.0 | 2.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,811.5 | 613.0 | 2.96× faster |
| logical xor | 1,024 elements | 853.7 | 288.3 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,850.0 | 1,300.0 | 2.96× faster |
| Arguments: take clip | 8 × 3, float64 | 770.0 | 260.0 | 2.96× faster |
| Output reuse: clip | 8 × 3, float64 | 1,460.0 | 490.0 | 2.98× faster |
| nanmin | 1,024 elements, finite/NaN | 1,821.0 | 611.0 | 2.98× faster |
| intp | scalar 3 | 215.5 | 72.0 | 2.99× faster |
| sort | 3 elements, non-monotonic | 581.0 | 194.0 | 2.99× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 3,600.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| integer pow | 1,024 elements, int64 | 1,489.1 | 496.2 | 3.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 740.0 | 3.01× faster |
| Array method: sum | 1,024 elements | 536.8 | 178.3 | 3.01× faster |
| normalize | 1,024 elements | 1,953.3 | 648.7 | 3.01× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 550.0 | 3.02× faster |
| squeeze | 1 × 3 | 229.5 | 76.0 | 3.02× faster |
| trace | 1 × 3 | 764.0 | 253.0 | 3.02× faster |
| all | 1,024 elements | 1,389.7 | 459.5 | 3.02× faster |
| trace | 32 × 32 | 770.0 | 254.5 | 3.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 376.7 | 124.5 | 3.03× faster |
| int64 | scalar 1,024 | 216.5 | 71.5 | 3.03× faster |
| eye | 32 × 32 | 1,127.0 | 371.5 | 3.03× faster |
| intp | scalar 1,024 | 218.5 | 72.0 | 3.03× faster |
| 2D vector component-wise multiplication | pre-existing rows | 262.7 | 86.3 | 3.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| Array method: prod | 1,024 elements | 1,808.0 | 593.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,000.0 | 3.05× faster |
| take | 1,024 elements | 1,393.5 | 455.5 | 3.06× faster |
| integer power | 1,024 elements, int64 | 1,490.2 | 485.3 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 690.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: std | 512 × 3, float64 | 15,000.0 | 4,875.0 | 3.08× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.4 | 86.9 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| int64 | scalar 3 | 219.0 | 71.0 | 3.08× faster |
| Arguments: interp period | 512 elements | 9,540.0 | 3,090.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 165.0 | 3.09× faster |
| Array method: any | 1,024 elements | 918.0 | 296.0 | 3.10× faster |
| 2D vector subtraction | pre-existing rows | 263.9 | 84.9 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 3D vector subtraction | pre-existing rows | 266.0 | 85.3 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,900.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| fliplr | 1,024 elements | 273.5 | 87.5 | 3.13× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,336.9 | 427.3 | 3.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,350.0 | 4,900.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| stack | 1,024 elements | 1,785.1 | 568.9 | 3.14× faster |
| count nonzero | 1,024 elements | 508.5 | 162.0 | 3.14× faster |
| isneginf | 1,024 elements | 1,107.0 | 352.5 | 3.14× faster |
| array equal | 3 elements | 859.5 | 273.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| integer operator.power | 1,024 elements, int64 | 1,502.0 | 477.8 | 3.14× faster |
| frombuffer.offset | 3 elements | 423.5 | 134.5 | 3.15× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,800.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 850.0 | 3.18× faster |
| arange | 1,024 elements | 622.6 | 195.7 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,750.0 | 550.0 | 3.18× faster |
| divmod | 3 elements | 576.4 | 181.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,650.0 | 4,900.0 | 3.19× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,370.0 | 3.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,110.0 | 660.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,700.0 | 4,900.0 | 3.20× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 570.0 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 15,120.0 | 4,700.0 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,205.1 | 4,720.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 4,700.0 | 3.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 380.0 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 18,445.0 | 5,697.4 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,550.0 | 4,800.0 | 3.24× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,450.0 | 3.24× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,845.0 | 2,110.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,200.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Output reuse: mean | 512 × 3, float64 | 6,050.0 | 1,860.0 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 439.5 | 135.0 | 3.26× faster |
| fliplr | 3 elements | 286.5 | 88.0 | 3.26× faster |
| Arguments: take wrap | 8 × 3, float64 | 815.0 | 250.0 | 3.26× faster |
| random.randint | 1,024 elements | 9,151.5 | 2,804.5 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,050.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 290.0 | 3.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 900.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,640.4 | 495.7 | 3.31× faster |
| diff | 1,024 elements | 1,602.0 | 482.0 | 3.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.0 | 4,700.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| random.rand | 3 elements | 431.0 | 129.0 | 3.34× faster |
| matmul | 3 elements | 469.9 | 140.4 | 3.35× faster |
| flatnonzero | 3 elements | 763.5 | 228.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| broadcast arrays | 3 elements | 928.0 | 276.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 1,100.0 | 3.36× faster |
| positive | 1,024 elements | 641.1 | 190.4 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| linspace: dtype=float64 | 512 samples | 3,275.0 | 970.0 | 3.38× faster |
| argmax | 1,024 elements | 1,047.0 | 310.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,450.0 | 1,900.0 | 3.39× faster |
| broadcast arrays | 1,024 elements | 915.5 | 269.5 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.0 | 600.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| identity | 32 × 32 | 1,373.5 | 400.5 | 3.43× faster |
| Array protocol: iter | 3 int64 elements | 467.6 | 136.1 | 3.44× faster |
| moveaxis | 16 × 64 | 2,010.5 | 585.0 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| cumprod | 1,024 elements | 4,738.1 | 1,375.4 | 3.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,690.0 | 490.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| ix  | 3 elements | 1,647.6 | 477.4 | 3.45× faster |
| integer remainder | 1,024 elements, int64 | 1,620.5 | 468.9 | 3.46× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,015.0 | 580.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| Array method: sum | 3 elements | 385.6 | 110.9 | 3.48× faster |
| integer mod | 1,024 elements, int64 | 1,614.9 | 464.2 | 3.48× faster |
| ix  | 1,024 elements | 1,640.0 | 469.3 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 510.0 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,050.0 | 3.52× faster |
| moveaxis | 1 × 3 | 2,065.5 | 585.5 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 850.0 | 3.53× faster |
| meshgrid | two 32-element vectors | 7,934.5 | 2,248.0 | 3.53× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 280.0 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| log10 | 1,024 elements | 5,550.0 | 1,560.0 | 3.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,050.0 | 3.56× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 1,400.0 | 3.56× faster |
| mod | 1,024 elements | 4,864.8 | 1,364.2 | 3.57× faster |
| stack | 3 elements | 1,290.7 | 361.7 | 3.57× faster |
| diff | 3 elements | 1,390.0 | 388.5 | 3.58× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,220.0 | 620.0 | 3.58× faster |
| vecdot | 3 elements | 412.0 | 115.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 4,700.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: index range | 8 × 3, float64 | 1,530.0 | 425.0 | 3.60× faster |
| ones like | 1,024 elements | 1,042.0 | 288.5 | 3.61× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,050.0 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 515.1 | 142.3 | 3.62× faster |
| ravel multi index | 3 elements | 618.0 | 170.5 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 800.0 | 3.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| remainder | 1,024 elements | 4,931.2 | 1,355.0 | 3.64× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,020.0 | 280.0 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,460.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 900.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,650.0 | 450.0 | 3.67× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 270.0 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 210.0 | 3.67× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,285.0 | 350.0 | 3.67× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,695.5 | 1,278.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 1,750.0 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 526.9 | 142.7 | 3.69× faster |
| where | 1,024 elements | 1,067.4 | 289.0 | 3.69× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.5 | 137.8 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| random.uniform | 3 elements | 1,184.0 | 320.0 | 3.70× faster |
| take | 3 elements | 666.5 | 179.5 | 3.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,850.0 | 1,300.0 | 3.73× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 529.3 | 141.6 | 3.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,150.0 | 3.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,615.0 | 1,500.0 | 3.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| linalg.norm | 1,024 elements | 1,183.0 | 314.2 | 3.77× faster |
| 2D vector addition | indexed row, tuple as right operand | 514.3 | 136.5 | 3.77× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 1,945.0 | 3.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| identity | 2 × 2 | 1,117.0 | 295.5 | 3.78× faster |
| broadcast shapes | 1,024 elements | 892.0 | 235.5 | 3.79× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.3 | 135.2 | 3.79× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,740.0 | 1,250.0 | 3.79× faster |
| fromiter | 1,024 elements | 13,558.0 | 3,570.5 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,250.0 | 3.80× faster |
| Output reuse: var | 512 × 3, float64 | 14,425.0 | 3,790.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 160.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| where | 3 elements | 478.7 | 125.3 | 3.82× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 800.0 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 527.0 | 137.1 | 3.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| integer operator.matmul | 3 elements, int64 | 449.8 | 116.8 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| squared distance | 1,024 elements | 1,261.5 | 326.8 | 3.86× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.0 | 137.0 | 3.86× faster |
| rollaxis | 1 × 3 | 504.0 | 130.0 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.2 | 133.4 | 3.88× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,210.0 | 570.0 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 529.4 | 136.5 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 420.2 | 108.3 | 3.88× faster |
| broadcast shapes | 3 elements | 916.0 | 236.0 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 519.4 | 133.8 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 850.0 | 3.88× faster |
| rollaxis | 16 × 64 | 507.0 | 130.5 | 3.89× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 1,020.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,260.0 | 580.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D vector addition | existing row, tuple as right operand | 430.8 | 110.4 | 3.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,150.0 | 3.91× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 230.0 | 3.91× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 230.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 531.4 | 135.6 | 3.92× faster |
| hstack | 1,024 elements | 1,338.4 | 341.5 | 3.92× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,710.0 | 1,200.0 | 3.92× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 520.9 | 132.6 | 3.93× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 280.0 | 3.93× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 430.0 | 3.93× faster |
| Arguments: var correction | 512 × 3, float64 | 14,530.0 | 3,690.0 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 540.3 | 137.1 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 437.0 | 110.8 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 190.0 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 437.9 | 110.7 | 3.96× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 230.0 | 3.96× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,465.0 | 370.0 | 3.96× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,615.0 | 3,690.0 | 3.96× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,950.0 | 490.0 | 3.98× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,615.0 | 3,670.0 | 3.98× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,040.0 | 1,265.0 | 3.98× faster |
| deg2rad | 1,024 elements | 1,186.0 | 297.6 | 3.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 650.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.5 | 1,300.0 | 4.00× faster |
| isposinf | 1,024 elements | 1,405.5 | 351.0 | 4.00× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.0 | 2,115.0 | 4.00× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,060.0 | 1,760.0 | 4.01× faster |
| 3D vector subtraction | existing row, tuple as left operand | 449.1 | 111.9 | 4.01× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,730.0 | 430.0 | 4.02× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,390.0 | 345.0 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.8 | 136.4 | 4.03× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,695.0 | 420.0 | 4.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,850.0 | 1,200.0 | 4.04× faster |
| 3D vector subtraction | existing row, tuple as right operand | 449.1 | 110.9 | 4.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 550.0 | 4.05× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| linspace: dtype=bool | 512 samples | 3,775.0 | 930.0 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,139.5 | 2,984.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,300.0 | 1,300.0 | 4.08× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,080.0 | 1,245.0 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,150.0 | 4.09× faster |
| repeat | 1,024 elements | 1,872.5 | 458.0 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,100.0 | 4.09× faster |
| 2D vector subtraction | existing row, tuple as left operand | 431.6 | 105.5 | 4.09× faster |
| radians | 1,024 elements | 1,247.4 | 304.8 | 4.09× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 860.0 | 210.0 | 4.10× faster |
| 3D vector addition | indexed row, tuple as left operand | 561.1 | 137.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,000.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 500.0 | 4.10× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,395.0 | 340.0 | 4.10× faster |
| Array method: all | 3 elements | 604.8 | 147.3 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 900.0 | 4.11× faster |
| expand dims | 1,024 elements | 1,180.0 | 286.5 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| expand dims | 3 elements | 1,186.5 | 287.5 | 4.13× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.4 | 107.8 | 4.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| broadcast to | 3 elements | 1,614.5 | 389.5 | 4.15× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,920.0 | 6,970.0 | 4.15× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 436.4 | 105.0 | 4.16× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 424.6 | 102.1 | 4.16× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| ptp | 1,024 elements | 1,581.5 | 378.0 | 4.18× faster |
| matmul | 1,024 elements | 934.1 | 222.6 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| integer divide | 1,024 elements, int64 | 1,246.3 | 296.5 | 4.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 467.1 | 111.1 | 4.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 449.4 | 106.6 | 4.22× faster |
| broadcast to | 1,024 elements | 1,608.5 | 381.5 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,265.0 | 6,925.0 | 4.23× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 570.0 | 4.23× faster |
| full | 3 elements | 478.0 | 113.0 | 4.23× faster |
| unique: return index | 512 elements | 8,550.0 | 2,020.0 | 4.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,700.0 | 3,000.0 | 4.23× faster |
| degrees | 1,024 elements | 1,247.4 | 294.6 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,425.0 | 5,293.2 | 4.24× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 200.0 | 4.25× faster |
| rad2deg | 1,024 elements | 1,188.7 | 278.9 | 4.26× faster |
| Array protocol: iter | 1,024 int64 elements | 21,475.0 | 5,038.4 | 4.26× faster |
| integer divide | 3 elements, int64 | 541.8 | 127.0 | 4.27× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,250.0 | 2,400.0 | 4.27× faster |
| full like | 3 elements | 615.5 | 144.0 | 4.27× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,755.0 | 410.0 | 4.28× faster |
| 2D vector addition | existing row, tuple as left operand | 450.8 | 105.0 | 4.29× faster |
| integer true divide | 3 elements, int64 | 549.3 | 127.9 | 4.29× faster |
| integer operator.true divide | 3 elements, int64 | 538.0 | 124.7 | 4.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,250.0 | 4.32× faster |
| argwhere | 1,024 elements | 3,519.1 | 814.5 | 4.32× faster |
| 2D vector subtraction | existing row, tuple as right operand | 452.8 | 104.8 | 4.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| zeros like: dtype=bool | 8 elements | 780.0 | 180.0 | 4.33× faster |
| array split | 1,024 elements | 4,403.5 | 1,015.5 | 4.34× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,228.8 | 283.3 | 4.34× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,610.0 | 830.0 | 4.35× faster |
| meshgrid | two 3-element vectors | 7,218.5 | 1,658.5 | 4.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,050.0 | 700.0 | 4.36× faster |
| integer true divide | 1,024 elements, int64 | 1,222.3 | 280.4 | 4.36× faster |
| 2D vector cross product | pre-existing rows | 333.1 | 76.4 | 4.36× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,135.0 | 5,975.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,439.0 | 1,012.5 | 4.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| 3D vector addition | existing row, tuple as left operand | 467.6 | 106.1 | 4.41× faster |
| 3D vector addition | existing row, tuple as right operand | 469.8 | 106.2 | 4.42× faster |
| split | 1,024 elements | 4,905.0 | 1,108.5 | 4.42× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,860.0 | 420.0 | 4.43× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,845.0 | 640.0 | 4.45× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 980.0 | 4.45× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,960.0 | 890.0 | 4.45× faster |
| indices | 32 × 32 | 2,414.5 | 542.5 | 4.45× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,970.0 | 890.0 | 4.46× faster |
| interp.unordered | 3 elements | 546.5 | 121.5 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,295.0 | 510.0 | 4.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,260.0 | 280.0 | 4.50× faster |
| vecdot | 1,024 elements | 857.0 | 190.0 | 4.51× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,100.0 | 4.52× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 950.0 | 4.53× faster |
| clip | 1,024 elements | 1,633.0 | 360.6 | 4.53× faster |
| array split | 3 elements | 3,872.5 | 855.0 | 4.53× faster |
| around | 1,024 elements | 904.0 | 198.5 | 4.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 850.0 | 4.59× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 850.0 | 4.59× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,020.0 | 440.0 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| repeat | 3 elements | 644.5 | 140.0 | 4.60× faster |
| interp | 1,024 elements | 3,262.5 | 706.5 | 4.62× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,500.0 | 6,170.0 | 4.62× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 610.0 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,400.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| operator.matmul | 3 elements | 447.0 | 96.5 | 4.63× faster |
| hypot | 1,024 elements | 4,234.8 | 911.9 | 4.64× faster |
| interp | 3 elements | 548.0 | 118.0 | 4.64× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 170.0 | 4.65× faster |
| split | 3 elements | 4,394.5 | 937.5 | 4.69× faster |
| Output reuse: take | 512 × 3, float64 | 2,020.0 | 430.0 | 4.70× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 1,010.0 | 4.70× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 170.0 | 4.71× faster |
| round | 1,024 elements | 864.5 | 182.5 | 4.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,550.0 | 325.0 | 4.77× faster |
| distance | 1,024 elements | 1,739.1 | 361.6 | 4.81× faster |
| Output reuse: round | 8 × 3, float64 | 770.0 | 160.0 | 4.81× faster |
| 3D vector dot product | pre-existing rows | 354.9 | 73.6 | 4.82× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| Array method: mean | 1,024 elements | 1,672.5 | 346.5 | 4.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.0 | 190.0 | 4.84× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,612.5 | 331.0 | 4.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| dot | 3 elements | 359.3 | 73.6 | 4.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 960.0 | 4.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 2,000.0 | 4.90× faster |
| prod | 1,024 elements | 2,188.5 | 445.5 | 4.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| operator.matmul | 1,024 elements | 878.0 | 178.0 | 4.93× faster |
| 2D vector dot product | pre-existing rows | 363.6 | 73.5 | 4.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| dot | 1,024 elements | 788.2 | 156.7 | 5.03× faster |
| Array method: mean | 3 elements | 1,489.0 | 296.0 | 5.03× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,465.0 | 490.0 | 5.03× faster |
| inner | 3 elements | 458.5 | 91.0 | 5.04× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 330.0 | 5.06× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,050.0 | 800.0 | 5.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,685.0 | 925.0 | 5.06× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,930.0 | 380.0 | 5.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 450.0 | 5.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 800.0 | 5.12× faster |
| inner | 1,024 elements | 905.5 | 176.5 | 5.13× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 455.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| array | 1,024 elements | 18,409.0 | 3,574.6 | 5.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 190.0 | 5.16× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| nonzero | 1,024 elements | 2,289.0 | 442.5 | 5.17× faster |
| bincount | 1,024 elements | 1,251.5 | 241.5 | 5.18× faster |
| Output reuse: sum | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,990.0 | 1,710.0 | 5.26× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| determinant | 32 × 32 | 6,618.2 | 1,256.7 | 5.27× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,275.0 | 620.0 | 5.28× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,400.0 | 5.29× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 2,300.0 | 5.30× faster |
| flatnonzero | 1,024 elements | 2,656.5 | 498.0 | 5.33× faster |
| amin | 1,024 elements | 1,002.9 | 186.4 | 5.38× faster |
| amax | 1,024 elements | 1,018.9 | 188.9 | 5.39× faster |
| squared length | 3 elements | 395.8 | 73.3 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| linalg.det | 32 × 32 | 6,601.0 | 1,218.0 | 5.42× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,555.0 | 470.0 | 5.44× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,740.0 | 320.0 | 5.44× faster |
| 3D vector squared length | pre-existing rows | 380.4 | 69.6 | 5.47× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,550.0 | 280.0 | 5.54× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,660.0 | 660.0 | 5.55× faster |
| squared length | 1,024 elements | 856.6 | 154.3 | 5.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 1,800.0 | 5.56× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,000.0 | 1,260.0 | 5.56× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,700.0 | 480.0 | 5.62× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 330.0 | 5.64× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| Output reuse: amax | 8 × 3, float64 | 1,385.0 | 245.0 | 5.65× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| 2D vector squared length | pre-existing rows | 393.2 | 68.8 | 5.72× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,729.0 | 1,176.5 | 5.72× faster |
| ravel multi index | 1,024 elements | 3,736.0 | 652.5 | 5.73× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 150.0 | 5.73× faster |
| Output reuse: amin | 8 × 3, float64 | 1,385.0 | 240.0 | 5.77× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 220.0 | 5.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,181.8 | 204.6 | 5.78× faster |
| diagflat | 32 elements | 2,594.5 | 449.0 | 5.78× faster |
| isclose | 1,024 elements | 10,283.5 | 1,769.0 | 5.81× faster |
| outer | 3 elements | 1,064.5 | 182.5 | 5.83× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 180.0 | 5.83× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,150.0 | 540.0 | 5.83× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 190.0 | 5.84× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 220.0 | 5.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 800.0 | 5.88× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 800.0 | 5.88× faster |
| argmax | 3 elements | 778.0 | 132.0 | 5.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 320.0 | 5.94× faster |
| argmin | 1,024 elements | 1,123.5 | 189.0 | 5.94× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| Output reuse: amin | 512 × 3, float64 | 8,470.1 | 1,420.0 | 5.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,000.0 | 6.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,270.0 | 210.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,135.0 | 1,670.0 | 6.07× faster |
| around | 3 elements | 728.5 | 119.5 | 6.10× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,880.0 | 1,120.0 | 6.14× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,680.0 | 1,735.0 | 6.16× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,530.0 | 2,840.0 | 6.17× faster |
| hstack | 3 elements | 961.1 | 155.3 | 6.19× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| ones | 3 elements | 542.7 | 87.3 | 6.22× faster |
| argmin | 3 elements | 776.0 | 124.0 | 6.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,260.0 | 200.0 | 6.30× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 450.0 | 6.31× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,905.0 | 460.0 | 6.32× faster |
| Arguments: unique options | 512 elements | 17,450.0 | 2,760.0 | 6.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| sum | 1,024 elements | 1,114.4 | 175.7 | 6.34× faster |
| zeros like | 1,024 elements | 919.6 | 144.8 | 6.35× faster |
| argsort | 3 elements, non-monotonic | 873.0 | 137.0 | 6.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,610.0 | 1,660.0 | 6.39× faster |
| ones like | 3 elements | 783.0 | 122.5 | 6.39× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 2,000.0 | 6.40× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 420.0 | 6.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,745.0 | 420.0 | 6.54× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,270.0 | 1,110.0 | 6.55× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| diagflat | 3 elements | 2,313.5 | 352.5 | 6.56× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 195.0 | 6.56× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,465.0 | 830.0 | 6.58× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,320.0 | 1,110.0 | 6.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,900.0 | 6.63× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,490.0 | 3,990.0 | 6.64× faster |
| linspace | 1,024 elements | 3,200.0 | 481.8 | 6.64× faster |
| searchsorted | 3 elements | 649.0 | 97.0 | 6.69× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,755.0 | 260.0 | 6.75× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,648.5 | 243.5 | 6.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 600.0 | 6.83× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,800.0 | 6.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 1,000.0 | 6.85× faster |
| unique: return index | 8 elements | 2,745.0 | 400.0 | 6.86× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,790.0 | 260.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| ptp | 3 elements | 1,388.5 | 200.5 | 6.93× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 160.0 | 6.94× faster |
| allclose | 1,024 elements | 11,492.0 | 1,651.5 | 6.96× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,370.0 | 2,330.0 | 7.03× faster |
| tile | 1,024 elements | 2,238.5 | 318.5 | 7.03× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,698.0 | 241.5 | 7.03× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 180.0 | 7.06× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 600.0 | 7.08× faster |
| linspace: dtype=int64 | 8 samples | 3,300.0 | 465.0 | 7.10× faster |
| any | 3 elements | 1,192.5 | 168.0 | 7.10× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,700.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.5 | 1,000.0 | 7.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| linspace: dtype=float64 | 8 samples | 2,850.0 | 390.0 | 7.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,350.0 | 1,000.0 | 7.35× faster |
| linspace: dtype=bool | 8 samples | 3,095.0 | 420.0 | 7.37× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| round | 3 elements | 694.1 | 94.0 | 7.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| indices | 2 × 2 | 1,664.5 | 224.0 | 7.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,855.0 | 3,450.0 | 7.49× faster |
| isneginf | 3 elements | 823.0 | 109.5 | 7.52× faster |
| cumsum | 3 elements | 1,035.0 | 137.5 | 7.53× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 350.0 | 7.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 500.0 | 7.60× faster |
| zeros like | 3 elements | 680.3 | 89.2 | 7.63× faster |
| prod | 3 elements | 960.0 | 125.0 | 7.68× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,300.0 | 1,600.0 | 7.69× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,725.1 | 3,420.0 | 7.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,155.0 | 3,470.0 | 7.83× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 420.0 | 7.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 500.0 | 7.90× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,280.0 | 3,450.0 | 7.91× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,965.0 | 3,410.0 | 7.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,520.0 | 3,440.0 | 8.00× faster |
| linspace: endpoint=False | 8 samples | 2,560.0 | 320.0 | 8.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,615.0 | 3,420.0 | 8.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,385.0 | 170.0 | 8.15× faster |
| any | 1,024 elements | 1,358.0 | 166.5 | 8.16× faster |
| Arguments: interp period | 8 elements | 5,845.0 | 710.0 | 8.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 800.0 | 8.25× faster |
| mean | 1,024 elements | 1,836.0 | 221.0 | 8.31× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 220.0 | 8.32× faster |
| amax | 3 elements | 904.1 | 108.2 | 8.36× faster |
| 3D vector squared distance | pre-existing rows | 610.6 | 73.0 | 8.36× faster |
| 2D vector squared distance | pre-existing rows | 612.9 | 73.0 | 8.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| amin | 3 elements | 891.0 | 104.6 | 8.52× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| interp.periodic | 3 elements | 5,614.0 | 653.0 | 8.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| sum | 3 elements | 933.1 | 108.1 | 8.63× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,435.0 | 1,555.0 | 8.64× faster |
| squared distance | 3 elements | 624.8 | 71.9 | 8.69× faster |
| cumprod | 3 elements | 1,007.3 | 113.5 | 8.87× faster |
| cross | 1,024 × 3 | 16,091.0 | 1,792.9 | 8.97× faster |
| var | 1,024 elements | 5,523.0 | 615.0 | 8.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,250.0 | 800.0 | 9.06× faster |
| isposinf | 3 elements | 1,008.0 | 110.5 | 9.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 180.0 | 9.17× faster |
| roll | 1,024 elements | 4,554.0 | 494.5 | 9.21× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,320.0 | 250.0 | 9.28× faster |
| std | 1,024 elements | 6,061.0 | 650.5 | 9.32× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,335.0 | 250.0 | 9.34× faster |
| 3D vector length (norm) | pre-existing rows | 783.4 | 83.3 | 9.40× faster |
| 2D vector length (norm) | pre-existing rows | 750.0 | 79.5 | 9.43× faster |
| interp.unordered | 1,024 elements | 48,876.5 | 5,179.5 | 9.44× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 250.0 | 9.44× faster |
| linalg.norm | 3 elements | 744.2 | 78.7 | 9.46× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,895.0 | 200.0 | 9.47× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 510.0 | 9.61× faster |
| fabs | 1,024 elements | 2,140.0 | 221.5 | 9.66× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,940.0 | 200.0 | 9.70× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,846.5 | 592.5 | 9.87× faster |
| sin | 1,024 elements | 4,027.2 | 402.7 | 10.00× faster |
| all | 3 elements | 1,127.6 | 112.3 | 10.04× faster |
| tan | 1,024 elements | 4,453.7 | 443.4 | 10.04× faster |
| clip | 3 elements | 1,406.1 | 138.0 | 10.19× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,565.0 | 1,908.5 | 10.25× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 700.0 | 10.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| distance | 3 elements | 1,060.0 | 102.4 | 10.35× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,300.0 | 600.0 | 10.50× faster |
| cos | 1,024 elements | 4,288.9 | 405.3 | 10.58× faster |
| 2D vector distance | pre-existing rows | 1,093.3 | 103.1 | 10.60× faster |
| mean | 3 elements | 1,662.5 | 156.0 | 10.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 470.0 | 10.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,525.0 | 795.0 | 10.72× faster |
| 3D vector distance | pre-existing rows | 1,093.4 | 101.7 | 10.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 280.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 180.0 | 11.06× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,830.5 | 1,651.5 | 11.40× faster |
| Output reuse: std | 8 × 3, float64 | 5,510.0 | 480.0 | 11.48× faster |
| Output reuse: var | 8 × 3, float64 | 5,215.0 | 450.0 | 11.59× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,305.0 | 1,030.0 | 11.95× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,760.0 | 230.0 | 12.00× faster |
| normalize | 3 elements | 1,134.3 | 92.6 | 12.25× faster |
| random.randint | 3 elements | 2,794.5 | 225.5 | 12.39× faster |
| linalg.det | 3 × 3 | 1,543.4 | 121.0 | 12.76× faster |
| nansum | 1,024 elements, finite/NaN | 4,561.5 | 355.5 | 12.83× faster |
| determinant | 3 × 3 | 1,491.9 | 115.1 | 12.96× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,110.0 | 2,120.0 | 13.26× faster |
| roll | 3 elements | 4,230.0 | 318.0 | 13.30× faster |
| linspace | 3 elements | 2,450.3 | 180.7 | 13.56× faster |
| 2D vector normalization | pre-existing rows | 1,253.5 | 92.3 | 13.58× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,150.1 | 2,195.0 | 13.74× faster |
| Arguments: unique equal nan | 8 elements | 4,945.0 | 360.0 | 13.74× faster |
| 3D vector normalization | pre-existing rows | 1,219.3 | 88.5 | 13.78× faster |
| unique: return counts | 8 elements | 5,045.0 | 360.0 | 14.01× faster |
| argwhere | 3 elements | 1,601.9 | 113.9 | 14.06× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,390.0 | 1,940.0 | 14.12× faster |
| tile | 3 elements | 1,960.0 | 137.5 | 14.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,585.0 | 1,930.0 | 14.29× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,445.0 | 380.0 | 14.33× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,670.0 | 2,120.0 | 14.47× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,950.0 | 1,900.0 | 14.71× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,940.0 | 1,890.0 | 14.78× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,335.0 | 2,095.0 | 14.96× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,890.0 | 520.0 | 15.17× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,710.0 | 370.0 | 15.43× faster |
| Array protocol: contains | 3 int64 elements | 1,005.4 | 64.8 | 15.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,030.0 | 510.0 | 15.75× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,740.0 | 550.0 | 15.89× faster |
| nanmin | 3 elements, finite/NaN | 1,712.5 | 106.5 | 16.08× faster |
| nanmax | 3 elements, finite/NaN | 1,739.0 | 108.0 | 16.10× faster |
| Arguments: var correction | 8 × 3, float64 | 5,660.0 | 350.0 | 16.17× faster |
| Arguments: unique options | 8 elements | 8,800.0 | 530.0 | 16.60× faster |
| Arguments: std correction | 8 × 3, float64 | 5,970.0 | 350.0 | 17.06× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,680.0 | 330.0 | 17.21× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,370.0 | 310.0 | 17.32× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,925.0 | 1,430.0 | 18.13× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,800.0 | 1,420.0 | 18.17× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,170.0 | 870.0 | 18.59× faster |
| unique | 1,024 elements | 8,142.6 | 426.3 | 19.10× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,060.0 | 1,450.0 | 19.35× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,850.0 | 1,390.0 | 20.04× faster |
| nansum | 3 elements, finite/NaN | 2,321.0 | 112.0 | 20.72× faster |
| unique | 3 elements | 4,700.0 | 199.9 | 23.51× faster |
| isclose | 3 elements | 8,385.0 | 274.5 | 30.55× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,320.0 | 615.0 | 31.41× faster |
| unique: axis=0, return counts | 512 × 2 | 136,760.1 | 4,280.0 | 31.95× faster |
| std | 3 elements | 5,145.5 | 157.5 | 32.67× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 156,595.1 | 4,760.0 | 32.90× faster |
| unique: axis=0, return index | 8 × 2 | 15,860.0 | 480.0 | 33.04× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,640.0 | 635.0 | 34.08× faster |
| unique: axis=0, return index | 512 × 2 | 141,450.0 | 3,830.0 | 36.93× faster |
| unique: axis=0, return counts | 8 × 2 | 18,075.0 | 485.0 | 37.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,360.0 | 4,990.0 | 40.55× faster |
| var | 3 elements | 4,754.0 | 117.0 | 40.63× faster |
| allclose | 3 elements | 9,562.5 | 152.0 | 62.91× faster |
| Array protocol: repr | 3 int64 elements | 12,882.0 | 111.2 | 115.85× faster |
| cross | 3 elements | 11,646.0 | 96.0 | 121.31× faster |
| 3D vector cross product | pre-existing rows | 12,167.0 | 93.8 | 129.71× faster |
| coplanar | 4 points | 13,408.5 | 50.5 | 265.51× faster |
| coplanar | 1,024 points | 702,478.7 | 980.5 | 716.45× faster |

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
