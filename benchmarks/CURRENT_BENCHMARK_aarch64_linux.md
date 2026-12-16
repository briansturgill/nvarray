# nvarray full benchmark (aarch64, linux)

**2026-12-16 11:26 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.79× faster** · Average nvarray vs NumPy: **4.36× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 67.5 | 70.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.0 | 71.0 | 1.03× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 88,510.0 | 89,807.5 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 68.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.5 | 70.0 | 1.01× slower |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 54.0 | 53.8 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 56.4 | 56.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 215.8 | 206.4 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,772.0 | 15,950.0 | 1.05× faster |
| Array method: tolist | 3 elements | 135.0 | 126.4 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,573.0 | 72,501.5 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,992.0 | 68,056.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 96.9 | 87.6 | 1.11× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,223.1 | 1,066.3 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 234.5 | 200.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,151.0 | 50,752.5 | 1.19× faster |
| Array method: reshape | 1,024 elements | 167.3 | 141.1 | 1.19× faster |
| Array method: transpose | 1,024 elements | 191.5 | 161.5 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,471.6 | 1,240.9 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 157.5 | 132.0 | 1.19× faster |
| Array method: transpose | 3 elements | 189.0 | 158.0 | 1.20× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array protocol: reversed | 3 int64 elements | 281.5 | 226.3 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| zeros | 1,024 elements | 202.3 | 158.1 | 1.28× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 610.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 114.2 | 86.5 | 1.32× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: reshape | 3 elements | 168.1 | 124.4 | 1.35× faster |
| Array method: ravel | 3 elements | 119.2 | 87.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,080.0 | 9,360.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| random.seed | seed value | 1,333.0 | 951.0 | 1.40× faster |
| empty | 1,024 elements | 149.0 | 106.1 | 1.40× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,980.0 | 9,815.0 | 1.42× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,540.0 | 9,290.0 | 1.46× faster |
| sqrt | 1,024 elements | 580.0 | 396.6 | 1.46× faster |
| multiply | 1,024 elements | 435.0 | 297.1 | 1.46× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| nvarray | 3 elements | 134.4 | 90.2 | 1.49× faster |
| empty | 3 elements | 123.6 | 82.9 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 630.0 | 420.0 | 1.50× faster |
| random.rand | 1,024 elements | 3,702.0 | 2,468.0 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 430.0 | 1.51× faster |
| float64 | scalar 3 | 124.0 | 82.0 | 1.51× faster |
| float64 | scalar 1,024 | 124.0 | 81.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| zeros | 3 elements | 134.5 | 88.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,805.5 | 1,834.7 | 1.53× faster |
| iterable | 1,024 elements | 113.0 | 73.5 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| iterable | 3 elements | 113.0 | 73.0 | 1.55× faster |
| array | 3 elements | 215.4 | 139.1 | 1.55× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| equal | 1,024 elements | 406.6 | 260.9 | 1.56× faster |
| arctan | 1,024 elements | 3,385.0 | 2,161.5 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,160.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| integer less | 1,024 elements, int64 | 392.9 | 248.5 | 1.58× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: divide | 512 × 3, float64 | 690.0 | 435.0 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 395.5 | 249.0 | 1.59× faster |
| integer subtract | 1,024 elements, int64 | 475.1 | 298.9 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,170.0 | 3,880.0 | 1.59× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,170.0 | 3,880.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 335.0 | 210.0 | 1.60× faster |
| Output reuse: maximum | 512 × 3, float64 | 830.0 | 520.0 | 1.60× faster |
| Output reuse: minimum | 512 × 3, float64 | 830.0 | 520.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| nvarray | 1,024 elements | 217.7 | 136.2 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| sqrt out | 512 elements | 480.0 | 300.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 398.1 | 248.8 | 1.60× faster |
| integer operator.greater equal | 1,024 elements, int64 | 467.7 | 291.8 | 1.60× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| greater equal | 1,024 elements | 421.3 | 261.7 | 1.61× faster |
| deg2rad | 3 elements | 214.6 | 133.1 | 1.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 650.0 | 1.62× faster |
| less | 1,024 elements | 421.4 | 260.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,840.5 | 2,985.0 | 1.62× faster |
| radians | 3 elements | 216.5 | 133.3 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| greater | 1,024 elements | 406.6 | 249.9 | 1.63× faster |
| integer operator.multiply | 1,024 elements, int64 | 701.5 | 429.2 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| integer equal | 1,024 elements, int64 | 413.7 | 252.8 | 1.64× faster |
| Array method: copy | 1,024 elements | 305.6 | 186.6 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,438.1 | 1,487.9 | 1.64× faster |
| less equal | 1,024 elements | 409.4 | 249.7 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 456.0 | 277.1 | 1.65× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| integer multiply | 1,024 elements, int64 | 617.1 | 373.7 | 1.65× faster |
| integer operator.greater | 1,024 elements, int64 | 460.2 | 278.3 | 1.65× faster |
| integer operator.less equal | 1,024 elements, int64 | 483.1 | 292.0 | 1.65× faster |
| integer not equal | 1,024 elements, int64 | 431.7 | 260.4 | 1.66× faster |
| integer greater | 1,024 elements, int64 | 415.6 | 250.6 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Array method: all | 1,024 elements | 810.6 | 485.7 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,800.0 | 1.67× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,600.0 | 1.68× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| isnan | 1,024 elements | 366.5 | 218.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 730.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.0 | 5,600.0 | 1.70× faster |
| isinf | 1,024 elements | 371.0 | 218.5 | 1.70× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,857.0 | 4,014.5 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 548.9 | 320.4 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: equal | 512 × 3, float64 | 585.0 | 340.0 | 1.72× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 400.0 | 1.72× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 330.0 | 1.73× faster |
| rad2deg | 3 elements | 214.9 | 123.9 | 1.73× faster |
| bitwise and | 1,024 elements | 507.4 | 292.4 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 460.0 | 265.0 | 1.74× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 554.9 | 319.3 | 1.74× faster |
| operator.xor | 1,024 elements | 482.9 | 277.8 | 1.74× faster |
| bitwise or | 1,024 elements | 482.6 | 277.6 | 1.74× faster |
| fabs | 3 elements | 237.5 | 136.5 | 1.74× faster |
| indices | 32 × 32 | 2,318.5 | 1,332.0 | 1.74× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,500.0 | 1.75× faster |
| divide | 1,024 elements | 455.3 | 260.2 | 1.75× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| trunc | 3 elements | 242.5 | 138.5 | 1.75× faster |
| in-place bitwise xor | 3 elements | 700.5 | 400.0 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,217.4 | 2,407.2 | 1.75× faster |
| Array method: flatten | 1,024 elements | 331.2 | 188.8 | 1.75× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 455.0 | 1.76× faster |
| mod | 3 elements | 251.0 | 142.6 | 1.76× faster |
| trunc | 1,024 elements | 385.5 | 219.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 5,980.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| Arguments: bincount weights | 512 elements | 935.0 | 530.0 | 1.76× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 850.0 | 1.76× faster |
| logical or | 1,024 elements | 765.9 | 433.9 | 1.77× faster |
| integer operator.less | 1,024 elements, int64 | 485.9 | 275.2 | 1.77× faster |
| remainder | 3 elements | 262.1 | 147.9 | 1.77× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,090.0 | 1.78× faster |
| degrees | 3 elements | 220.7 | 124.0 | 1.78× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Array method: copy | 3 elements | 178.9 | 99.9 | 1.79× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,380.0 | 770.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,220.0 | 1.80× faster |
| integer minimum | 1,024 elements, int64 | 435.5 | 241.4 | 1.80× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 210.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: logical not | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,350.0 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| subtract | 1,024 elements | 436.0 | 240.0 | 1.82× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| logical and | 1,024 elements | 790.2 | 434.2 | 1.82× faster |
| integer operator.subtract | 1,024 elements, int64 | 599.7 | 329.2 | 1.82× faster |
| bitwise xor | 1,024 elements | 508.7 | 279.1 | 1.82× faster |
| not equal | 1,024 elements | 460.6 | 252.7 | 1.82× faster |
| ndim | 1,024 elements | 159.5 | 87.5 | 1.82× faster |
| true divide | 1,024 elements | 459.0 | 251.4 | 1.83× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| concatenate | 1,024 elements | 693.0 | 379.5 | 1.83× faster |
| arcsinh | 3 elements | 254.5 | 139.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 605.0 | 330.0 | 1.83× faster |
| divide | 3 elements | 238.2 | 129.6 | 1.84× faster |
| exp | 1,024 elements | 3,163.5 | 1,719.0 | 1.84× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| ndim | 3 elements | 160.5 | 87.0 | 1.84× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 325.0 | 1.85× faster |
| Array method: astype | 3 elements | 219.2 | 118.6 | 1.85× faster |
| sinh | 3 elements | 252.5 | 136.5 | 1.85× faster |
| fromiter | 3 elements | 431.5 | 233.0 | 1.85× faster |
| Array method: flatten | 3 elements | 182.4 | 98.4 | 1.85× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 210.0 | 1.86× faster |
| Output reuse: greater | 512 × 3, float64 | 595.0 | 320.0 | 1.86× faster |
| integer operator.not equal | 1,024 elements, int64 | 503.4 | 270.6 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| random.uniform | 1,024 elements | 4,699.0 | 2,518.5 | 1.87× faster |
| fmin | 1,024 elements | 447.0 | 239.5 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| integer maximum | 1,024 elements, int64 | 429.5 | 229.5 | 1.87× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,450.0 | 1.88× faster |
| where(condition): 1d | 8 elements | 320.0 | 170.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| copy | 1,024 elements | 449.5 | 238.5 | 1.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| fmax | 1,024 elements | 446.0 | 236.0 | 1.89× faster |
| integer add | 3 elements, int64 | 254.7 | 134.6 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 980.0 | 1.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: sign | 512 × 3, float64 | 950.0 | 500.0 | 1.90× faster |
| Output reuse: fmax | 512 × 3, float64 | 875.0 | 460.0 | 1.90× faster |
| true divide | 3 elements | 249.1 | 130.9 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,300.0 | 8,000.0 | 1.91× faster |
| integer multiply | 3 elements, int64 | 240.2 | 125.5 | 1.91× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| integer subtract | 3 elements, int64 | 240.8 | 125.6 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| empty like | 3 elements | 208.5 | 108.5 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 224.1 | 116.4 | 1.93× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 150.0 | 1.93× faster |
| log10 | 3 elements | 242.0 | 125.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,670.0 | 860.0 | 1.94× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 680.0 | 350.0 | 1.94× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| Array method: min | 1,024 elements | 455.5 | 233.9 | 1.95× faster |
| logical not | 1,024 elements | 677.2 | 347.4 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| integer divmod | 3 elements, int64 | 547.6 | 280.8 | 1.95× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,350.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,150.0 | 1,100.0 | 1.95× faster |
| square | 1,024 elements | 388.0 | 198.5 | 1.95× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 865.0 | 440.0 | 1.97× faster |
| Output reuse: clip | 512 × 3, float64 | 1,890.0 | 960.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 1,650.0 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,700.0 | 1.97× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,320.0 | 3,710.0 | 1.97× faster |
| Output reuse: power | 512 × 3, float64 | 10,110.0 | 5,120.0 | 1.97× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 450.0 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 257.8 | 130.1 | 1.98× faster |
| fmin.different | 1,024 elements | 414.5 | 209.0 | 1.98× faster |
| log1p | 3 elements | 247.0 | 124.5 | 1.98× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 855.0 | 430.0 | 1.99× faster |
| integer power | 3 elements, int64 | 240.0 | 120.6 | 1.99× faster |
| expm1 | 3 elements | 241.0 | 121.0 | 1.99× faster |
| arcsin | 3 elements | 244.0 | 122.5 | 1.99× faster |
| logical xor | 3 elements | 254.2 | 127.6 | 1.99× faster |
| log1p | 1,024 elements | 4,981.0 | 2,498.0 | 1.99× faster |
| integer negative | 1,024 elements, int64 | 362.3 | 181.4 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 185.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: rint | 8 × 3, float64 | 280.0 | 140.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| arctan | 3 elements | 240.5 | 120.0 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 395.0 | 197.0 | 2.01× faster |
| expm1 | 1,024 elements | 3,841.5 | 1,914.5 | 2.01× faster |
| minimum | 1,024 elements | 434.5 | 216.1 | 2.01× faster |
| add | 1,024 elements | 464.7 | 230.9 | 2.01× faster |
| abs | 1,024 elements | 363.6 | 180.0 | 2.02× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 445.0 | 2.02× faster |
| maximum | 1,024 elements | 456.3 | 225.6 | 2.02× faster |
| operator.divmod | 3 elements | 602.8 | 297.8 | 2.02× faster |
| Array protocol: pickle | 3 int64 elements | 3,865.3 | 1,908.7 | 2.03× faster |
| Array method: max | 1,024 elements | 475.9 | 234.9 | 2.03× faster |
| logical or | 3 elements | 254.1 | 125.3 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,200.0 | 2.03× faster |
| Array method: astype | 1,024 elements | 452.0 | 222.4 | 2.03× faster |
| log | 3 elements | 242.5 | 119.0 | 2.04× faster |
| sin | 3 elements | 219.0 | 107.1 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| rint | 1,024 elements | 373.5 | 182.0 | 2.05× faster |
| unique: return counts | 512 elements | 7,810.0 | 3,805.0 | 2.05× faster |
| log2 | 3 elements | 242.5 | 118.0 | 2.06× faster |
| exp | 3 elements | 240.5 | 117.0 | 2.06× faster |
| signbit | 1,024 elements | 332.0 | 161.5 | 2.06× faster |
| floor divide | 3 elements | 262.0 | 127.4 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 140.0 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 280.0 | 2.07× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 270.0 | 2.07× faster |
| arctan2 | 3 elements | 270.7 | 130.5 | 2.07× faster |
| Output reuse: arccos | 8 × 3, float64 | 395.0 | 190.0 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 250.0 | 2.08× faster |
| sign | 1,024 elements | 732.6 | 352.2 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 3,400.0 | 2.09× faster |
| integer floor divide | 3 elements, int64 | 239.7 | 114.7 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| right shift | 3 elements | 244.9 | 117.1 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,500.0 | 2.09× faster |
| bitwise and | 3 elements | 245.7 | 117.2 | 2.10× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,300.0 | 620.0 | 2.10× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,780.0 | 2.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,490.0 | 710.0 | 2.10× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| concatenate | 3 elements | 397.0 | 189.0 | 2.10× faster |
| floor | 1,024 elements | 368.9 | 175.6 | 2.10× faster |
| bitwise xor | 3 elements | 245.6 | 116.6 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,280.0 | 1,080.0 | 2.11× faster |
| left shift | 3 elements | 244.6 | 115.6 | 2.12× faster |
| integer pow | 3 elements, int64 | 239.9 | 113.3 | 2.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,050.0 | 2.12× faster |
| integer remainder | 3 elements, int64 | 241.9 | 114.1 | 2.12× faster |
| array equal | 1,024 elements | 1,082.5 | 510.5 | 2.12× faster |
| greater equal | 3 elements | 248.3 | 117.0 | 2.12× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 240.0 | 2.12× faster |
| less | 3 elements | 247.8 | 116.6 | 2.13× faster |
| hypot | 3 elements | 244.5 | 115.0 | 2.13× faster |
| column stack | 1,024 elements | 1,687.5 | 793.5 | 2.13× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 230.0 | 2.13× faster |
| 2D vector component-wise division | pre-existing rows | 261.6 | 122.7 | 2.13× faster |
| ceil | 1,024 elements | 369.1 | 173.0 | 2.13× faster |
| absolute | 1,024 elements | 390.6 | 182.9 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,100.0 | 2.14× faster |
| bitwise or | 3 elements | 239.9 | 111.8 | 2.15× faster |
| negative | 1,024 elements | 373.1 | 173.6 | 2.15× faster |
| squeeze | 1 × 16 × 64 | 232.5 | 108.0 | 2.15× faster |
| size | 1,024 elements | 197.0 | 91.5 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| integer minimum | 3 elements, int64 | 239.0 | 110.9 | 2.16× faster |
| isscalar | 1,024 elements | 528.0 | 245.0 | 2.16× faster |
| isfinite | 1,024 elements | 356.0 | 165.0 | 2.16× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| size | 3 elements | 198.0 | 91.5 | 2.16× faster |
| empty like | 1,024 elements | 236.0 | 109.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| cos | 3 elements | 218.1 | 100.3 | 2.17× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 84.5 | 2.18× faster |
| rint | 3 elements | 227.0 | 104.0 | 2.18× faster |
| integer equal | 3 elements, int64 | 241.2 | 110.3 | 2.19× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 480.0 | 2.19× faster |
| frombuffer.writable | 3 elements | 185.0 | 84.5 | 2.19× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,170.0 | 990.0 | 2.19× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 670.0 | 2.19× faster |
| integer mod | 3 elements, int64 | 240.0 | 109.2 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer less equal | 3 elements, int64 | 242.5 | 110.2 | 2.20× faster |
| integer add | 1,024 elements, int64 | 478.9 | 217.6 | 2.20× faster |
| integer operator.add | 1,024 elements, int64 | 532.4 | 241.9 | 2.20× faster |
| left shift | 1,024 elements | 507.8 | 230.7 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,350.0 | 4,700.0 | 2.20× faster |
| isscalar | 3 elements | 532.0 | 241.5 | 2.20× faster |
| signbit | 3 elements | 237.0 | 107.5 | 2.20× faster |
| right shift | 1,024 elements | 548.1 | 248.5 | 2.21× faster |
| integer greater | 3 elements, int64 | 242.4 | 109.9 | 2.21× faster |
| integer positive | 3 elements, int64 | 212.0 | 96.1 | 2.21× faster |
| greater | 3 elements | 247.6 | 112.0 | 2.21× faster |
| integer operator.negative | 1,024 elements, int64 | 429.0 | 194.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,700.0 | 2.21× faster |
| integer not equal | 3 elements, int64 | 241.8 | 109.2 | 2.21× faster |
| Output reuse: cos | 512 × 3, float64 | 5,515.0 | 2,490.0 | 2.21× faster |
| bitwise invert | 3 elements | 219.5 | 99.1 | 2.21× faster |
| integer abs | 3 elements, int64 | 213.6 | 96.4 | 2.22× faster |
| arcsin | 1,024 elements | 4,048.5 | 1,826.5 | 2.22× faster |
| copy | 3 elements | 309.5 | 139.5 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,040.0 | 4,960.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| isinf | 3 elements | 244.5 | 109.5 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,000.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 4,700.0 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 244.6 | 109.3 | 2.24× faster |
| square | 3 elements | 238.5 | 106.5 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,250.0 | 2.24× faster |
| interp.periodic | 1,024 elements | 24,671.5 | 10,998.0 | 2.24× faster |
| logical and | 3 elements | 258.9 | 115.4 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: vecdot | 8 × 3, float64 | 675.0 | 300.0 | 2.25× faster |
| integer negative | 3 elements, int64 | 212.2 | 94.2 | 2.25× faster |
| copysign | 1,024 elements | 702.0 | 311.0 | 2.26× faster |
| less equal | 3 elements | 254.0 | 112.5 | 2.26× faster |
| isnan | 3 elements | 244.0 | 108.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| bitwise not | 3 elements | 215.2 | 94.9 | 2.27× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 8,550.0 | 2.27× faster |
| tan | 3 elements | 227.8 | 100.3 | 2.27× faster |
| atleast 1d | 1,024 elements | 205.0 | 90.0 | 2.28× faster |
| minimum | 3 elements | 248.9 | 109.2 | 2.28× faster |
| equal | 3 elements | 253.1 | 111.0 | 2.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,150.0 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| isfinite | 3 elements | 250.0 | 109.0 | 2.29× faster |
| integer less | 3 elements, int64 | 252.6 | 110.1 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| invert | 3 elements | 217.4 | 94.5 | 2.30× faster |
| arccos | 1,024 elements | 4,364.8 | 1,896.1 | 2.30× faster |
| integer maximum | 3 elements, int64 | 251.9 | 109.4 | 2.30× faster |
| arccos | 3 elements | 228.6 | 99.2 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| operator.right shift | 1,024 elements | 564.7 | 244.5 | 2.31× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 250.0 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 431.2 | 185.4 | 2.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 550.0 | 2.33× faster |
| operator.left shift | 1,024 elements | 529.9 | 227.6 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| not equal | 3 elements | 259.7 | 111.2 | 2.34× faster |
| integer operator.power | 3 elements, int64 | 287.6 | 123.1 | 2.34× faster |
| copysign | 3 elements | 258.5 | 110.5 | 2.34× faster |
| sign | 3 elements | 224.1 | 95.7 | 2.34× faster |
| integer operator.greater equal | 3 elements, int64 | 303.3 | 129.4 | 2.34× faster |
| operator.right shift | 3 elements | 267.1 | 113.9 | 2.35× faster |
| maximum | 3 elements | 257.1 | 109.6 | 2.35× faster |
| atleast 1d | 3 elements | 210.0 | 89.5 | 2.35× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 2,640.0 | 2.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,700.0 | 2.35× faster |
| sqrt | 3 elements | 211.6 | 89.6 | 2.36× faster |
| integer operator.greater | 3 elements, int64 | 292.3 | 123.7 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 550.0 | 2.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 780.0 | 330.0 | 2.36× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.multiply | 3 elements, int64 | 315.1 | 132.9 | 2.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 950.0 | 400.0 | 2.38× faster |
| pow | 1,024 elements | 6,801.3 | 2,857.8 | 2.38× faster |
| operator.floordiv | 1,024 elements | 1,205.6 | 505.9 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 2,700.0 | 2.39× faster |
| operator.floordiv | 3 elements | 268.8 | 112.6 | 2.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 435.0 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| power | 1,024 elements | 6,802.0 | 2,834.1 | 2.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,950.0 | 2.40× faster |
| integer operator.not equal | 3 elements, int64 | 297.5 | 123.6 | 2.41× faster |
| integer operator.subtract | 3 elements, int64 | 326.4 | 135.6 | 2.41× faster |
| integer operator.less | 3 elements, int64 | 297.4 | 123.5 | 2.41× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| result type | 3 elements | 164.6 | 68.1 | 2.42× faster |
| result type | 1,024 elements | 165.1 | 68.3 | 2.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 430.0 | 2.42× faster |
| integer absolute | 3 elements, int64 | 247.0 | 102.1 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 950.0 | 2.42× faster |
| power | 3 elements | 257.6 | 106.4 | 2.42× faster |
| atleast 2d | 1,024 elements | 376.5 | 155.5 | 2.42× faster |
| operator.left shift | 3 elements | 270.1 | 111.5 | 2.42× faster |
| positive | 3 elements | 221.2 | 91.2 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,700.0 | 2.43× faster |
| negative | 3 elements | 218.8 | 90.2 | 2.43× faster |
| absolute | 3 elements | 227.1 | 93.6 | 2.43× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| fmax | 3 elements | 266.0 | 109.5 | 2.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,180.5 | 485.0 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 511.6 | 209.8 | 2.44× faster |
| abs | 3 elements | 228.4 | 93.6 | 2.44× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,300.0 | 2.44× faster |
| invert | 1,024 elements | 444.6 | 182.0 | 2.44× faster |
| integer operator.bitwise and | 3 elements, int64 | 308.4 | 126.2 | 2.44× faster |
| atleast 2d | 3 elements | 380.5 | 155.5 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,200.0 | 2.45× faster |
| integer operator.add | 3 elements, int64 | 325.5 | 132.7 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,900.0 | 1,180.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| Array method: min | 3 elements | 367.9 | 149.4 | 2.46× faster |
| fmin | 3 elements | 268.5 | 109.0 | 2.46× faster |
| Array method: max | 3 elements | 356.1 | 144.5 | 2.46× faster |
| divmod | 1,024 elements | 5,190.3 | 2,103.4 | 2.47× faster |
| searchsorted | 1,024 elements | 9,139.5 | 3,702.0 | 2.47× faster |
| integer divmod | 1,024 elements, int64 | 1,877.9 | 760.6 | 2.47× faster |
| Output reuse: subtract | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| integer absolute | 1,024 elements, int64 | 496.0 | 200.7 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,050.0 | 2.48× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| ceil | 3 elements | 216.4 | 87.3 | 2.48× faster |
| integer abs | 1,024 elements, int64 | 471.9 | 190.3 | 2.48× faster |
| round.decimals | 1,024 elements | 2,197.0 | 885.0 | 2.48× faster |
| floor | 3 elements | 227.6 | 91.6 | 2.48× faster |
| pow | 3 elements | 265.3 | 106.5 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,850.0 | 2.49× faster |
| bool | scalar 3 | 183.5 | 73.5 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,500.0 | 4,600.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,000.0 | 2.50× faster |
| arange | 3 elements | 268.8 | 107.4 | 2.50× faster |
| logical not | 3 elements | 227.9 | 91.0 | 2.50× faster |
| Array method: prod | 3 elements | 456.0 | 182.0 | 2.51× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 630.0 | 2.51× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,155.0 | 2,850.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,100.0 | 2.51× faster |
| integer operator.remainder | 3 elements, int64 | 294.2 | 117.0 | 2.51× faster |
| vstack | 1,024 elements | 1,641.0 | 651.5 | 2.52× faster |
| operator.xor | 3 elements | 280.7 | 111.4 | 2.52× faster |
| operator.divmod | 1,024 elements | 2,019.2 | 800.1 | 2.52× faster |
| add | 3 elements | 242.3 | 96.0 | 2.52× faster |
| shape | 3 elements | 180.5 | 71.5 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,850.0 | 3,900.0 | 2.53× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 2,090.0 | 2.53× faster |
| reshape | 1,024 elements | 518.0 | 205.0 | 2.53× faster |
| array equiv | 1,024 elements | 1,225.0 | 484.5 | 2.53× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| unravel index | 3 elements | 505.0 | 199.5 | 2.53× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,085.0 | 2.53× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,450.0 | 2,940.0 | 2.53× faster |
| around.decimals | 1,024 elements | 2,144.0 | 846.0 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.1 | 1,400.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| bool | scalar 1,024 | 185.5 | 73.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,400.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| shape | 1,024 elements | 182.0 | 71.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| log2 | 1,024 elements | 3,646.0 | 1,423.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| 2D vector absolute value | pre-existing rows | 227.2 | 88.6 | 2.56× faster |
| Arguments: index range | 512 × 3, float64 | 17,060.0 | 6,650.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 4,400.0 | 2.57× faster |
| integer operator.absolute | 3 elements, int64 | 262.9 | 102.3 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,050.0 | 2.57× faster |
| Output reuse: radians | 512 × 3, float64 | 1,675.0 | 650.0 | 2.58× faster |
| integer operator.invert | 3 elements, int64 | 248.7 | 96.4 | 2.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 4,300.0 | 2.58× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 290.0 | 2.59× faster |
| 3D vector absolute value | pre-existing rows | 228.8 | 88.4 | 2.59× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| integer operator.negative | 3 elements, int64 | 262.2 | 101.3 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 3,900.0 | 2.59× faster |
| log | 1,024 elements | 3,693.0 | 1,424.5 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 805.0 | 310.0 | 2.60× faster |
| bitwise not | 1,024 elements | 449.1 | 172.9 | 2.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.bitwise or | 3 elements, int64 | 304.4 | 116.8 | 2.61× faster |
| unravel index | 1,024 elements | 1,821.0 | 698.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: unique equal nan | 512 elements | 6,920.0 | 2,645.0 | 2.62× faster |
| deg2rad | 1,024 elements | 1,182.4 | 451.7 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,150.0 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 4,360.0 | 1,660.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 395.0 | 150.0 | 2.63× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,220.0 | 2.64× faster |
| integer operator.absolute | 1,024 elements, int64 | 515.4 | 195.5 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| full | 1,024 elements | 718.5 | 272.5 | 2.64× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,350.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| bitwise invert | 1,024 elements | 464.6 | 175.2 | 2.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| integer operator.less equal | 3 elements, int64 | 332.5 | 125.2 | 2.66× faster |
| column stack | 3 elements | 1,142.0 | 430.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| in-place left shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| nonzero | 3 elements | 408.5 | 153.0 | 2.67× faster |
| 3D vector negation | pre-existing rows | 234.7 | 87.8 | 2.67× faster |
| 2D vector negation | pre-existing rows | 234.8 | 87.8 | 2.67× faster |
| round.decimals | 3 elements | 1,560.5 | 582.5 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 4,200.0 | 2.69× faster |
| bincount | 3 elements | 261.0 | 97.0 | 2.69× faster |
| sinh | 1,024 elements | 6,459.0 | 2,399.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 600.0 | 2.70× faster |
| diag | 32 elements | 952.5 | 352.5 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,800.0 | 4,350.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 4,200.0 | 2.71× faster |
| integer operator.positive | 3 elements, int64 | 262.3 | 96.6 | 2.72× faster |
| integer operator.equal | 3 elements, int64 | 323.5 | 119.1 | 2.72× faster |
| vstack | 3 elements | 1,254.0 | 461.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,600.0 | 2.72× faster |
| Output reuse: greater | 8 × 3, float64 | 435.0 | 160.0 | 2.72× faster |
| Output reuse: greater equal | 8 × 3, float64 | 435.0 | 160.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,150.0 | 4,100.0 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 700.0 | 2.73× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,540.0 | 930.0 | 2.73× faster |
| sin out | 512 elements | 2,240.0 | 820.0 | 2.73× faster |
| around.decimals | 3 elements | 1,605.5 | 587.5 | 2.73× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 750.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 950.0 | 2.74× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 285.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,560.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,900.0 | 4,700.0 | 2.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,900.0 | 1,420.0 | 2.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 6,000.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 4,250.0 | 2.75× faster |
| arctan2 | 1,024 elements | 8,453.7 | 3,069.3 | 2.75× faster |
| integer operator.invert | 1,024 elements, int64 | 465.8 | 169.0 | 2.76× faster |
| radians | 1,024 elements | 1,229.1 | 445.2 | 2.76× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,115.0 | 765.0 | 2.76× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,350.0 | 850.0 | 2.76× faster |
| 2D vector unary plus | pre-existing rows | 244.9 | 88.5 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 3D vector unary plus | pre-existing rows | 243.2 | 87.7 | 2.77× faster |
| frombuffer | 1,024 elements | 222.0 | 80.0 | 2.77× faster |
| Output reuse: sum | 512 × 3, float64 | 4,720.0 | 1,700.0 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 2,700.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,950.0 | 4,300.0 | 2.78× faster |
| subtract | 3 elements | 249.7 | 89.8 | 2.78× faster |
| Output reuse: less | 8 × 3, float64 | 445.0 | 160.0 | 2.78× faster |
| frombuffer | 3 elements | 220.0 | 79.0 | 2.78× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 280.0 | 2.79× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 308.0 | 110.5 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 1,200.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 1,200.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,850.0 | 4,600.0 | 2.79× faster |
| diag | 3 elements | 747.0 | 267.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 750.0 | 2.80× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.0 | 780.0 | 2.80× faster |
| outer | 1,024 elements | 6,362.0 | 2,264.0 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 690.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,800.0 | 4,550.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,350.0 | 1,900.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,150.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| reshape | 3 elements | 530.0 | 187.5 | 2.83× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 810.0 | 2.83× faster |
| all | 1,024 elements | 1,319.9 | 466.7 | 2.83× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,160.0 | 410.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 900.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 800.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,400.0 | 2.84× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 440.0 | 2.84× faster |
| Output reuse: positive | 512 × 3, float64 | 825.0 | 290.0 | 2.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 4,250.0 | 2.85× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 330.0 | 2.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,000.0 | 2.85× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,170.0 | 410.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 420.0 | 2.86× faster |
| count nonzero | 3 elements | 224.5 | 78.5 | 2.86× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,815.0 | 980.0 | 2.87× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,150.0 | 400.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 900.0 | 2.89× faster |
| transpose | 16 × 64 | 309.5 | 107.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,450.0 | 4,300.0 | 2.90× faster |
| fmin.different | 3 elements | 236.0 | 81.5 | 2.90× faster |
| Array method: any | 3 elements | 721.5 | 249.0 | 2.90× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 4,200.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,250.0 | 5,250.0 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,800.0 | 4,400.0 | 2.91× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| transpose | 1 × 3 | 310.5 | 106.5 | 2.92× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 4,150.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| normalize | 1,024 elements | 1,959.1 | 671.6 | 2.92× faster |
| 3D vector addition | pre-existing rows | 267.3 | 91.6 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,400.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,300.0 | 2.93× faster |
| eye | 32 × 32 | 997.5 | 340.0 | 2.93× faster |
| multiply | 3 elements | 261.2 | 89.0 | 2.93× faster |
| 2D vector subtraction | pre-existing rows | 264.4 | 90.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,813.0 | 615.5 | 2.95× faster |
| 3D vector subtraction | pre-existing rows | 266.1 | 90.0 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| diagonal | 1 × 3 | 497.5 | 167.5 | 2.97× faster |
| intp | scalar 3 | 216.0 | 72.5 | 2.98× faster |
| logical xor | 1,024 elements | 898.4 | 301.5 | 2.98× faster |
| intp | scalar 1,024 | 215.5 | 72.0 | 2.99× faster |
| Array method: sum | 1,024 elements | 503.8 | 168.3 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: take clip | 8 × 3, float64 | 810.0 | 270.0 | 3.00× faster |
| nanmin | 1,024 elements, finite/NaN | 1,844.5 | 614.0 | 3.00× faster |
| array equiv | 3 elements | 1,046.5 | 347.5 | 3.01× faster |
| int64 | scalar 1,024 | 218.5 | 72.5 | 3.01× faster |
| int64 | scalar 3 | 217.0 | 72.0 | 3.01× faster |
| ones | 1,024 elements | 848.5 | 279.3 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,150.0 | 2,350.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| divmod | 3 elements | 538.3 | 176.7 | 3.05× faster |
| arange | 1,024 elements | 625.1 | 205.1 | 3.05× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.2 | 87.0 | 3.05× faster |
| eye | 2 × 2 | 751.5 | 246.5 | 3.05× faster |
| 2D vector addition | pre-existing rows | 278.0 | 90.9 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 5,000.0 | 3.06× faster |
| take | 1,024 elements | 1,332.5 | 433.5 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| diagonal | 32 × 32 | 514.0 | 167.0 | 3.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 770.0 | 3.08× faster |
| flip | 3 elements | 349.5 | 113.5 | 3.08× faster |
| Arguments: interp period | 512 elements | 9,600.0 | 3,110.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| flip | 1,024 elements | 348.0 | 112.5 | 3.09× faster |
| Output reuse: left shift | 8 × 3, int64 | 495.0 | 160.0 | 3.09× faster |
| Output reuse: right shift | 8 × 3, int64 | 495.0 | 160.0 | 3.09× faster |
| Array method: prod | 1,024 elements | 1,676.0 | 541.0 | 3.10× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 455.0 | 3.10× faster |
| random.randint | 1,024 elements | 8,788.5 | 2,825.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| positive | 1,024 elements | 603.9 | 194.1 | 3.11× faster |
| 2D vector component-wise multiplication | pre-existing rows | 267.4 | 85.9 | 3.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 403.9 | 129.3 | 3.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 4,000.0 | 3.12× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 160.0 | 3.12× faster |
| integer operator.power | 1,024 elements, int64 | 1,726.6 | 552.3 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 580.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 1,000.0 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| full like | 1,024 elements | 952.0 | 301.0 | 3.16× faster |
| Arguments: std correction | 512 × 3, float64 | 14,840.0 | 4,690.0 | 3.16× faster |
| integer power | 1,024 elements, int64 | 1,566.4 | 495.0 | 3.16× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,830.1 | 4,685.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| count nonzero | 1,024 elements | 514.0 | 162.0 | 3.17× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,060.0 | 2,220.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 4,900.0 | 3.18× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,965.0 | 4,700.0 | 3.18× faster |
| stack | 1,024 elements | 1,901.5 | 596.5 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| sort | 3 elements, non-monotonic | 584.5 | 182.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 4,700.0 | 3.21× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,250.0 | 700.0 | 3.21× faster |
| random.rand | 3 elements | 408.5 | 127.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: std | 512 × 3, float64 | 15,670.0 | 4,860.1 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,500.0 | 4,800.0 | 3.23× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| trace | 32 × 32 | 760.0 | 234.0 | 3.25× faster |
| Array protocol: repr | 1,024 int64 elements | 17,571.0 | 5,409.9 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,600.0 | 4,800.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| array equal | 3 elements | 857.5 | 263.5 | 3.25× faster |
| isneginf | 1,024 elements | 1,116.5 | 343.0 | 3.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 4,850.0 | 3.26× faster |
| fliplr | 3 elements | 283.5 | 87.0 | 3.26× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,100.0 | 3.26× faster |
| integer mod | 1,024 elements, int64 | 1,620.0 | 495.1 | 3.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,310.0 | 400.0 | 3.27× faster |
| argmax | 1,024 elements | 1,041.5 | 318.0 | 3.28× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 650.0 | 3.28× faster |
| integer pow | 1,024 elements, int64 | 1,553.8 | 473.6 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,550.0 | 2,300.0 | 3.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,300.0 | 700.0 | 3.29× faster |
| Output reuse: stack | 8 × 3, float64 | 1,710.0 | 520.0 | 3.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,600.0 | 2,300.0 | 3.30× faster |
| fliplr | 1,024 elements | 277.0 | 83.5 | 3.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 1,100.0 | 3.32× faster |
| squeeze | 1 × 3 | 232.5 | 70.0 | 3.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,950.0 | 4,800.0 | 3.32× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 640.0 | 3.33× faster |
| trace | 1 × 3 | 744.0 | 223.5 | 3.33× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,265.0 | 680.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,300.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 290.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,652.8 | 1,374.0 | 3.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,980.1 | 1,470.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,200.0 | 3.41× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,788.6 | 523.8 | 3.41× faster |
| integer remainder | 1,024 elements, int64 | 1,612.1 | 472.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 950.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| linspace: dtype=float64 | 512 samples | 3,305.0 | 965.0 | 3.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,210.0 | 3.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 560.0 | 3.43× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 420.0 | 3.43× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 350.0 | 3.43× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 300.0 | 3.43× faster |
| Array protocol: iter | 3 int64 elements | 468.1 | 136.1 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 600.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,100.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,100.0 | 3.48× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,590.9 | 456.9 | 3.48× faster |
| log10 | 1,024 elements | 5,200.5 | 1,493.0 | 3.48× faster |
| mod | 1,024 elements | 4,958.3 | 1,423.3 | 3.48× faster |
| frombuffer.offset | 3 elements | 410.0 | 117.5 | 3.49× faster |
| flatnonzero | 3 elements | 759.5 | 217.5 | 3.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| frombuffer.offset | 1,024 elements | 416.0 | 117.5 | 3.54× faster |
| Output reuse: mean | 512 × 3, float64 | 6,025.0 | 1,700.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| Array method: any | 1,024 elements | 884.0 | 249.0 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 290.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| ix  | 1,024 elements | 1,658.2 | 465.8 | 3.56× faster |
| Array method: sum | 3 elements | 377.2 | 105.9 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| Arguments: full like shape | 8 × 3, float64 | 855.0 | 240.0 | 3.56× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 530.0 | 3.57× faster |
| broadcast arrays | 3 elements | 910.0 | 255.0 | 3.57× faster |
| Output reuse: round | 512 × 3, float64 | 1,000.0 | 280.0 | 3.57× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 4,500.0 | 3.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 950.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 530.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Arguments: fromiter count | 512 Python integers | 6,970.0 | 1,940.0 | 3.59× faster |
| matmul | 3 elements | 483.0 | 134.4 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| moveaxis | 16 × 64 | 2,004.5 | 556.0 | 3.61× faster |
| squared distance | 1,024 elements | 1,230.5 | 341.3 | 3.61× faster |
| moveaxis | 1 × 3 | 2,004.5 | 554.5 | 3.61× faster |
| vecdot | 3 elements | 407.0 | 112.5 | 3.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 270.0 | 3.63× faster |
| ones like | 1,024 elements | 1,030.5 | 283.5 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| diff | 1,024 elements | 1,613.5 | 443.0 | 3.64× faster |
| broadcast arrays | 1,024 elements | 913.0 | 250.5 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 850.0 | 3.65× faster |
| remainder | 1,024 elements | 5,030.8 | 1,374.7 | 3.66× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 595.0 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.7 | 143.6 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 521.9 | 141.8 | 3.68× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,100.0 | 570.0 | 3.68× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 830.0 | 225.0 | 3.69× faster |
| stack | 3 elements | 1,387.6 | 375.9 | 3.69× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 200.0 | 3.70× faster |
| ix  | 3 elements | 1,664.2 | 448.9 | 3.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,200.0 | 3.71× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,050.0 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.9 | 137.0 | 3.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,205.0 | 590.0 | 3.74× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 230.0 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 520.7 | 139.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,250.0 | 600.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.5 | 600.0 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 514.3 | 137.1 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.2 | 136.8 | 3.75× faster |
| meshgrid | two 32-element vectors | 7,866.5 | 2,095.0 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 540.0 | 143.7 | 3.76× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| fromiter | 1,024 elements | 13,508.5 | 3,583.0 | 3.77× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,810.0 | 480.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| broadcast shapes | 1,024 elements | 884.5 | 234.0 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 523.1 | 138.1 | 3.79× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 524.9 | 138.5 | 3.79× faster |
| broadcast shapes | 3 elements | 887.0 | 234.0 | 3.79× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,840.0 | 485.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| linspace: retstep=True | 512 samples | 3,040.0 | 800.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 500.0 | 3.80× faster |
| diff | 3 elements | 1,349.5 | 355.0 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 552.1 | 144.9 | 3.81× faster |
| ravel multi index | 3 elements | 619.5 | 162.5 | 3.81× faster |
| identity | 32 × 32 | 1,388.0 | 364.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 600.0 | 3.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 528.9 | 137.9 | 3.84× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 580.0 | 3.84× faster |
| 3D vector addition | indexed row, tuple as left operand | 533.1 | 138.6 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| 2D vector addition | existing row, tuple as left operand | 432.0 | 111.7 | 3.87× faster |
| linspace: dtype=bool | 512 samples | 3,600.0 | 930.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,950.0 | 1,790.0 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.0 | 2,310.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| linalg.norm | 1,024 elements | 1,246.6 | 320.3 | 3.89× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,350.0 | 600.0 | 3.92× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 600.0 | 3.92× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,860.0 | 1,495.0 | 3.92× faster |
| 3D vector addition | existing row, tuple as left operand | 440.1 | 112.1 | 3.93× faster |
| where | 3 elements | 508.3 | 129.4 | 3.93× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 1,400.0 | 3.93× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 150.0 | 3.93× faster |
| integer divide | 3 elements, int64 | 511.2 | 129.7 | 3.94× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 439.6 | 111.5 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 524.7 | 133.0 | 3.95× faster |
| matmul | 1,024 elements | 888.9 | 225.1 | 3.95× faster |
| integer true divide | 3 elements, int64 | 538.3 | 136.2 | 3.95× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,750.0 | 1,200.0 | 3.96× faster |
| hstack | 1,024 elements | 1,368.3 | 344.5 | 3.97× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 552.6 | 139.1 | 3.97× faster |
| Array method: all | 3 elements | 608.7 | 153.2 | 3.97× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,670.0 | 420.0 | 3.98× faster |
| linspace: dtype=int64 | 512 samples | 3,990.0 | 1,000.0 | 3.99× faster |
| where | 1,024 elements | 1,108.7 | 277.7 | 3.99× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: var correction | 512 × 3, float64 | 14,250.1 | 3,550.0 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 540.0 | 134.2 | 4.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,010.0 | 1,245.0 | 4.02× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,555.0 | 7,340.0 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.1 | 111.6 | 4.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,000.0 | 1,235.0 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 558.1 | 137.7 | 4.05× faster |
| take | 3 elements | 684.0 | 168.5 | 4.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 800.0 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 429.5 | 105.7 | 4.06× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,585.0 | 390.0 | 4.06× faster |
| integer true divide | 1,024 elements, int64 | 1,192.3 | 293.2 | 4.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 700.0 | 4.07× faster |
| 2D vector addition | existing row, tuple as right operand | 431.8 | 106.0 | 4.07× faster |
| degrees | 1,024 elements | 1,182.3 | 290.2 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| isposinf | 1,024 elements | 1,397.5 | 342.5 | 4.08× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,450.0 | 600.0 | 4.08× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,230.0 | 4.09× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 423.4 | 103.5 | 4.09× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,100.0 | 4.09× faster |
| rollaxis | 1 × 3 | 499.5 | 122.0 | 4.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,000.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| 3D vector subtraction | existing row, tuple as right operand | 453.3 | 110.5 | 4.10× faster |
| integer operator.matmul | 3 elements, int64 | 538.3 | 131.1 | 4.11× faster |
| repeat | 1,024 elements | 1,867.5 | 454.5 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.0 | 1,230.0 | 4.11× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,350.0 | 1,300.0 | 4.12× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 430.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 850.0 | 4.12× faster |
| integer divide | 1,024 elements, int64 | 1,198.6 | 290.6 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 800.0 | 4.12× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 439.0 | 106.4 | 4.13× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,795.0 | 5,275.9 | 4.13× faster |
| rad2deg | 1,024 elements | 1,185.5 | 286.5 | 4.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.3 | 106.1 | 4.14× faster |
| identity | 2 × 2 | 1,110.0 | 268.0 | 4.14× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 330.0 | 4.15× faster |
| 3D vector addition | existing row, tuple as right operand | 444.0 | 106.8 | 4.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 463.5 | 111.4 | 4.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,220.0 | 6,930.0 | 4.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.6 | 107.3 | 4.23× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 800.0 | 4.25× faster |
| Output reuse: amax | 512 × 3, float64 | 8,505.0 | 2,000.0 | 4.25× faster |
| 2D vector cross product | pre-existing rows | 326.2 | 76.7 | 4.25× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,405.1 | 3,370.0 | 4.27× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 320.0 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 2,800.0 | 4.29× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,000.0 | 930.0 | 4.30× faster |
| Output reuse: var | 512 × 3, float64 | 15,145.0 | 3,510.0 | 4.31× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,330.0 | 3,320.0 | 4.32× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,800.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 390.0 | 4.33× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,361.4 | 313.4 | 4.34× faster |
| integer operator.true divide | 3 elements, int64 | 588.2 | 135.2 | 4.35× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 820.0 | 4.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 466.8 | 107.2 | 4.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,050.0 | 700.0 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| unique: return index | 512 elements | 8,600.0 | 1,970.0 | 4.37× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 190.0 | 4.37× faster |
| cumsum | 1,024 elements | 4,414.0 | 1,009.5 | 4.37× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| expand dims | 1,024 elements | 1,175.0 | 267.0 | 4.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,200.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,440.0 | 5,960.0 | 4.44× faster |
| expand dims | 3 elements | 1,184.5 | 267.0 | 4.44× faster |
| full like | 3 elements | 609.0 | 137.0 | 4.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,100.0 | 4.45× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,370.0 | 980.0 | 4.46× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,150.0 | 2,500.0 | 4.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,800.0 | 1,300.0 | 4.46× faster |
| broadcast to | 3 elements | 1,594.0 | 357.0 | 4.46× faster |
| Array protocol: iter | 1,024 int64 elements | 23,101.0 | 5,164.2 | 4.47× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 462.2 | 103.0 | 4.49× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| linspace: endpoint=False | 512 samples | 2,810.0 | 620.0 | 4.53× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 280.0 | 4.54× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 950.0 | 4.54× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,650.0 | 800.0 | 4.56× faster |
| broadcast to | 1,024 elements | 1,618.0 | 354.5 | 4.56× faster |
| 3D vector subtraction | existing row, tuple as left operand | 489.4 | 107.1 | 4.57× faster |
| rollaxis | 16 × 64 | 557.5 | 122.0 | 4.57× faster |
| operator.matmul | 3 elements | 450.5 | 98.5 | 4.57× faster |
| around | 1,024 elements | 905.5 | 197.5 | 4.58× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 390.0 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 500.0 | 4.60× faster |
| vecdot | 1,024 elements | 851.5 | 185.0 | 4.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,220.0 | 5,910.0 | 4.61× faster |
| clip | 1,024 elements | 1,630.3 | 353.6 | 4.61× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 180.0 | 4.61× faster |
| hypot | 1,024 elements | 4,439.6 | 960.2 | 4.62× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 620.0 | 4.63× faster |
| zeros like: dtype=bool | 512 elements | 880.0 | 190.0 | 4.63× faster |
| 3D vector dot product | pre-existing rows | 348.0 | 74.8 | 4.65× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 1,020.0 | 4.66× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,150.0 | 890.0 | 4.66× faster |
| 2D vector dot product | pre-existing rows | 347.4 | 74.5 | 4.66× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,960.0 | 420.0 | 4.67× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 180.0 | 4.67× faster |
| interp | 3 elements | 586.5 | 125.5 | 4.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 700.0 | 4.71× faster |
| dot | 1,024 elements | 784.8 | 166.4 | 4.72× faster |
| dot | 3 elements | 351.4 | 74.5 | 4.72× faster |
| interp.unordered | 3 elements | 585.0 | 124.0 | 4.72× faster |
| argwhere | 1,024 elements | 3,457.2 | 732.3 | 4.72× faster |
| interp | 1,024 elements | 3,470.0 | 734.0 | 4.73× faster |
| array | 1,024 elements | 18,514.0 | 3,912.0 | 4.73× faster |
| array split | 1,024 elements | 4,483.0 | 945.0 | 4.74× faster |
| round | 1,024 elements | 835.5 | 176.1 | 4.74× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| repeat | 3 elements | 635.5 | 133.5 | 4.76× faster |
| full | 3 elements | 491.5 | 103.0 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 310.0 | 4.77× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 155.0 | 4.77× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| zeros like: dtype=float | 512 elements | 1,010.0 | 210.0 | 4.81× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,850.0 | 800.0 | 4.81× faster |
| Output reuse: take | 512 × 3, float64 | 2,025.0 | 420.0 | 4.82× faster |
| determinant | 32 × 32 | 6,326.5 | 1,309.4 | 4.83× faster |
| zeros like: dtype=int | 512 elements | 1,015.0 | 210.0 | 4.83× faster |
| meshgrid | two 3-element vectors | 7,179.0 | 1,485.0 | 4.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,470.0 | 510.0 | 4.84× faster |
| distance | 1,024 elements | 1,716.7 | 353.6 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 960.0 | 4.89× faster |
| array split | 3 elements | 3,835.5 | 784.0 | 4.89× faster |
| diagflat | 32 elements | 2,581.0 | 526.5 | 4.90× faster |
| inner | 3 elements | 456.0 | 93.0 | 4.90× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 370.0 | 4.92× faster |
| prod | 1,024 elements | 2,189.0 | 444.5 | 4.92× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,085.0 | 220.0 | 4.93× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,670.0 | 940.0 | 4.97× faster |
| 3D vector squared length | pre-existing rows | 374.8 | 75.2 | 4.98× faster |
| split | 1,024 elements | 4,982.5 | 998.5 | 4.99× faster |
| inner | 1,024 elements | 891.0 | 178.5 | 4.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 1,900.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| split | 3 elements | 4,373.0 | 874.0 | 5.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 850.0 | 5.06× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| 2D vector squared length | pre-existing rows | 376.9 | 74.0 | 5.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,150.0 | 5.13× faster |
| linalg.det | 32 × 32 | 6,285.1 | 1,222.8 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,625.0 | 510.0 | 5.15× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,660.0 | 320.0 | 5.19× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| Array method: mean | 1,024 elements | 1,626.0 | 309.0 | 5.26× faster |
| squared length | 1,024 elements | 860.7 | 163.5 | 5.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,710.0 | 890.0 | 5.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,700.0 | 5.29× faster |
| Array protocol: contains | 1,024 int64 elements | 1,178.8 | 222.1 | 5.31× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,475.0 | 465.0 | 5.32× faster |
| nonzero | 1,024 elements | 2,293.5 | 430.5 | 5.33× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,760.0 | 330.0 | 5.33× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 500.0 | 5.34× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,520.0 | 470.0 | 5.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| flatnonzero | 1,024 elements | 2,661.0 | 494.5 | 5.38× faster |
| amin | 1,024 elements | 1,008.8 | 187.2 | 5.39× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.0 | 2,300.0 | 5.39× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,780.0 | 330.0 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,230.0 | 590.0 | 5.47× faster |
| squared length | 3 elements | 404.8 | 73.7 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 800.0 | 5.50× faster |
| amax | 1,024 elements | 1,077.6 | 195.7 | 5.51× faster |
| ptp | 1,024 elements | 1,945.0 | 352.5 | 5.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,590.0 | 650.0 | 5.52× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,550.0 | 280.0 | 5.54× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 230.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 1,800.0 | 5.61× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,015.0 | 1,250.0 | 5.61× faster |
| zeros like | 1,024 elements | 950.5 | 169.3 | 5.61× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,000.0 | 530.0 | 5.66× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 220.0 | 5.68× faster |
| Array method: mean | 3 elements | 1,398.0 | 246.0 | 5.68× faster |
| bincount | 1,024 elements | 1,320.0 | 231.5 | 5.70× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 150.0 | 5.73× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 230.0 | 5.74× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 800.0 | 5.75× faster |
| argmin | 1,024 elements | 1,059.5 | 184.0 | 5.76× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 170.0 | 5.76× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,710.0 | 470.0 | 5.77× faster |
| isclose | 1,024 elements | 10,247.5 | 1,747.5 | 5.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| ravel multi index | 1,024 elements | 3,740.0 | 635.5 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| Arguments: unique options | 512 elements | 16,590.1 | 2,810.0 | 5.90× faster |
| Output reuse: amax | 8 × 3, float64 | 1,370.0 | 230.0 | 5.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,000.0 | 6.00× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 180.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,495.0 | 1,410.0 | 6.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 1,900.0 | 6.05× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,145.0 | 2,830.0 | 6.06× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,035.0 | 170.0 | 6.09× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,905.0 | 1,790.0 | 6.09× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,205.0 | 1,670.0 | 6.11× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,990.0 | 325.0 | 6.12× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,910.1 | 1,110.0 | 6.23× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,990.0 | 480.0 | 6.23× faster |
| around | 3 elements | 737.0 | 118.0 | 6.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 600.0 | 6.25× faster |
| Output reuse: amin | 8 × 3, float64 | 1,380.0 | 220.0 | 6.27× faster |
| Output reuse: all | 8 × 3, float64 | 1,320.0 | 210.0 | 6.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,150.0 | 500.0 | 6.30× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,175.0 | 820.0 | 6.31× faster |
| ones | 3 elements | 571.5 | 90.5 | 6.31× faster |
| operator.matmul | 1,024 elements | 1,141.0 | 180.5 | 6.32× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 210.0 | 6.33× faster |
| sum | 1,024 elements | 1,101.6 | 171.6 | 6.42× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 1,900.0 | 6.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,645.0 | 1,650.0 | 6.45× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 1,950.0 | 6.46× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,720.0 | 420.0 | 6.48× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| hstack | 3 elements | 963.0 | 147.8 | 6.52× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 260.0 | 6.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,080.0 | 470.0 | 6.55× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 410.0 | 6.56× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,295.0 | 1,110.0 | 6.57× faster |
| linspace | 1,024 elements | 3,126.8 | 474.8 | 6.59× faster |
| argmin | 3 elements | 785.0 | 119.0 | 6.60× faster |
| argmax | 3 elements | 792.0 | 119.0 | 6.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| random.uniform | 3 elements | 1,121.0 | 165.5 | 6.77× faster |
| searchsorted | 3 elements | 633.5 | 93.5 | 6.78× faster |
| ones like | 3 elements | 774.0 | 114.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 200.0 | 6.80× faster |
| allclose | 1,024 elements | 11,541.5 | 1,694.0 | 6.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 600.0 | 6.83× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,800.0 | 6.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 550.0 | 6.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,950.0 | 1,000.0 | 6.95× faster |
| tile | 1,024 elements | 2,266.5 | 325.0 | 6.97× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,170.0 | 2,310.0 | 7.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,260.0 | 180.0 | 7.00× faster |
| argsort | 3 elements, non-monotonic | 900.0 | 128.0 | 7.03× faster |
| unique: return index | 8 elements | 2,820.0 | 400.0 | 7.05× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 550.0 | 7.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| round | 3 elements | 663.1 | 93.0 | 7.13× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,355.0 | 190.0 | 7.13× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 150.0 | 7.13× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,920.0 | 1,110.0 | 7.14× faster |
| outer | 3 elements | 1,122.5 | 156.5 | 7.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| diagflat | 3 elements | 2,251.5 | 312.5 | 7.20× faster |
| ptp | 3 elements | 1,427.5 | 198.0 | 7.21× faster |
| linspace: dtype=int64 | 8 samples | 3,280.0 | 450.0 | 7.29× faster |
| linspace: dtype=float64 | 8 samples | 2,850.0 | 390.0 | 7.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 950.0 | 7.37× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,455.1 | 3,570.0 | 7.41× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.0 | 240.0 | 7.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,600.0 | 7.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,750.1 | 3,450.0 | 7.46× faster |
| linspace: dtype=bool | 8 samples | 3,070.0 | 410.0 | 7.49× faster |
| linspace: retstep=True | 8 samples | 2,630.0 | 350.0 | 7.51× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,775.0 | 3,430.0 | 7.51× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| Arguments: interp period | 8 elements | 5,780.0 | 760.0 | 7.61× faster |
| linspace: endpoint=False | 8 samples | 2,435.0 | 320.0 | 7.61× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 180.0 | 7.67× faster |
| zeros like | 3 elements | 680.3 | 88.1 | 7.72× faster |
| any | 3 elements | 1,208.5 | 156.5 | 7.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,840.0 | 3,590.0 | 7.75× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,790.0 | 230.0 | 7.78× faster |
| prod | 3 elements | 967.0 | 122.0 | 7.93× faster |
| nansum | 1,024 elements, finite/NaN | 4,374.0 | 550.0 | 7.95× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,275.0 | 410.0 | 7.99× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,470.0 | 3,435.0 | 8.00× faster |
| isneginf | 3 elements | 846.0 | 105.5 | 8.02× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,850.0 | 3,470.0 | 8.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 800.0 | 8.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,630.0 | 3,410.0 | 8.10× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,445.0 | 3,630.0 | 8.11× faster |
| interp.unordered | 1,024 elements | 45,979.0 | 5,626.0 | 8.17× faster |
| 2D vector squared distance | pre-existing rows | 596.6 | 73.0 | 8.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,800.0 | 220.0 | 8.18× faster |
| amax | 3 elements | 913.7 | 111.6 | 8.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,550.0 | 800.0 | 8.19× faster |
| 3D vector squared distance | pre-existing rows | 605.3 | 73.7 | 8.21× faster |
| cumsum | 3 elements | 1,068.5 | 128.5 | 8.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 800.0 | 8.44× faster |
| squared distance | 3 elements | 606.8 | 71.9 | 8.44× faster |
| amin | 3 elements | 897.3 | 105.7 | 8.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| mean | 1,024 elements | 1,868.5 | 215.0 | 8.69× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 220.0 | 8.73× faster |
| sum | 3 elements | 993.2 | 113.6 | 8.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| indices | 2 × 2 | 1,690.5 | 192.5 | 8.78× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,465.0 | 280.0 | 8.80× faster |
| var | 1,024 elements | 5,536.0 | 627.5 | 8.82× faster |
| cumprod | 3 elements | 1,000.7 | 113.0 | 8.86× faster |
| any | 1,024 elements | 1,369.5 | 154.5 | 8.86× faster |
| std | 1,024 elements | 5,913.0 | 662.5 | 8.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| cross | 1,024 × 3 | 16,172.0 | 1,782.8 | 9.07× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,905.0 | 210.0 | 9.07× faster |
| Output reuse: vecdot | 512 × 3, float64 | 10,010.0 | 1,090.0 | 9.18× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,255.0 | 1,640.0 | 9.30× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,475.0 | 265.0 | 9.34× faster |
| 2D vector distance | pre-existing rows | 1,014.1 | 108.5 | 9.35× faster |
| interp.periodic | 3 elements | 5,674.5 | 606.0 | 9.36× faster |
| linalg.norm | 3 elements | 780.4 | 82.9 | 9.41× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 700.0 | 9.43× faster |
| clip | 3 elements | 1,378.1 | 145.3 | 9.48× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 190.0 | 9.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,725.0 | 180.0 | 9.58× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 510.0 | 9.61× faster |
| 2D vector length (norm) | pre-existing rows | 785.4 | 81.1 | 9.68× faster |
| fabs | 1,024 elements | 2,121.0 | 219.0 | 9.68× faster |
| 3D vector length (norm) | pre-existing rows | 782.6 | 80.0 | 9.78× faster |
| isposinf | 3 elements | 1,039.0 | 106.0 | 9.80× faster |
| 3D vector distance | pre-existing rows | 1,017.4 | 103.2 | 9.86× faster |
| distance | 3 elements | 1,027.9 | 103.3 | 9.95× faster |
| roll | 1,024 elements | 4,605.5 | 460.0 | 10.01× faster |
| all | 3 elements | 1,135.4 | 112.2 | 10.12× faster |
| sin | 1,024 elements | 4,123.0 | 406.3 | 10.15× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 230.0 | 10.22× faster |
| tan | 1,024 elements | 4,378.0 | 425.1 | 10.30× faster |
| cos | 1,024 elements | 4,213.4 | 404.9 | 10.41× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,250.0 | 600.0 | 10.42× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,250.0 | 600.0 | 10.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 470.0 | 10.70× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,610.5 | 1,978.5 | 10.92× faster |
| nansum | 3 elements, finite/NaN | 2,298.5 | 209.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,105.0 | 190.0 | 11.08× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,400.0 | 755.0 | 11.13× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,737.5 | 1,653.5 | 11.33× faster |
| mean | 3 elements | 1,714.0 | 149.5 | 11.46× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,050.0 | 600.0 | 11.75× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 260.0 | 11.81× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,335.0 | 1,030.0 | 11.98× faster |
| Output reuse: var | 8 × 3, float64 | 5,250.0 | 420.0 | 12.50× faster |
| Output reuse: std | 8 × 3, float64 | 5,520.1 | 440.0 | 12.55× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.0 | 220.0 | 12.64× faster |
| linalg.det | 3 × 3 | 1,485.2 | 116.5 | 12.75× faster |
| determinant | 3 × 3 | 1,496.5 | 117.0 | 12.79× faster |
| 3D vector normalization | pre-existing rows | 1,204.4 | 92.8 | 12.98× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,130.0 | 2,130.0 | 13.21× faster |
| 2D vector normalization | pre-existing rows | 1,223.3 | 92.5 | 13.22× faster |
| linspace | 3 elements | 2,415.7 | 182.0 | 13.27× faster |
| normalize | 3 elements | 1,238.5 | 92.9 | 13.33× faster |
| random.randint | 3 elements | 2,682.5 | 201.0 | 13.35× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,840.0 | 2,160.0 | 13.35× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,830.0 | 2,040.0 | 13.64× faster |
| Arguments: unique equal nan | 8 elements | 5,070.0 | 370.0 | 13.70× faster |
| unique: return counts | 8 elements | 5,120.0 | 370.0 | 13.84× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,410.0 | 390.0 | 13.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,195.0 | 2,100.0 | 13.90× faster |
| mean method: out | 512 × 4 × 3, float64 | 30,465.0 | 2,190.0 | 13.91× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 30,515.0 | 2,185.0 | 13.97× faster |
| roll | 3 elements | 4,358.5 | 305.5 | 14.27× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,990.0 | 2,250.0 | 14.66× faster |
| nanmax | 3 elements, finite/NaN | 1,693.0 | 114.5 | 14.79× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,065.0 | 2,100.0 | 14.79× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,650.0 | 380.0 | 14.87× faster |
| tile | 3 elements | 1,963.0 | 132.0 | 14.87× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,815.0 | 525.0 | 14.89× faster |
| argwhere | 3 elements | 1,644.8 | 110.4 | 14.90× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,640.0 | 500.0 | 15.28× faster |
| Array protocol: contains | 3 int64 elements | 1,005.2 | 65.7 | 15.30× faster |
| nanmin | 3 elements, finite/NaN | 1,712.5 | 110.0 | 15.57× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,790.0 | 560.0 | 15.70× faster |
| Arguments: unique options | 8 elements | 8,885.0 | 560.0 | 15.87× faster |
| Arguments: var correction | 8 × 3, float64 | 5,510.0 | 345.0 | 15.97× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,300.0 | 330.0 | 16.06× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,600.0 | 345.0 | 16.23× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,820.0 | 1,570.0 | 16.45× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,855.0 | 1,570.0 | 16.47× faster |
| Arguments: std correction | 8 × 3, float64 | 5,585.0 | 330.0 | 16.92× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,310.0 | 1,540.0 | 17.08× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,585.0 | 1,545.0 | 17.21× faster |
| unique | 1,024 elements | 8,173.4 | 432.2 | 18.91× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,205.0 | 805.0 | 20.13× faster |
| unique | 3 elements | 4,800.0 | 194.3 | 24.70× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,350.0 | 650.0 | 29.77× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,685.0 | 4,570.0 | 32.32× faster |
| std | 3 elements | 5,157.0 | 157.0 | 32.85× faster |
| unique: axis=0, return counts | 512 × 2 | 140,475.1 | 4,120.0 | 34.10× faster |
| isclose | 3 elements | 8,409.5 | 245.5 | 34.25× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,950.0 | 640.0 | 34.30× faster |
| unique: axis=0, return index | 8 × 2 | 16,155.0 | 470.0 | 34.37× faster |
| unique: axis=0, return index | 512 × 2 | 144,240.0 | 4,090.0 | 35.27× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,515.0 | 5,000.0 | 37.30× faster |
| unique: axis=0, return counts | 8 × 2 | 19,100.0 | 510.0 | 37.45× faster |
| var | 3 elements | 4,779.0 | 117.0 | 40.85× faster |
| allclose | 3 elements | 9,565.5 | 160.0 | 59.78× faster |
| 3D vector cross product | pre-existing rows | 10,867.0 | 96.6 | 112.49× faster |
| cross | 3 elements | 10,999.5 | 97.7 | 112.58× faster |
| Array protocol: repr | 3 int64 elements | 12,875.5 | 104.6 | 123.09× faster |
| coplanar | 4 points | 13,910.0 | 52.5 | 264.95× faster |
| coplanar | 1,024 points | 739,984.7 | 982.0 | 753.55× faster |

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
