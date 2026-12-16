# nvarray full benchmark (aarch64, linux)

**2026-12-16 06:21 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.64× faster** · Average nvarray vs NumPy: **4.21× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tolist.rows.int **NumPy wins** | 3 × 3 int64 | 160.5 | 603.5 | 3.76× slower |
| asarray **NumPy wins** | 1,024 elements | 68.5 | 71.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.5 | 70.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 69.0 | 70.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.0 | 71.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 53.8 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.6 | 53.6 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tobytes | 1,024 elements | 220.6 | 218.8 | 1.01× faster |
| Array method: tolist | 3 elements | 136.4 | 133.7 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,353.0 | 81,806.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 17,520.0 | 16,391.5 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,505.0 | 64,220.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 97.1 | 88.2 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,159.0 | 67,649.0 | 1.11× faster |
| Arguments: asarray copy | 512 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,262.5 | 51,308.5 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,481.7 | 1,316.0 | 1.13× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,239.3 | 1,079.5 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 222.0 | 192.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 270.2 | 232.5 | 1.16× faster |
| Array method: transpose | 1,024 elements | 185.5 | 157.5 | 1.18× faster |
| Array method: reshape | 1,024 elements | 175.8 | 145.8 | 1.21× faster |
| Array method: transpose | 3 elements | 193.0 | 158.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 810.0 | 640.0 | 1.27× faster |
| Array method: reshape | 3 elements | 169.0 | 131.1 | 1.29× faster |
| Array method: ravel | 1,024 elements | 114.0 | 86.9 | 1.31× faster |
| Array method: ravel | 3 elements | 114.5 | 86.9 | 1.32× faster |
| zeros | 1,024 elements | 208.9 | 158.4 | 1.32× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| random.seed | seed value | 1,337.5 | 978.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,105.0 | 9,465.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,005.0 | 9,350.0 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,260.0 | 9,455.0 | 1.40× faster |
| count nonzero | 1,024 elements | 537.5 | 382.0 | 1.41× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,600.0 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| sqrt | 1,024 elements | 586.3 | 408.1 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,440.0 | 5,120.0 | 1.45× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 6,600.0 | 1.45× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| nvarray | 1,024 elements | 204.6 | 140.2 | 1.46× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 470.0 | 1.47× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 4,200.0 | 1.48× faster |
| minimum | 1,024 elements | 432.0 | 291.3 | 1.48× faster |
| maximum | 1,024 elements | 434.4 | 291.6 | 1.49× faster |
| add | 1,024 elements | 433.7 | 290.5 | 1.49× faster |
| isinf | 1,024 elements | 360.5 | 241.0 | 1.50× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,980.0 | 3,325.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 300.0 | 200.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,320.0 | 1.51× faster |
| float64 | scalar 1,024 | 123.5 | 82.0 | 1.51× faster |
| isnan | 1,024 elements | 366.0 | 242.5 | 1.51× faster |
| random.rand | 1,024 elements | 3,711.5 | 2,456.5 | 1.51× faster |
| empty | 3 elements | 131.1 | 86.6 | 1.51× faster |
| float64 | scalar 3 | 124.5 | 82.0 | 1.52× faster |
| arcsin | 1,024 elements | 4,107.0 | 2,703.5 | 1.52× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 250.0 | 1.52× faster |
| zeros | 3 elements | 130.1 | 85.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,848.1 | 1,868.7 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,155.0 | 4,660.0 | 1.54× faster |
| empty | 1,024 elements | 157.4 | 102.5 | 1.54× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 9,600.0 | 1.54× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| multiply | 1,024 elements | 436.6 | 283.7 | 1.54× faster |
| bincount | 3 elements | 242.0 | 157.0 | 1.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 450.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 405.0 | 1.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| iterable | 3 elements | 119.5 | 76.5 | 1.56× faster |
| nvarray | 3 elements | 136.9 | 87.5 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 407.2 | 259.9 | 1.57× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,880.0 | 3,750.0 | 1.57× faster |
| Array method: all | 1,024 elements | 791.0 | 504.1 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 1,024 elements | 119.5 | 76.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Output reuse: abs | 512 × 3, float64 | 475.0 | 300.0 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,450.0 | 1.59× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| var | 1,024 elements | 5,514.0 | 3,466.5 | 1.59× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,600.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 335.0 | 210.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| indices | 32 × 32 | 2,350.5 | 1,467.0 | 1.60× faster |
| pow | 1,024 elements | 6,819.3 | 4,247.9 | 1.61× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| integer multiply | 1,024 elements, int64 | 606.5 | 377.2 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,845.0 | 3,630.0 | 1.61× faster |
| integer less equal | 1,024 elements, int64 | 399.1 | 247.8 | 1.61× faster |
| integer subtract | 1,024 elements, int64 | 479.2 | 297.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 422.0 | 261.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 580.0 | 1.62× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Array method: copy | 1,024 elements | 325.9 | 201.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| sqrt out | 512 elements | 520.0 | 320.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| var | 3 elements | 4,725.5 | 2,906.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| greater equal | 1,024 elements | 408.6 | 249.5 | 1.64× faster |
| less equal | 1,024 elements | 407.4 | 248.7 | 1.64× faster |
| array | 3 elements | 227.3 | 138.7 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| take | 1,024 elements | 1,328.5 | 809.5 | 1.64× faster |
| Array method: copy | 3 elements | 173.7 | 105.8 | 1.64× faster |
| integer less | 1,024 elements, int64 | 408.2 | 248.6 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| greater | 1,024 elements | 408.7 | 248.4 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,600.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,750.0 | 7,100.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| fmax | 1,024 elements | 445.5 | 268.5 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| floor divide | 1,024 elements | 5,197.0 | 3,122.9 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 450.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 431.3 | 258.3 | 1.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 505.2 | 302.4 | 1.67× faster |
| integer greater | 1,024 elements, int64 | 417.8 | 249.8 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| arcsinh | 1,024 elements | 6,902.5 | 4,111.0 | 1.68× faster |
| Array method: flatten | 1,024 elements | 324.2 | 193.0 | 1.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 500.0 | 1.68× faster |
| integer operator.subtract | 1,024 elements, int64 | 493.0 | 293.1 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 443.6 | 263.7 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,621.2 | 1,557.5 | 1.68× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 6,260.0 | 1.68× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,950.0 | 4,120.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| equal | 1,024 elements | 430.6 | 254.8 | 1.69× faster |
| fmin | 1,024 elements | 450.0 | 266.0 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 444.1 | 261.8 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 495.0 | 1.70× faster |
| radians | 3 elements | 218.4 | 128.7 | 1.70× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 470.0 | 1.70× faster |
| power | 1,024 elements | 7,200.0 | 4,227.1 | 1.70× faster |
| deg2rad | 3 elements | 222.0 | 129.7 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.0 | 1.72× faster |
| Array method: flatten | 3 elements | 183.9 | 106.6 | 1.73× faster |
| integer operator.multiply | 1,024 elements, int64 | 664.1 | 384.8 | 1.73× faster |
| true divide | 3 elements | 237.6 | 137.6 | 1.73× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 454.9 | 263.0 | 1.73× faster |
| operator.xor | 1,024 elements | 488.7 | 282.4 | 1.73× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 410.0 | 1.73× faster |
| less | 1,024 elements | 430.1 | 248.3 | 1.73× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,325.0 | 4,210.0 | 1.74× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| bitwise or | 1,024 elements | 519.3 | 297.9 | 1.74× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 740.0 | 1.74× faster |
| fabs | 3 elements | 236.0 | 135.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,200.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| isfinite | 1,024 elements | 379.0 | 216.5 | 1.75× faster |
| signbit | 1,024 elements | 335.5 | 191.0 | 1.76× faster |
| mod | 3 elements | 250.5 | 142.5 | 1.76× faster |
| remainder | 3 elements | 251.3 | 142.9 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,250.0 | 5,250.0 | 1.76× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| fmin.different | 1,024 elements | 417.0 | 236.5 | 1.76× faster |
| fmax | 3 elements | 269.0 | 152.5 | 1.76× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 3,280.0 | 1.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,400.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 450.0 | 1.78× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.2 | 251.4 | 1.78× faster |
| not equal | 1,024 elements | 447.4 | 250.2 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,136.2 | 2,312.1 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 950.0 | 1.79× faster |
| sin out | 8 elements | 340.0 | 190.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| bitwise xor | 1,024 elements | 501.4 | 279.6 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 485.0 | 270.0 | 1.80× faster |
| trunc | 1,024 elements | 389.0 | 216.5 | 1.80× faster |
| logical or | 1,024 elements | 756.3 | 420.2 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,070.0 | 1,150.0 | 1.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| bitwise and | 1,024 elements | 504.4 | 280.1 | 1.80× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 205.0 | 1.80× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| divide | 3 elements | 237.8 | 131.0 | 1.82× faster |
| logical and | 1,024 elements | 754.9 | 415.4 | 1.82× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,550.0 | 1,400.0 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| integer not equal | 1,024 elements, int64 | 458.0 | 251.0 | 1.82× faster |
| ndim | 1,024 elements | 169.0 | 92.5 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 481.5 | 263.2 | 1.83× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 530.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| divide | 1,024 elements | 465.6 | 253.8 | 1.83× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 518.4 | 282.1 | 1.84× faster |
| ndim | 3 elements | 169.5 | 92.0 | 1.84× faster |
| Output reuse: rint | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| rint | 1,024 elements | 402.0 | 218.0 | 1.84× faster |
| integer minimum | 1,024 elements, int64 | 425.5 | 230.6 | 1.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,200.0 | 1.85× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,950.0 | 1.85× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| arctan | 1,024 elements | 3,988.0 | 2,153.0 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 970.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,000.0 | 1.86× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 615.0 | 330.0 | 1.86× faster |
| rad2deg | 3 elements | 220.5 | 118.2 | 1.87× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 820.0 | 1.87× faster |
| integer maximum | 1,024 elements, int64 | 428.1 | 228.9 | 1.87× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 2,470.0 | 1.87× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 310.0 | 1.87× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 155.0 | 1.87× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| arcsinh | 3 elements | 256.0 | 136.5 | 1.88× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,345.0 | 3,900.0 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,150.0 | 1.88× faster |
| integer true divide | 1,024 elements, int64 | 1,196.4 | 634.9 | 1.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 680.0 | 360.0 | 1.89× faster |
| arctan2 | 3 elements | 262.6 | 138.8 | 1.89× faster |
| sinh | 3 elements | 257.5 | 136.0 | 1.89× faster |
| concatenate | 1,024 elements | 715.5 | 377.5 | 1.90× faster |
| integer add | 1,024 elements, int64 | 481.1 | 253.8 | 1.90× faster |
| fmin | 3 elements | 273.5 | 144.0 | 1.90× faster |
| random.uniform | 1,024 elements | 5,559.5 | 2,926.5 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,330.0 | 700.0 | 1.90× faster |
| integer negative | 1,024 elements, int64 | 370.1 | 194.7 | 1.90× faster |
| integer divide | 1,024 elements, int64 | 1,207.5 | 635.2 | 1.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,100.0 | 1.90× faster |
| fromiter | 3 elements | 433.0 | 227.5 | 1.90× faster |
| unique: return counts | 512 elements | 7,225.0 | 3,795.0 | 1.90× faster |
| Output reuse: invert | 8 × 3, int64 | 305.0 | 160.0 | 1.91× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| square | 1,024 elements | 394.0 | 206.5 | 1.91× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.9 | 121.5 | 1.91× faster |
| log10 | 3 elements | 240.5 | 126.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,600.0 | 1.91× faster |
| degrees | 3 elements | 222.6 | 116.5 | 1.91× faster |
| trunc | 3 elements | 259.0 | 135.5 | 1.91× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 465.0 | 1.91× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| subtract | 1,024 elements | 441.6 | 229.4 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,700.0 | 1.93× faster |
| empty like | 3 elements | 209.0 | 108.5 | 1.93× faster |
| integer add | 3 elements, int64 | 255.0 | 132.3 | 1.93× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,350.0 | 700.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| rint | 3 elements | 235.5 | 121.5 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| logical or | 3 elements | 246.4 | 126.3 | 1.95× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 210.0 | 1.95× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,299.6 | 664.6 | 1.96× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 230.0 | 1.96× faster |
| integer multiply | 3 elements, int64 | 242.9 | 124.0 | 1.96× faster |
| log1p | 3 elements | 243.0 | 124.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| Output reuse: trunc | 8 × 3, float64 | 295.0 | 150.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,150.0 | 7,700.0 | 1.97× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| arctan | 3 elements | 248.5 | 126.0 | 1.97× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 395.0 | 1.97× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| absolute | 1,024 elements | 382.7 | 193.7 | 1.98× faster |
| logical not | 1,024 elements | 739.6 | 374.0 | 1.98× faster |
| exp | 1,024 elements | 3,199.0 | 1,617.5 | 1.98× faster |
| square | 3 elements | 234.5 | 118.5 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| integer subtract | 3 elements, int64 | 243.9 | 123.0 | 1.98× faster |
| Output reuse: less equal | 512 × 3, float64 | 615.0 | 310.0 | 1.98× faster |
| operator.divmod | 3 elements | 567.4 | 286.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 6,300.0 | 1.98× faster |
| copy | 1,024 elements | 481.5 | 242.5 | 1.99× faster |
| integer operator.add | 1,024 elements, int64 | 500.2 | 251.2 | 1.99× faster |
| log2 | 3 elements | 237.0 | 119.0 | 1.99× faster |
| arcsin | 3 elements | 242.0 | 121.5 | 1.99× faster |
| true divide | 1,024 elements | 505.2 | 253.5 | 1.99× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 2,930.0 | 1.99× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 5,600.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 570.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 650.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| log | 3 elements | 237.0 | 118.5 | 2.00× faster |
| Array method: max | 1,024 elements | 463.4 | 231.5 | 2.00× faster |
| floor divide | 3 elements | 253.9 | 126.4 | 2.01× faster |
| expm1 | 1,024 elements | 3,839.0 | 1,911.0 | 2.01× faster |
| log1p | 1,024 elements | 4,993.0 | 2,483.5 | 2.01× faster |
| abs | 1,024 elements | 373.3 | 185.4 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 5,350.0 | 2.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 10,300.0 | 2.02× faster |
| signbit | 3 elements | 238.5 | 118.0 | 2.02× faster |
| integer divmod | 3 elements, int64 | 580.7 | 286.9 | 2.02× faster |
| left shift | 3 elements | 244.3 | 120.5 | 2.03× faster |
| negative | 1,024 elements | 378.7 | 186.7 | 2.03× faster |
| Output reuse: negative | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| exp | 3 elements | 237.0 | 116.5 | 2.03× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 285.0 | 2.04× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 275.0 | 2.04× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| expm1 | 3 elements | 248.0 | 121.5 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,850.0 | 5,300.0 | 2.05× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 205.0 | 2.05× faster |
| logical xor | 3 elements | 250.8 | 122.2 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| sign | 1,024 elements | 711.2 | 346.3 | 2.05× faster |
| concatenate | 3 elements | 394.5 | 192.0 | 2.05× faster |
| Array method: astype | 3 elements | 231.6 | 112.7 | 2.06× faster |
| right shift | 1,024 elements | 573.0 | 278.6 | 2.06× faster |
| isnan | 3 elements | 245.0 | 119.0 | 2.06× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 4,920.0 | 2.06× faster |
| Output reuse: remainder | 8 × 3, float64 | 515.0 | 250.0 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 320.0 | 2.06× faster |
| bitwise xor | 3 elements | 242.4 | 117.5 | 2.06× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 430.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 239.9 | 115.8 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 5,500.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 590.0 | 2.08× faster |
| isfinite | 3 elements | 246.0 | 118.0 | 2.08× faster |
| integer operator.multiply | 3 elements, int64 | 266.8 | 127.8 | 2.09× faster |
| isinf | 3 elements | 246.5 | 118.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| floor | 1,024 elements | 397.9 | 190.2 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,500.0 | 2.09× faster |
| Array method: astype | 1,024 elements | 465.7 | 222.3 | 2.09× faster |
| integer pow | 3 elements, int64 | 242.8 | 115.7 | 2.10× faster |
| in-place bitwise or | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,800.0 | 2.10× faster |
| fmin.different | 3 elements | 241.0 | 114.5 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 378.0 | 179.0 | 2.11× faster |
| Array method: min | 1,024 elements | 477.7 | 226.1 | 2.11× faster |
| empty like | 1,024 elements | 230.5 | 109.0 | 2.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 490.0 | 2.12× faster |
| 3D vector component-wise division | pre-existing rows | 265.8 | 125.1 | 2.12× faster |
| integer power | 3 elements, int64 | 241.6 | 113.7 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 850.0 | 400.0 | 2.12× faster |
| right shift | 3 elements | 255.7 | 120.3 | 2.13× faster |
| tan | 1,024 elements | 4,793.8 | 2,254.4 | 2.13× faster |
| integer operator.negative | 1,024 elements, int64 | 390.1 | 183.4 | 2.13× faster |
| size | 3 elements | 210.0 | 98.5 | 2.13× faster |
| column stack | 1,024 elements | 1,676.0 | 784.5 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| integer maximum | 3 elements, int64 | 241.1 | 112.3 | 2.15× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 264.7 | 123.1 | 2.15× faster |
| integer operator.add | 3 elements, int64 | 268.6 | 124.8 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| size | 1,024 elements | 210.0 | 97.5 | 2.15× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,210.0 | 1,020.0 | 2.17× faster |
| ceil | 1,024 elements | 381.6 | 176.1 | 2.17× faster |
| Array protocol: pickle | 3 int64 elements | 4,020.7 | 1,847.2 | 2.18× faster |
| bitwise not | 3 elements | 219.2 | 100.7 | 2.18× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,525.0 | 700.0 | 2.18× faster |
| isscalar | 3 elements | 531.0 | 243.5 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| hypot | 3 elements | 266.3 | 121.8 | 2.19× faster |
| round.decimals | 1,024 elements | 2,135.0 | 975.0 | 2.19× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 2,520.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| bitwise or | 3 elements | 258.4 | 117.3 | 2.20× faster |
| isscalar | 1,024 elements | 532.0 | 241.5 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 249.0 | 113.0 | 2.20× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 670.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| logical and | 3 elements | 246.7 | 111.4 | 2.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,290.0 | 2.22× faster |
| around.decimals | 1,024 elements | 2,148.5 | 968.0 | 2.22× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,500.0 | 2.22× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 445.0 | 200.0 | 2.23× faster |
| frombuffer.writable | 1,024 elements | 187.0 | 84.0 | 2.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,100.0 | 2.23× faster |
| frombuffer.writable | 3 elements | 186.0 | 83.5 | 2.23× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,430.0 | 1,090.0 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| integer mod | 3 elements, int64 | 241.9 | 108.4 | 2.23× faster |
| arccos | 3 elements | 225.7 | 101.1 | 2.23× faster |
| integer minimum | 3 elements, int64 | 249.7 | 111.7 | 2.24× faster |
| integer operator.subtract | 3 elements, int64 | 270.8 | 121.0 | 2.24× faster |
| integer remainder | 3 elements, int64 | 242.0 | 108.1 | 2.24× faster |
| sin | 3 elements | 225.0 | 100.5 | 2.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| cos | 3 elements | 227.1 | 101.3 | 2.24× faster |
| logical not | 3 elements | 246.0 | 109.5 | 2.25× faster |
| minimum | 3 elements | 245.8 | 109.4 | 2.25× faster |
| copy | 3 elements | 330.5 | 147.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| maximum | 3 elements | 245.7 | 109.1 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,950.0 | 2.25× faster |
| integer negative | 3 elements, int64 | 216.9 | 96.2 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,150.0 | 4,500.0 | 2.26× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,850.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,300.0 | 2.26× faster |
| copysign | 1,024 elements | 702.0 | 310.0 | 2.26× faster |
| atleast 1d | 3 elements | 204.0 | 90.0 | 2.27× faster |
| operator.right shift | 1,024 elements | 568.2 | 250.6 | 2.27× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 260.0 | 2.27× faster |
| integer positive | 3 elements, int64 | 229.0 | 100.9 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,050.0 | 5,300.0 | 2.27× faster |
| sign | 3 elements | 226.2 | 99.2 | 2.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place floor divide | 3 elements | 800.0 | 350.0 | 2.29× faster |
| in-place bitwise and | 3 elements | 800.0 | 350.0 | 2.29× faster |
| integer greater | 3 elements, int64 | 243.2 | 106.3 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| left shift | 1,024 elements | 536.7 | 234.1 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,100.0 | 2.29× faster |
| integer not equal | 3 elements, int64 | 255.4 | 111.3 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 4,400.0 | 2.30× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,010.0 | 440.0 | 2.30× faster |
| bitwise invert | 3 elements | 220.9 | 96.1 | 2.30× faster |
| bitwise and | 3 elements | 256.1 | 111.4 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| operator.left shift | 1,024 elements | 533.4 | 231.9 | 2.30× faster |
| integer equal | 3 elements, int64 | 245.4 | 106.6 | 2.30× faster |
| atleast 1d | 1,024 elements | 209.5 | 91.0 | 2.30× faster |
| positive | 3 elements | 233.8 | 101.5 | 2.30× faster |
| integer less | 3 elements, int64 | 246.6 | 107.0 | 2.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| integer less equal | 3 elements, int64 | 243.7 | 105.5 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 262.7 | 113.6 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer greater equal | 3 elements, int64 | 244.9 | 105.5 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| not equal | 3 elements | 248.6 | 106.9 | 2.33× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 460.0 | 2.33× faster |
| greater | 3 elements | 248.1 | 106.6 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 4,720.0 | 2.34× faster |
| divmod | 1,024 elements | 5,200.0 | 2,223.9 | 2.34× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,000.0 | 2.34× faster |
| arccos | 1,024 elements | 4,315.9 | 1,842.9 | 2.34× faster |
| integer abs | 1,024 elements, int64 | 440.8 | 187.8 | 2.35× faster |
| interp.periodic | 1,024 elements | 25,924.0 | 11,008.5 | 2.35× faster |
| greater equal | 3 elements | 249.5 | 105.9 | 2.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 335.0 | 2.36× faster |
| copysign | 3 elements | 259.5 | 110.0 | 2.36× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| operator.left shift | 3 elements | 271.0 | 114.6 | 2.36× faster |
| integer operator.positive | 1,024 elements, int64 | 455.8 | 192.3 | 2.37× faster |
| 3D vector absolute value | pre-existing rows | 223.9 | 94.4 | 2.37× faster |
| less | 3 elements | 267.6 | 112.8 | 2.37× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,305.0 | 550.0 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| operator.floordiv | 3 elements | 272.0 | 114.5 | 2.38× faster |
| invert | 3 elements | 243.8 | 102.6 | 2.38× faster |
| less equal | 3 elements | 251.5 | 105.8 | 2.38× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| operator.right shift | 3 elements | 273.8 | 115.0 | 2.38× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 420.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer positive | 1,024 elements, int64 | 479.1 | 200.9 | 2.38× faster |
| integer absolute | 1,024 elements, int64 | 448.9 | 188.2 | 2.39× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,400.0 | 2.39× faster |
| integer absolute | 3 elements, int64 | 225.4 | 94.4 | 2.39× faster |
| round.decimals | 3 elements | 1,586.5 | 664.0 | 2.39× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,350.0 | 1,400.0 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| 2D vector unary plus | pre-existing rows | 235.1 | 97.8 | 2.40× faster |
| vstack | 1,024 elements | 1,590.5 | 661.5 | 2.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,100.0 | 2.41× faster |
| hypot | 1,024 elements | 4,260.0 | 1,763.1 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 2,185.0 | 2.42× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.1 | 111.1 | 2.42× faster |
| integer operator.bitwise and | 3 elements, int64 | 277.0 | 114.2 | 2.43× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 2,180.0 | 2.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,100.0 | 2.43× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| operator.xor | 3 elements | 281.9 | 116.0 | 2.43× faster |
| equal | 3 elements | 259.6 | 106.7 | 2.43× faster |
| result type | 1,024 elements | 174.7 | 71.8 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,150.0 | 2.43× faster |
| integer abs | 3 elements, int64 | 230.1 | 94.5 | 2.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,184.5 | 486.1 | 2.44× faster |
| result type | 3 elements | 166.7 | 68.4 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| atleast 2d | 3 elements | 381.5 | 156.5 | 2.44× faster |
| tan | 3 elements | 258.7 | 106.1 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,550.0 | 4,300.0 | 2.45× faster |
| atleast 2d | 1,024 elements | 384.0 | 156.5 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D vector absolute value | pre-existing rows | 219.7 | 89.5 | 2.45× faster |
| reshape | 1,024 elements | 530.0 | 215.5 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 238.6 | 97.0 | 2.46× faster |
| integer operator.equal | 3 elements, int64 | 278.8 | 113.3 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.less | 3 elements, int64 | 282.1 | 114.6 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,850.0 | 4,000.0 | 2.46× faster |
| operator.floordiv | 1,024 elements | 1,214.6 | 491.7 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 4,450.0 | 2.47× faster |
| sqrt | 3 elements | 220.5 | 89.2 | 2.47× faster |
| operator.divmod | 1,024 elements | 1,912.5 | 773.2 | 2.47× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,050.0 | 2.48× faster |
| negative | 3 elements | 235.6 | 94.9 | 2.48× faster |
| absolute | 3 elements | 225.4 | 90.5 | 2.49× faster |
| abs | 3 elements | 225.5 | 90.4 | 2.49× faster |
| integer operator.greater equal | 3 elements, int64 | 270.3 | 108.2 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 4,400.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| invert | 1,024 elements | 472.6 | 189.0 | 2.50× faster |
| bitwise not | 1,024 elements | 453.5 | 180.7 | 2.51× faster |
| bool | scalar 1,024 | 186.0 | 74.0 | 2.51× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 175.0 | 2.51× faster |
| 3D vector unary plus | pre-existing rows | 235.9 | 93.7 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,850.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| integer operator.remainder | 3 elements, int64 | 271.5 | 107.4 | 2.53× faster |
| integer operator.greater | 3 elements, int64 | 281.4 | 111.2 | 2.53× faster |
| integer divmod | 1,024 elements, int64 | 2,010.4 | 793.1 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,300.0 | 2.54× faster |
| bool | scalar 3 | 187.0 | 73.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 1,100.0 | 2.55× faster |
| floor | 3 elements | 234.5 | 92.1 | 2.55× faster |
| integer operator.absolute | 1,024 elements, int64 | 489.9 | 192.2 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 237.4 | 92.8 | 2.56× faster |
| arange | 3 elements | 274.4 | 107.2 | 2.56× faster |
| Array method: min | 3 elements | 377.8 | 147.4 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| ceil | 3 elements | 224.1 | 87.2 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,055.0 | 410.0 | 2.57× faster |
| shape | 1,024 elements | 193.0 | 75.0 | 2.57× faster |
| integer operator.not equal | 3 elements, int64 | 277.8 | 107.9 | 2.57× faster |
| Array method: prod | 3 elements | 442.0 | 171.5 | 2.58× faster |
| Output reuse: sum | 512 × 3, float64 | 4,795.0 | 1,860.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,800.0 | 2.58× faster |
| integer operator.less equal | 3 elements, int64 | 292.0 | 113.2 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| diag | 32 elements | 1,030.5 | 398.5 | 2.59× faster |
| unravel index | 3 elements | 531.5 | 205.5 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 2,700.0 | 2.59× faster |
| add | 3 elements | 258.3 | 99.6 | 2.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| bitwise invert | 1,024 elements | 471.2 | 180.8 | 2.61× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 610.0 | 2.61× faster |
| shape | 3 elements | 193.0 | 74.0 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 4,100.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,735.0 | 2.61× faster |
| searchsorted | 1,024 elements | 9,797.5 | 3,748.5 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,050.0 | 2.62× faster |
| nonzero | 3 elements | 434.5 | 166.0 | 2.62× faster |
| power | 3 elements | 267.6 | 102.1 | 2.62× faster |
| multiply | 3 elements | 244.6 | 93.3 | 2.62× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,235.0 | 2.62× faster |
| around.decimals | 3 elements | 1,587.0 | 605.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| full | 1,024 elements | 708.0 | 269.5 | 2.63× faster |
| log2 | 1,024 elements | 3,598.0 | 1,368.5 | 2.63× faster |
| cos | 1,024 elements | 4,444.7 | 1,689.6 | 2.63× faster |
| unravel index | 1,024 elements | 1,910.0 | 726.0 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,570.0 | 2.64× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 455.0 | 2.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| array equiv | 1,024 elements | 1,266.5 | 478.5 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| column stack | 3 elements | 1,143.0 | 431.5 | 2.65× faster |
| integer operator.absolute | 3 elements, int64 | 239.5 | 90.2 | 2.66× faster |
| log | 1,024 elements | 3,651.0 | 1,374.5 | 2.66× faster |
| integer operator.invert | 1,024 elements, int64 | 469.0 | 176.1 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 3,600.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 165.0 | 2.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 165.0 | 2.67× faster |
| pow | 3 elements | 285.7 | 107.0 | 2.67× faster |
| sinh | 1,024 elements | 6,416.0 | 2,402.5 | 2.67× faster |
| vstack | 3 elements | 1,228.0 | 459.5 | 2.67× faster |
| Array method: max | 3 elements | 378.1 | 141.4 | 2.67× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 415.0 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 4,100.0 | 2.68× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 890.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,150.0 | 4,150.0 | 2.69× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,735.0 | 1,390.0 | 2.69× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 290.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,970.0 | 730.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 6,340.0 | 2.70× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,570.0 | 580.0 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| ones | 1,024 elements | 786.6 | 290.5 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| integer operator.invert | 3 elements, int64 | 247.3 | 91.3 | 2.71× faster |
| Array method: any | 3 elements | 715.5 | 264.0 | 2.71× faster |
| sin out | 512 elements | 2,360.0 | 870.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 286.5 | 105.0 | 2.73× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| 3D vector negation | pre-existing rows | 249.4 | 91.2 | 2.73× faster |
| array equal | 1,024 elements | 1,078.0 | 394.0 | 2.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 4,000.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,500.0 | 2.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 450.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,100.0 | 2.76× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 290.0 | 2.76× faster |
| transpose | 1 × 3 | 311.0 | 112.5 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| subtract | 3 elements | 245.4 | 88.5 | 2.77× faster |
| arctan2 | 1,024 elements | 8,930.4 | 3,217.1 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,500.0 | 2.78× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 270.0 | 2.78× faster |
| Output reuse: logical not | 512 × 3, float64 | 945.0 | 340.0 | 2.78× faster |
| sin | 1,024 elements | 3,948.3 | 1,420.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,400.0 | 2.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,410.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,765.0 | 990.0 | 2.79× faster |
| reshape | 3 elements | 550.5 | 197.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| frombuffer | 3 elements | 219.5 | 78.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 280.0 | 2.82× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 4,100.0 | 2.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 650.0 | 2.83× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 650.0 | 2.83× faster |
| outer | 1,024 elements | 6,405.0 | 2,262.5 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 840.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,300.0 | 2.84× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 760.0 | 2.84× faster |
| full like | 1,024 elements | 856.0 | 301.0 | 2.84× faster |
| frombuffer | 1,024 elements | 222.0 | 78.0 | 2.85× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 830.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| nanmax | 1,024 elements, finite/NaN | 1,770.0 | 618.0 | 2.86× faster |
| nanmin | 1,024 elements, finite/NaN | 1,763.5 | 615.5 | 2.87× faster |
| 3D vector addition | pre-existing rows | 273.1 | 95.3 | 2.87× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,175.0 | 410.0 | 2.87× faster |
| diag | 3 elements | 795.5 | 277.5 | 2.87× faster |
| Array method: sum | 1,024 elements | 509.3 | 176.9 | 2.88× faster |
| 2D vector addition | pre-existing rows | 266.7 | 92.6 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,400.0 | 4,300.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 1,350.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| 2D vector negation | pre-existing rows | 250.8 | 86.8 | 2.89× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,850.0 | 4,100.0 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| Output reuse: clip | 8 × 3, float64 | 1,390.0 | 480.0 | 2.90× faster |
| Arguments: unique equal nan | 512 elements | 7,745.0 | 2,670.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| count nonzero | 3 elements | 239.5 | 82.5 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| transpose | 16 × 64 | 311.5 | 107.0 | 2.91× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| all | 1,024 elements | 1,309.9 | 447.6 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| stack | 1,024 elements | 1,811.7 | 616.3 | 2.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 170.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 2,000.0 | 2.95× faster |
| logical xor | 1,024 elements | 854.6 | 289.2 | 2.96× faster |
| int64 | scalar 3 | 213.5 | 72.0 | 2.97× faster |
| divmod | 3 elements | 539.2 | 181.8 | 2.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,050.0 | 1,700.0 | 2.97× faster |
| intp | scalar 1,024 | 217.0 | 72.5 | 2.99× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 170.0 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,680.0 | 560.0 | 3.00× faster |
| intp | scalar 3 | 218.0 | 72.5 | 3.01× faster |
| int64 | scalar 1,024 | 217.0 | 72.0 | 3.01× faster |
| Arguments: interp period | 512 elements | 9,410.0 | 3,120.0 | 3.02× faster |
| array equiv | 3 elements | 1,045.5 | 346.5 | 3.02× faster |
| eye | 32 × 32 | 1,032.0 | 342.0 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,950.0 | 3.03× faster |
| diagonal | 1 × 3 | 533.0 | 176.0 | 3.03× faster |
| 3D vector subtraction | pre-existing rows | 268.8 | 88.6 | 3.03× faster |
| normalize | 1,024 elements | 1,873.3 | 616.6 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,950.0 | 1,300.0 | 3.04× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 260.0 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 14,795.0 | 4,850.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| diagonal | 32 × 32 | 540.5 | 176.5 | 3.06× faster |
| isneginf | 1,024 elements | 1,083.5 | 353.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 407.7 | 131.4 | 3.10× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,354.3 | 436.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,200.0 | 3.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 725.0 | 3.12× faster |
| flip | 1,024 elements | 363.5 | 116.5 | 3.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 1,200.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| flip | 3 elements | 364.5 | 116.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 4,900.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,815.0 | 4,685.0 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,150.0 | 3.16× faster |
| arange | 1,024 elements | 623.8 | 197.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,800.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| random.randint | 1,024 elements | 8,727.0 | 2,755.5 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,890.0 | 4,700.0 | 3.17× faster |
| 2D vector component-wise multiplication | pre-existing rows | 269.7 | 85.1 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,550.0 | 4,900.0 | 3.17× faster |
| integer power | 1,024 elements, int64 | 1,508.4 | 475.2 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| Arguments: std correction | 512 × 3, float64 | 14,900.0 | 4,690.0 | 3.18× faster |
| integer operator.power | 1,024 elements, int64 | 1,583.4 | 497.8 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 2,380.0 | 3.18× faster |
| sort | 3 elements, non-monotonic | 593.5 | 186.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| Output reuse: mean | 512 × 3, float64 | 5,950.0 | 1,860.0 | 3.20× faster |
| eye | 2 × 2 | 803.0 | 251.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 250.0 | 3.20× faster |
| 2D vector subtraction | pre-existing rows | 268.2 | 83.8 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,050.0 | 4,700.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 165.0 | 3.21× faster |
| array equal | 3 elements | 845.5 | 263.0 | 3.21× faster |
| integer pow | 1,024 elements, int64 | 1,581.4 | 491.2 | 3.22× faster |
| trace | 32 × 32 | 805.5 | 250.0 | 3.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,940.0 | 600.0 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,250.0 | 3.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.5 | 85.9 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 4,700.0 | 3.26× faster |
| Arguments: index range | 8 × 3, float64 | 1,500.0 | 460.0 | 3.26× faster |
| Array method: prod | 1,024 elements | 1,654.5 | 507.0 | 3.26× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,125.0 | 650.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| Array method: sum | 3 elements | 353.5 | 107.7 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 18,460.0 | 5,611.9 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,000.0 | 3.30× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,255.0 | 380.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,160.0 | 650.0 | 3.32× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,095.0 | 630.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 4,500.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| Array protocol: iter | 3 int64 elements | 456.7 | 137.0 | 3.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,150.0 | 3.35× faster |
| ravel multi index | 3 elements | 646.5 | 193.0 | 3.35× faster |
| positive | 1,024 elements | 646.2 | 192.7 | 3.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 4,500.0 | 3.36× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,090.0 | 2,110.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| fliplr | 3 elements | 289.0 | 85.5 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,950.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| argmax | 1,024 elements | 1,051.0 | 310.0 | 3.39× faster |
| squeeze | 1 × 3 | 247.5 | 73.0 | 3.39× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 280.0 | 3.39× faster |
| Array method: any | 1,024 elements | 866.0 | 254.5 | 3.40× faster |
| linspace: dtype=float64 | 512 samples | 3,310.0 | 970.0 | 3.41× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| fliplr | 1,024 elements | 294.0 | 85.5 | 3.44× faster |
| log10 | 1,024 elements | 5,261.0 | 1,528.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 900.0 | 3.44× faster |
| cumprod | 1,024 elements | 4,523.3 | 1,311.9 | 3.45× faster |
| integer mod | 1,024 elements, int64 | 1,627.5 | 472.0 | 3.45× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,450.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| matmul | 3 elements | 466.5 | 134.9 | 3.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| trace | 1 × 3 | 818.0 | 235.0 | 3.48× faster |
| nonzero | 1,024 elements | 2,404.0 | 690.0 | 3.48× faster |
| stack | 3 elements | 1,315.5 | 377.2 | 3.49× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,647.4 | 470.7 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 280.0 | 3.50× faster |
| integer remainder | 1,024 elements, int64 | 1,714.9 | 489.5 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,290.0 | 650.0 | 3.52× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 280.0 | 3.54× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 240.0 | 3.54× faster |
| frombuffer.offset | 1,024 elements | 418.0 | 118.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| frombuffer.offset | 3 elements | 417.0 | 117.5 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 340.0 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 290.0 | 3.59× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 1,940.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,050.0 | 570.0 | 3.60× faster |
| random.rand | 3 elements | 457.0 | 127.0 | 3.60× faster |
| where | 3 elements | 494.2 | 137.3 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| moveaxis | 1 × 3 | 1,993.0 | 553.0 | 3.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,805.0 | 500.0 | 3.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,250.0 | 900.0 | 3.61× faster |
| mod | 1,024 elements | 4,965.1 | 1,373.9 | 3.61× faster |
| remainder | 1,024 elements | 4,928.1 | 1,362.8 | 3.62× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,150.0 | 1,700.0 | 3.62× faster |
| Output reuse: var | 512 × 3, float64 | 14,365.0 | 3,970.0 | 3.62× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,100.0 | 580.0 | 3.62× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.7 | 141.6 | 3.62× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 4,500.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 500.0 | 3.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.0 | 560.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,060.0 | 290.0 | 3.66× faster |
| ix  | 1,024 elements | 1,758.6 | 481.0 | 3.66× faster |
| meshgrid | two 32-element vectors | 7,724.0 | 2,109.0 | 3.66× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,795.0 | 490.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 210.0 | 3.67× faster |
| flatnonzero | 3 elements | 819.5 | 222.5 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| vecdot | 3 elements | 409.0 | 111.0 | 3.68× faster |
| broadcast arrays | 3 elements | 974.0 | 264.0 | 3.69× faster |
| ix  | 3 elements | 1,745.0 | 472.7 | 3.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 514.1 | 139.0 | 3.70× faster |
| flatnonzero | 1,024 elements | 2,804.5 | 758.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 496.2 | 134.0 | 3.70× faster |
| broadcast arrays | 1,024 elements | 989.5 | 267.0 | 3.71× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.0 | 1,500.0 | 3.71× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 455.0 | 3.71× faster |
| diff | 1,024 elements | 1,728.0 | 465.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,050.0 | 550.0 | 3.73× faster |
| linalg.norm | 1,024 elements | 1,242.5 | 332.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| hstack | 1,024 elements | 1,342.5 | 356.7 | 3.76× faster |
| 2D vector addition | indexed row, tuple as right operand | 519.5 | 137.8 | 3.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 950.0 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 516.0 | 136.0 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 516.2 | 136.0 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 458.5 | 120.7 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,050.0 | 3.81× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 519.1 | 136.2 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 534.1 | 139.9 | 3.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 450.0 | 3.82× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 800.0 | 3.82× faster |
| fromiter | 1,024 elements | 13,539.0 | 3,537.0 | 3.83× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,240.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,450.0 | 900.0 | 3.83× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 805.0 | 210.0 | 3.83× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 505.1 | 131.6 | 3.84× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 440.0 | 3.84× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 190.0 | 3.84× faster |
| diff | 3 elements | 1,439.0 | 374.5 | 3.84× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 533.6 | 138.8 | 3.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| moveaxis | 16 × 64 | 2,235.0 | 580.5 | 3.85× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 1,230.0 | 3.85× faster |
| identity | 32 × 32 | 1,401.0 | 363.5 | 3.85× faster |
| 3D vector addition | indexed row, tuple as right operand | 530.5 | 137.6 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| matmul | 1,024 elements | 890.7 | 230.6 | 3.86× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 439.0 | 113.6 | 3.86× faster |
| linspace: dtype=int64 | 512 samples | 3,990.0 | 1,030.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 531.6 | 136.9 | 3.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| isposinf | 1,024 elements | 1,382.0 | 354.5 | 3.90× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 429.1 | 109.7 | 3.91× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 350.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,010.0 | 2,300.0 | 3.92× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| Arguments: var correction | 512 × 3, float64 | 14,395.0 | 3,660.0 | 3.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,510.0 | 3,685.0 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 540.1 | 137.0 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 438.1 | 111.1 | 3.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 540.0 | 3.94× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,380.0 | 3,630.0 | 3.96× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 527.8 | 133.2 | 3.96× faster |
| linspace: dtype=bool | 512 samples | 3,610.0 | 910.0 | 3.97× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 350.0 | 3.97× faster |
| 2D vector subtraction | existing row, tuple as right operand | 436.4 | 109.7 | 3.98× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.0 | 560.0 | 3.98× faster |
| where | 1,024 elements | 1,126.9 | 281.9 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 850.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| take | 3 elements | 667.0 | 166.5 | 4.01× faster |
| integer divide | 3 elements, int64 | 544.6 | 135.7 | 4.01× faster |
| deg2rad | 1,024 elements | 1,190.5 | 296.6 | 4.01× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,245.0 | 310.0 | 4.02× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,000.0 | 1,740.0 | 4.02× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,990.0 | 1,240.0 | 4.02× faster |
| integer true divide | 3 elements, int64 | 520.2 | 129.2 | 4.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,000.0 | 1,240.0 | 4.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 451.4 | 111.7 | 4.04× faster |
| radians | 1,024 elements | 1,190.0 | 294.1 | 4.05× faster |
| squared distance | 1,024 elements | 1,325.9 | 327.6 | 4.05× faster |
| 3D vector addition | indexed row, tuple as left operand | 556.2 | 137.2 | 4.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D vector addition | existing row, tuple as left operand | 431.6 | 105.8 | 4.08× faster |
| 2D vector addition | existing row, tuple as right operand | 439.1 | 107.6 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as left operand | 433.6 | 105.7 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| 3D vector subtraction | existing row, tuple as right operand | 457.6 | 111.4 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 562.7 | 136.8 | 4.11× faster |
| rollaxis | 16 × 64 | 537.0 | 130.5 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 850.0 | 4.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 850.0 | 4.12× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 370.0 | 4.14× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 425.7 | 102.8 | 4.14× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 420.0 | 4.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,550.0 | 7,350.0 | 4.16× faster |
| degrees | 1,024 elements | 1,266.9 | 304.1 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| identity | 2 × 2 | 1,118.0 | 268.0 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,818.0 | 5,224.2 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| Array method: all | 3 elements | 612.6 | 146.5 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 460.5 | 110.1 | 4.18× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 445.6 | 106.2 | 4.20× faster |
| rad2deg | 1,024 elements | 1,192.9 | 284.1 | 4.20× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,395.0 | 6,275.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| ones like | 1,024 elements | 1,185.0 | 279.5 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as left operand | 455.4 | 107.3 | 4.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as left operand | 455.1 | 106.9 | 4.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 830.0 | 4.29× faster |
| repeat | 1,024 elements | 2,016.5 | 469.0 | 4.30× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,680.0 | 390.0 | 4.31× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,355.0 | 1,010.0 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| rollaxis | 1 × 3 | 565.0 | 130.5 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| integer operator.true divide | 3 elements, int64 | 567.2 | 130.5 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Array protocol: iter | 1,024 int64 elements | 22,320.0 | 5,077.2 | 4.40× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,525.0 | 6,940.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,434.5 | 1,007.5 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 850.0 | 4.41× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,975.0 | 900.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| expand dims | 3 elements | 1,246.5 | 281.0 | 4.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| unique: return index | 512 elements | 8,610.0 | 1,940.0 | 4.44× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,950.0 | 890.0 | 4.44× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 180.0 | 4.44× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.0 | 280.0 | 4.46× faster |
| Output reuse: amax | 512 × 3, float64 | 8,940.0 | 2,000.0 | 4.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 850.0 | 4.47× faster |
| around | 1,024 elements | 910.0 | 203.5 | 4.47× faster |
| full like | 3 elements | 615.5 | 137.5 | 4.48× faster |
| operator.matmul | 3 elements | 444.5 | 99.0 | 4.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,975.0 | 660.0 | 4.51× faster |
| ptp | 1,024 elements | 1,586.0 | 351.5 | 4.51× faster |
| broadcast shapes | 3 elements | 1,078.0 | 238.5 | 4.52× faster |
| 3D vector addition | existing row, tuple as right operand | 486.9 | 107.7 | 4.52× faster |
| Output reuse: prod | 512 × 3, float64 | 4,295.0 | 950.0 | 4.52× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| 3D vector dot product | pre-existing rows | 351.8 | 77.7 | 4.53× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 510.0 | 4.53× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 560.0 | 4.55× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,950.0 | 2,400.0 | 4.56× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 800.0 | 4.56× faster |
| round | 1,024 elements | 894.6 | 196.0 | 4.56× faster |
| expand dims | 1,024 elements | 1,270.0 | 278.0 | 4.57× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 175.0 | 4.57× faster |
| vecdot | 1,024 elements | 846.0 | 185.0 | 4.57× faster |
| argwhere | 1,024 elements | 3,522.8 | 769.6 | 4.58× faster |
| bincount | 1,024 elements | 1,409.0 | 307.5 | 4.58× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 475.3 | 103.7 | 4.58× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 420.0 | 4.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,635.0 | 6,220.0 | 4.60× faster |
| linspace: endpoint=False | 512 samples | 2,880.0 | 625.0 | 4.61× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,890.0 | 410.0 | 4.61× faster |
| dot | 3 elements | 351.9 | 76.2 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 160.0 | 4.62× faster |
| 2D vector cross product | pre-existing rows | 336.7 | 72.7 | 4.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 360.0 | 4.64× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,160.0 | 1,110.0 | 4.65× faster |
| full | 3 elements | 482.5 | 103.5 | 4.66× faster |
| broadcast to | 3 elements | 1,720.0 | 367.0 | 4.69× faster |
| operator.matmul | 1,024 elements | 876.5 | 187.0 | 4.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 800.0 | 4.69× faster |
| 2D vector dot product | pre-existing rows | 356.7 | 76.0 | 4.69× faster |
| interp.unordered | 3 elements | 573.0 | 122.0 | 4.70× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 550.0 | 4.73× faster |
| broadcast to | 1,024 elements | 1,735.5 | 366.5 | 4.74× faster |
| interp | 3 elements | 571.0 | 120.5 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,300.0 | 4.74× faster |
| meshgrid | two 3-element vectors | 7,228.0 | 1,522.5 | 4.75× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,000.0 | 4.75× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 1,300.0 | 4.77× faster |
| array split | 1,024 elements | 4,650.5 | 971.0 | 4.79× faster |
| Output reuse: logical and | 8 × 3, float64 | 940.0 | 195.0 | 4.82× faster |
| repeat | 3 elements | 666.5 | 138.0 | 4.83× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 310.0 | 4.84× faster |
| clip | 1,024 elements | 1,707.4 | 352.8 | 4.84× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,840.0 | 380.0 | 4.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,700.0 | 970.0 | 4.85× faster |
| interp | 1,024 elements | 3,520.5 | 726.5 | 4.85× faster |
| distance | 1,024 elements | 1,804.0 | 371.6 | 4.85× faster |
| Output reuse: stack | 512 × 3, float64 | 4,995.0 | 1,025.0 | 4.87× faster |
| Output reuse: take | 512 × 3, float64 | 2,120.0 | 435.0 | 4.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| array split | 3 elements | 4,015.5 | 821.5 | 4.89× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 200.0 | 4.90× faster |
| array | 1,024 elements | 18,536.0 | 3,782.3 | 4.90× faster |
| split | 1,024 elements | 5,130.0 | 1,039.5 | 4.94× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,445.0 | 490.0 | 4.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,000.0 | 800.0 | 5.00× faster |
| inner | 3 elements | 485.5 | 97.0 | 5.01× faster |
| inner | 1,024 elements | 947.5 | 187.5 | 5.05× faster |
| Array method: mean | 1,024 elements | 1,570.5 | 310.5 | 5.06× faster |
| broadcast shapes | 1,024 elements | 1,219.5 | 240.0 | 5.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 2,300.0 | 5.09× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,685.0 | 910.0 | 5.15× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 190.0 | 5.16× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,430.0 | 470.0 | 5.17× faster |
| dot | 1,024 elements | 815.8 | 157.3 | 5.19× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,580.0 | 690.0 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| split | 3 elements | 4,969.0 | 952.5 | 5.22× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 450.0 | 5.22× faster |
| squared length | 1,024 elements | 818.4 | 155.4 | 5.27× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,055.0 | 200.0 | 5.28× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,030.0 | 1,700.0 | 5.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Output reuse: sum | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 700.0 | 5.43× faster |
| squared length | 3 elements | 383.5 | 70.5 | 5.44× faster |
| amin | 1,024 elements | 1,022.0 | 187.6 | 5.45× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,270.0 | 600.0 | 5.45× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 200.0 | 5.45× faster |
| linalg.det | 32 × 32 | 6,397.1 | 1,173.0 | 5.45× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,750.0 | 320.0 | 5.47× faster |
| 3D vector squared length | pre-existing rows | 389.7 | 71.0 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,760.0 | 320.0 | 5.50× faster |
| determinant | 32 × 32 | 6,710.1 | 1,219.7 | 5.50× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,140.0 | 930.0 | 5.53× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,970.0 | 1,260.0 | 5.53× faster |
| Array method: mean | 3 elements | 1,418.0 | 255.5 | 5.55× faster |
| amax | 1,024 elements | 1,031.7 | 185.8 | 5.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 280.0 | 5.57× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,005.0 | 180.0 | 5.58× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 155.0 | 5.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 800.0 | 5.62× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.0 | 225.0 | 5.64× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,000.0 | 530.0 | 5.66× faster |
| argmin | 1,024 elements | 1,049.5 | 185.0 | 5.67× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 190.0 | 5.68× faster |
| prod | 1,024 elements | 2,565.5 | 450.5 | 5.69× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,585.0 | 450.0 | 5.74× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,820.0 | 490.0 | 5.76× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 220.0 | 5.77× faster |
| 2D vector squared length | pre-existing rows | 412.6 | 70.6 | 5.84× faster |
| Array protocol: contains | 1,024 int64 elements | 1,205.0 | 205.0 | 5.88× faster |
| Arguments: unique options | 512 elements | 16,355.0 | 2,780.0 | 5.88× faster |
| ravel multi index | 1,024 elements | 3,978.0 | 673.0 | 5.91× faster |
| Output reuse: amax | 8 × 3, float64 | 1,425.0 | 240.0 | 5.94× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,940.0 | 2,850.0 | 5.94× faster |
| diagflat | 32 elements | 2,654.0 | 445.5 | 5.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 750.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 1,900.0 | 6.00× faster |
| Output reuse: all | 8 × 3, float64 | 1,320.0 | 220.0 | 6.00× faster |
| std | 1,024 elements | 6,854.5 | 1,140.0 | 6.01× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,410.0 | 6.01× faster |
| hstack | 3 elements | 898.9 | 149.3 | 6.02× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 220.0 | 6.05× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,375.0 | 1,700.0 | 6.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,110.0 | 1,650.0 | 6.13× faster |
| Output reuse: amin | 8 × 3, float64 | 1,410.0 | 230.0 | 6.13× faster |
| searchsorted | 3 elements | 714.5 | 116.0 | 6.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,125.0 | 1,640.0 | 6.17× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 310.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| zeros like | 1,024 elements | 926.5 | 148.9 | 6.22× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,690.0 | 270.0 | 6.26× faster |
| argmax | 3 elements | 763.0 | 121.5 | 6.28× faster |
| isclose | 1,024 elements | 10,935.5 | 1,739.0 | 6.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,640.0 | 4,040.0 | 6.35× faster |
| ones | 3 elements | 549.7 | 86.6 | 6.35× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,985.0 | 470.0 | 6.35× faster |
| argmin | 3 elements | 773.0 | 121.0 | 6.39× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,030.0 | 470.0 | 6.45× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 200.0 | 6.45× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 420.0 | 6.50× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 415.0 | 6.51× faster |
| sum | 1,024 elements | 1,126.2 | 171.3 | 6.57× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,310.0 | 1,110.0 | 6.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 1,800.0 | 6.67× faster |
| round | 3 elements | 660.8 | 99.1 | 6.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,415.0 | 2,310.0 | 6.67× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,070.0 | 160.0 | 6.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,400.0 | 1,100.0 | 6.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 1,000.0 | 6.75× faster |
| around | 3 elements | 793.0 | 117.0 | 6.78× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,885.0 | 4,235.0 | 6.82× faster |
| linspace | 1,024 elements | 3,202.4 | 468.7 | 6.83× faster |
| random.uniform | 3 elements | 1,130.5 | 165.0 | 6.85× faster |
| ones like | 3 elements | 776.0 | 112.5 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| unique: return index | 8 elements | 2,830.0 | 410.0 | 6.90× faster |
| argsort | 3 elements, non-monotonic | 927.0 | 133.0 | 6.97× faster |
| allclose | 1,024 elements | 11,489.5 | 1,642.5 | 7.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,083.5 | 2,855.5 | 7.03× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,350.0 | 190.0 | 7.11× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.0 | 250.0 | 7.12× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 150.0 | 7.13× faster |
| outer | 3 elements | 1,087.5 | 152.0 | 7.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| isneginf | 3 elements | 846.5 | 117.0 | 7.24× faster |
| tile | 1,024 elements | 2,421.5 | 334.0 | 7.25× faster |
| linspace: dtype=int64 | 8 samples | 3,270.0 | 450.0 | 7.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| zeros like | 3 elements | 680.5 | 92.8 | 7.33× faster |
| linspace: dtype=float64 | 8 samples | 2,860.0 | 390.0 | 7.33× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,665.0 | 3,495.0 | 7.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| diagflat | 3 elements | 2,460.5 | 330.0 | 7.46× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,790.0 | 240.0 | 7.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,475.0 | 3,525.0 | 7.51× faster |
| prod | 3 elements | 940.0 | 124.5 | 7.55× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 350.0 | 7.57× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 405.0 | 7.60× faster |
| ptp | 3 elements | 1,405.5 | 184.5 | 7.62× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,200.0 | 1,600.0 | 7.62× faster |
| any | 3 elements | 1,206.0 | 158.0 | 7.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 320.0 | 7.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,060.0 | 3,450.0 | 7.84× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,555.0 | 3,385.0 | 7.84× faster |
| nansum | 1,024 elements, finite/NaN | 4,341.0 | 552.5 | 7.86× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,305.0 | 420.0 | 7.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 800.0 | 7.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,540.0 | 3,455.0 | 7.97× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,360.0 | 170.0 | 8.00× faster |
| Arguments: interp period | 8 elements | 5,825.0 | 720.0 | 8.09× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,095.0 | 3,590.0 | 8.10× faster |
| cumsum | 3 elements | 1,031.0 | 127.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D vector squared distance | pre-existing rows | 641.1 | 77.9 | 8.23× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,820.0 | 220.0 | 8.27× faster |
| 3D vector squared distance | pre-existing rows | 635.5 | 76.6 | 8.30× faster |
| mean | 1,024 elements | 1,839.5 | 218.0 | 8.44× faster |
| amax | 3 elements | 906.5 | 105.9 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,930.0 | 225.0 | 8.58× faster |
| any | 1,024 elements | 1,362.5 | 158.5 | 8.60× faster |
| amin | 3 elements | 901.8 | 104.8 | 8.60× faster |
| isposinf | 3 elements | 1,037.5 | 119.5 | 8.68× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,475.0 | 1,550.0 | 8.69× faster |
| indices | 2 × 2 | 1,657.0 | 189.5 | 8.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| interp.unordered | 1,024 elements | 47,508.0 | 5,401.5 | 8.80× faster |
| sum | 3 elements | 982.4 | 111.1 | 8.84× faster |
| squared distance | 3 elements | 647.2 | 72.3 | 8.95× faster |
| 2D vector length (norm) | pre-existing rows | 749.7 | 82.6 | 9.08× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,370.0 | 260.0 | 9.12× faster |
| cumprod | 3 elements | 977.4 | 107.2 | 9.12× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 180.0 | 9.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 700.0 | 9.21× faster |
| cross | 1,024 × 3 | 16,510.5 | 1,790.5 | 9.22× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,845.0 | 200.0 | 9.22× faster |
| clip | 3 elements | 1,362.8 | 147.7 | 9.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 650.0 | 9.31× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 650.0 | 9.38× faster |
| fabs | 1,024 elements | 2,126.5 | 224.5 | 9.47× faster |
| interp.periodic | 3 elements | 5,991.0 | 632.0 | 9.48× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,370.0 | 250.0 | 9.48× faster |
| linalg.norm | 3 elements | 758.7 | 79.4 | 9.56× faster |
| 3D vector distance | pre-existing rows | 1,053.8 | 108.0 | 9.76× faster |
| Output reuse: mean | 8 × 3, float64 | 2,355.0 | 240.0 | 9.81× faster |
| roll | 1,024 elements | 4,556.0 | 463.0 | 9.84× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| Output reuse: any | 512 × 3, float64 | 5,160.0 | 510.0 | 10.12× faster |
| all | 3 elements | 1,116.7 | 109.7 | 10.18× faster |
| 2D vector distance | pre-existing rows | 1,047.0 | 102.5 | 10.21× faster |
| distance | 3 elements | 1,043.7 | 101.8 | 10.25× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,092.0 | 2,032.5 | 10.38× faster |
| 3D vector length (norm) | pre-existing rows | 834.6 | 79.5 | 10.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| nansum | 3 elements, finite/NaN | 2,290.5 | 211.5 | 10.83× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 185.0 | 10.86× faster |
| mean | 3 elements | 1,698.5 | 155.0 | 10.96× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,510.0 | 770.0 | 11.05× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| Output reuse: all | 512 × 3, float64 | 5,290.0 | 470.0 | 11.26× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.0 | 600.0 | 11.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 270.0 | 11.41× faster |
| Output reuse: std | 8 × 3, float64 | 5,580.0 | 470.0 | 11.87× faster |
| Output reuse: var | 8 × 3, float64 | 5,300.0 | 445.0 | 11.91× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,320.0 | 1,030.0 | 11.96× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,760.0 | 230.0 | 12.00× faster |
| normalize | 3 elements | 1,162.3 | 88.6 | 13.12× faster |
| determinant | 3 × 3 | 1,513.1 | 115.2 | 13.13× faster |
| random.randint | 3 elements | 2,677.0 | 201.5 | 13.29× faster |
| linalg.det | 3 × 3 | 1,577.2 | 118.4 | 13.32× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,800.0 | 2,140.0 | 13.46× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,355.0 | 2,080.0 | 13.63× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,185.0 | 2,140.0 | 13.64× faster |
| Arguments: unique equal nan | 8 elements | 4,960.0 | 360.0 | 13.78× faster |
| linspace | 3 elements | 2,545.5 | 184.5 | 13.80× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,680.0 | 2,075.0 | 13.82× faster |
| unique: return counts | 8 elements | 5,140.0 | 370.0 | 13.89× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,365.0 | 2,040.0 | 13.90× faster |
| 3D vector normalization | pre-existing rows | 1,276.7 | 91.6 | 13.94× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,360.0 | 2,100.0 | 13.98× faster |
| 2D vector normalization | pre-existing rows | 1,260.3 | 88.3 | 14.27× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,885.0 | 2,140.0 | 14.43× faster |
| argwhere | 3 elements | 1,623.0 | 111.9 | 14.50× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,665.0 | 2,105.0 | 14.57× faster |
| nanmax | 3 elements, finite/NaN | 1,666.0 | 113.0 | 14.74× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,465.0 | 370.0 | 14.77× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,655.0 | 510.0 | 15.01× faster |
| nanmin | 3 elements, finite/NaN | 1,647.5 | 109.5 | 15.05× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,890.0 | 520.0 | 15.17× faster |
| roll | 3 elements | 4,401.0 | 287.5 | 15.31× faster |
| Array protocol: contains | 3 int64 elements | 1,053.2 | 68.0 | 15.49× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,720.0 | 560.0 | 15.57× faster |
| tile | 3 elements | 2,172.5 | 138.0 | 15.74× faster |
| Arguments: var correction | 8 × 3, float64 | 5,690.0 | 360.0 | 15.81× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,760.0 | 360.0 | 16.00× faster |
| Arguments: std correction | 8 × 3, float64 | 5,700.0 | 350.0 | 16.29× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,760.0 | 1,580.0 | 16.30× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,625.0 | 345.0 | 16.30× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,715.0 | 1,570.0 | 16.38× faster |
| Arguments: unique options | 8 elements | 8,875.0 | 540.0 | 16.44× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,355.0 | 325.0 | 16.48× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,480.0 | 1,530.0 | 17.31× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,115.0 | 1,540.0 | 18.26× faster |
| unique | 1,024 elements | 8,192.0 | 436.6 | 18.76× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,220.0 | 800.0 | 20.27× faster |
| unique | 3 elements | 4,800.0 | 200.1 | 23.99× faster |
| std | 3 elements | 5,152.0 | 210.0 | 24.53× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,385.0 | 620.0 | 31.27× faster |
| unique: axis=0, return counts | 512 × 2 | 134,360.0 | 4,190.0 | 32.07× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,195.0 | 4,530.0 | 32.71× faster |
| isclose | 3 elements | 8,786.5 | 262.0 | 33.54× faster |
| unique: axis=0, return index | 8 × 2 | 16,310.0 | 480.0 | 33.98× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,020.0 | 635.0 | 34.68× faster |
| unique: axis=0, return counts | 8 × 2 | 18,035.0 | 490.0 | 36.81× faster |
| unique: axis=0, return index | 512 × 2 | 142,740.0 | 3,830.0 | 37.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,710.0 | 5,015.0 | 37.43× faster |
| allclose | 3 elements | 9,547.5 | 142.5 | 67.00× faster |
| cross | 3 elements | 11,026.0 | 92.9 | 118.69× faster |
| 3D vector cross product | pre-existing rows | 10,991.0 | 92.6 | 118.69× faster |
| Array protocol: repr | 3 int64 elements | 13,600.0 | 107.2 | 126.87× faster |
| coplanar | 4 points | 13,927.0 | 50.5 | 275.78× faster |
| coplanar | 1,024 points | 697,867.9 | 978.5 | 713.20× faster |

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
