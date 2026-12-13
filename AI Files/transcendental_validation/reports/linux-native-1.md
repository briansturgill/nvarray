# nvarray full benchmark (aarch64, linux)

**2026-12-12 21:12 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.28× faster** · Average nvarray vs NumPy: **3.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 68.5 | 72.5 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 69.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.5 | 71.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.5 | 70.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 56.2 | 56.3 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist | 3 elements | 133.9 | 129.8 | 1.03× faster |
| Arguments: array copy | 8 × 3, float64 | 145.0 | 140.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,836.0 | 71,165.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,890.0 | 84,206.5 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,959.0 | 15,110.5 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 213.9 | 202.3 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,215.9 | 1,110.3 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,789.0 | 65,879.5 | 1.10× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,241.0 | 52,637.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 218.0 | 192.0 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,450.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 184.5 | 161.0 | 1.15× faster |
| Array method: tobytes | 3 elements | 101.1 | 88.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: transpose | 3 elements | 187.5 | 160.0 | 1.17× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 820.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,450.5 | 1,221.4 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.0 | 119.0 | 1.19× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 700.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| interp | 1,024 elements | 3,346.0 | 2,768.5 | 1.21× faster |
| fromiter | 1,024 elements | 13,720.5 | 11,270.5 | 1.22× faster |
| Array protocol: reversed | 3 int64 elements | 285.5 | 229.3 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,745.0 | 11,025.0 | 1.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,915.0 | 11,155.1 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,680.5 | 1,337.0 | 1.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,140.1 | 10,430.1 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 165.0 | 130.0 | 1.27× faster |
| concatenate | 3 elements | 392.0 | 308.5 | 1.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,750.0 | 2,150.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 350.0 | 1.29× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 350.0 | 1.29× faster |
| Array method: ravel | 3 elements | 114.2 | 88.6 | 1.29× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 4,780.0 | 1.30× faster |
| zeros | 1,024 elements | 202.0 | 154.7 | 1.31× faster |
| squeeze | 1 × 3 | 233.5 | 177.5 | 1.32× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 2,215.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 167.1 | 126.4 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.6 | 1,015.5 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 450.0 | 1.33× faster |
| sign | 1,024 elements | 708.5 | 529.8 | 1.34× faster |
| arctan | 1,024 elements | 3,474.5 | 2,595.5 | 1.34× faster |
| Array method: ravel | 1,024 elements | 119.1 | 88.6 | 1.34× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,690.0 | 1.35× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 770.0 | 1.36× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,455.0 | 5,460.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 945.0 | 1.38× faster |
| sqrt out | 512 elements | 470.0 | 340.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| in-place power | 1,024 elements | 900.0 | 650.0 | 1.38× faster |
| unique | 1,024 elements | 8,254.9 | 5,956.3 | 1.39× faster |
| atleast 1d | 1,024 elements | 202.5 | 146.0 | 1.39× faster |
| count nonzero | 1,024 elements | 510.5 | 367.0 | 1.39× faster |
| minimum | 1,024 elements | 435.7 | 312.1 | 1.40× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 3,780.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| add | 1,024 elements | 448.6 | 320.2 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,700.0 | 1.40× faster |
| arange | 1,024 elements | 625.8 | 445.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,750.0 | 1.41× faster |
| atleast 1d | 3 elements | 205.5 | 146.0 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 850.0 | 600.0 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| hypot | 1,024 elements | 4,449.8 | 3,140.3 | 1.42× faster |
| flip | 3 elements | 354.0 | 249.5 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,520.0 | 1.42× faster |
| arcsin | 1,024 elements | 4,126.5 | 2,904.0 | 1.42× faster |
| maximum | 1,024 elements | 467.1 | 328.5 | 1.42× faster |
| log | 1,024 elements | 3,683.5 | 2,590.0 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| subtract | 1,024 elements | 456.5 | 320.4 | 1.42× faster |
| arctan2 | 1,024 elements | 8,396.7 | 5,889.5 | 1.43× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,285.0 | 3,700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 280.0 | 1.43× faster |
| empty | 1,024 elements | 149.9 | 104.9 | 1.43× faster |
| sqrt | 1,024 elements | 597.6 | 418.0 | 1.43× faster |
| flip | 1,024 elements | 352.0 | 246.0 | 1.43× faster |
| divmod | 1,024 elements | 5,211.0 | 3,641.1 | 1.43× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 6,970.0 | 4,860.0 | 1.43× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 7,450.0 | 1.44× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| divide | 1,024 elements | 458.4 | 318.9 | 1.44× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,600.0 | 3,200.0 | 1.44× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 4,480.0 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 730.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,150.0 | 1.44× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 540.0 | 1.44× faster |
| random.seed | seed value | 1,378.5 | 951.5 | 1.45× faster |
| operator.floordiv | 1,024 elements | 1,228.1 | 847.2 | 1.45× faster |
| true divide | 1,024 elements | 475.6 | 327.5 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,185.0 | 814.9 | 1.45× faster |
| integer divmod | 1,024 elements, int64 | 1,889.5 | 1,293.5 | 1.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 650.0 | 1.46× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 540.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,200.0 | 1.47× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| log2 | 1,024 elements | 3,690.0 | 2,508.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 950.0 | 1.47× faster |
| multiply | 1,024 elements | 447.4 | 302.5 | 1.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,810.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,784.9 | 1,874.2 | 1.49× faster |
| logical xor | 1,024 elements | 864.8 | 580.4 | 1.49× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,644.5 | 1,101.7 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,915.0 | 2,620.0 | 1.49× faster |
| nvarray | 1,024 elements | 202.3 | 135.3 | 1.50× faster |
| sin out | 512 elements | 2,245.0 | 1,500.0 | 1.50× faster |
| var | 3 elements | 4,845.0 | 3,232.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 7,000.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 600.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 315.0 | 210.0 | 1.50× faster |
| iterable | 3 elements | 111.0 | 74.0 | 1.50× faster |
| float64 | scalar 1,024 | 124.0 | 82.5 | 1.50× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 790.0 | 1.51× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 7,100.0 | 1.51× faster |
| Output reuse: power | 512 × 3, float64 | 10,140.0 | 6,720.0 | 1.51× faster |
| random.rand | 1,024 elements | 3,764.5 | 2,494.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,170.0 | 4,085.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,250.0 | 1.51× faster |
| nvarray | 3 elements | 129.2 | 85.3 | 1.51× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,610.0 | 7,660.0 | 1.52× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,900.5 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,150.0 | 4,040.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| float64 | scalar 3 | 125.0 | 82.0 | 1.52× faster |
| empty | 3 elements | 123.9 | 81.2 | 1.53× faster |
| var | 1,024 elements | 5,698.0 | 3,732.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,150.0 | 4,665.0 | 1.53× faster |
| Array method: reshape | 3 elements | 168.0 | 109.6 | 1.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 450.0 | 1.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,150.0 | 1.53× faster |
| concatenate | 1,024 elements | 761.5 | 496.0 | 1.54× faster |
| Output reuse: divmod | 8 × 3, float64 | 830.0 | 540.0 | 1.54× faster |
| greater equal | 1,024 elements | 402.5 | 261.7 | 1.54× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 650.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 1,921.8 | 1,248.4 | 1.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 810.0 | 1.54× faster |
| frombuffer.writable | 1,024 elements | 184.0 | 119.0 | 1.55× faster |
| Output reuse: abs | 512 × 3, float64 | 495.0 | 320.0 | 1.55× faster |
| integer remainder | 1,024 elements, int64 | 1,708.0 | 1,103.2 | 1.55× faster |
| integer mod | 1,024 elements, int64 | 1,625.3 | 1,048.6 | 1.55× faster |
| frombuffer.writable | 3 elements | 184.5 | 119.0 | 1.55× faster |
| iterable | 1,024 elements | 112.5 | 72.5 | 1.55× faster |
| zeros | 3 elements | 128.8 | 83.0 | 1.55× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| power | 1,024 elements | 6,810.9 | 4,354.4 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| integer less | 1,024 elements, int64 | 401.5 | 255.7 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 420.0 | 1.57× faster |
| Array method: all | 1,024 elements | 793.9 | 504.6 | 1.57× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 470.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| equal | 1,024 elements | 422.3 | 266.4 | 1.59× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 290.0 | 1.59× faster |
| Output reuse: arctan | 8 × 3, float64 | 365.0 | 230.0 | 1.59× faster |
| Array method: astype | 1,024 elements | 463.2 | 291.8 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,100.0 | 4,469.9 | 1.59× faster |
| Output reuse: round | 512 × 3, float64 | 970.0 | 610.0 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 401.0 | 252.0 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 416.9 | 261.9 | 1.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| isnan | 1,024 elements | 409.0 | 255.5 | 1.60× faster |
| isinf | 1,024 elements | 410.0 | 256.0 | 1.60× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 530.0 | 1.60× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.0 | 1,395.0 | 1.61× faster |
| indices | 32 × 32 | 2,388.5 | 1,485.5 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 615.0 | 1.61× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,100.0 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 421.8 | 261.5 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,700.0 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,750.5 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 810.0 | 1.62× faster |
| integer minimum | 1,024 elements, int64 | 430.3 | 265.8 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| less | 1,024 elements | 403.8 | 248.4 | 1.63× faster |
| fromiter | 3 elements | 432.5 | 266.0 | 1.63× faster |
| vecdot | 1,024 elements | 847.5 | 520.0 | 1.63× faster |
| pow | 1,024 elements | 7,079.9 | 4,340.7 | 1.63× faster |
| mod | 1,024 elements | 4,887.7 | 2,995.9 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,700.0 | 1.63× faster |
| where(condition): 1d | 8 elements | 310.0 | 190.0 | 1.63× faster |
| integer maximum | 1,024 elements, int64 | 455.3 | 278.4 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 8,300.0 | 1.64× faster |
| less equal | 1,024 elements | 408.8 | 249.4 | 1.64× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| remainder | 1,024 elements | 4,925.1 | 2,990.7 | 1.65× faster |
| floor divide | 1,024 elements | 4,859.0 | 2,946.6 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 750.0 | 1.65× faster |
| Arguments: take clip | 512 × 3, float64 | 1,970.0 | 1,190.0 | 1.66× faster |
| bincount | 3 elements | 260.0 | 157.0 | 1.66× faster |
| greater | 1,024 elements | 410.2 | 247.1 | 1.66× faster |
| Output reuse: minimum | 512 × 3, float64 | 855.0 | 515.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 5,400.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 5,700.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 360.0 | 1.67× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: subtract | 512 × 3, float64 | 700.0 | 420.0 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 420.0 | 251.5 | 1.67× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 245.0 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,400.0 | 1.68× faster |
| add | 3 elements | 242.7 | 144.5 | 1.68× faster |
| fmax | 1,024 elements | 465.5 | 277.0 | 1.68× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,900.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,925.0 | 4,110.0 | 1.68× faster |
| Array method: flatten | 1,024 elements | 319.7 | 189.5 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 490.1 | 290.2 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 420.0 | 1.69× faster |
| fabs | 3 elements | 235.0 | 139.0 | 1.69× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,800.0 | 1.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.equal | 1,024 elements, int64 | 425.3 | 251.1 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 422.9 | 249.6 | 1.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| multiply | 3 elements | 256.3 | 151.1 | 1.70× faster |
| diagonal | 1 × 3 | 507.0 | 298.5 | 1.70× faster |
| prod | 1,024 elements | 2,331.5 | 1,372.5 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 5,700.0 | 1.70× faster |
| Arguments: transpose axes | 8 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 426.4 | 250.2 | 1.70× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| subtract | 3 elements | 246.3 | 144.3 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,050.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,050.0 | 1.71× faster |
| fmin | 1,024 elements | 472.5 | 276.5 | 1.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,600.0 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,660.0 | 970.0 | 1.71× faster |
| deg2rad | 3 elements | 225.6 | 131.8 | 1.71× faster |
| Array method: copy | 1,024 elements | 324.0 | 189.2 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| atleast 2d | 1,024 elements | 381.5 | 222.5 | 1.71× faster |
| integer greater equal | 1,024 elements, int64 | 425.4 | 247.9 | 1.72× faster |
| rad2deg | 3 elements | 221.2 | 128.9 | 1.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 7,800.0 | 1.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,465.0 | 8,975.0 | 1.72× faster |
| fmin | 3 elements | 268.5 | 155.5 | 1.73× faster |
| radians | 3 elements | 217.6 | 126.0 | 1.73× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| integer operator.greater equal | 1,024 elements, int64 | 434.4 | 251.2 | 1.73× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 4,240.0 | 1.73× faster |
| log1p | 1,024 elements | 5,007.0 | 2,891.5 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 2,564.3 | 1,479.8 | 1.73× faster |
| degrees | 3 elements | 233.8 | 134.9 | 1.73× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 520.0 | 300.0 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,300.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| array | 3 elements | 225.9 | 130.0 | 1.74× faster |
| pow | 3 elements | 272.4 | 156.5 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| square | 3 elements | 240.0 | 137.5 | 1.75× faster |
| copysign | 3 elements | 260.5 | 149.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 525.0 | 300.0 | 1.75× faster |
| trunc | 3 elements | 246.0 | 140.5 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 485.4 | 277.0 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.8 | 260.5 | 1.75× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 8,600.0 | 1.76× faster |
| integer not equal | 1,024 elements, int64 | 437.3 | 248.6 | 1.76× faster |
| take | 1,024 elements | 1,388.0 | 788.5 | 1.76× faster |
| array split | 1,024 elements | 4,554.0 | 2,587.0 | 1.76× faster |
| not equal | 1,024 elements | 469.0 | 266.0 | 1.76× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 3,310.0 | 1.76× faster |
| around.decimals | 1,024 elements | 2,283.5 | 1,293.0 | 1.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| round.decimals | 1,024 elements | 2,298.5 | 1,296.0 | 1.77× faster |
| integer multiply | 1,024 elements, int64 | 616.0 | 347.2 | 1.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 2,000.0 | 1.77× faster |
| fmax | 3 elements | 269.0 | 151.5 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 6,250.0 | 1.78× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| integer subtract | 1,024 elements, int64 | 483.8 | 271.9 | 1.78× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 6,800.0 | 1.78× faster |
| left shift | 1,024 elements | 512.8 | 287.9 | 1.78× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,400.0 | 1.78× faster |
| Array method: flatten | 3 elements | 175.5 | 98.5 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,850.0 | 1.78× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,000.0 | 560.0 | 1.79× faster |
| sinh | 3 elements | 251.0 | 140.5 | 1.79× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 6,600.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,300.0 | 1.79× faster |
| log10 | 1,024 elements | 5,289.0 | 2,943.5 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 1,095.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| bitwise or | 1,024 elements | 498.6 | 277.0 | 1.80× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,300.0 | 1.80× faster |
| diagonal | 32 × 32 | 506.0 | 280.5 | 1.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,050.0 | 1.80× faster |
| fmin.different | 1,024 elements | 440.5 | 244.0 | 1.81× faster |
| power | 3 elements | 272.2 | 150.7 | 1.81× faster |
| Array method: copy | 3 elements | 178.4 | 98.7 | 1.81× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 260.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| ndim | 1,024 elements | 160.0 | 88.5 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| remainder | 3 elements | 249.7 | 137.7 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,420.7 | 2,437.2 | 1.81× faster |
| log2 | 3 elements | 239.5 | 132.0 | 1.81× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,350.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,350.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,950.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 6,200.0 | 1.82× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,100.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 170.0 | 1.82× faster |
| Arguments: take clip | 8 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| atleast 2d | 3 elements | 394.5 | 216.0 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 895.0 | 490.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 5,900.0 | 1.83× faster |
| logical and | 1,024 elements | 753.5 | 411.3 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| trunc | 1,024 elements | 425.5 | 232.0 | 1.83× faster |
| random.uniform | 1,024 elements | 4,786.5 | 2,608.5 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,750.0 | 6,400.0 | 1.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,140.0 | 620.0 | 1.84× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 310.0 | 1.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 5,300.0 | 1.84× faster |
| ndim | 3 elements | 161.0 | 87.5 | 1.84× faster |
| unique: return counts | 512 elements | 7,120.1 | 3,860.0 | 1.84× faster |
| mod | 3 elements | 254.1 | 137.7 | 1.85× faster |
| isfinite | 1,024 elements | 400.0 | 216.5 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| log | 3 elements | 245.0 | 132.5 | 1.85× faster |
| exp | 3 elements | 239.0 | 129.0 | 1.85× faster |
| Output reuse: negative | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| right shift | 1,024 elements | 577.0 | 311.0 | 1.86× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.6 | 142.6 | 1.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,165.1 | 15,170.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| integer operator.subtract | 1,024 elements, int64 | 499.9 | 269.0 | 1.86× faster |
| logical or | 1,024 elements | 750.5 | 403.3 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,100.0 | 1.86× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 8,800.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,835.0 | 4,200.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 5,950.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| operator.right shift | 1,024 elements | 565.3 | 302.7 | 1.87× faster |
| Output reuse: fmax | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| signbit | 1,024 elements | 380.0 | 203.0 | 1.87× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 750.0 | 400.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 970.0 | 1.88× faster |
| Output reuse: concatenate | 8 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| bitwise and | 1,024 elements | 517.1 | 275.2 | 1.88× faster |
| 2D vector subtraction | pre-existing rows | 265.5 | 141.2 | 1.88× faster |
| expm1 | 3 elements | 244.5 | 130.0 | 1.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,850.0 | 6,300.0 | 1.88× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,900.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| operator.left shift | 1,024 elements | 569.0 | 301.9 | 1.88× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,650.5 | 1.89× faster |
| 3D vector subtraction | pre-existing rows | 265.0 | 140.3 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 1,855.0 | 980.0 | 1.89× faster |
| empty like | 3 elements | 212.0 | 112.0 | 1.89× faster |
| 3D vector addition | pre-existing rows | 265.4 | 140.2 | 1.89× faster |
| arcsin | 3 elements | 241.5 | 127.5 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D vector addition | pre-existing rows | 267.2 | 141.0 | 1.90× faster |
| rint | 3 elements | 233.5 | 123.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 6,300.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| arctan | 3 elements | 243.5 | 127.5 | 1.91× faster |
| frombuffer | 3 elements | 222.5 | 116.5 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 5,700.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| square | 1,024 elements | 426.0 | 222.5 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,990.1 | 15,140.1 | 1.91× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| log10 | 3 elements | 250.5 | 130.5 | 1.92× faster |
| ceil | 1,024 elements | 378.7 | 197.2 | 1.92× faster |
| log1p | 3 elements | 246.0 | 128.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,350.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| Output reuse: left shift | 8 × 3, int64 | 520.0 | 270.0 | 1.93× faster |
| frombuffer | 1,024 elements | 223.0 | 115.5 | 1.93× faster |
| bitwise xor | 1,024 elements | 534.9 | 276.9 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,050.0 | 5,200.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,213.1 | 627.3 | 1.93× faster |
| array split | 3 elements | 3,892.0 | 2,012.5 | 1.93× faster |
| bincount | 1,024 elements | 1,257.5 | 650.0 | 1.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 225.0 | 116.3 | 1.93× faster |
| rint | 1,024 elements | 409.5 | 211.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,850.0 | 5,600.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| integer operator.multiply | 1,024 elements, int64 | 675.3 | 348.4 | 1.94× faster |
| divide | 3 elements | 236.7 | 122.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 5,500.0 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 274.2 | 140.8 | 1.95× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.0 | 192.0 | 1.95× faster |
| expm1 | 1,024 elements | 3,850.0 | 1,976.0 | 1.95× faster |
| interp.periodic | 1,024 elements | 24,988.5 | 12,820.0 | 1.95× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 2,980.0 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| true divide | 3 elements | 249.5 | 127.5 | 1.96× faster |
| integer power | 1,024 elements, int64 | 1,489.7 | 759.7 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| integer divide | 1,024 elements, int64 | 1,274.0 | 649.0 | 1.96× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 3,860.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 5,600.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 5,750.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 5,850.0 | 1.97× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 295.0 | 1.97× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| exp | 1,024 elements | 3,477.0 | 1,767.5 | 1.97× faster |
| operator.xor | 1,024 elements | 539.5 | 274.1 | 1.97× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 1,600.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 237.5 | 120.5 | 1.97× faster |
| Output reuse: tan | 512 × 3, float64 | 6,130.0 | 3,110.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,250.0 | 5,700.0 | 1.97× faster |
| Output reuse: sin | 512 × 3, float64 | 6,180.0 | 3,130.0 | 1.97× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 430.0 | 1.98× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,500.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 580.0 | 1.98× faster |
| column stack | 1,024 elements | 1,765.5 | 890.0 | 1.98× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 615.0 | 310.0 | 1.98× faster |
| integer divmod | 3 elements, int64 | 538.1 | 271.0 | 1.99× faster |
| floor divide | 3 elements | 261.6 | 131.7 | 1.99× faster |
| floor | 1,024 elements | 390.8 | 196.7 | 1.99× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 8,200.0 | 1.99× faster |
| integer operator.power | 1,024 elements, int64 | 1,510.7 | 759.2 | 1.99× faster |
| signbit | 3 elements | 247.0 | 124.0 | 1.99× faster |
| arcsinh | 3 elements | 252.0 | 126.5 | 1.99× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 265.0 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,191.0 | 595.4 | 2.00× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,237.6 | 617.8 | 2.00× faster |
| fmin.different | 3 elements | 240.5 | 120.0 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,215.1 | 15,995.1 | 2.01× faster |
| maximum | 3 elements | 245.2 | 121.7 | 2.01× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,700.0 | 5,800.0 | 2.02× faster |
| abs | 1,024 elements | 372.6 | 184.5 | 2.02× faster |
| logical not | 1,024 elements | 677.2 | 334.7 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,750.5 | 5,800.0 | 2.03× faster |
| isnan | 3 elements | 253.0 | 124.5 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,500.0 | 2.03× faster |
| hypot | 3 elements | 245.1 | 120.5 | 2.03× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 290.0 | 2.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,600.0 | 2.04× faster |
| logical or | 3 elements | 248.0 | 121.8 | 2.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,550.1 | 15,950.1 | 2.04× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| isfinite | 3 elements | 255.0 | 124.5 | 2.05× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| integer negative | 1,024 elements, int64 | 387.7 | 189.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,899.5 | 1,900.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,320.0 | 1,130.0 | 2.05× faster |
| split | 1,024 elements | 5,377.5 | 2,617.0 | 2.05× faster |
| integer pow | 1,024 elements, int64 | 1,562.8 | 759.4 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,650.0 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,600.0 | 2.06× faster |
| normalize | 1,024 elements | 1,861.7 | 902.2 | 2.06× faster |
| isinf | 3 elements | 259.0 | 125.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: take | 512 × 3, float64 | 2,010.0 | 970.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.5 | 2.07× faster |
| integer add | 1,024 elements, int64 | 474.4 | 228.8 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,220.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| operator.divmod | 3 elements | 585.2 | 281.2 | 2.08× faster |
| arange | 3 elements | 284.7 | 136.7 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 400.0 | 2.10× faster |
| integer pow | 3 elements, int64 | 245.3 | 116.6 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 5,700.0 | 2.11× faster |
| Array method: min | 1,024 elements | 473.9 | 223.8 | 2.12× faster |
| Array method: max | 1,024 elements | 472.6 | 222.9 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 580.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,350.0 | 2,050.0 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 5,700.0 | 2.12× faster |
| right shift | 3 elements | 245.1 | 115.4 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.5 | 5,500.0 | 2.13× faster |
| copy | 3 elements | 317.0 | 149.0 | 2.13× faster |
| copy | 1,024 elements | 503.0 | 236.0 | 2.13× faster |
| negative | 1,024 elements | 381.1 | 178.7 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 2,200.0 | 2.14× faster |
| bitwise and | 3 elements | 242.5 | 113.5 | 2.14× faster |
| empty like | 1,024 elements | 237.5 | 111.0 | 2.14× faster |
| size | 1,024 elements | 198.0 | 92.5 | 2.14× faster |
| floor | 3 elements | 219.7 | 102.6 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| integer power | 3 elements, int64 | 239.6 | 111.8 | 2.14× faster |
| bitwise or | 3 elements | 250.7 | 116.9 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,650.0 | 1,700.0 | 2.15× faster |
| split | 3 elements | 4,447.0 | 2,069.0 | 2.15× faster |
| size | 3 elements | 200.0 | 93.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| logical xor | 3 elements | 258.3 | 119.7 | 2.16× faster |
| identity | 2 × 2 | 1,095.5 | 507.0 | 2.16× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 680.0 | 2.16× faster |
| Array method: astype | 3 elements | 232.4 | 107.3 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Array protocol: pickle | 3 int64 elements | 4,036.3 | 1,858.8 | 2.17× faster |
| bitwise xor | 3 elements | 240.9 | 110.6 | 2.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,050.0 | 1,400.0 | 2.18× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| column stack | 3 elements | 1,143.5 | 523.5 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| integer less | 3 elements, int64 | 254.8 | 116.4 | 2.19× faster |
| ceil | 3 elements | 222.9 | 101.8 | 2.19× faster |
| integer operator.add | 1,024 elements, int64 | 492.2 | 224.7 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,850.0 | 1,300.0 | 2.19× faster |
| integer less equal | 3 elements, int64 | 241.4 | 110.0 | 2.19× faster |
| left shift | 3 elements | 244.4 | 111.3 | 2.20× faster |
| logical and | 3 elements | 248.8 | 113.3 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 4,300.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| greater equal | 3 elements | 249.4 | 112.7 | 2.21× faster |
| isscalar | 1,024 elements | 549.0 | 248.0 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 243.3 | 109.9 | 2.21× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 5,600.0 | 2.21× faster |
| tan | 1,024 elements | 4,403.1 | 1,982.3 | 2.22× faster |
| integer not equal | 3 elements, int64 | 243.3 | 109.5 | 2.22× faster |
| less | 3 elements | 261.3 | 117.5 | 2.22× faster |
| greater | 3 elements | 247.5 | 111.2 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| integer negative | 3 elements, int64 | 218.9 | 98.0 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 259.9 | 115.8 | 2.24× faster |
| absolute | 1,024 elements | 403.7 | 179.8 | 2.25× faster |
| integer remainder | 3 elements, int64 | 245.5 | 109.3 | 2.25× faster |
| cos | 3 elements | 221.5 | 98.5 | 2.25× faster |
| sin | 3 elements | 223.1 | 99.2 | 2.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| integer operator.negative | 1,024 elements, int64 | 410.3 | 182.3 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,350.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,950.0 | 4,400.0 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| arctan2 | 3 elements | 271.2 | 119.5 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| less equal | 3 elements | 248.9 | 109.5 | 2.27× faster |
| isscalar | 3 elements | 556.0 | 244.5 | 2.27× faster |
| integer multiply | 3 elements, int64 | 240.2 | 105.6 | 2.27× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 5,450.0 | 2.28× faster |
| minimum | 3 elements | 258.7 | 113.7 | 2.28× faster |
| integer mod | 3 elements, int64 | 241.1 | 105.5 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: maximum | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| Output reuse: fmax | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,605.0 | 700.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,100.0 | 2.29× faster |
| not equal | 3 elements | 252.1 | 109.8 | 2.30× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.1 | 117.6 | 2.30× faster |
| integer subtract | 3 elements, int64 | 241.7 | 105.2 | 2.30× faster |
| integer add | 3 elements, int64 | 254.7 | 110.7 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 5,300.0 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 5,300.0 | 2.30× faster |
| integer greater | 3 elements, int64 | 252.0 | 109.4 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| equal | 3 elements | 257.3 | 111.4 | 2.31× faster |
| copysign | 1,024 elements | 723.5 | 313.0 | 2.31× faster |
| integer equal | 3 elements, int64 | 253.6 | 109.7 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: stack | 512 × 3, float64 | 5,020.0 | 2,170.0 | 2.31× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 190.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 5,350.5 | 2.32× faster |
| arccos | 3 elements | 223.1 | 96.0 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 267.2 | 114.9 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,285.0 | 550.0 | 2.34× faster |
| 2D vector component-wise division | pre-existing rows | 271.3 | 116.1 | 2.34× faster |
| operator.floordiv | 3 elements | 267.1 | 114.1 | 2.34× faster |
| sin | 1,024 elements | 3,947.0 | 1,683.8 | 2.34× faster |
| integer positive | 3 elements, int64 | 217.0 | 92.4 | 2.35× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| 3D vector component-wise division | pre-existing rows | 273.1 | 116.2 | 2.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 340.0 | 2.35× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| searchsorted | 1,024 elements | 9,197.5 | 3,900.5 | 2.36× faster |
| invert | 3 elements | 219.3 | 93.0 | 2.36× faster |
| bitwise invert | 1,024 elements | 449.7 | 190.7 | 2.36× faster |
| bitwise not | 3 elements | 219.3 | 92.9 | 2.36× faster |
| bitwise not | 1,024 elements | 451.0 | 190.7 | 2.36× faster |
| invert | 1,024 elements | 451.5 | 190.8 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| integer operator.not equal | 3 elements, int64 | 266.4 | 112.2 | 2.37× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,900.0 | 2.38× faster |
| tan | 3 elements | 235.0 | 98.5 | 2.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| argmax | 1,024 elements | 1,070.5 | 448.5 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| integer maximum | 3 elements, int64 | 239.8 | 99.9 | 2.40× faster |
| vstack | 1,024 elements | 1,680.5 | 700.0 | 2.40× faster |
| integer operator.greater equal | 3 elements, int64 | 275.1 | 114.5 | 2.40× faster |
| integer operator.less equal | 3 elements, int64 | 266.3 | 110.7 | 2.41× faster |
| integer positive | 1,024 elements, int64 | 442.0 | 183.6 | 2.41× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 195.0 | 2.41× faster |
| sign | 3 elements | 235.6 | 97.5 | 2.42× faster |
| positive | 3 elements | 223.5 | 92.4 | 2.42× faster |
| integer abs | 3 elements, int64 | 219.4 | 90.7 | 2.42× faster |
| integer minimum | 3 elements, int64 | 242.1 | 99.8 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,020.0 | 830.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 5,300.0 | 2.43× faster |
| integer operator.multiply | 3 elements, int64 | 265.8 | 109.2 | 2.43× faster |
| integer absolute | 3 elements, int64 | 221.0 | 90.7 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Array method: prod | 3 elements | 433.0 | 177.5 | 2.44× faster |
| operator.left shift | 3 elements | 270.0 | 110.6 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| logical not | 3 elements | 232.5 | 95.1 | 2.44× faster |
| unravel index | 3 elements | 516.0 | 211.0 | 2.45× faster |
| bitwise invert | 3 elements | 227.9 | 93.0 | 2.45× faster |
| integer abs | 1,024 elements, int64 | 459.3 | 187.4 | 2.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 420.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,690.0 | 3,130.0 | 2.46× faster |
| operator.right shift | 3 elements | 267.8 | 108.9 | 2.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| bool | scalar 1,024 | 182.0 | 73.5 | 2.48× faster |
| integer operator.power | 3 elements, int64 | 269.4 | 108.7 | 2.48× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,430.1 | 980.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,950.5 | 2.48× faster |
| integer operator.less | 3 elements, int64 | 276.1 | 111.2 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,660.0 | 1,470.0 | 2.49× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,200.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 454.5 | 181.8 | 2.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,925.0 | 1,170.0 | 2.50× faster |
| outer | 1,024 elements | 6,485.5 | 2,594.0 | 2.50× faster |
| repeat | 1,024 elements | 1,894.5 | 755.5 | 2.51× faster |
| Output reuse: fmin | 8 × 3, float64 | 465.0 | 185.0 | 2.51× faster |
| absolute | 3 elements | 221.3 | 88.0 | 2.51× faster |
| around.decimals | 3 elements | 1,609.5 | 639.5 | 2.52× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,350.0 | 2.52× faster |
| negative | 3 elements | 221.4 | 87.9 | 2.52× faster |
| operator.xor | 3 elements | 282.9 | 112.3 | 2.52× faster |
| diag | 32 elements | 974.0 | 386.5 | 2.52× faster |
| integer absolute | 1,024 elements, int64 | 448.9 | 177.9 | 2.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,200.0 | 2.52× faster |
| nonzero | 3 elements | 423.0 | 167.0 | 2.53× faster |
| integer operator.equal | 3 elements, int64 | 279.7 | 110.4 | 2.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| sqrt | 3 elements | 233.8 | 92.1 | 2.54× faster |
| unravel index | 1,024 elements | 1,822.0 | 717.5 | 2.54× faster |
| diag | 3 elements | 750.5 | 295.5 | 2.54× faster |
| arcsinh | 1,024 elements | 6,940.5 | 2,728.0 | 2.54× faster |
| integer operator.invert | 1,024 elements, int64 | 458.1 | 180.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| vstack | 3 elements | 1,268.0 | 498.0 | 2.55× faster |
| integer operator.bitwise or | 3 elements, int64 | 281.7 | 110.5 | 2.55× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 4,000.0 | 2.55× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 4,000.0 | 2.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,450.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: copysign | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| arccos | 1,024 elements | 4,290.3 | 1,677.0 | 2.56× faster |
| 2D vector absolute value | pre-existing rows | 227.7 | 89.0 | 2.56× faster |
| round.decimals | 3 elements | 1,613.5 | 630.5 | 2.56× faster |
| cos | 1,024 elements | 4,193.2 | 1,638.3 | 2.56× faster |
| Array method: any | 3 elements | 711.5 | 277.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,900.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 2,300.0 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 235.9 | 91.9 | 2.57× faster |
| bool | scalar 3 | 189.0 | 73.5 | 2.57× faster |
| integer operator.remainder | 3 elements, int64 | 266.9 | 103.7 | 2.57× faster |
| integer operator.subtract | 3 elements, int64 | 265.5 | 103.1 | 2.58× faster |
| shape | 1,024 elements | 183.0 | 71.0 | 2.58× faster |
| shape | 3 elements | 183.5 | 71.0 | 2.58× faster |
| 3D vector absolute value | pre-existing rows | 229.0 | 88.6 | 2.58× faster |
| Array method: min | 3 elements | 370.2 | 143.1 | 2.59× faster |
| Array method: max | 3 elements | 373.3 | 144.1 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,700.0 | 2.59× faster |
| 2D vector unary plus | pre-existing rows | 249.4 | 96.1 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 4,050.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,800.0 | 2.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,150.0 | 2.61× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.5 | 176.1 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.5 | 2.61× faster |
| reshape | 1,024 elements | 508.5 | 194.5 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| integer operator.add | 3 elements, int64 | 269.2 | 102.9 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 235.0 | 89.7 | 2.62× faster |
| array equiv | 1,024 elements | 1,328.0 | 506.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,250.0 | 2.64× faster |
| abs | 3 elements | 233.9 | 88.5 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 4,140.1 | 1,565.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,450.0 | 4,700.0 | 2.65× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,590.0 | 600.0 | 2.65× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,490.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,950.5 | 4,500.0 | 2.66× faster |
| full | 1,024 elements | 735.5 | 276.5 | 2.66× faster |
| 3D vector unary plus | pre-existing rows | 249.0 | 93.6 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| integer operator.absolute | 3 elements, int64 | 235.0 | 87.5 | 2.69× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 290.0 | 2.69× faster |
| Arguments: unique equal nan | 512 elements | 6,970.0 | 2,590.0 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 720.0 | 2.69× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,160.0 | 430.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 17,070.0 | 6,315.0 | 2.70× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: std | 512 × 3, float64 | 14,780.0 | 5,440.0 | 2.72× faster |
| integer operator.invert | 3 elements, int64 | 245.2 | 90.2 | 2.72× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,820.0 | 1,405.0 | 2.72× faster |
| result type | 3 elements | 195.8 | 72.0 | 2.72× faster |
| Output reuse: sum | 512 × 3, float64 | 4,870.0 | 1,790.0 | 2.72× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| count nonzero | 3 elements | 231.0 | 84.5 | 2.73× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 288.5 | 105.5 | 2.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| transpose | 1 × 3 | 308.5 | 112.0 | 2.75× faster |
| transpose | 16 × 64 | 310.0 | 112.5 | 2.76× faster |
| array equal | 1,024 elements | 1,142.0 | 413.5 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,500.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 830.0 | 2.77× faster |
| 3D vector negation | pre-existing rows | 251.7 | 90.5 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| array equiv | 3 elements | 1,035.5 | 370.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,350.0 | 4,400.0 | 2.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 690.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 800.0 | 2.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 820.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 1,400.0 | 2.82× faster |
| Output reuse: positive | 512 × 3, float64 | 875.0 | 310.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| ones | 1,024 elements | 812.0 | 287.2 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 5,300.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| sinh | 1,024 elements | 6,450.0 | 2,276.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,970.0 | 690.0 | 2.86× faster |
| 2D vector negation | pre-existing rows | 249.1 | 87.2 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| eye | 32 × 32 | 1,066.0 | 373.0 | 2.86× faster |
| result type | 1,024 elements | 195.6 | 68.4 | 2.86× faster |
| nonzero | 1,024 elements | 2,302.5 | 800.5 | 2.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,755.0 | 3,380.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,170.0 | 405.0 | 2.89× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,530.1 | 7,449.7 | 2.89× faster |
| intp | scalar 1,024 | 212.0 | 73.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,800.0 | 4,400.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,150.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,200.0 | 2.92× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,610.0 | 550.0 | 2.93× faster |
| all | 1,024 elements | 1,324.7 | 451.8 | 2.93× faster |
| Arguments: interp period | 512 elements | 10,185.0 | 3,470.0 | 2.94× faster |
| reshape | 3 elements | 520.0 | 177.0 | 2.94× faster |
| intp | scalar 3 | 213.0 | 72.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| diff | 1,024 elements | 1,648.5 | 558.5 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.0 | 5,300.0 | 2.96× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,815.0 | 5,000.0 | 2.96× faster |
| eye | 2 × 2 | 802.0 | 270.5 | 2.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,720.0 | 580.0 | 2.97× faster |
| sort | 3 elements, non-monotonic | 573.5 | 193.0 | 2.97× faster |
| int64 | scalar 1,024 | 215.5 | 72.5 | 2.97× faster |
| Arguments: std correction | 512 × 3, float64 | 14,855.0 | 4,980.0 | 2.98× faster |
| stack | 1,024 elements | 1,802.9 | 601.6 | 3.00× faster |
| nanmax | 1,024 elements, finite/NaN | 1,887.0 | 629.5 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| trace | 32 × 32 | 767.5 | 255.5 | 3.00× faster |
| array equal | 3 elements | 890.5 | 293.0 | 3.04× faster |
| int64 | scalar 3 | 220.5 | 72.5 | 3.04× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 780.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 850.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 800.0 | 3.06× faster |
| trace | 1 × 3 | 758.0 | 247.0 | 3.07× faster |
| flatnonzero | 1,024 elements | 2,662.5 | 867.5 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| nanmin | 1,024 elements, finite/NaN | 1,883.5 | 611.5 | 3.08× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 6,200.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| fliplr | 3 elements | 275.0 | 88.5 | 3.11× faster |
| full like | 1,024 elements | 951.0 | 306.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 6,200.0 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,050.0 | 3.12× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 410.0 | 3.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 800.0 | 3.12× faster |
| Array method: sum | 1,024 elements | 553.6 | 176.7 | 3.13× faster |
| fliplr | 1,024 elements | 279.0 | 89.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,300.0 | 3.15× faster |
| Output reuse: stack | 8 × 3, float64 | 1,800.0 | 570.0 | 3.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,150.0 | 3.16× faster |
| random.randint | 1,024 elements | 8,783.5 | 2,775.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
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
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Array protocol: iter | 1,024 int64 elements | 22,108.1 | 6,981.1 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,900.0 | 5,010.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,250.0 | 4,800.0 | 3.18× faster |
| Array protocol: iter | 3 int64 elements | 449.2 | 141.2 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,850.0 | 2,150.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,800.0 | 3.19× faster |
| frombuffer.offset | 3 elements | 410.0 | 128.5 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,150.0 | 3.21× faster |
| moveaxis | 1 × 3 | 2,015.5 | 627.5 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,835.0 | 570.0 | 3.22× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 450.0 | 3.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| flatnonzero | 3 elements | 747.5 | 230.5 | 3.24× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 414.7 | 127.2 | 3.26× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 950.0 | 3.26× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 950.0 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 419.0 | 128.0 | 3.27× faster |
| matmul | 3 elements | 447.4 | 136.4 | 3.28× faster |
| Output reuse: mean | 512 × 3, float64 | 5,910.0 | 1,795.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,050.0 | 4,550.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 190.0 | 3.32× faster |
| moveaxis | 16 × 64 | 2,017.5 | 607.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 4,800.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,300.0 | 3.35× faster |
| divmod | 3 elements | 574.0 | 171.5 | 3.35× faster |
| isneginf | 1,024 elements | 1,248.5 | 373.0 | 3.35× faster |
| broadcast arrays | 1,024 elements | 924.0 | 276.0 | 3.35× faster |
| squared distance | 1,024 elements | 1,341.1 | 400.4 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,850.0 | 3.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,250.0 | 3.36× faster |
| Array protocol: repr | 1,024 int64 elements | 18,342.1 | 5,455.1 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,200.0 | 3.38× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,350.0 | 400.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,415.7 | 1,305.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,950.0 | 3.38× faster |
| Output reuse: clip | 8 × 3, float64 | 1,490.0 | 440.0 | 3.39× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 6,200.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 6,100.0 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,150.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| linspace: dtype=float64 | 512 samples | 3,310.0 | 970.0 | 3.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,230.0 | 650.0 | 3.43× faster |
| broadcast arrays | 3 elements | 947.5 | 275.5 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,550.0 | 1,900.0 | 3.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 600.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,200.0 | 3.45× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,900.1 | 550.0 | 3.45× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 795.0 | 230.0 | 3.46× faster |
| random.rand | 3 elements | 441.0 | 127.5 | 3.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,950.0 | 2,000.0 | 3.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| Array method: sum | 3 elements | 374.2 | 107.5 | 3.48× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,265.0 | 650.0 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,750.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 300.0 | 3.50× faster |
| vecdot | 3 elements | 404.0 | 115.0 | 3.51× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 600.0 | 3.52× faster |
| positive | 1,024 elements | 647.5 | 183.4 | 3.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 610.0 | 3.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 530.0 | 3.57× faster |
| Array method: any | 1,024 elements | 931.5 | 261.0 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,100.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| diff | 3 elements | 1,405.5 | 393.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,905.0 | 530.0 | 3.59× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 470.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| meshgrid | two 32-element vectors | 8,023.0 | 2,226.5 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,770.0 | 490.0 | 3.61× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 620.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D vector addition | indexed row, tuple as left operand | 511.3 | 140.6 | 3.64× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,110.0 | 580.0 | 3.64× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.8 | 139.2 | 3.66× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,060.0 | 290.0 | 3.66× faster |
| Output reuse: var | 512 × 3, float64 | 14,330.0 | 3,910.0 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| stack | 3 elements | 1,316.3 | 358.7 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 527.2 | 143.6 | 3.67× faster |
| ravel multi index | 3 elements | 635.0 | 172.5 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,790.0 | 1,300.0 | 3.68× faster |
| ix  | 1,024 elements | 1,682.3 | 456.3 | 3.69× faster |
| 3D vector addition | indexed row, tuple as left operand | 525.4 | 142.4 | 3.69× faster |
| ones like | 1,024 elements | 1,045.0 | 283.0 | 3.69× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 230.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,775.0 | 1,290.0 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 529.8 | 143.0 | 3.70× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 497.4 | 134.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,020.0 | 2,420.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 517.1 | 138.4 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| where | 1,024 elements | 1,063.0 | 282.8 | 3.76× faster |
| Arguments: searchsorted right | 512 elements | 830.0 | 220.0 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 525.1 | 139.1 | 3.77× faster |
| broadcast shapes | 3 elements | 899.5 | 237.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| integer operator.matmul | 3 elements, int64 | 457.6 | 120.1 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| hstack | 1,024 elements | 1,359.1 | 356.2 | 3.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 450.0 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.0 | 1,320.0 | 3.83× faster |
| rollaxis | 16 × 64 | 503.5 | 130.5 | 3.86× faster |
| rollaxis | 1 × 3 | 506.0 | 131.0 | 3.86× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 220.0 | 3.86× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 546.1 | 141.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| linspace: retstep=True | 512 samples | 3,255.0 | 840.0 | 3.88× faster |
| linspace: dtype=bool | 512 samples | 3,565.0 | 920.0 | 3.88× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,065.0 | 790.0 | 3.88× faster |
| broadcast shapes | 1,024 elements | 921.5 | 237.5 | 3.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 513.4 | 132.3 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: argmin | 8 × 3, float64 | 820.0 | 210.0 | 3.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 580.0 | 3.91× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,170.0 | 1,320.0 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 551.4 | 140.4 | 3.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,260.0 | 320.0 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 524.7 | 132.8 | 3.95× faster |
| Output reuse: argmax | 8 × 3, float64 | 830.0 | 210.0 | 3.95× faster |
| linspace: dtype=int64 | 512 samples | 4,235.0 | 1,070.0 | 3.96× faster |
| identity | 32 × 32 | 1,560.5 | 394.0 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 516.0 | 130.2 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,000.0 | 3.97× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 544.4 | 137.0 | 3.97× faster |
| ix  | 3 elements | 1,656.8 | 416.2 | 3.98× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,945.0 | 1,490.0 | 3.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 220.0 | 4.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 600.0 | 4.02× faster |
| integer divide | 3 elements, int64 | 512.9 | 127.6 | 4.02× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,110.0 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.3 | 105.0 | 4.03× faster |
| matmul | 1,024 elements | 883.0 | 219.0 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,900.0 | 4.03× faster |
| take | 3 elements | 691.5 | 171.0 | 4.04× faster |
| radians | 1,024 elements | 1,237.9 | 305.7 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,900.0 | 4.07× faster |
| deg2rad | 1,024 elements | 1,248.3 | 306.7 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 435.9 | 106.9 | 4.08× faster |
| Arguments: var correction | 512 × 3, float64 | 14,395.0 | 3,530.0 | 4.08× faster |
| integer true divide | 3 elements, int64 | 525.1 | 128.6 | 4.08× faster |
| expand dims | 1,024 elements | 1,173.5 | 287.0 | 4.09× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.3 | 102.2 | 4.09× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,760.0 | 430.0 | 4.09× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,290.0 | 3,490.0 | 4.09× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector addition | existing row, tuple as right operand | 444.6 | 107.7 | 4.13× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,610.0 | 390.0 | 4.13× faster |
| distance | 1,024 elements | 1,795.3 | 434.0 | 4.14× faster |
| 2D vector addition | indexed row, tuple as right operand | 539.4 | 130.3 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,585.1 | 7,385.1 | 4.14× faster |
| where | 3 elements | 514.7 | 124.0 | 4.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 433.6 | 104.3 | 4.16× faster |
| expand dims | 3 elements | 1,196.5 | 287.5 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,900.0 | 4.17× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,160.1 | 6,970.0 | 4.18× faster |
| 2D vector addition | existing row, tuple as left operand | 451.9 | 107.9 | 4.19× faster |
| 3D vector addition | indexed row, tuple as right operand | 550.6 | 131.3 | 4.19× faster |
| broadcast to | 1,024 elements | 1,617.0 | 385.5 | 4.19× faster |
| Arguments: searchsorted right | 8 elements | 800.0 | 190.0 | 4.21× faster |
| 2D vector addition | existing row, tuple as right operand | 451.9 | 107.1 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| full | 3 elements | 479.5 | 113.5 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,650.0 | 1,100.0 | 4.23× faster |
| isposinf | 1,024 elements | 1,493.5 | 352.0 | 4.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 443.6 | 104.5 | 4.24× faster |
| Array method: all | 3 elements | 616.1 | 145.0 | 4.25× faster |
| full like | 3 elements | 608.5 | 143.0 | 4.26× faster |
| 3D vector addition | existing row, tuple as left operand | 445.8 | 104.4 | 4.27× faster |
| 3D vector subtraction | existing row, tuple as left operand | 452.3 | 105.8 | 4.28× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,160.0 | 3,540.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,160.0 | 970.0 | 4.29× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.0 | 1,000.0 | 4.29× faster |
| broadcast to | 3 elements | 1,641.5 | 381.5 | 4.30× faster |
| cumsum | 1,024 elements | 4,692.0 | 1,090.0 | 4.30× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 390.0 | 4.31× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 445.8 | 102.9 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,295.0 | 760.0 | 4.34× faster |
| unique: return index | 512 elements | 8,600.0 | 1,980.0 | 4.34× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 390.0 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 3D vector subtraction | existing row, tuple as right operand | 465.4 | 106.3 | 4.38× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.5 | 102.4 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,045.0 | 1,600.0 | 4.40× faster |
| around | 1,024 elements | 910.5 | 206.5 | 4.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,440.0 | 325.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,735.1 | 6,250.1 | 4.44× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 180.0 | 4.44× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 380.0 | 4.45× faster |
| ptp | 1,024 elements | 1,775.0 | 395.5 | 4.49× faster |
| 2D vector cross product | pre-existing rows | 324.8 | 72.3 | 4.49× faster |
| meshgrid | two 3-element vectors | 7,296.0 | 1,623.5 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 630.0 | 4.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 550.0 | 4.55× faster |
| integer operator.true divide | 3 elements, int64 | 534.1 | 117.4 | 4.55× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,505.0 | 330.0 | 4.56× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,650.0 | 800.0 | 4.56× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,460.0 | 320.0 | 4.56× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 450.1 | 98.6 | 4.56× faster |
| repeat | 3 elements | 640.5 | 140.0 | 4.58× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 472.0 | 103.0 | 4.58× faster |
| zeros like: dtype=int | 8 elements | 780.0 | 170.0 | 4.59× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 950.0 | 4.59× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 620.0 | 4.63× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,125.1 | 5,850.1 | 4.64× faster |
| interp.unordered | 3 elements | 559.5 | 120.5 | 4.64× faster |
| clip | 1,024 elements | 1,644.8 | 353.9 | 4.65× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,210.0 | 900.0 | 4.68× faster |
| interp | 3 elements | 555.0 | 118.5 | 4.68× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 380.0 | 4.71× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 471.2 | 99.7 | 4.73× faster |
| zeros like: dtype=float | 8 elements | 805.0 | 170.0 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,300.0 | 4.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,715.0 | 990.0 | 4.76× faster |
| argwhere | 1,024 elements | 3,670.4 | 768.8 | 4.77× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| dot | 1,024 elements | 788.4 | 163.7 | 4.82× faster |
| array | 1,024 elements | 18,566.0 | 3,854.5 | 4.82× faster |
| zeros like: dtype=bool | 512 elements | 875.1 | 180.0 | 4.86× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,720.0 | 970.0 | 4.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,440.0 | 500.0 | 4.88× faster |
| round | 1,024 elements | 908.6 | 186.0 | 4.88× faster |
| dot | 3 elements | 356.4 | 72.9 | 4.89× faster |
| operator.matmul | 1,024 elements | 870.5 | 178.0 | 4.89× faster |
| 3D vector dot product | pre-existing rows | 366.8 | 73.6 | 4.98× faster |
| Array method: mean | 1,024 elements | 1,595.0 | 318.5 | 5.01× faster |
| inner | 1,024 elements | 924.5 | 184.5 | 5.01× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,905.0 | 380.0 | 5.01× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,025.0 | 1,800.0 | 5.01× faster |
| rad2deg | 1,024 elements | 1,245.3 | 246.4 | 5.05× faster |
| degrees | 1,024 elements | 1,186.1 | 233.8 | 5.07× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,615.0 | 515.0 | 5.08× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 190.0 | 5.11× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 190.0 | 5.16× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 215.0 | 5.16× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,035.0 | 200.0 | 5.17× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,970.0 | 960.0 | 5.18× faster |
| operator.matmul | 3 elements | 522.0 | 100.5 | 5.19× faster |
| inner | 3 elements | 481.0 | 92.5 | 5.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,460.0 | 470.0 | 5.23× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,490.0 | 470.0 | 5.30× faster |
| linalg.det | 32 × 32 | 6,271.3 | 1,179.0 | 5.32× faster |
| 2D vector dot product | pre-existing rows | 388.9 | 72.9 | 5.33× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,765.0 | 330.0 | 5.35× faster |
| determinant | 32 × 32 | 6,289.5 | 1,163.0 | 5.41× faster |
| squared length | 1,024 elements | 876.7 | 161.5 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,090.0 | 200.0 | 5.45× faster |
| std | 1,024 elements | 6,123.0 | 1,121.0 | 5.46× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,060.0 | 560.0 | 5.46× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,275.0 | 1,320.0 | 5.51× faster |
| Array method: mean | 3 elements | 1,408.5 | 255.5 | 5.51× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,270.0 | 590.0 | 5.54× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,830.0 | 330.0 | 5.55× faster |
| argmin | 1,024 elements | 1,058.5 | 190.0 | 5.57× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 190.0 | 5.58× faster |
| amin | 1,024 elements | 1,054.7 | 188.7 | 5.59× faster |
| amax | 1,024 elements | 1,102.2 | 196.8 | 5.60× faster |
| Output reuse: isneginf | 8 × 3, float64 | 905.0 | 160.0 | 5.66× faster |
| 3D vector squared length | pre-existing rows | 399.7 | 70.6 | 5.66× faster |
| diagflat | 32 elements | 2,595.5 | 457.0 | 5.68× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,300.0 | 1,285.0 | 5.68× faster |
| 2D vector squared length | pre-existing rows | 397.2 | 69.8 | 5.69× faster |
| Array protocol: contains | 1,024 int64 elements | 1,168.4 | 205.2 | 5.69× faster |
| Output reuse: amin | 512 × 3, float64 | 8,500.0 | 1,490.0 | 5.70× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,700.0 | 470.0 | 5.74× faster |
| isclose | 1,024 elements | 10,789.0 | 1,865.0 | 5.78× faster |
| ravel multi index | 1,024 elements | 3,735.5 | 644.0 | 5.80× faster |
| squared length | 3 elements | 408.7 | 69.8 | 5.86× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.0 | 230.0 | 5.87× faster |
| Arguments: unique options | 512 elements | 17,535.0 | 2,975.0 | 5.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,870.0 | 1,820.0 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| Output reuse: sum | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,980.1 | 2,830.0 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,630.0 | 1,760.0 | 6.04× faster |
| Output reuse: prod | 8 × 3, float64 | 1,330.0 | 220.0 | 6.05× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,935.0 | 320.0 | 6.05× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,240.1 | 1,690.0 | 6.06× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| ones | 3 elements | 543.8 | 89.0 | 6.11× faster |
| argmax | 3 elements | 771.5 | 126.0 | 6.12× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,215.0 | 850.0 | 6.14× faster |
| around | 3 elements | 731.0 | 119.0 | 6.14× faster |
| hstack | 3 elements | 906.1 | 147.1 | 6.16× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,670.0 | 270.0 | 6.19× faster |
| argmin | 3 elements | 785.0 | 126.0 | 6.23× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,710.0 | 430.0 | 6.30× faster |
| sum | 1,024 elements | 1,130.7 | 178.6 | 6.33× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,430.0 | 2,100.0 | 6.40× faster |
| zeros like | 1,024 elements | 922.8 | 143.5 | 6.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 210.0 | 6.48× faster |
| Output reuse: all | 8 × 3, float64 | 1,360.0 | 210.0 | 6.48× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,685.0 | 410.0 | 6.55× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,885.0 | 440.0 | 6.56× faster |
| diagflat | 3 elements | 2,311.0 | 349.5 | 6.61× faster |
| Output reuse: any | 8 × 3, float64 | 1,390.0 | 210.0 | 6.62× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,335.0 | 200.0 | 6.67× faster |
| ones like | 3 elements | 791.5 | 118.0 | 6.71× faster |
| searchsorted | 3 elements | 638.0 | 95.0 | 6.72× faster |
| ptp | 3 elements | 1,444.5 | 215.0 | 6.72× faster |
| random.uniform | 3 elements | 1,164.0 | 173.0 | 6.73× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| argsort | 3 elements, non-monotonic | 897.0 | 133.0 | 6.74× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,035.1 | 450.0 | 6.74× faster |
| outer | 3 elements | 1,142.5 | 169.0 | 6.76× faster |
| Output reuse: amin | 8 × 3, float64 | 1,500.0 | 220.0 | 6.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 160.0 | 6.94× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,060.0 | 150.0 | 7.07× faster |
| allclose | 1,024 elements | 11,778.5 | 1,658.5 | 7.10× faster |
| linspace | 1,024 elements | 3,307.0 | 464.4 | 7.12× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,775.1 | 3,595.0 | 7.17× faster |
| tile | 1,024 elements | 2,303.0 | 320.5 | 7.19× faster |
| isneginf | 3 elements | 878.5 | 122.0 | 7.20× faster |
| unique: return index | 8 elements | 2,915.0 | 400.0 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| linspace: dtype=float64 | 8 samples | 2,860.0 | 390.0 | 7.33× faster |
| round | 3 elements | 676.7 | 91.0 | 7.44× faster |
| cumsum | 3 elements | 1,067.5 | 143.5 | 7.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 900.0 | 7.44× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,360.0 | 1,660.0 | 7.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,750.0 | 3,440.0 | 7.49× faster |
| linspace: dtype=bool | 8 samples | 3,070.1 | 410.0 | 7.49× faster |
| linspace: dtype=int64 | 8 samples | 3,470.0 | 460.0 | 7.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.5 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 950.0 | 7.58× faster |
| prod | 3 elements | 1,015.5 | 133.5 | 7.61× faster |
| linspace: retstep=True | 8 samples | 2,640.0 | 345.0 | 7.65× faster |
| linspace: endpoint=False | 8 samples | 2,450.1 | 320.0 | 7.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,410.1 | 3,410.0 | 7.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,475.0 | 3,390.0 | 7.81× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,840.0 | 235.0 | 7.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,145.1 | 3,465.0 | 7.83× faster |
| any | 3 elements | 1,315.0 | 166.5 | 7.90× faster |
| nansum | 1,024 elements, finite/NaN | 4,691.5 | 592.0 | 7.92× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,825.1 | 3,630.0 | 7.94× faster |
| interp.unordered | 1,024 elements | 44,916.0 | 5,622.0 | 7.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,445.1 | 3,430.0 | 8.00× faster |
| zeros like | 3 elements | 724.0 | 90.1 | 8.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 800.0 | 8.06× faster |
| mean | 1,024 elements | 2,069.0 | 255.0 | 8.11× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 230.0 | 8.13× faster |
| indices | 2 × 2 | 1,704.0 | 206.0 | 8.27× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 220.0 | 8.27× faster |
| amax | 3 elements | 904.3 | 109.1 | 8.29× faster |
| any | 1,024 elements | 1,386.0 | 166.0 | 8.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,585.1 | 3,410.0 | 8.38× faster |
| amin | 3 elements | 954.0 | 112.4 | 8.49× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| cumprod | 3 elements | 937.9 | 110.1 | 8.52× faster |
| 2D vector squared distance | pre-existing rows | 629.7 | 73.4 | 8.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,470.0 | 170.0 | 8.65× faster |
| 3D vector squared distance | pre-existing rows | 627.3 | 72.5 | 8.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 750.0 | 8.67× faster |
| sum | 3 elements | 943.7 | 107.3 | 8.79× faster |
| Arguments: interp period | 8 elements | 6,160.0 | 700.0 | 8.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| squared distance | 3 elements | 693.3 | 76.1 | 9.11× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 535.0 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| cross | 1,024 × 3 | 16,498.0 | 1,800.7 | 9.16× faster |
| interp.periodic | 3 elements | 6,000.0 | 654.5 | 9.17× faster |
| roll | 1,024 elements | 4,779.0 | 521.0 | 9.17× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,480.0 | 270.0 | 9.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,350.0 | 800.0 | 9.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 800.0 | 9.25× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,500.0 | 270.0 | 9.26× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,950.0 | 210.0 | 9.29× faster |
| 2D vector length (norm) | pre-existing rows | 754.7 | 80.5 | 9.38× faster |
| 3D vector length (norm) | pre-existing rows | 752.8 | 79.7 | 9.45× faster |
| clip | 3 elements | 1,310.7 | 138.5 | 9.46× faster |
| linalg.norm | 3 elements | 762.5 | 80.5 | 9.47× faster |
| fabs | 1,024 elements | 2,158.0 | 227.0 | 9.51× faster |
| isposinf | 3 elements | 1,114.0 | 117.0 | 9.52× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,015.0 | 210.0 | 9.60× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,655.0 | 170.0 | 9.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 650.0 | 9.85× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 500.0 | 10.06× faster |
| 2D vector distance | pre-existing rows | 1,046.0 | 103.9 | 10.07× faster |
| 3D vector distance | pre-existing rows | 1,043.6 | 103.6 | 10.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| all | 3 elements | 1,133.8 | 111.1 | 10.21× faster |
| distance | 3 elements | 1,066.7 | 104.1 | 10.25× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,864.0 | 1,895.0 | 10.48× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,300.0 | 600.0 | 10.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| nansum | 3 elements, finite/NaN | 2,515.5 | 235.0 | 10.70× faster |
| Output reuse: mean | 8 × 3, float64 | 2,490.0 | 230.0 | 10.83× faster |
| mean | 3 elements | 1,813.5 | 166.5 | 10.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,500.1 | 780.0 | 10.90× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 550.0 | 11.09× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 290.0 | 11.21× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,750.0 | 600.0 | 11.25× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,861.5 | 1,632.0 | 11.56× faster |
| determinant | 3 × 3 | 1,503.6 | 122.6 | 12.26× faster |
| random.randint | 3 elements | 2,811.0 | 225.0 | 12.49× faster |
| linspace | 3 elements | 2,448.1 | 191.9 | 12.76× faster |
| 2D vector normalization | pre-existing rows | 1,177.8 | 90.8 | 12.97× faster |
| linalg.det | 3 × 3 | 1,525.9 | 117.0 | 13.04× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,920.1 | 2,200.0 | 13.15× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,920.1 | 2,180.1 | 13.27× faster |
| 3D vector normalization | pre-existing rows | 1,188.8 | 89.0 | 13.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,735.1 | 2,060.0 | 13.46× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,990.0 | 220.0 | 13.59× faster |
| roll | 3 elements | 4,590.0 | 337.5 | 13.60× faster |
| Output reuse: std | 8 × 3, float64 | 5,854.9 | 430.0 | 13.62× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,440.1 | 2,150.0 | 13.69× faster |
| normalize | 3 elements | 1,193.5 | 86.9 | 13.73× faster |
| Arguments: unique equal nan | 8 elements | 5,025.0 | 365.0 | 13.77× faster |
| Output reuse: var | 8 × 3, float64 | 5,540.0 | 400.0 | 13.85× faster |
| unique: return counts | 8 elements | 5,000.0 | 360.0 | 13.89× faster |
| tile | 3 elements | 2,009.0 | 142.0 | 14.15× faster |
| argwhere | 3 elements | 1,569.2 | 107.9 | 14.54× faster |
| Array protocol: contains | 3 int64 elements | 995.4 | 67.9 | 14.66× faster |
| nanmax | 3 elements, finite/NaN | 1,705.0 | 113.5 | 15.02× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,955.0 | 520.0 | 15.30× faster |
| Arguments: var correction | 8 × 3, float64 | 5,390.0 | 350.0 | 15.40× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,685.1 | 550.0 | 15.79× faster |
| nanmin | 3 elements, finite/NaN | 1,754.5 | 109.0 | 16.10× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,645.0 | 350.0 | 16.13× faster |
| Arguments: std correction | 8 × 3, float64 | 5,675.0 | 350.0 | 16.21× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,370.0 | 330.0 | 16.27× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,595.1 | 1,570.0 | 16.30× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,745.0 | 350.0 | 16.41× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,045.0 | 355.0 | 17.03× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,450.1 | 1,540.0 | 17.18× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,340.1 | 1,530.0 | 17.22× faster |
| Arguments: unique options | 8 elements | 9,130.0 | 530.0 | 17.23× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,175.0 | 1,560.0 | 17.42× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,495.0 | 850.0 | 19.41× faster |
| std | 3 elements | 5,172.0 | 223.0 | 23.19× faster |
| unique | 3 elements | 5,100.0 | 208.1 | 24.51× faster |
| isclose | 3 elements | 8,383.5 | 270.5 | 30.99× faster |
| unique: axis=0, return counts | 512 × 2 | 135,415.4 | 4,250.0 | 31.86× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,460.0 | 640.0 | 31.97× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,735.5 | 4,510.0 | 33.20× faster |
| unique: axis=0, return index | 8 × 2 | 15,965.1 | 460.0 | 34.71× faster |
| unique: axis=0, return index | 512 × 2 | 143,040.5 | 4,030.0 | 35.49× faster |
| unique: axis=0, return counts | 8 × 2 | 19,020.0 | 500.0 | 38.04× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,555.0 | 5,020.0 | 38.36× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 25,145.1 | 650.0 | 38.68× faster |
| allclose | 3 elements | 9,506.0 | 151.0 | 62.95× faster |
| Array protocol: repr | 3 int64 elements | 12,910.0 | 109.2 | 118.22× faster |
| 3D vector cross product | pre-existing rows | 10,950.0 | 89.8 | 121.94× faster |
| cross | 3 elements | 11,184.0 | 91.6 | 122.10× faster |
| coplanar | 4 points | 13,703.0 | 50.5 | 271.35× faster |
| coplanar | 1,024 points | 716,266.9 | 977.5 | 732.75× faster |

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
