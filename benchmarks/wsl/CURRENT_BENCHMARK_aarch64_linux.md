# nvarray full benchmark (aarch64, linux)

**2026-12-16 06:48 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.40× faster** · Average nvarray vs NumPy: **4.02× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D prod reduction **NumPy wins** | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 4,100.0 | 2.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 57.3 | 59.8 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 57.8 | 60.3 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 58.3 | 59.8 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 58.3 | 59.3 | 1.02× slower |
| Array protocol: len | 3 int64 elements | 47.9 | 47.8 | 1.00× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,547.0 | 63,388.7 | 1.00× faster |
| Array method: transpose | 1,024 elements | 159.9 | 158.4 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 81,540.7 | 77,484.3 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 196.6 | 186.2 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 169.3 | 159.3 | 1.06× faster |
| Array method: tolist | 3 elements | 122.4 | 115.1 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,099.9 | 14,173.9 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 149.3 | 139.4 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 149.4 | 139.4 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 174.3 | 159.3 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 67,152.3 | 60,492.9 | 1.11× faster |
| Array method: tobytes | 3 elements | 90.0 | 80.3 | 1.12× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,190.9 | 1,047.5 | 1.14× faster |
| Array method: ravel | 3 elements | 104.2 | 91.2 | 1.14× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,309.9 | 48,150.4 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 123.4 | 107.4 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 190.4 | 165.4 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,046.8 | 907.0 | 1.15× faster |
| Array method: reshape | 1,024 elements | 149.2 | 126.9 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 189.2 | 159.3 | 1.19× faster |
| Array method: ravel | 1,024 elements | 110.4 | 91.6 | 1.21× faster |
| empty | 1,024 elements | 138.7 | 114.6 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 169.3 | 139.4 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 900.0 | 1.22× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 899.9 | 1.22× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 800.0 | 1.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,000.0 | 800.0 | 1.25× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 950.0 | 1.26× faster |
| nvarray | 3 elements | 125.2 | 97.4 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 900.0 | 700.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 699.9 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 706.9 | 547.9 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| float64 | scalar 3 | 106.6 | 81.7 | 1.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 850.0 | 650.0 | 1.31× faster |
| Array method: transpose | 3 elements | 185.4 | 141.4 | 1.31× faster |
| Array protocol: reversed | 3 int64 elements | 276.0 | 210.3 | 1.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,050.0 | 800.0 | 1.31× faster |
| Array method: reshape | 3 elements | 152.7 | 115.4 | 1.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 750.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,050.0 | 1.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| in-place power | 3 elements | 796.0 | 597.0 | 1.33× faster |
| zeros | 1,024 elements | 190.5 | 141.2 | 1.35× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 298.7 | 219.0 | 1.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 799.9 | 1.38× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 900.0 | 650.0 | 1.38× faster |
| random.seed | seed value | 1,133.1 | 811.4 | 1.40× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 11,230.0 | 8,030.0 | 1.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 999.9 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,290.0 | 8,060.0 | 1.40× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,278.2 | 5,180.3 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 8,300.0 | 5,900.0 | 1.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,395.0 | 8,075.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 999.9 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 700.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| in-place left shift | 3 elements | 996.0 | 697.0 | 1.43× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 642.2 | 448.1 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 800.0 | 1.44× faster |
| Arguments: empty like shape | 512 × 3, float64 | 358.5 | 248.9 | 1.44× faster |
| Array protocol: unpickle | 3 int64 elements | 2,221.9 | 1,539.7 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 900.0 | 1.44× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 899.9 | 1.44× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 418.2 | 288.8 | 1.45× faster |
| Arguments: bincount weights | 512 elements | 856.2 | 587.4 | 1.46× faster |
| bincount | 3 elements | 210.8 | 144.5 | 1.46× faster |
| add | 1,024 elements | 396.8 | 270.6 | 1.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 750.0 | 1.47× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| nvarray | 1,024 elements | 185.5 | 126.3 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,372.7 | 1,613.7 | 1.47× faster |
| isfinite | 1,024 elements | 305.8 | 207.7 | 1.47× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,860.1 | 4,652.3 | 1.47× faster |
| isinf | 1,024 elements | 313.8 | 212.7 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.5 | 2,100.0 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 353.4 | 239.0 | 1.48× faster |
| Output reuse: log1p | 8 × 3, float64 | 368.4 | 248.9 | 1.48× faster |
| maximum | 1,024 elements | 418.5 | 280.5 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,500.0 | 1,000.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,500.0 | 1,000.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,200.0 | 800.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 800.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,650.0 | 1,100.0 | 1.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,350.0 | 899.9 | 1.50× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 799.9 | 1.50× faster |
| in-place bitwise xor | 1,024 elements | 1,195.0 | 796.0 | 1.50× faster |
| random.rand | 1,024 elements | 3,720.6 | 2,476.1 | 1.50× faster |
| sqrt | 1,024 elements | 502.3 | 334.2 | 1.50× faster |
| zeros | 3 elements | 127.8 | 85.0 | 1.50× faster |
| isnan | 1,024 elements | 313.3 | 207.2 | 1.51× faster |
| ndim | 3 elements | 140.5 | 92.7 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,900.0 | 1.52× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,311.2 | 2,839.2 | 1.52× faster |
| Arguments: bincount weights | 8 elements | 378.3 | 248.9 | 1.52× faster |
| Output reuse: log2 | 8 × 3, float64 | 348.4 | 229.0 | 1.52× faster |
| Arguments: empty like shape | 8 × 3, float64 | 333.6 | 219.1 | 1.52× faster |
| count nonzero | 1,024 elements | 469.9 | 308.5 | 1.52× faster |
| multiply | 1,024 elements | 414.2 | 271.9 | 1.52× faster |
| Array method: copy | 3 elements | 164.7 | 108.1 | 1.52× faster |
| Output reuse: logical not | 8 × 3, float64 | 288.7 | 189.2 | 1.53× faster |
| Output reuse: sign | 8 × 3, float64 | 288.8 | 189.2 | 1.53× faster |
| float64 | scalar 1,024 | 106.1 | 69.3 | 1.53× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 750.0 | 1.53× faster |
| arcsinh | 1,024 elements | 6,183.4 | 4,028.7 | 1.53× faster |
| minimum | 1,024 elements | 431.4 | 279.4 | 1.54× faster |
| fabs | 3 elements | 211.7 | 137.0 | 1.55× faster |
| empty | 3 elements | 124.0 | 80.2 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 1,000.0 | 1.55× faster |
| sqrt out | 512 elements | 450.0 | 290.0 | 1.55× faster |
| Output reuse: isfinite | 512 × 3, float64 | 418.1 | 269.0 | 1.55× faster |
| Output reuse: isnan | 512 × 3, float64 | 418.2 | 269.0 | 1.55× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 900.0 | 1.56× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: sqrt | 8 × 3, float64 | 278.8 | 179.2 | 1.56× faster |
| Output reuse: trunc | 8 × 3, float64 | 278.8 | 179.2 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| Output reuse: expm1 | 8 × 3, float64 | 358.4 | 229.0 | 1.57× faster |
| Output reuse: floor | 8 × 3, float64 | 288.7 | 184.2 | 1.57× faster |
| bitwise and | 1,024 elements | 453.3 | 288.9 | 1.57× faster |
| in-place power | 1,024 elements | 1,095.0 | 697.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 700.0 | 1.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 699.9 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 699.9 | 1.57× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,511.6 | 4,141.9 | 1.57× faster |
| floor divide | 1,024 elements | 4,140.9 | 2,633.3 | 1.57× faster |
| array | 3 elements | 208.1 | 132.1 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 597.4 | 378.6 | 1.58× faster |
| Output reuse: square | 8 × 3, float64 | 298.7 | 189.2 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,850.0 | 1.58× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 597.4 | 378.3 | 1.58× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 8,100.0 | 1.58× faster |
| iterable | 3 elements | 112.6 | 71.2 | 1.58× faster |
| Output reuse: rint | 8 × 3, float64 | 283.8 | 179.2 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 348.4 | 219.1 | 1.59× faster |
| trunc | 1,024 elements | 344.7 | 216.7 | 1.59× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,150.0 | 3,235.0 | 1.59× faster |
| take | 1,024 elements | 1,274.3 | 799.8 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 358.4 | 224.1 | 1.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| in-place bitwise and | 1,024 elements | 1,195.0 | 746.5 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 5,100.0 | 1.61× faster |
| Output reuse: arccos | 8 × 3, float64 | 368.3 | 229.0 | 1.61× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 368.4 | 229.0 | 1.61× faster |
| Output reuse: negative | 8 × 3, float64 | 288.7 | 179.2 | 1.61× faster |
| Output reuse: positive | 8 × 3, float64 | 288.7 | 179.2 | 1.61× faster |
| Output reuse: ceil | 8 × 3, float64 | 288.7 | 179.2 | 1.61× faster |
| Output reuse: isfinite | 8 × 3, float64 | 288.7 | 179.2 | 1.61× faster |
| Output reuse: abs | 8 × 3, float64 | 288.8 | 179.2 | 1.61× faster |
| Output reuse: isinf | 8 × 3, float64 | 288.8 | 179.2 | 1.61× faster |
| integer subtract | 1,024 elements, int64 | 449.1 | 278.6 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,050.0 | 650.0 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 597.4 | 368.6 | 1.62× faster |
| iterable | 1,024 elements | 114.6 | 70.7 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 372.8 | 229.9 | 1.62× faster |
| var | 1,024 elements | 5,134.9 | 3,166.0 | 1.62× faster |
| Output reuse: signbit | 512 × 3, float64 | 388.3 | 239.1 | 1.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 647.2 | 398.2 | 1.63× faster |
| Output reuse: exp | 8 × 3, float64 | 348.5 | 214.0 | 1.63× faster |
| Output reuse: abs | 512 × 3, float64 | 438.1 | 269.0 | 1.63× faster |
| Output reuse: trunc | 512 × 3, float64 | 438.1 | 269.0 | 1.63× faster |
| fmax | 1,024 elements | 384.7 | 236.2 | 1.63× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 438.1 | 268.8 | 1.63× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 7,500.0 | 4,600.0 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| integer less | 1,024 elements, int64 | 382.3 | 234.1 | 1.63× faster |
| Output reuse: multiply | 512 × 3, float64 | 602.4 | 368.6 | 1.63× faster |
| integer multiply | 1,024 elements, int64 | 576.2 | 352.5 | 1.63× faster |
| Output reuse: tan | 8 × 3, float64 | 358.4 | 219.1 | 1.64× faster |
| Output reuse: cos | 8 × 3, float64 | 358.4 | 219.0 | 1.64× faster |
| var | 3 elements | 4,323.6 | 2,637.2 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,200.0 | 5,000.0 | 1.64× faster |
| arcsin | 1,024 elements | 3,883.2 | 2,367.0 | 1.64× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,125.0 | 3,120.0 | 1.64× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,150.0 | 700.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Output reuse: divmod | 8 × 3, float64 | 736.8 | 448.3 | 1.64× faster |
| Output reuse: signbit | 8 × 3, float64 | 278.8 | 169.3 | 1.65× faster |
| Array method: flatten | 1,024 elements | 307.5 | 186.5 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,250.0 | 5,000.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,000.0 | 1.65× faster |
| Array method: copy | 1,024 elements | 306.5 | 185.7 | 1.65× faster |
| remainder | 3 elements | 242.8 | 147.1 | 1.65× faster |
| integer equal | 1,024 elements, int64 | 386.7 | 233.9 | 1.65× faster |
| Array method: flatten | 3 elements | 167.7 | 101.4 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,150.0 | 1,300.0 | 1.65× faster |
| integer maximum | 1,024 elements, int64 | 376.2 | 227.4 | 1.65× faster |
| deg2rad | 3 elements | 207.1 | 125.1 | 1.66× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 766.7 | 463.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 5,000.0 | 1.66× faster |
| in-place bitwise and | 3 elements | 996.0 | 598.0 | 1.67× faster |
| mod | 3 elements | 245.3 | 147.2 | 1.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| in-place mod | 3 elements | 995.0 | 597.0 | 1.67× faster |
| Output reuse: isnan | 8 × 3, float64 | 298.7 | 179.2 | 1.67× faster |
| Output reuse: fabs | 8 × 3, float64 | 298.7 | 179.2 | 1.67× faster |
| in-place right shift | 3 elements | 995.5 | 597.0 | 1.67× faster |
| in-place bitwise or | 3 elements | 996.0 | 597.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 996.0 | 597.0 | 1.67× faster |
| equal | 1,024 elements | 382.3 | 229.0 | 1.67× faster |
| log1p | 3 elements | 209.2 | 125.0 | 1.67× faster |
| Output reuse: sin | 8 × 3, float64 | 358.5 | 214.1 | 1.67× faster |
| greater | 1,024 elements | 385.4 | 230.0 | 1.68× faster |
| radians | 3 elements | 209.1 | 124.7 | 1.68× faster |
| integer less equal | 1,024 elements, int64 | 387.8 | 231.2 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 368.4 | 219.0 | 1.68× faster |
| not equal | 1,024 elements | 388.0 | 230.5 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| Arguments: tobytes order | 8 × 3, float64 | 268.8 | 159.3 | 1.69× faster |
| less | 1,024 elements | 387.9 | 229.8 | 1.69× faster |
| integer greater | 1,024 elements, int64 | 396.4 | 234.7 | 1.69× faster |
| arctan | 1,024 elements | 3,177.4 | 1,880.3 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 438.1 | 259.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| less equal | 1,024 elements | 387.6 | 229.0 | 1.69× faster |
| Output reuse: log10 | 8 × 3, float64 | 388.3 | 229.0 | 1.70× faster |
| log10 | 3 elements | 213.2 | 125.5 | 1.70× faster |
| Output reuse: minimum | 512 × 3, float64 | 761.7 | 448.3 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,000.0 | 4,700.0 | 1.70× faster |
| rint | 3 elements | 203.3 | 119.1 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 537.7 | 313.8 | 1.71× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,195.0 | 697.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,195.0 | 697.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,195.0 | 696.5 | 1.72× faster |
| arcsin | 3 elements | 212.2 | 123.5 | 1.72× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 547.6 | 318.6 | 1.72× faster |
| indices | 32 × 32 | 2,171.3 | 1,262.8 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,720.0 | 1,000.0 | 1.72× faster |
| bitwise xor | 1,024 elements | 434.2 | 252.4 | 1.72× faster |
| trunc | 3 elements | 236.6 | 137.5 | 1.72× faster |
| Output reuse: floor divide | 8 × 3, float64 | 497.8 | 288.9 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,100.0 | 4,700.0 | 1.72× faster |
| exp | 3 elements | 212.2 | 123.0 | 1.73× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,289.4 | 746.7 | 1.73× faster |
| Output reuse: ceil | 512 × 3, float64 | 448.0 | 259.0 | 1.73× faster |
| integer operator.greater | 1,024 elements, int64 | 408.4 | 236.0 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 407.0 | 235.1 | 1.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 258.9 | 149.4 | 1.73× faster |
| Output reuse: arctan | 8 × 3, float64 | 398.2 | 229.0 | 1.74× faster |
| integer minimum | 1,024 elements, int64 | 419.8 | 241.3 | 1.74× faster |
| integer operator.equal | 1,024 elements, int64 | 409.6 | 235.4 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 406.5 | 233.5 | 1.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 609.5 | 349.4 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.5 | 2,750.0 | 1.75× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 209.7 | 120.0 | 1.75× faster |
| integer operator.subtract | 1,024 elements, int64 | 481.9 | 275.6 | 1.75× faster |
| Output reuse: remainder | 8 × 3, float64 | 487.9 | 278.9 | 1.75× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,750.0 | 1,000.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 800.0 | 1.75× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 799.9 | 1.75× faster |
| square | 3 elements | 207.7 | 118.5 | 1.75× faster |
| sinh | 3 elements | 237.6 | 135.5 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 419.2 | 238.5 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 470.6 | 267.6 | 1.76× faster |
| bitwise or | 1,024 elements | 450.4 | 256.1 | 1.76× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 469.8 | 267.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,699.6 | 2,100.9 | 1.76× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,003.8 | 3,407.1 | 1.76× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 8,970.9 | 5,080.6 | 1.77× faster |
| Output reuse: negative | 512 × 3, float64 | 458.0 | 259.0 | 1.77× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 547.6 | 308.7 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,650.0 | 2,050.0 | 1.78× faster |
| Output reuse: log | 8 × 3, float64 | 408.2 | 229.0 | 1.78× faster |
| Output reuse: sinh | 8 × 3, float64 | 408.2 | 229.0 | 1.78× faster |
| Output reuse: divide | 512 × 3, float64 | 657.1 | 368.6 | 1.78× faster |
| signbit | 1,024 elements | 325.3 | 182.3 | 1.78× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,250.0 | 700.0 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 8,400.0 | 4,700.0 | 1.79× faster |
| Array method: all | 1,024 elements | 730.1 | 408.5 | 1.79× faster |
| logical or | 1,024 elements | 711.7 | 397.7 | 1.79× faster |
| Output reuse: vecdot | 8 × 3, float64 | 517.8 | 288.9 | 1.79× faster |
| ndim | 1,024 elements | 153.9 | 85.7 | 1.80× faster |
| Output reuse: floor | 512 × 3, float64 | 527.7 | 293.8 | 1.80× faster |
| log | 3 elements | 214.7 | 119.5 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| operator.xor | 1,024 elements | 476.9 | 264.7 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 8,500.0 | 4,700.0 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,681.5 | 4,241.5 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 2,650.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,600.0 | 1.81× faster |
| true divide | 3 elements | 223.0 | 123.0 | 1.81× faster |
| fmin | 1,024 elements | 435.6 | 240.2 | 1.81× faster |
| Output reuse: isinf | 512 × 3, float64 | 487.9 | 268.9 | 1.81× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,650.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,650.0 | 1.82× faster |
| divide | 3 elements | 225.1 | 123.8 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,550.0 | 4,700.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 310.0 | 170.0 | 1.82× faster |
| subtract | 1,024 elements | 431.0 | 236.1 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,600.0 | 4,700.0 | 1.83× faster |
| Arguments: take clip | 512 × 3, float64 | 1,657.8 | 906.0 | 1.83× faster |
| rad2deg | 3 elements | 208.8 | 114.1 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place floor divide | 3 elements | 1,095.0 | 597.0 | 1.83× faster |
| divide | 1,024 elements | 435.0 | 236.8 | 1.84× faster |
| size | 1,024 elements | 175.8 | 95.6 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| fromiter | 3 elements | 373.2 | 202.8 | 1.84× faster |
| degrees | 3 elements | 209.9 | 113.9 | 1.84× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,978.2 | 2,699.8 | 1.84× faster |
| integer add | 3 elements, int64 | 234.7 | 127.2 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,200.0 | 650.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| rint | 1,024 elements | 364.3 | 196.8 | 1.85× faster |
| Output reuse: clip | 512 × 3, float64 | 1,622.9 | 876.7 | 1.85× faster |
| floor divide | 3 elements | 245.3 | 132.5 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 440.2 | 237.4 | 1.85× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 699.9 | 1.86× faster |
| random.uniform | 1,024 elements | 4,361.6 | 2,344.2 | 1.86× faster |
| fmax | 3 elements | 230.7 | 123.6 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 522.7 | 278.7 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 562.5 | 298.8 | 1.88× faster |
| fmin | 3 elements | 267.1 | 141.5 | 1.89× faster |
| fmin.different | 1,024 elements | 411.1 | 217.3 | 1.89× faster |
| integer subtract | 3 elements, int64 | 233.7 | 123.5 | 1.89× faster |
| integer multiply | 3 elements, int64 | 236.3 | 124.8 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 886.2 | 468.0 | 1.89× faster |
| size | 3 elements | 179.3 | 94.6 | 1.90× faster |
| integer maximum | 3 elements, int64 | 223.7 | 118.0 | 1.90× faster |
| Output reuse: greater equal | 512 × 3, float64 | 567.5 | 298.9 | 1.90× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 1,000.0 | 1.90× faster |
| true divide | 1,024 elements | 448.1 | 235.6 | 1.90× faster |
| Output reuse: sign | 512 × 3, float64 | 856.2 | 448.3 | 1.91× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,750.0 | 5,100.0 | 1.91× faster |
| greater equal | 1,024 elements | 422.0 | 220.6 | 1.91× faster |
| operator.divmod | 3 elements | 577.6 | 301.7 | 1.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| abs | 1,024 elements | 332.8 | 173.5 | 1.92× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,420.0 | 740.0 | 1.92× faster |
| Arguments: transpose axes | 512 × 3, float64 | 477.9 | 248.9 | 1.92× faster |
| arctan2 | 3 elements | 243.3 | 126.7 | 1.92× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: fmin | 512 × 3, float64 | 766.7 | 398.5 | 1.92× faster |
| Output reuse: square | 512 × 3, float64 | 517.7 | 269.0 | 1.92× faster |
| logical xor | 3 elements | 227.0 | 117.8 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,300.0 | 6,900.1 | 1.93× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| unique: return counts | 512 elements | 6,290.0 | 3,260.0 | 1.93× faster |
| Output reuse: less equal | 512 × 3, float64 | 567.5 | 293.8 | 1.93× faster |
| Output reuse: invert | 8 × 3, int64 | 288.7 | 149.4 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,100.0 | 5,200.0 | 1.94× faster |
| Array protocol: pickle | 3 int64 elements | 3,257.8 | 1,677.1 | 1.94× faster |
| integer add | 1,024 elements, int64 | 454.2 | 233.7 | 1.94× faster |
| isscalar | 3 elements | 473.4 | 243.2 | 1.95× faster |
| Array method: astype | 3 elements | 217.7 | 111.6 | 1.95× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 398.3 | 204.1 | 1.95× faster |
| exp | 1,024 elements | 3,112.6 | 1,594.9 | 1.95× faster |
| Arguments: transpose axes | 8 × 3, float64 | 408.3 | 209.1 | 1.95× faster |
| Output reuse: add | 8 × 3, float64 | 418.2 | 214.1 | 1.95× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,950.0 | 5,600.0 | 1.96× faster |
| right shift | 3 elements | 218.7 | 111.8 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,200.0 | 5,200.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,020.0 | 520.0 | 1.96× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,100.0 | 560.0 | 1.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,750.0 | 1,400.0 | 1.96× faster |
| empty like | 3 elements | 184.3 | 93.6 | 1.97× faster |
| expm1 | 1,024 elements | 3,518.1 | 1,781.7 | 1.97× faster |
| integer pow | 3 elements, int64 | 237.9 | 119.7 | 1.99× faster |
| integer power | 3 elements, int64 | 237.6 | 119.5 | 1.99× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 9,000.0 | 1.99× faster |
| log2 | 3 elements | 238.1 | 119.5 | 1.99× faster |
| copy | 1,024 elements | 397.0 | 199.2 | 1.99× faster |
| integer operator.greater equal | 1,024 elements, int64 | 443.2 | 222.3 | 1.99× faster |
| integer operator.add | 1,024 elements, int64 | 470.7 | 236.0 | 1.99× faster |
| Output reuse: maximum | 512 × 3, float64 | 896.1 | 448.3 | 2.00× faster |
| Output reuse: divide | 8 × 3, float64 | 418.2 | 209.2 | 2.00× faster |
| Output reuse: power | 8 × 3, float64 | 557.6 | 278.9 | 2.00× faster |
| Arguments: astype dtype | 512 × 3, float64 | 617.3 | 308.7 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 235.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 900.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| arctan | 3 elements | 205.2 | 102.6 | 2.00× faster |
| Arguments: tobytes order | 512 × 3, float64 | 726.9 | 363.4 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 313.8 | 156.4 | 2.01× faster |
| logical and | 1,024 elements | 722.8 | 359.6 | 2.01× faster |
| 2D vector component-wise division | pre-existing rows | 237.7 | 118.2 | 2.01× faster |
| negative | 1,024 elements | 356.9 | 177.2 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,026.1 | 1,005.6 | 2.01× faster |
| concatenate | 1,024 elements | 662.5 | 328.7 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,900.0 | 2.02× faster |
| Array method: max | 1,024 elements | 445.5 | 220.5 | 2.02× faster |
| Array method: min | 1,024 elements | 443.9 | 219.4 | 2.02× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 866.3 | 428.1 | 2.02× faster |
| isnan | 3 elements | 206.7 | 102.1 | 2.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,402.0 | 3,158.0 | 2.03× faster |
| hypot | 3 elements | 222.6 | 109.5 | 2.03× faster |
| integer divmod | 3 elements, int64 | 541.9 | 266.5 | 2.03× faster |
| column stack | 1,024 elements | 1,521.7 | 748.2 | 2.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,800.0 | 5,800.0 | 2.03× faster |
| integer floor divide | 3 elements, int64 | 237.8 | 116.7 | 2.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,600.0 | 5,200.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,800.0 | 2.04× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,400.0 | 4,600.0 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,400.0 | 4,600.0 | 2.04× faster |
| Output reuse: multiply | 8 × 3, float64 | 428.1 | 209.2 | 2.05× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,120.7 | 1,035.5 | 2.05× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 836.3 | 408.2 | 2.05× faster |
| left shift | 3 elements | 229.5 | 112.0 | 2.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,150.0 | 3,000.0 | 2.05× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 388.3 | 189.3 | 2.05× faster |
| integer true divide | 1,024 elements, int64 | 1,131.2 | 550.6 | 2.05× faster |
| frombuffer.writable | 3 elements | 157.4 | 76.4 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,550.0 | 2.06× faster |
| isinf | 3 elements | 206.7 | 100.1 | 2.06× faster |
| bitwise or | 3 elements | 219.2 | 106.1 | 2.07× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| signbit | 3 elements | 243.1 | 117.6 | 2.07× faster |
| logical or | 3 elements | 246.7 | 119.3 | 2.07× faster |
| bitwise xor | 3 elements | 228.8 | 110.6 | 2.07× faster |
| absolute | 1,024 elements | 364.5 | 176.1 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| logical not | 1,024 elements | 628.2 | 302.7 | 2.08× faster |
| Output reuse: invert | 512 × 3, int64 | 537.6 | 259.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| log1p | 1,024 elements | 4,543.7 | 2,183.2 | 2.08× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,503.5 | 721.9 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| integer greater equal | 3 elements, int64 | 244.6 | 117.4 | 2.08× faster |
| copy | 3 elements | 257.5 | 123.5 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,988.3 | 2,390.9 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,150.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| bitwise and | 3 elements | 231.0 | 110.3 | 2.09× faster |
| 3D vector component-wise division | pre-existing rows | 252.0 | 120.2 | 2.10× faster |
| integer operator.add | 3 elements, int64 | 265.5 | 126.6 | 2.10× faster |
| integer divide | 1,024 elements, int64 | 1,157.3 | 551.8 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,000.0 | 2.10× faster |
| Output reuse: not equal | 512 × 3, float64 | 607.4 | 288.9 | 2.10× faster |
| ceil | 1,024 elements | 353.9 | 168.3 | 2.10× faster |
| Output reuse: tan | 512 × 3, float64 | 5,824.6 | 2,759.5 | 2.11× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 900.0 | 2.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 950.0 | 450.0 | 2.11× faster |
| integer minimum | 3 elements, int64 | 236.7 | 112.1 | 2.11× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.5 | 900.0 | 2.11× faster |
| logical not | 3 elements | 212.4 | 100.5 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,750.0 | 1,300.0 | 2.12× faster |
| Array method: astype | 1,024 elements | 435.2 | 205.0 | 2.12× faster |
| right shift | 1,024 elements | 511.7 | 241.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 1,600.0 | 2.12× faster |
| sign | 1,024 elements | 652.6 | 306.9 | 2.13× faster |
| floor | 1,024 elements | 359.2 | 168.6 | 2.13× faster |
| isfinite | 3 elements | 219.7 | 103.1 | 2.13× faster |
| integer operator.negative | 1,024 elements, int64 | 406.1 | 190.5 | 2.13× faster |
| Output reuse: exp | 512 × 3, float64 | 4,629.8 | 2,171.7 | 2.13× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 960.0 | 450.0 | 2.13× faster |
| integer equal | 3 elements, int64 | 230.2 | 107.8 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,400.0 | 4,400.0 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| equal | 3 elements | 233.2 | 108.9 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 4,400.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,400.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| integer operator.multiply | 3 elements, int64 | 265.0 | 122.2 | 2.17× faster |
| arccos | 3 elements | 212.1 | 97.8 | 2.17× faster |
| square | 1,024 elements | 382.5 | 176.3 | 2.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,850.0 | 5,000.0 | 2.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,200.0 | 4,700.0 | 2.17× faster |
| integer remainder | 3 elements, int64 | 238.2 | 109.7 | 2.17× faster |
| maximum | 3 elements | 235.1 | 108.1 | 2.17× faster |
| greater | 3 elements | 236.8 | 108.8 | 2.18× faster |
| minimum | 3 elements | 236.4 | 108.6 | 2.18× faster |
| integer mod | 3 elements, int64 | 237.5 | 109.1 | 2.18× faster |
| tan | 3 elements | 214.1 | 98.3 | 2.18× faster |
| atleast 1d | 1,024 elements | 193.3 | 88.7 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| operator.floordiv | 3 elements | 248.8 | 114.0 | 2.18× faster |
| logical and | 3 elements | 247.4 | 113.3 | 2.18× faster |
| integer operator.subtract | 3 elements, int64 | 264.0 | 120.9 | 2.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,700.0 | 4,900.0 | 2.18× faster |
| left shift | 1,024 elements | 482.7 | 221.0 | 2.18× faster |
| integer positive | 3 elements, int64 | 207.2 | 94.8 | 2.19× faster |
| cos | 3 elements | 214.8 | 98.2 | 2.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,193.7 | 544.9 | 2.19× faster |
| integer abs | 1,024 elements, int64 | 388.4 | 177.2 | 2.19× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,100.0 | 4,150.0 | 2.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,200.0 | 8,300.0 | 2.19× faster |
| empty like | 1,024 elements | 205.7 | 93.6 | 2.20× faster |
| sin | 3 elements | 217.6 | 99.0 | 2.20× faster |
| Output reuse: greater | 512 × 3, float64 | 657.1 | 298.9 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| not equal | 3 elements | 237.0 | 107.7 | 2.20× faster |
| operator.right shift | 1,024 elements | 541.4 | 246.0 | 2.20× faster |
| arcsinh | 3 elements | 261.0 | 118.5 | 2.20× faster |
| Output reuse: power | 512 × 3, float64 | 9,130.2 | 4,144.2 | 2.20× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,200.0 | 2.21× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,200.0 | 2.21× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 418.2 | 189.2 | 2.21× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 418.2 | 189.2 | 2.21× faster |
| shape | 3 elements | 156.4 | 70.7 | 2.21× faster |
| isscalar | 1,024 elements | 522.8 | 236.2 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| integer not equal | 3 elements, int64 | 241.8 | 109.1 | 2.22× faster |
| integer abs | 3 elements, int64 | 215.8 | 97.3 | 2.22× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| less | 3 elements | 240.3 | 108.0 | 2.23× faster |
| bool | scalar 1,024 | 162.0 | 72.8 | 2.23× faster |
| less equal | 3 elements | 238.2 | 107.0 | 2.23× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,075.3 | 482.9 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,150.0 | 4,100.0 | 2.23× faster |
| integer less | 3 elements, int64 | 222.1 | 99.5 | 2.23× faster |
| Output reuse: less | 512 × 3, float64 | 667.1 | 298.8 | 2.23× faster |
| atleast 2d | 1,024 elements | 348.2 | 155.9 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,500.0 | 4,700.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,500.0 | 4,700.0 | 2.23× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 850.0 | 2.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 850.0 | 2.24× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 850.0 | 2.24× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 850.0 | 2.24× faster |
| interp.periodic | 1,024 elements | 20,935.9 | 9,359.3 | 2.24× faster |
| shape | 1,024 elements | 156.4 | 69.7 | 2.24× faster |
| greater equal | 3 elements | 241.0 | 107.4 | 2.24× faster |
| pow | 1,024 elements | 6,287.3 | 2,799.5 | 2.25× faster |
| operator.left shift | 1,024 elements | 510.5 | 227.0 | 2.25× faster |
| operator.right shift | 3 elements | 260.7 | 115.9 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 800.0 | 2.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| concatenate | 3 elements | 364.1 | 161.4 | 2.26× faster |
| integer negative | 3 elements, int64 | 214.6 | 95.1 | 2.26× faster |
| Output reuse: fmax | 512 × 3, float64 | 901.0 | 398.5 | 2.26× faster |
| bitwise invert | 3 elements | 210.5 | 93.1 | 2.26× faster |
| integer greater | 3 elements, int64 | 246.2 | 108.8 | 2.26× faster |
| frombuffer | 3 elements | 188.9 | 83.4 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 412.5 | 181.9 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| Output reuse: fmax | 8 × 3, float64 | 497.9 | 219.2 | 2.27× faster |
| Output reuse: fmin | 8 × 3, float64 | 497.9 | 219.2 | 2.27× faster |
| sign | 3 elements | 214.7 | 94.5 | 2.27× faster |
| positive | 3 elements | 211.6 | 93.0 | 2.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 900.0 | 2.28× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,608.6 | 1,145.0 | 2.28× faster |
| frombuffer | 1,024 elements | 188.9 | 82.9 | 2.28× faster |
| sum method: out | 8 × 4 × 3, float64 | 935.0 | 410.0 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 1,050.5 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 1,050.0 | 2.29× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,700.0 | 7,300.0 | 2.29× faster |
| bitwise not | 3 elements | 210.1 | 91.7 | 2.29× faster |
| integer absolute | 3 elements, int64 | 214.6 | 93.6 | 2.29× faster |
| operator.left shift | 3 elements | 261.8 | 114.1 | 2.29× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,030.5 | 448.1 | 2.30× faster |
| abs | 3 elements | 212.8 | 92.5 | 2.30× faster |
| sqrt | 3 elements | 199.7 | 86.8 | 2.30× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: copysign | 8 × 3, float64 | 482.9 | 209.2 | 2.31× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,334.2 | 577.5 | 2.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 800.0 | 2.31× faster |
| operator.xor | 3 elements | 259.5 | 112.2 | 2.31× faster |
| integer absolute | 1,024 elements, int64 | 419.3 | 181.0 | 2.32× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.2 | 113.9 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,050.0 | 3,900.0 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,400.0 | 2.32× faster |
| divmod | 1,024 elements | 4,489.5 | 1,933.7 | 2.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,150.0 | 1,350.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| integer operator.bitwise and | 3 elements, int64 | 266.2 | 113.7 | 2.34× faster |
| squeeze | 1 × 16 × 64 | 219.2 | 93.6 | 2.34× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,900.0 | 3,800.0 | 2.34× faster |
| arccos | 1,024 elements | 3,837.1 | 1,632.9 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 850.0 | 2.35× faster |
| expm1 | 3 elements | 244.1 | 103.6 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,900.0 | 4,200.0 | 2.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 3,900.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| integer operator.remainder | 3 elements, int64 | 257.4 | 108.8 | 2.37× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,413.8 | 597.4 | 2.37× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,603.0 | 677.0 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.0 | 3,800.0 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,350.0 | 2.37× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,250.0 | 3,900.0 | 2.37× faster |
| Array method: prod | 3 elements | 404.2 | 170.4 | 2.37× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 800.0 | 2.38× faster |
| in-place floor divide | 1,024 elements | 1,891.5 | 796.0 | 2.38× faster |
| copysign | 1,024 elements | 692.7 | 291.5 | 2.38× faster |
| Output reuse: subtract | 8 × 3, float64 | 497.8 | 209.2 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 856.2 | 358.7 | 2.39× faster |
| power | 3 elements | 239.5 | 100.3 | 2.39× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,070.3 | 448.1 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,600.0 | 3,600.0 | 2.39× faster |
| frombuffer.writable | 1,024 elements | 184.4 | 76.9 | 2.40× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,550.0 | 6,900.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,600.0 | 4,000.0 | 2.40× faster |
| integer operator.equal | 3 elements, int64 | 262.4 | 109.2 | 2.40× faster |
| result type | 3 elements | 155.3 | 64.6 | 2.40× faster |
| fmin.different | 3 elements | 239.7 | 99.7 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,900.0 | 3,700.0 | 2.41× faster |
| invert | 1,024 elements | 404.7 | 168.1 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 263.1 | 109.1 | 2.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 850.0 | 2.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 850.0 | 2.41× faster |
| negative | 3 elements | 211.6 | 87.7 | 2.41× faster |
| integer operator.greater | 3 elements, int64 | 262.9 | 108.9 | 2.41× faster |
| 2D vector absolute value | pre-existing rows | 211.0 | 87.4 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,900.0 | 4,100.0 | 2.41× faster |
| integer operator.less | 3 elements, int64 | 261.3 | 108.2 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,700.0 | 3,600.0 | 2.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.greater equal | 3 elements, int64 | 264.0 | 109.1 | 2.42× faster |
| integer operator.not equal | 3 elements, int64 | 265.2 | 109.5 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 212.7 | 87.7 | 2.43× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,319.9 | 956.4 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,400.0 | 2.43× faster |
| result type | 1,024 elements | 156.8 | 64.5 | 2.43× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,350.0 | 2,200.0 | 2.43× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 800.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.5 | 800.0 | 2.44× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,000.0 | 410.0 | 2.44× faster |
| absolute | 3 elements | 208.3 | 85.4 | 2.44× faster |
| nonzero | 3 elements | 374.8 | 153.5 | 2.44× faster |
| diag | 32 elements | 836.2 | 342.4 | 2.44× faster |
| Array protocol: len | 1,024 int64 elements | 109.3 | 44.7 | 2.45× faster |
| floor | 3 elements | 210.1 | 85.6 | 2.45× faster |
| round.decimals | 3 elements | 1,473.9 | 600.5 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,092.6 | 445.0 | 2.46× faster |
| bitwise invert | 1,024 elements | 413.3 | 168.3 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| reshape | 1,024 elements | 435.3 | 176.8 | 2.46× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,450.0 | 1,400.0 | 2.46× faster |
| pow | 3 elements | 252.2 | 102.3 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 18,800.0 | 7,600.0 | 2.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| bitwise not | 1,024 elements | 417.6 | 168.7 | 2.48× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,050.0 | 2.48× faster |
| power | 1,024 elements | 6,230.2 | 2,515.9 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,604.3 | 1,454.4 | 2.48× faster |
| integer operator.power | 3 elements, int64 | 276.3 | 111.4 | 2.48× faster |
| ceil | 3 elements | 213.8 | 86.2 | 2.48× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 9,986.4 | 4,024.7 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,700.0 | 3,500.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,700.0 | 3,900.0 | 2.49× faster |
| log | 1,024 elements | 3,399.5 | 1,362.8 | 2.49× faster |
| hypot | 1,024 elements | 3,655.3 | 1,465.3 | 2.49× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,095.2 | 438.3 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,000.0 | 3,600.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 800.0 | 2.50× faster |
| normalize | 1,024 elements | 1,600.2 | 638.6 | 2.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,950.0 | 2.51× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 687.0 | 273.8 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,300.0 | 3,700.0 | 2.51× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,050.0 | 3,600.0 | 2.51× faster |
| log2 | 1,024 elements | 3,453.3 | 1,373.3 | 2.51× faster |
| arange | 3 elements | 269.6 | 107.2 | 2.51× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,350.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,700.0 | 3,450.5 | 2.52× faster |
| array equiv | 1,024 elements | 1,208.9 | 479.2 | 2.52× faster |
| invert | 3 elements | 226.5 | 89.6 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,050.0 | 1,600.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,400.0 | 2.54× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,400.0 | 3,700.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,400.0 | 3,700.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,100.0 | 2,000.0 | 2.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 736.8 | 288.7 | 2.55× faster |
| arctan2 | 1,024 elements | 7,178.2 | 2,809.1 | 2.56× faster |
| vstack | 1,024 elements | 1,504.3 | 588.3 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 3,580.0 | 1,400.0 | 2.56× faster |
| Array method: max | 3 elements | 355.8 | 139.0 | 2.56× faster |
| Arguments: unique equal nan | 512 elements | 6,108.3 | 2,379.7 | 2.57× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| unravel index | 3 elements | 518.3 | 201.3 | 2.57× faster |
| int64 | scalar 1,024 | 185.4 | 71.8 | 2.58× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| operator.floordiv | 1,024 elements | 1,121.0 | 433.9 | 2.58× faster |
| count nonzero | 3 elements | 200.8 | 77.7 | 2.58× faster |
| bool | scalar 3 | 188.4 | 72.8 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,150.0 | 4,300.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| Arguments: index range | 512 × 3, float64 | 16,542.9 | 6,352.3 | 2.60× faster |
| integer operator.absolute | 1,024 elements, int64 | 494.9 | 190.0 | 2.60× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,090.3 | 418.4 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 1,800.0 | 2.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 735.0 | 2.61× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,400.5 | 2,450.0 | 2.61× faster |
| column stack | 3 elements | 1,072.4 | 410.4 | 2.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| array equal | 1,024 elements | 1,020.6 | 390.0 | 2.62× faster |
| Array method: min | 3 elements | 358.6 | 137.0 | 2.62× faster |
| integer less equal | 3 elements, int64 | 260.2 | 99.4 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,500.0 | 2,100.0 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 60,500.0 | 23,100.0 | 2.62× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,199.7 | 458.0 | 2.62× faster |
| searchsorted | 1,024 elements | 8,475.8 | 3,232.3 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| Output reuse: equal | 8 × 3, float64 | 497.8 | 189.3 | 2.63× faster |
| Output reuse: not equal | 8 × 3, float64 | 497.8 | 189.3 | 2.63× faster |
| Output reuse: less equal | 8 × 3, float64 | 497.8 | 189.3 | 2.63× faster |
| Output reuse: greater equal | 8 × 3, float64 | 497.8 | 189.3 | 2.63× faster |
| Output reuse: greater | 8 × 3, float64 | 497.9 | 189.3 | 2.63× faster |
| integer operator.positive | 1,024 elements, int64 | 456.6 | 173.1 | 2.64× faster |
| full | 1,024 elements | 607.2 | 230.1 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,350.0 | 4,300.0 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,100.0 | 4,200.0 | 2.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,640.0 | 620.0 | 2.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,600.0 | 4,000.0 | 2.65× faster |
| copysign | 3 elements | 253.7 | 95.7 | 2.65× faster |
| atleast 1d | 3 elements | 203.7 | 76.7 | 2.66× faster |
| intp | scalar 3 | 189.4 | 71.3 | 2.66× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,850.0 | 2,200.0 | 2.66× faster |
| around.decimals | 3 elements | 1,493.9 | 561.6 | 2.66× faster |
| transpose | 16 × 64 | 290.4 | 109.1 | 2.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,200.0 | 1,200.0 | 2.67× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,193.0 | 2,321.2 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,655.0 | 620.0 | 2.67× faster |
| sin out | 512 elements | 1,950.0 | 730.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,700.0 | 4,000.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.5 | 1,400.0 | 2.68× faster |
| integer operator.invert | 1,024 elements, int64 | 465.5 | 173.7 | 2.68× faster |
| Output reuse: less | 8 × 3, float64 | 507.8 | 189.3 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,200.0 | 3,800.0 | 2.68× faster |
| add | 3 elements | 258.3 | 96.2 | 2.69× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,578.1 | 587.4 | 2.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,935.0 | 720.0 | 2.69× faster |
| cos | 1,024 elements | 3,957.1 | 1,469.0 | 2.69× faster |
| Arguments: index tuple | 512 × 3, float64 | 965.8 | 358.4 | 2.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,150.0 | 2.70× faster |
| Output reuse: cos | 512 × 3, float64 | 5,535.8 | 2,052.2 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,025.0 | 750.0 | 2.70× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,419.5 | 896.1 | 2.70× faster |
| int64 | scalar 3 | 192.9 | 71.3 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,300.0 | 3,800.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| subtract | 3 elements | 237.3 | 87.1 | 2.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| vstack | 3 elements | 1,185.0 | 433.9 | 2.73× faster |
| Output reuse: sum | 512 × 3, float64 | 4,047.4 | 1,479.4 | 2.74× faster |
| Output reuse: positive | 512 × 3, float64 | 736.8 | 269.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 8,323.6 | 3,038.5 | 2.74× faster |
| multiply | 3 elements | 232.0 | 84.6 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,700.0 | 3,900.0 | 2.74× faster |
| unravel index | 1,024 elements | 1,745.2 | 635.9 | 2.74× faster |
| integer divmod | 1,024 elements, int64 | 1,831.3 | 666.8 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,200.0 | 2.75× faster |
| in-place mod | 1,024 elements | 2,191.0 | 796.0 | 2.75× faster |
| sin | 1,024 elements | 3,851.5 | 1,397.7 | 2.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,150.0 | 2.76× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,820.0 | 660.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,800.0 | 3,900.5 | 2.77× faster |
| Arguments: take clip | 8 × 3, float64 | 716.9 | 258.9 | 2.77× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,190.0 | 790.0 | 2.77× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| atleast 2d | 3 elements | 369.6 | 133.0 | 2.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 1,200.0 | 2.79× faster |
| around.decimals | 1,024 elements | 2,039.9 | 729.9 | 2.79× faster |
| 3D vector unary plus | pre-existing rows | 255.5 | 91.4 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,800.0 | 3,850.0 | 2.81× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,886.7 | 672.1 | 2.81× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,350.0 | 2.81× faster |
| 2D vector component-wise multiplication | pre-existing rows | 253.9 | 90.2 | 2.81× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,983.2 | 1,768.3 | 2.82× faster |
| 3D vector component-wise multiplication | pre-existing rows | 257.1 | 91.2 | 2.82× faster |
| Output reuse: clip | 8 × 3, float64 | 1,264.5 | 448.3 | 2.82× faster |
| eye | 32 × 32 | 857.2 | 303.8 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,300.0 | 2.83× faster |
| Output reuse: logical not | 512 × 3, float64 | 846.3 | 298.9 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| array equiv | 3 elements | 990.2 | 349.2 | 2.84× faster |
| 2D vector unary plus | pre-existing rows | 257.4 | 90.7 | 2.84× faster |
| Arguments: searchsorted right | 512 elements | 706.9 | 248.9 | 2.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| ones | 1,024 elements | 715.8 | 250.7 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,050.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 255.8 | 89.5 | 2.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,300.0 | 1,500.0 | 2.87× faster |
| full like | 1,024 elements | 731.2 | 255.0 | 2.87× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,900.0 | 3,800.0 | 2.87× faster |
| round.decimals | 1,024 elements | 2,029.9 | 707.0 | 2.87× faster |
| Arguments: interp period | 512 elements | 8,413.3 | 2,927.2 | 2.87× faster |
| sinh | 1,024 elements | 5,866.7 | 2,038.2 | 2.88× faster |
| operator.divmod | 1,024 elements | 1,943.4 | 674.5 | 2.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| integer pow | 1,024 elements, int64 | 1,282.0 | 443.5 | 2.89× faster |
| 3D vector addition | pre-existing rows | 256.5 | 88.7 | 2.89× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 547.6 | 189.3 | 2.89× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 4,050.0 | 1,400.0 | 2.89× faster |
| 2D vector addition | pre-existing rows | 254.6 | 88.0 | 2.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,350.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,600.0 | 4,700.0 | 2.89× faster |
| flip | 1,024 elements | 333.2 | 115.1 | 2.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,000.0 | 690.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| stack | 1,024 elements | 1,660.3 | 570.8 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 2,300.0 | 2.91× faster |
| 3D vector subtraction | pre-existing rows | 243.8 | 83.6 | 2.92× faster |
| divmod | 3 elements | 520.0 | 178.3 | 2.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: log | 512 × 3, float64 | 5,122.6 | 1,753.3 | 2.92× faster |
| integer operator.negative | 3 elements, int64 | 257.5 | 88.1 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,700.0 | 1,950.0 | 2.92× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,800.0 | 1,300.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,600.0 | 4,650.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,200.0 | 2.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,350.0 | 2.94× faster |
| Output reuse: stack | 8 × 3, float64 | 1,493.5 | 508.1 | 2.94× faster |
| Arguments: take wrap | 8 × 3, float64 | 746.7 | 253.9 | 2.94× faster |
| integer power | 1,024 elements, int64 | 1,288.8 | 436.8 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,100.0 | 1,050.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,100.0 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| eye | 2 × 2 | 633.6 | 214.2 | 2.96× faster |
| fliplr | 3 elements | 248.1 | 83.7 | 2.96× faster |
| frombuffer.offset | 1,024 elements | 354.7 | 119.4 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,950.0 | 2.97× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 440.0 | 2.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,306.8 | 437.7 | 2.99× faster |
| arange | 1,024 elements | 554.2 | 184.9 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 800.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 1,100.0 | 3.00× faster |
| random.randint | 1,024 elements | 8,066.8 | 2,686.9 | 3.00× faster |
| Array method: any | 3 elements | 684.0 | 227.8 | 3.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 349.9 | 116.3 | 3.01× faster |
| integer operator.invert | 3 elements, int64 | 282.8 | 93.7 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,600.0 | 4,500.0 | 3.02× faster |
| 2D vector subtraction | pre-existing rows | 251.1 | 82.6 | 3.04× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,250.0 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,400.0 | 4,400.0 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,400.0 | 4,400.0 | 3.05× faster |
| logical xor | 1,024 elements | 814.4 | 267.4 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| remainder | 1,024 elements | 4,156.0 | 1,361.4 | 3.05× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 487.8 | 159.4 | 3.06× faster |
| Output reuse: right shift | 8 × 3, int64 | 487.8 | 159.4 | 3.06× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 487.9 | 159.4 | 3.06× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 487.9 | 159.4 | 3.06× faster |
| Output reuse: left shift | 8 × 3, int64 | 487.9 | 159.4 | 3.06× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,951.5 | 637.2 | 3.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,500.0 | 4,400.0 | 3.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,660.0 | 540.0 | 3.07× faster |
| 3D vector negation | pre-existing rows | 260.8 | 84.7 | 3.08× faster |
| random.rand | 3 elements | 341.7 | 110.9 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,700.0 | 1,200.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 985.7 | 318.6 | 3.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| integer operator.positive | 3 elements, int64 | 283.0 | 91.3 | 3.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| array equal | 3 elements | 778.5 | 251.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 1,450.0 | 3.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 900.0 | 3.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: index range | 8 × 3, float64 | 1,304.3 | 418.2 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,130.0 | 360.0 | 3.14× faster |
| positive | 1,024 elements | 545.5 | 173.6 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,200.0 | 4,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,012.5 | 1,275.1 | 3.15× faster |
| Array protocol: iter | 3 int64 elements | 402.4 | 127.8 | 3.15× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 950.0 | 3.16× faster |
| Output reuse: sin | 512 × 3, float64 | 5,759.9 | 1,823.1 | 3.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,300.0 | 4,200.0 | 3.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,600.0 | 1,450.0 | 3.17× faster |
| integer negative | 1,024 elements, int64 | 530.4 | 166.8 | 3.18× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 290.8 | 91.4 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,100.0 | 3.18× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,168.9 | 365.5 | 3.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 955.8 | 298.7 | 3.20× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,000.0 | 3.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 580.0 | 3.21× faster |
| linspace: dtype=int64 | 512 samples | 3,560.0 | 1,110.0 | 3.21× faster |
| Array method: sum | 1,024 elements | 506.7 | 157.8 | 3.21× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 896.1 | 278.8 | 3.21× faster |
| sort | 3 elements, non-monotonic | 513.3 | 159.5 | 3.22× faster |
| nanmax | 1,024 elements, finite/NaN | 1,679.4 | 521.3 | 3.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,800.0 | 1,800.0 | 3.22× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| all | 1,024 elements | 1,202.5 | 372.9 | 3.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,710.0 | 530.0 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,920.0 | 595.0 | 3.23× faster |
| outer | 1,024 elements | 6,208.8 | 1,921.2 | 3.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 15,386.5 | 4,742.2 | 3.24× faster |
| diag | 3 elements | 730.1 | 224.8 | 3.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D vector negation | pre-existing rows | 261.6 | 80.4 | 3.25× faster |
| frombuffer.offset | 3 elements | 382.2 | 117.4 | 3.26× faster |
| diagonal | 32 × 32 | 518.3 | 159.0 | 3.26× faster |
| nanmin | 1,024 elements, finite/NaN | 1,702.3 | 520.8 | 3.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| fliplr | 1,024 elements | 274.0 | 83.7 | 3.27× faster |
| broadcast arrays | 3 elements | 821.9 | 251.0 | 3.27× faster |
| Output reuse: round | 512 × 3, float64 | 881.1 | 268.9 | 3.28× faster |
| reshape | 3 elements | 532.5 | 161.9 | 3.29× faster |
| intp | scalar 1,024 | 215.3 | 65.3 | 3.30× faster |
| matmul | 3 elements | 436.5 | 132.1 | 3.30× faster |
| stack | 3 elements | 1,225.8 | 370.3 | 3.31× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,800.0 | 1,450.0 | 3.31× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,080.9 | 627.3 | 3.32× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 550.0 | 3.33× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 796.5 | 239.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 4,200.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 750.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,350.0 | 1,300.0 | 3.35× faster |
| linspace: dtype=float64 | 512 samples | 2,980.0 | 890.0 | 3.35× faster |
| Array method: prod | 1,024 elements | 1,439.4 | 429.2 | 3.35× faster |
| flip | 3 elements | 327.8 | 97.6 | 3.36× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,630.0 | 485.0 | 3.36× faster |
| argmax | 1,024 elements | 978.7 | 291.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: full like shape | 8 × 3, float64 | 806.5 | 239.0 | 3.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,620.0 | 480.0 | 3.38× faster |
| cumprod | 1,024 elements | 3,754.0 | 1,112.0 | 3.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 706.9 | 209.2 | 3.38× faster |
| ix  | 1,024 elements | 1,558.9 | 461.3 | 3.38× faster |
| transpose | 1 × 3 | 313.8 | 92.6 | 3.39× faster |
| flatnonzero | 3 elements | 710.6 | 209.3 | 3.40× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| trace | 32 × 32 | 703.2 | 206.8 | 3.40× faster |
| Output reuse: std | 512 × 3, float64 | 14,312.6 | 4,184.0 | 3.42× faster |
| Output reuse: argmin | 8 × 3, float64 | 716.9 | 209.2 | 3.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 700.0 | 3.43× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,800.0 | 1,400.0 | 3.43× faster |
| integer remainder | 1,024 elements, int64 | 1,502.3 | 436.2 | 3.44× faster |
| integer mod | 1,024 elements, int64 | 1,501.2 | 433.7 | 3.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,850.0 | 1,400.0 | 3.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,510.0 | 435.0 | 3.47× faster |
| log10 | 1,024 elements | 5,048.8 | 1,453.5 | 3.47× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,532.2 | 441.0 | 3.47× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 482.9 | 138.6 | 3.48× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,900.0 | 1,400.0 | 3.50× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,603.0 | 458.0 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 489.2 | 139.7 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,450.0 | 3.52× faster |
| Arguments: searchsorted right | 8 elements | 667.1 | 189.2 | 3.53× faster |
| mod | 1,024 elements | 4,087.7 | 1,157.9 | 3.53× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 494.8 | 139.8 | 3.54× faster |
| trace | 1 × 3 | 684.7 | 193.4 | 3.54× faster |
| squared distance | 1,024 elements | 1,130.8 | 319.0 | 3.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 498.2 | 140.3 | 3.55× faster |
| ix  | 3 elements | 1,552.4 | 437.1 | 3.55× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,842.0 | 518.0 | 3.56× faster |
| isneginf | 1,024 elements | 1,075.9 | 301.9 | 3.56× faster |
| 2D vector addition | indexed row, tuple as left operand | 500.0 | 140.3 | 3.56× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,491.8 | 4,062.2 | 3.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 950.0 | 3.58× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.5 | 950.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 850.0 | 3.59× faster |
| 3D vector addition | indexed row, tuple as left operand | 509.2 | 141.8 | 3.59× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,686.0 | 4,087.2 | 3.59× faster |
| Arguments: std correction | 512 × 3, float64 | 14,506.8 | 4,032.4 | 3.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 499.7 | 138.6 | 3.61× faster |
| isposinf | 1,024 elements | 1,278.6 | 354.1 | 3.61× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,586.2 | 1,823.0 | 3.61× faster |
| vecdot | 3 elements | 349.8 | 96.7 | 3.62× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 511.8 | 141.3 | 3.62× faster |
| Output reuse: radians | 512 × 3, float64 | 1,463.6 | 403.4 | 3.63× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 511.3 | 140.7 | 3.63× faster |
| rollaxis | 16 × 64 | 452.8 | 124.5 | 3.64× faster |
| squeeze | 1 × 3 | 221.2 | 60.8 | 3.64× faster |
| matmul | 1,024 elements | 772.6 | 212.3 | 3.64× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,534.5 | 970.7 | 3.64× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,125.1 | 308.8 | 3.64× faster |
| diagonal | 1 × 3 | 528.7 | 145.0 | 3.65× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 500.5 | 137.0 | 3.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,750.0 | 1,300.0 | 3.65× faster |
| Array method: any | 1,024 elements | 817.4 | 223.3 | 3.66× faster |
| 3D vector addition | indexed row, tuple as right operand | 514.0 | 140.4 | 3.66× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,910.0 | 520.0 | 3.67× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,135.1 | 308.6 | 3.68× faster |
| fromiter | 1,024 elements | 12,802.6 | 3,478.3 | 3.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 950.0 | 3.68× faster |
| where | 3 elements | 470.4 | 127.4 | 3.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,300.0 | 3.69× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,570.0 | 425.0 | 3.69× faster |
| broadcast shapes | 3 elements | 837.3 | 226.6 | 3.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,214.7 | 328.7 | 3.70× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 736.8 | 199.1 | 3.70× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| meshgrid | two 32-element vectors | 7,226.0 | 1,944.5 | 3.72× faster |
| deg2rad | 1,024 elements | 999.5 | 268.4 | 3.72× faster |
| ones like | 1,024 elements | 896.1 | 240.6 | 3.72× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,224.6 | 328.7 | 3.73× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,209.7 | 323.8 | 3.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,545.8 | 1,483.5 | 3.74× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,600.0 | 2,300.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,000.0 | 3,200.0 | 3.75× faster |
| radians | 1,024 elements | 1,004.7 | 267.5 | 3.76× faster |
| nonzero | 1,024 elements | 2,077.1 | 551.7 | 3.76× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,463.6 | 388.6 | 3.77× faster |
| integer operator.matmul | 3 elements, int64 | 449.2 | 119.1 | 3.77× faster |
| Arguments: fromiter count | 512 Python integers | 7,517.2 | 1,991.4 | 3.77× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,400.0 | 900.0 | 3.78× faster |
| linspace: dtype=bool | 512 samples | 3,255.0 | 860.0 | 3.78× faster |
| broadcast arrays | 1,024 elements | 848.3 | 224.1 | 3.79× faster |
| Array method: sum | 3 elements | 338.0 | 89.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,300.0 | 2,700.0 | 3.81× faster |
| moveaxis | 1 × 3 | 1,860.4 | 487.6 | 3.82× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,860.0 | 1,797.1 | 3.82× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,400.0 | 2,200.0 | 3.82× faster |
| integer divide | 3 elements, int64 | 505.7 | 131.8 | 3.84× faster |
| degrees | 1,024 elements | 999.8 | 260.3 | 3.84× faster |
| zeros like: dtype=bool | 8 elements | 730.0 | 190.0 | 3.84× faster |
| where | 1,024 elements | 1,027.4 | 267.4 | 3.84× faster |
| linspace: retstep=True | 512 samples | 2,805.0 | 730.0 | 3.84× faster |
| moveaxis | 16 × 64 | 1,872.9 | 485.2 | 3.86× faster |
| rad2deg | 1,024 elements | 1,005.4 | 260.1 | 3.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,500.0 | 3.87× faster |
| take | 3 elements | 649.3 | 167.4 | 3.88× faster |
| rollaxis | 1 × 3 | 477.2 | 123.0 | 3.88× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 396.9 | 102.3 | 3.88× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 488.1 | 125.8 | 3.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.5 | 2,600.0 | 3.88× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,360.0 | 350.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,500.0 | 2,700.0 | 3.89× faster |
| zeros like: dtype=int | 8 elements | 740.0 | 190.0 | 3.89× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.9 | 238.9 | 3.90× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,082.8 | 1,304.3 | 3.90× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,576.9 | 1,942.6 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,500.0 | 3,200.0 | 3.91× faster |
| flatnonzero | 1,024 elements | 2,375.6 | 607.0 | 3.91× faster |
| integer true divide | 3 elements, int64 | 516.3 | 131.9 | 3.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 498.7 | 126.4 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 508.2 | 128.8 | 3.95× faster |
| hstack | 1,024 elements | 1,267.4 | 321.1 | 3.95× faster |
| diff | 1,024 elements | 1,532.9 | 387.7 | 3.95× faster |
| broadcast shapes | 1,024 elements | 829.3 | 209.7 | 3.95× faster |
| Output reuse: mean | 512 × 3, float64 | 5,889.3 | 1,484.4 | 3.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 406.1 | 102.2 | 3.97× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,510.0 | 380.0 | 3.97× faster |
| Array method: all | 3 elements | 558.6 | 140.3 | 3.98× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 415.1 | 103.9 | 4.00× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,960.2 | 1,992.4 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| around | 1,024 elements | 826.9 | 206.3 | 4.01× faster |
| linalg.norm | 1,024 elements | 1,019.2 | 253.8 | 4.02× faster |
| 2D vector subtraction | existing row, tuple as right operand | 418.1 | 103.9 | 4.02× faster |
| diff | 3 elements | 1,314.1 | 325.4 | 4.04× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 516.6 | 127.9 | 4.04× faster |
| 2D vector addition | existing row, tuple as right operand | 416.6 | 103.1 | 4.04× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 517.6 | 127.8 | 4.05× faster |
| identity | 32 × 32 | 1,264.2 | 311.8 | 4.05× faster |
| 3D vector subtraction | existing row, tuple as left operand | 419.1 | 103.1 | 4.06× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,710.0 | 420.0 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 425.1 | 104.0 | 4.09× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 422.4 | 103.1 | 4.10× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| zeros like: dtype=float | 8 elements | 740.0 | 180.0 | 4.11× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 413.4 | 100.5 | 4.11× faster |
| integer operator.true divide | 3 elements, int64 | 530.6 | 128.7 | 4.12× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,100.9 | 508.1 | 4.13× faster |
| identity | 2 × 2 | 956.4 | 231.1 | 4.14× faster |
| zeros like: dtype=bool | 512 elements | 790.0 | 190.0 | 4.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 437.3 | 104.9 | 4.17× faster |
| 3D vector addition | existing row, tuple as right operand | 436.6 | 104.5 | 4.18× faster |
| 3D vector subtraction | existing row, tuple as right operand | 435.5 | 104.0 | 4.19× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,639.7 | 1,105.8 | 4.20× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,430.7 | 1,055.4 | 4.20× faster |
| Output reuse: var | 512 × 3, float64 | 13,969.1 | 3,327.4 | 4.20× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,400.0 | 2,000.0 | 4.20× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,644.8 | 1,105.7 | 4.20× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,600.0 | 380.0 | 4.21× faster |
| unique: return index | 512 elements | 7,460.0 | 1,760.0 | 4.24× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,647.8 | 388.5 | 4.24× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 430.3 | 101.4 | 4.24× faster |
| Arguments: var correction | 512 × 3, float64 | 13,969.1 | 3,275.7 | 4.26× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,560.0 | 600.0 | 4.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,579.4 | 836.3 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,060.0 | 480.0 | 4.29× faster |
| interp | 1,024 elements | 2,974.1 | 691.7 | 4.30× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,717.5 | 398.5 | 4.31× faster |
| Output reuse: round | 8 × 3, float64 | 687.0 | 159.3 | 4.31× faster |
| cumsum | 1,024 elements | 3,709.9 | 857.2 | 4.33× faster |
| expand dims | 1,024 elements | 1,159.1 | 267.5 | 4.33× faster |
| expand dims | 3 elements | 1,108.3 | 255.5 | 4.34× faster |
| 2D vector addition | existing row, tuple as left operand | 424.7 | 97.8 | 4.34× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,050.0 | 2,300.0 | 4.37× faster |
| broadcast to | 3 elements | 1,469.9 | 336.2 | 4.37× faster |
| vecdot | 1,024 elements | 715.1 | 163.5 | 4.37× faster |
| ravel multi index | 3 elements | 604.5 | 137.5 | 4.40× faster |
| inner | 3 elements | 401.2 | 91.2 | 4.40× faster |
| round | 1,024 elements | 790.2 | 179.3 | 4.41× faster |
| 3D vector addition | existing row, tuple as left operand | 440.2 | 99.2 | 4.44× faster |
| Output reuse: amax | 512 × 3, float64 | 7,721.3 | 1,733.4 | 4.45× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,247.9 | 3,151.2 | 4.52× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,944.4 | 4,832.3 | 4.54× faster |
| linspace: endpoint=False | 512 samples | 2,590.0 | 570.0 | 4.54× faster |
| ptp | 1,024 elements | 1,480.4 | 325.8 | 4.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| operator.matmul | 3 elements | 380.7 | 83.7 | 4.55× faster |
| repeat | 1,024 elements | 1,724.4 | 379.1 | 4.55× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,050.0 | 2,200.0 | 4.57× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 27,400.0 | 5,990.0 | 4.57× faster |
| zeros like: dtype=int | 512 elements | 915.0 | 200.0 | 4.58× faster |
| array split | 1,024 elements | 4,079.4 | 889.5 | 4.59× faster |
| zeros like: dtype=float | 512 elements | 895.0 | 195.0 | 4.59× faster |
| array | 1,024 elements | 16,874.4 | 3,670.2 | 4.60× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,299.9 | 1,800.0 | 4.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,200.0 | 4.64× faster |
| full like | 3 elements | 536.0 | 115.6 | 4.64× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,132.6 | 1,105.2 | 4.64× faster |
| split | 3 elements | 3,976.8 | 854.7 | 4.65× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,190.0 | 470.0 | 4.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| clip | 1,024 elements | 1,677.8 | 359.5 | 4.67× faster |
| array split | 3 elements | 3,539.7 | 756.5 | 4.68× faster |
| interp.unordered | 3 elements | 466.9 | 99.2 | 4.71× faster |
| full | 3 elements | 417.9 | 88.7 | 4.71× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,188.1 | 3,001.9 | 4.73× faster |
| bincount | 1,024 elements | 1,146.7 | 241.7 | 4.74× faster |
| dot | 1,024 elements | 683.8 | 143.5 | 4.77× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,105.0 | 440.0 | 4.78× faster |
| argwhere | 1,024 elements | 2,969.7 | 620.5 | 4.79× faster |
| operator.matmul | 1,024 elements | 740.0 | 154.5 | 4.79× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 960.0 | 200.0 | 4.80× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,065.0 | 430.0 | 4.80× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,600.0 | 2,200.0 | 4.82× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 27,665.0 | 5,740.0 | 4.82× faster |
| Array protocol: iter | 1,024 int64 elements | 23,358.5 | 4,840.1 | 4.83× faster |
| broadcast to | 1,024 elements | 1,484.8 | 306.8 | 4.84× faster |
| meshgrid | two 3-element vectors | 6,483.9 | 1,336.1 | 4.85× faster |
| inner | 1,024 elements | 752.5 | 154.0 | 4.89× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,518.3 | 308.7 | 4.92× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,674.0 | 746.8 | 4.92× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,568.1 | 318.7 | 4.92× faster |
| prod | 1,024 elements | 1,863.9 | 378.6 | 4.92× faster |
| interp | 3 elements | 484.4 | 98.2 | 4.93× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,724.4 | 955.8 | 4.94× faster |
| Array method: mean | 1,024 elements | 1,480.9 | 298.3 | 4.96× faster |
| mean | 1,024 elements | 1,710.0 | 343.7 | 4.98× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 24,340.0 | 4,875.0 | 4.99× faster |
| squared length | 1,024 elements | 710.4 | 142.0 | 5.00× faster |
| split | 1,024 elements | 4,600.5 | 916.5 | 5.02× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,920.0 | 580.0 | 5.03× faster |
| Output reuse: prod | 512 × 3, float64 | 4,271.3 | 846.7 | 5.04× faster |
| dot | 3 elements | 335.0 | 66.2 | 5.06× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,160.0 | 229.0 | 5.07× faster |
| repeat | 3 elements | 597.7 | 117.6 | 5.08× faster |
| amax | 1,024 elements | 888.8 | 174.7 | 5.09× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 24,685.0 | 4,845.0 | 5.09× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,120.2 | 219.2 | 5.11× faster |
| 2D vector cross product | pre-existing rows | 337.9 | 66.1 | 5.11× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,300.0 | 2,000.0 | 5.15× faster |
| 3D vector dot product | pre-existing rows | 332.3 | 64.4 | 5.16× faster |
| Output reuse: stack | 512 × 3, float64 | 4,843.8 | 936.5 | 5.17× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,369.6 | 458.0 | 5.17× faster |
| 2D vector dot product | pre-existing rows | 321.3 | 61.9 | 5.19× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,390.0 | 460.0 | 5.20× faster |
| distance | 1,024 elements | 1,744.5 | 335.0 | 5.21× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,736.2 | 1,474.4 | 5.25× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,832.0 | 348.6 | 5.26× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,748.1 | 522.8 | 5.26× faster |
| amin | 1,024 elements | 947.5 | 180.1 | 5.26× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 1,900.0 | 5.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,350.0 | 1,200.0 | 5.29× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,687.6 | 318.6 | 5.30× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,232.2 | 985.7 | 5.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 1,900.0 | 5.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,224.7 | 229.1 | 5.35× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,753.6 | 697.0 | 5.39× faster |
| Arguments: index memoryview | 8 × 3, float64 | 965.8 | 179.2 | 5.39× faster |
| Output reuse: isneginf | 8 × 3, float64 | 806.5 | 149.4 | 5.40× faster |
| Output reuse: take | 8 × 3, float64 | 1,025.5 | 189.2 | 5.42× faster |
| determinant | 32 × 32 | 5,423.3 | 997.1 | 5.44× faster |
| linalg.det | 32 × 32 | 5,449.3 | 1,000.4 | 5.45× faster |
| Output reuse: all | 8 × 3, float64 | 1,140.0 | 209.2 | 5.45× faster |
| vector norm: ord=1, axis=0 | 8 elements | 990.0 | 180.0 | 5.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,764.2 | 866.2 | 5.50× faster |
| around | 3 elements | 643.5 | 116.9 | 5.50× faster |
| hstack | 3 elements | 807.4 | 145.8 | 5.54× faster |
| Output reuse: amin | 8 × 3, float64 | 1,214.7 | 219.2 | 5.54× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| Output reuse: take | 512 × 3, float64 | 2,170.5 | 388.5 | 5.59× faster |
| std | 1,024 elements | 5,401.0 | 963.3 | 5.61× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,732.4 | 308.6 | 5.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,750.0 | 1,200.0 | 5.62× faster |
| Output reuse: any | 8 × 3, float64 | 1,184.8 | 209.3 | 5.66× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,510.0 | 440.0 | 5.70× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,543.3 | 268.8 | 5.74× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,160.0 | 200.0 | 5.80× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,769.2 | 821.9 | 5.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 1,100.0 | 5.82× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 410.0 | 5.83× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 1,800.0 | 5.83× faster |
| 3D vector squared length | pre-existing rows | 367.2 | 62.9 | 5.84× faster |
| squared length | 3 elements | 373.2 | 63.8 | 5.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,640.0 | 2,500.0 | 5.86× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,920.0 | 1,520.0 | 5.87× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 8,750.0 | 1,490.0 | 5.87× faster |
| Arguments: unique options | 512 elements | 14,432.0 | 2,454.4 | 5.88× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,583.0 | 269.0 | 5.88× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,420.0 | 410.0 | 5.90× faster |
| Output reuse: prod | 8 × 3, float64 | 1,294.3 | 219.1 | 5.91× faster |
| 2D vector squared length | pre-existing rows | 367.4 | 62.1 | 5.92× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 8,740.0 | 1,470.0 | 5.95× faster |
| Output reuse: sum | 8 × 3, float64 | 1,374.0 | 229.2 | 5.99× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,610.0 | 435.0 | 6.00× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,646.0 | 1,095.8 | 6.06× faster |
| Output reuse: amin | 512 × 3, float64 | 7,532.2 | 1,235.3 | 6.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,100.0 | 1,000.0 | 6.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,154.9 | 189.2 | 6.10× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,095.2 | 179.3 | 6.11× faster |
| Array method: mean | 3 elements | 1,326.0 | 216.3 | 6.13× faster |
| unique: return index | 8 elements | 2,520.0 | 410.0 | 6.15× faster |
| diagflat | 32 elements | 2,349.7 | 380.7 | 6.17× faster |
| Array protocol: contains | 1,024 int64 elements | 1,064.6 | 169.3 | 6.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,700.0 | 900.0 | 6.33× faster |
| isclose | 1,024 elements | 9,460.0 | 1,485.1 | 6.37× faster |
| random.uniform | 3 elements | 1,064.7 | 166.4 | 6.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,000.0 | 6.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,400.5 | 1,000.0 | 6.40× faster |
| unique with inverse indices | 512 elements, float64, reversed | 10,900.0 | 1,700.0 | 6.41× faster |
| argmin | 1,024 elements | 998.7 | 155.5 | 6.42× faster |
| sum | 1,024 elements | 1,044.8 | 161.2 | 6.48× faster |
| argmin | 3 elements | 665.8 | 102.2 | 6.51× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,105.2 | 169.4 | 6.52× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,180.0 | 180.0 | 6.56× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,244.6 | 189.1 | 6.58× faster |
| Output reuse: isposinf | 8 × 3, float64 | 985.7 | 149.5 | 6.59× faster |
| diagflat | 3 elements | 2,062.1 | 312.5 | 6.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,000.0 | 6.60× faster |
| ravel multi index | 1,024 elements | 3,564.6 | 539.2 | 6.61× faster |
| linspace: dtype=int64 | 8 samples | 2,980.0 | 450.0 | 6.62× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,593.0 | 239.1 | 6.66× faster |
| zeros like | 1,024 elements | 865.0 | 129.8 | 6.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 37,100.0 | 5,550.0 | 6.68× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 10,700.0 | 1,600.0 | 6.69× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 22,600.0 | 3,345.0 | 6.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,100.0 | 900.0 | 6.78× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,695.8 | 985.7 | 6.79× faster |
| ones like | 3 elements | 673.4 | 98.6 | 6.83× faster |
| linspace: dtype=bool | 8 samples | 2,815.0 | 410.0 | 6.87× faster |
| linspace | 1,024 elements | 2,761.0 | 401.9 | 6.87× faster |
| ones | 3 elements | 569.9 | 82.7 | 6.89× faster |
| outer | 3 elements | 1,015.6 | 146.9 | 6.91× faster |
| linspace: retstep=True | 8 samples | 2,425.0 | 350.0 | 6.93× faster |
| argmax | 3 elements | 711.6 | 102.7 | 6.93× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,593.1 | 229.1 | 6.95× faster |
| tile | 1,024 elements | 2,049.2 | 293.9 | 6.97× faster |
| linspace: endpoint=False | 8 samples | 2,240.0 | 320.0 | 7.00× faster |
| round | 3 elements | 630.9 | 90.0 | 7.01× faster |
| argsort | 3 elements, non-monotonic | 785.4 | 111.6 | 7.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 800.0 | 7.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 800.0 | 7.12× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 410.0 | 7.17× faster |
| prod | 3 elements | 853.2 | 117.6 | 7.26× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,555.0 | 3,500.0 | 7.30× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,029.4 | 2,051.1 | 7.33× faster |
| zeros like | 3 elements | 657.2 | 89.4 | 7.35× faster |
| isneginf | 3 elements | 740.7 | 100.6 | 7.36× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,900.0 | 800.0 | 7.38× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,900.0 | 800.0 | 7.38× faster |
| allclose | 1,024 elements | 10,541.4 | 1,427.3 | 7.39× faster |
| Arguments: interp period | 8 elements | 5,316.8 | 716.8 | 7.42× faster |
| searchsorted | 3 elements | 602.5 | 81.2 | 7.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 800.0 | 7.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 800.0 | 7.50× faster |
| any | 3 elements | 1,069.4 | 140.5 | 7.61× faster |
| ptp | 3 elements | 1,200.9 | 156.4 | 7.68× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,692.6 | 219.0 | 7.73× faster |
| interp.unordered | 1,024 elements | 39,277.8 | 4,969.7 | 7.90× faster |
| any | 1,024 elements | 1,228.8 | 154.9 | 7.93× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,400.0 | 800.0 | 8.00× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,885.0 | 2,970.0 | 8.04× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,925.0 | 2,965.0 | 8.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 47,650.0 | 5,900.0 | 8.08× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,692.6 | 209.2 | 8.09× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,195.0 | 2,980.0 | 8.12× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 11,625.0 | 1,420.0 | 8.19× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,600.0 | 800.0 | 8.25× faster |
| cumprod | 3 elements | 900.2 | 109.0 | 8.26× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,910.0 | 3,000.0 | 8.30× faster |
| nansum | 1,024 elements, finite/NaN | 3,916.1 | 467.7 | 8.37× faster |
| interp.periodic | 3 elements | 4,831.3 | 572.6 | 8.44× faster |
| sum | 3 elements | 814.2 | 95.9 | 8.49× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,125.0 | 250.0 | 8.50× faster |
| amin | 3 elements | 835.1 | 98.1 | 8.51× faster |
| cumsum | 3 elements | 951.4 | 111.6 | 8.53× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,510.0 | 175.0 | 8.63× faster |
| clip | 3 elements | 1,222.5 | 140.8 | 8.68× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,000.0 | 2,980.0 | 8.72× faster |
| 3D vector squared distance | pre-existing rows | 582.4 | 66.5 | 8.76× faster |
| squared distance | 3 elements | 596.5 | 68.0 | 8.77× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 3,146.3 | 358.6 | 8.77× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,975.0 | 2,960.0 | 8.78× faster |
| 2D vector squared distance | pre-existing rows | 584.9 | 66.5 | 8.80× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,120.0 | 240.0 | 8.83× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,702.5 | 189.3 | 8.99× faster |
| 2D vector distance | pre-existing rows | 938.6 | 102.9 | 9.12× faster |
| indices | 2 × 2 | 1,535.4 | 164.5 | 9.33× faster |
| distance | 3 elements | 972.5 | 102.2 | 9.52× faster |
| fabs | 1,024 elements | 1,850.0 | 193.8 | 9.55× faster |
| linalg.norm | 3 elements | 704.2 | 73.3 | 9.61× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,752.3 | 1,729.2 | 9.69× faster |
| cross | 1,024 × 3 | 14,752.8 | 1,516.1 | 9.73× faster |
| 2D vector length (norm) | pre-existing rows | 698.0 | 71.2 | 9.80× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,638.5 | 269.0 | 9.81× faster |
| isposinf | 3 elements | 1,008.2 | 102.6 | 9.83× faster |
| 3D vector length (norm) | pre-existing rows | 701.7 | 71.4 | 9.83× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 4,136.9 | 418.4 | 9.89× faster |
| Output reuse: any | 512 × 3, float64 | 4,654.7 | 468.2 | 9.94× faster |
| all | 3 elements | 1,035.2 | 104.0 | 9.95× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,445.0 | 745.0 | 9.99× faster |
| nansum | 3 elements, finite/NaN | 2,100.0 | 208.7 | 10.06× faster |
| 3D vector distance | pre-existing rows | 950.2 | 93.5 | 10.16× faster |
| amax | 3 elements | 931.1 | 91.6 | 10.16× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,840.0 | 180.0 | 10.22× faster |
| roll | 1,024 elements | 4,145.7 | 393.5 | 10.54× faster |
| tan | 1,024 elements | 4,069.4 | 380.6 | 10.69× faster |
| Output reuse: all | 512 × 3, float64 | 4,709.4 | 438.3 | 10.74× faster |
| Output reuse: mean | 8 × 3, float64 | 2,469.3 | 229.1 | 10.78× faster |
| Output reuse: var | 8 × 3, float64 | 4,689.5 | 428.3 | 10.95× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,444.4 | 219.2 | 11.15× faster |
| linspace: array endpoints, axis=1 | 512 samples | 10,650.0 | 955.0 | 11.15× faster |
| sort | 1,024 elements, non-monotonic, repeated | 15,941.5 | 1,418.3 | 11.24× faster |
| Output reuse: std | 8 × 3, float64 | 4,948.4 | 438.3 | 11.29× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 4,161.9 | 368.6 | 11.29× faster |
| mean | 3 elements | 1,565.0 | 138.5 | 11.30× faster |
| linspace: dtype=float64 | 8 samples | 4,635.0 | 410.0 | 11.30× faster |
| Output reuse: hypot | 8 × 3, float64 | 2,703.2 | 239.1 | 11.31× faster |
| unique: return counts | 8 elements | 4,470.0 | 380.0 | 11.76× faster |
| Output reuse: maximum | 8 × 3, float64 | 2,374.7 | 199.3 | 11.92× faster |
| linalg.det | 3 × 3 | 1,381.6 | 115.7 | 11.94× faster |
| determinant | 3 × 3 | 1,376.3 | 115.2 | 11.95× faster |
| Output reuse: minimum | 8 × 3, float64 | 2,389.5 | 199.2 | 12.00× faster |
| normalize | 3 elements | 1,014.1 | 84.2 | 12.04× faster |
| Arguments: unique equal nan | 8 elements | 4,415.8 | 358.5 | 12.32× faster |
| random.randint | 3 elements | 2,254.3 | 178.4 | 12.64× faster |
| 3D vector normalization | pre-existing rows | 1,106.6 | 87.2 | 12.69× faster |
| 2D vector normalization | pre-existing rows | 1,092.8 | 86.0 | 12.71× faster |
| linspace | 3 elements | 2,164.9 | 166.8 | 12.98× faster |
| roll | 3 elements | 3,799.0 | 289.4 | 13.13× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 26,070.0 | 1,970.0 | 13.23× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,885.0 | 520.0 | 13.24× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 26,255.0 | 1,970.0 | 13.33× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,833.9 | 358.4 | 13.49× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,715.0 | 560.0 | 13.78× faster |
| mean method: out | 512 × 4 × 3, float64 | 24,955.0 | 1,810.0 | 13.79× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,044.3 | 502.8 | 14.01× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,380.0 | 1,940.0 | 14.11× faster |
| mean function: out | 512 × 4 × 3, float64 | 25,935.0 | 1,800.0 | 14.41× faster |
| 2D vector subtraction | existing row, tuple as left operand | 1,431.7 | 99.0 | 14.46× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,070.0 | 1,790.0 | 14.56× faster |
| Arguments: var correction | 8 × 3, float64 | 4,799.0 | 328.6 | 14.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,167.4 | 353.4 | 14.62× faster |
| Arguments: unique options | 8 elements | 7,875.7 | 527.7 | 14.92× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,265.0 | 1,940.0 | 15.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,915.0 | 1,640.0 | 15.19× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,048.0 | 328.5 | 15.37× faster |
| Arguments: std correction | 8 × 3, float64 | 5,072.9 | 328.6 | 15.44× faster |
| Output reuse: left shift | 512 × 3, int64 | 4,181.8 | 268.9 | 15.55× faster |
| Array protocol: contains | 3 int64 elements | 918.5 | 58.4 | 15.73× faster |
| Output reuse: right shift | 512 × 3, int64 | 4,112.0 | 259.0 | 15.88× faster |
| nanmin | 3 elements, finite/NaN | 1,583.2 | 99.7 | 15.88× faster |
| tile | 3 elements | 1,822.6 | 114.6 | 15.90× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,789.1 | 298.7 | 16.03× faster |
| nanmax | 3 elements, finite/NaN | 1,572.8 | 93.7 | 16.79× faster |
| sum method: out | 512 × 4 × 3, float64 | 23,955.0 | 1,390.0 | 17.23× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,600.0 | 1,370.0 | 17.96× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,550.0 | 1,360.0 | 18.05× faster |
| Output reuse: ptp | 512 × 3, float64 | 14,880.1 | 717.3 | 20.74× faster |
| unique | 1,024 elements | 8,246.1 | 393.1 | 20.98× faster |
| argwhere | 3 elements | 2,295.4 | 103.7 | 22.14× faster |
| unique | 3 elements | 4,506.0 | 203.1 | 22.19× faster |
| std | 3 elements | 4,729.8 | 181.9 | 26.00× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,653.0 | 637.2 | 27.70× faster |
| unique: axis=0, return index | 8 × 2 | 13,875.0 | 480.0 | 28.91× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 19,105.0 | 630.0 | 30.33× faster |
| isclose | 3 elements | 7,733.8 | 247.2 | 31.29× faster |
| unique: axis=0, return counts | 8 × 2 | 15,735.0 | 490.0 | 32.11× faster |
| unique: axis=0, return counts | 512 × 2 | 125,835.0 | 3,710.0 | 33.92× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 137,600.0 | 3,950.0 | 34.84× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 181,737.2 | 4,868.8 | 37.33× faster |
| unique: axis=0, return index | 512 × 2 | 130,134.9 | 3,360.0 | 38.73× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 79,485.0 | 1,830.0 | 43.43× faster |
| allclose | 3 elements | 8,914.8 | 123.1 | 72.42× faster |
| 3D vector cross product | pre-existing rows | 9,463.2 | 89.3 | 105.97× faster |
| cross | 3 elements | 9,636.9 | 89.0 | 108.28× faster |
| Array protocol: repr | 3 int64 elements | 12,889.5 | 92.1 | 139.95× faster |
| coplanar | 4 points | 12,096.7 | 45.0 | 268.82× faster |
| coplanar | 1,024 points | 642,327.4 | 877.2 | 732.25× faster |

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
