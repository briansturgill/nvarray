# nvarray full benchmark (aarch64, linux)

**2026-12-15 18:19 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.27× faster** · Average nvarray vs NumPy: **3.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 66.0 | 70.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.0 | 72.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 67.5 | 70.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.0 | 70.5 | 1.02× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Array protocol: len | 3 int64 elements | 56.3 | 56.2 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 214.6 | 212.5 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,478.5 | 81,210.5 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,417.5 | 68,416.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,999.0 | 15,027.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist | 3 elements | 134.3 | 123.7 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,210.0 | 1,112.3 | 1.09× faster |
| Array method: tobytes | 3 elements | 97.1 | 88.5 | 1.10× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 720.0 | 1.10× faster |
| Array method: transpose | 3 elements | 185.0 | 165.5 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 222.5 | 198.5 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,695.0 | 51,058.0 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,737.0 | 66,183.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,403.1 | 1,216.7 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 184.5 | 158.5 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 280.5 | 240.8 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| interp | 1,024 elements | 3,302.0 | 2,813.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,450.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 145.5 | 122.0 | 1.19× faster |
| fromiter | 1,024 elements | 13,461.5 | 11,130.0 | 1.21× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 830.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,671.0 | 1,347.5 | 1.24× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,150.1 | 10,570.0 | 1.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,810.0 | 11,090.1 | 1.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 12,990.0 | 10,410.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,700.0 | 1.26× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,340.0 | 1,062.6 | 1.26× faster |
| integer remainder | 1,024 elements, int64 | 1,621.7 | 1,282.0 | 1.26× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| zeros | 1,024 elements | 199.8 | 154.2 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,300.0 | 1.30× faster |
| Array method: ravel | 3 elements | 112.5 | 86.1 | 1.31× faster |
| sqrt | 1,024 elements | 576.2 | 440.5 | 1.31× faster |
| Array method: ravel | 1,024 elements | 113.7 | 86.6 | 1.31× faster |
| squeeze | 1 × 3 | 230.5 | 175.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| integer mod | 1,024 elements, int64 | 1,619.4 | 1,218.7 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 450.0 | 1.33× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,662.7 | 1,220.5 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| flip | 3 elements | 343.0 | 251.5 | 1.36× faster |
| minimum | 1,024 elements | 441.6 | 323.0 | 1.37× faster |
| sign | 1,024 elements | 700.8 | 511.5 | 1.37× faster |
| concatenate | 3 elements | 399.5 | 291.5 | 1.37× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 940.0 | 1.37× faster |
| unique | 1,024 elements | 8,202.5 | 5,966.5 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.5 | 800.0 | 1.38× faster |
| Array method: reshape | 1,024 elements | 174.2 | 126.4 | 1.38× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 290.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| sqrt out | 512 elements | 470.0 | 340.0 | 1.38× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 310.0 | 1.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,850.0 | 7,100.0 | 1.39× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 720.0 | 1.39× faster |
| hypot | 1,024 elements | 4,454.8 | 3,191.8 | 1.40× faster |
| atleast 1d | 1,024 elements | 204.5 | 146.5 | 1.40× faster |
| arange | 1,024 elements | 628.2 | 449.7 | 1.40× faster |
| add | 1,024 elements | 428.7 | 306.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| atleast 1d | 3 elements | 203.0 | 145.0 | 1.40× faster |
| Arguments: fromiter count | 512 Python integers | 6,955.0 | 4,950.0 | 1.41× faster |
| count nonzero | 1,024 elements | 510.0 | 362.5 | 1.41× faster |
| flip | 1,024 elements | 345.5 | 245.5 | 1.41× faster |
| divide | 1,024 elements | 457.0 | 324.6 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 7,100.0 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,510.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,200.0 | 1.44× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 730.0 | 1.44× faster |
| multiply | 1,024 elements | 461.4 | 320.3 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,620.0 | 1.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,130.0 | 4,925.0 | 1.45× faster |
| power | 1,024 elements | 6,804.0 | 4,686.3 | 1.45× faster |
| maximum | 1,024 elements | 460.6 | 317.1 | 1.45× faster |
| true divide | 1,024 elements | 490.8 | 337.8 | 1.45× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 330.0 | 1.45× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 440.0 | 1.45× faster |
| isnan | 1,024 elements | 385.5 | 265.0 | 1.45× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 650.0 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,186.0 | 810.1 | 1.46× faster |
| subtract | 1,024 elements | 447.9 | 305.8 | 1.46× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| Array method: reshape | 3 elements | 169.4 | 115.5 | 1.47× faster |
| arctan | 1,024 elements | 3,394.0 | 2,314.0 | 1.47× faster |
| logical xor | 1,024 elements | 856.4 | 583.2 | 1.47× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| divmod | 1,024 elements | 5,185.1 | 3,522.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 440.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| operator.divmod | 1,024 elements | 1,919.8 | 1,297.1 | 1.48× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 835.0 | 1.49× faster |
| var | 1,024 elements | 5,557.5 | 3,705.5 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 540.0 | 1.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 440.0 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,282.0 | 851.2 | 1.51× faster |
| nvarray | 1,024 elements | 203.7 | 135.0 | 1.51× faster |
| empty | 3 elements | 125.1 | 82.9 | 1.51× faster |
| empty | 1,024 elements | 149.7 | 99.2 | 1.51× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 800.0 | 1.51× faster |
| isinf | 1,024 elements | 391.0 | 258.5 | 1.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,100.0 | 4,690.0 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,926.0 | 1,931.9 | 1.51× faster |
| var | 3 elements | 4,783.5 | 3,157.5 | 1.51× faster |
| float64 | scalar 3 | 124.5 | 82.0 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,650.0 | 2,400.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 2,200.0 | 1.52× faster |
| nvarray | 3 elements | 129.2 | 84.8 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| float64 | scalar 1,024 | 125.0 | 82.0 | 1.52× faster |
| indices | 32 × 32 | 2,319.0 | 1,520.0 | 1.53× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,860.0 | 3,840.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 510.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,860.0 | 3,830.0 | 1.53× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,200.0 | 1.53× faster |
| Output reuse: minimum | 512 × 3, float64 | 830.0 | 540.0 | 1.54× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,050.0 | 1.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,930.0 | 1,900.0 | 1.54× faster |
| Array method: all | 1,024 elements | 781.1 | 505.5 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: trunc | 512 × 3, float64 | 510.0 | 330.0 | 1.55× faster |
| greater | 1,024 elements | 405.2 | 261.8 | 1.55× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| random.rand | 1,024 elements | 3,859.5 | 2,491.5 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 2,014.6 | 1,297.9 | 1.55× faster |
| fromiter | 3 elements | 414.5 | 267.0 | 1.55× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 470.0 | 1.55× faster |
| pow | 1,024 elements | 6,811.7 | 4,383.7 | 1.55× faster |
| Arguments: take clip | 512 × 3, float64 | 1,865.0 | 1,200.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,350.0 | 1.56× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 450.0 | 1.56× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 540.0 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,205.0 | 1,415.0 | 1.56× faster |
| take | 1,024 elements | 1,280.0 | 821.0 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,900.0 | 2,500.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| fabs | 3 elements | 243.5 | 156.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 6,000.0 | 1.57× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,710.0 | 1.57× faster |
| bincount | 3 elements | 247.0 | 157.5 | 1.57× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 510.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 810.0 | 1.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| Output reuse: abs | 512 × 3, float64 | 475.0 | 300.0 | 1.58× faster |
| Array method: astype | 1,024 elements | 462.1 | 291.7 | 1.58× faster |
| greater equal | 1,024 elements | 406.2 | 256.2 | 1.59× faster |
| integer operator.greater | 1,024 elements, int64 | 419.7 | 264.7 | 1.59× faster |
| fmax | 1,024 elements | 445.0 | 280.5 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 394.4 | 248.5 | 1.59× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 905.0 | 570.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| integer less | 1,024 elements, int64 | 417.1 | 262.4 | 1.59× faster |
| iterable | 1,024 elements | 114.5 | 72.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,600.0 | 1.59× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 590.0 | 1.59× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 407.0 | 254.6 | 1.60× faster |
| around.decimals | 1,024 elements | 2,124.5 | 1,328.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,250.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 396.3 | 247.5 | 1.60× faster |
| degrees | 3 elements | 220.7 | 137.8 | 1.60× faster |
| Output reuse: divide | 512 × 3, float64 | 705.0 | 440.0 | 1.60× faster |
| integer equal | 1,024 elements, int64 | 398.1 | 248.2 | 1.60× faster |
| where(condition): 1d | 8 elements | 305.0 | 190.0 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| array | 3 elements | 218.4 | 135.7 | 1.61× faster |
| integer operator.less | 1,024 elements, int64 | 414.9 | 257.7 | 1.61× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| Array method: copy | 1,024 elements | 322.0 | 199.8 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,700.0 | 1.61× faster |
| integer operator.less equal | 1,024 elements, int64 | 423.2 | 262.0 | 1.62× faster |
| concatenate | 1,024 elements | 777.5 | 481.0 | 1.62× faster |
| fmin | 1,024 elements | 460.5 | 284.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| iterable | 3 elements | 115.0 | 71.0 | 1.62× faster |
| integer operator.greater equal | 1,024 elements, int64 | 426.7 | 262.7 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| multiply | 3 elements | 242.1 | 148.9 | 1.63× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,350.0 | 5,750.0 | 1.63× faster |
| zeros | 3 elements | 136.3 | 83.8 | 1.63× faster |
| deg2rad | 3 elements | 213.3 | 130.8 | 1.63× faster |
| floor divide | 1,024 elements | 4,810.5 | 2,949.7 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,700.0 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,900.0 | 3,000.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| round.decimals | 1,024 elements | 2,189.5 | 1,337.0 | 1.64× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 580.0 | 1.64× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 250.0 | 1.64× faster |
| trunc | 1,024 elements | 388.0 | 236.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,450.0 | 2,100.0 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| power | 3 elements | 260.4 | 158.3 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| log1p | 1,024 elements | 4,968.0 | 3,011.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,000.0 | 1.65× faster |
| radians | 3 elements | 214.1 | 129.5 | 1.65× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 750.0 | 1.65× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,350.0 | 1.65× faster |
| remainder | 1,024 elements | 4,871.8 | 2,943.6 | 1.66× faster |
| fmin.different | 1,024 elements | 415.5 | 251.0 | 1.66× faster |
| Arguments: bincount weights | 512 elements | 945.0 | 570.0 | 1.66× faster |
| frombuffer.writable | 3 elements | 196.5 | 118.5 | 1.66× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 265.0 | 1.66× faster |
| frombuffer.writable | 1,024 elements | 197.0 | 118.5 | 1.66× faster |
| rad2deg | 3 elements | 216.9 | 130.2 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 360.0 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| add | 3 elements | 242.9 | 145.7 | 1.67× faster |
| pow | 3 elements | 257.1 | 154.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,600.0 | 1.68× faster |
| fmax | 3 elements | 266.5 | 158.5 | 1.68× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 920.0 | 1.68× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 455.0 | 270.0 | 1.69× faster |
| subtract | 3 elements | 242.5 | 143.9 | 1.69× faster |
| prod | 1,024 elements | 2,188.5 | 1,298.5 | 1.69× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 800.0 | 1.69× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 225.0 | 1.69× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,960.0 | 4,120.0 | 1.69× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 7,100.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,100.0 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,100.0 | 1.69× faster |
| less equal | 1,024 elements | 423.0 | 250.0 | 1.69× faster |
| equal | 1,024 elements | 422.9 | 249.9 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 3,120.0 | 1.69× faster |
| trunc | 3 elements | 241.5 | 142.5 | 1.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,885.0 | 4,059.0 | 1.70× faster |
| copysign | 3 elements | 260.5 | 153.5 | 1.70× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 3,110.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| vecdot | 1,024 elements | 875.5 | 515.0 | 1.70× faster |
| Array protocol: unpickle | 3 int64 elements | 2,676.1 | 1,572.6 | 1.70× faster |
| less | 1,024 elements | 426.4 | 250.3 | 1.70× faster |
| bitwise and | 1,024 elements | 489.1 | 286.8 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,945.0 | 1,140.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 350.0 | 205.0 | 1.71× faster |
| array split | 1,024 elements | 4,373.0 | 2,561.0 | 1.71× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,420.0 | 9,020.0 | 1.71× faster |
| integer multiply | 1,024 elements, int64 | 619.1 | 361.8 | 1.71× faster |
| integer operator.equal | 1,024 elements, int64 | 441.8 | 258.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 355.0 | 1.72× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 505.4 | 293.4 | 1.72× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| bitwise or | 1,024 elements | 486.4 | 281.3 | 1.73× faster |
| log2 | 1,024 elements | 3,721.0 | 2,151.5 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 505.7 | 292.1 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,700.0 | 1.73× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,600.0 | 1.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| Output reuse: trunc | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| fmin | 3 elements | 269.0 | 155.0 | 1.74× faster |
| mod | 1,024 elements | 5,133.5 | 2,955.4 | 1.74× faster |
| right shift | 1,024 elements | 555.5 | 319.2 | 1.74× faster |
| bitwise xor | 1,024 elements | 506.7 | 290.9 | 1.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| log | 1,024 elements | 3,758.0 | 2,156.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,750.0 | 1.75× faster |
| left shift | 1,024 elements | 507.2 | 290.5 | 1.75× faster |
| square | 3 elements | 255.0 | 146.0 | 1.75× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,715.0 | 4,410.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 595.0 | 340.0 | 1.75× faster |
| Output reuse: less | 512 × 3, float64 | 595.0 | 340.0 | 1.75× faster |
| Array method: flatten | 1,024 elements | 334.1 | 190.2 | 1.76× faster |
| square | 1,024 elements | 409.0 | 232.5 | 1.76× faster |
| isfinite | 1,024 elements | 389.0 | 221.0 | 1.76× faster |
| not equal | 1,024 elements | 440.4 | 249.5 | 1.77× faster |
| arcsinh | 3 elements | 251.5 | 142.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| random.seed | seed value | 1,691.5 | 952.0 | 1.78× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| logical or | 1,024 elements | 761.2 | 428.0 | 1.78× faster |
| remainder | 3 elements | 252.8 | 141.9 | 1.78× faster |
| diagonal | 1 × 3 | 503.5 | 282.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| atleast 2d | 3 elements | 379.5 | 212.0 | 1.79× faster |
| integer operator.subtract | 1,024 elements, int64 | 511.1 | 285.1 | 1.79× faster |
| mod | 3 elements | 253.2 | 141.2 | 1.79× faster |
| Output reuse: sign | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| rint | 1,024 elements | 380.5 | 212.0 | 1.79× faster |
| operator.left shift | 1,024 elements | 529.0 | 294.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 2,800.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,050.0 | 1.80× faster |
| split | 1,024 elements | 4,913.5 | 2,718.5 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,300.0 | 1.81× faster |
| atleast 2d | 1,024 elements | 379.0 | 209.5 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Array method: copy | 3 elements | 181.5 | 100.3 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,800.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| integer minimum | 1,024 elements, int64 | 421.7 | 232.7 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 492.6 | 271.8 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: abs | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| ndim | 3 elements | 159.5 | 88.0 | 1.81× faster |
| integer not equal | 1,024 elements, int64 | 452.5 | 249.6 | 1.81× faster |
| unique: return counts | 512 elements | 7,365.0 | 4,055.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 490.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,750.0 | 1.82× faster |
| logical and | 1,024 elements | 748.4 | 411.6 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,550.0 | 1.82× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,531.8 | 2,489.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.6 | 252.2 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| arcsin | 1,024 elements | 4,096.5 | 2,244.5 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| ndim | 1,024 elements | 159.0 | 87.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 423.3 | 231.1 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Array method: flatten | 3 elements | 187.0 | 102.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| empty like | 3 elements | 212.0 | 115.5 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| integer operator.multiply | 1,024 elements, int64 | 636.8 | 345.9 | 1.84× faster |
| integer negative | 1,024 elements, int64 | 352.9 | 191.6 | 1.84× faster |
| diagonal | 32 × 32 | 515.0 | 279.5 | 1.84× faster |
| Arguments: tobytes order | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| Output reuse: floor | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| Output reuse: signbit | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| sinh | 3 elements | 251.0 | 136.0 | 1.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 260.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 6,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| expm1 | 3 elements | 240.5 | 130.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 6,100.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,130.0 | 1.85× faster |
| copy | 1,024 elements | 448.5 | 242.0 | 1.85× faster |
| 2D vector subtraction | pre-existing rows | 278.1 | 150.0 | 1.85× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 310.0 | 1.85× faster |
| log10 | 3 elements | 244.0 | 131.5 | 1.86× faster |
| exp | 1,024 elements | 3,152.0 | 1,698.5 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,225.0 | 15,170.1 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| arcsin | 3 elements | 241.5 | 129.5 | 1.86× faster |
| 3D vector subtraction | pre-existing rows | 278.7 | 149.4 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 6,000.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Arguments: take clip | 8 × 3, float64 | 840.0 | 450.0 | 1.87× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 450.0 | 1.87× faster |
| operator.xor | 1,024 elements | 520.3 | 278.3 | 1.87× faster |
| Output reuse: take | 8 × 3, float64 | 1,085.0 | 580.0 | 1.87× faster |
| rint | 3 elements | 237.0 | 126.5 | 1.87× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 400.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| floor | 1,024 elements | 370.3 | 197.3 | 1.88× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.1 | 117.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| log1p | 3 elements | 244.0 | 129.5 | 1.88× faster |
| ceil | 1,024 elements | 372.2 | 197.5 | 1.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,300.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,950.0 | 5,800.0 | 1.89× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,930.0 | 4,200.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: floor divide | 8 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 5,800.0 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| frombuffer | 3 elements | 220.0 | 116.0 | 1.90× faster |
| random.uniform | 1,024 elements | 4,824.5 | 2,542.5 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 5,950.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,799.5 | 2,000.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,500.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 300.0 | 1.90× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,300.0 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,875.0 | 15,140.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| frombuffer | 1,024 elements | 221.5 | 116.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 5,600.0 | 1.91× faster |
| bincount | 1,024 elements | 1,254.5 | 656.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 6,000.0 | 1.92× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| interp.periodic | 1,024 elements | 24,767.5 | 12,920.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,600.0 | 6,050.0 | 1.92× faster |
| arctan | 3 elements | 242.0 | 126.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| isinf | 3 elements | 260.0 | 135.0 | 1.93× faster |
| 3D vector addition | pre-existing rows | 274.6 | 142.5 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,350.0 | 700.0 | 1.93× faster |
| array split | 3 elements | 3,857.5 | 1,999.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 5,700.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,204.6 | 623.6 | 1.93× faster |
| Array protocol: pickle | 3 int64 elements | 3,807.3 | 1,968.6 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| log2 | 3 elements | 240.0 | 124.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| log | 3 elements | 254.0 | 131.0 | 1.94× faster |
| squeeze | 1 × 16 × 64 | 233.0 | 120.0 | 1.94× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,500.0 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 278.0 | 143.0 | 1.94× faster |
| exp | 3 elements | 241.5 | 124.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 5,800.0 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 195.0 | 1.95× faster |
| floor divide | 3 elements | 250.8 | 128.7 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: clip | 512 × 3, float64 | 1,835.0 | 940.0 | 1.95× faster |
| arctan2 | 3 elements | 269.9 | 138.2 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,484.0 | 759.4 | 1.95× faster |
| operator.right shift | 1,024 elements | 594.1 | 304.0 | 1.95× faster |
| isfinite | 3 elements | 250.5 | 128.0 | 1.96× faster |
| true divide | 3 elements | 236.5 | 120.8 | 1.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.0 | 142.5 | 1.96× faster |
| ceil | 3 elements | 217.4 | 111.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 500.0 | 255.0 | 1.96× faster |
| signbit | 3 elements | 253.0 | 129.0 | 1.96× faster |
| 2D vector addition | pre-existing rows | 279.9 | 142.7 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 5,700.0 | 1.96× faster |
| integer divide | 1,024 elements, int64 | 1,224.5 | 623.1 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,700.0 | 2,900.0 | 1.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 310.0 | 1.97× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,555.1 | 3,330.0 | 1.97× faster |
| maximum | 3 elements | 247.0 | 125.1 | 1.97× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 430.0 | 1.98× faster |
| fmin.different | 3 elements | 239.5 | 121.0 | 1.98× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,920.0 | 970.0 | 1.98× faster |
| integer pow | 1,024 elements, int64 | 1,505.8 | 760.6 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| integer divmod | 3 elements, int64 | 532.1 | 267.9 | 1.99× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,300.0 | 7,700.0 | 1.99× faster |
| logical xor | 3 elements | 246.5 | 123.9 | 1.99× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 5,080.0 | 1.99× faster |
| column stack | 1,024 elements | 1,672.0 | 837.5 | 2.00× faster |
| logical or | 3 elements | 245.0 | 122.7 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,266.6 | 633.5 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 575.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 430.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| logical not | 1,024 elements | 711.2 | 355.5 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,050.0 | 6,000.0 | 2.01× faster |
| operator.divmod | 3 elements | 566.4 | 281.6 | 2.01× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,253.8 | 623.0 | 2.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,155.0 | 15,970.0 | 2.01× faster |
| isnan | 3 elements | 258.0 | 128.0 | 2.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 6,200.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 5,600.0 | 2.02× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,550.0 | 5,700.0 | 2.03× faster |
| integer less | 3 elements, int64 | 244.0 | 120.3 | 2.03× faster |
| divide | 3 elements | 243.8 | 120.2 | 2.03× faster |
| minimum | 3 elements | 244.0 | 120.2 | 2.03× faster |
| hypot | 3 elements | 244.1 | 120.0 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,450.0 | 2.03× faster |
| size | 3 elements | 199.5 | 98.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 5,400.0 | 2.04× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,350.0 | 2.04× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 405.5 | 199.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,500.0 | 2.04× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 250.0 | 2.04× faster |
| absolute | 1,024 elements | 406.0 | 198.8 | 2.04× faster |
| empty like | 1,024 elements | 236.0 | 115.5 | 2.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,980.0 | 15,140.0 | 2.05× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 420.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 380.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 5,600.0 | 2.05× faster |
| negative | 1,024 elements | 373.4 | 181.4 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,650.0 | 2.06× faster |
| equal | 3 elements | 246.3 | 119.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| integer power | 3 elements, int64 | 254.2 | 123.2 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| copy | 3 elements | 309.0 | 149.5 | 2.07× faster |
| floor | 3 elements | 218.4 | 105.6 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 285.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 2,100.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| expm1 | 1,024 elements | 3,817.0 | 1,841.0 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,260.0 | 1,090.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| less equal | 3 elements | 248.2 | 119.5 | 2.08× faster |
| abs | 1,024 elements | 385.5 | 185.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,950.0 | 1,900.0 | 2.08× faster |
| Array method: astype | 3 elements | 238.0 | 114.3 | 2.08× faster |
| Array method: min | 1,024 elements | 465.4 | 223.5 | 2.08× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 6,000.0 | 2.08× faster |
| Array method: max | 1,024 elements | 467.1 | 224.2 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 5,800.0 | 2.09× faster |
| tan | 1,024 elements | 4,361.1 | 2,087.6 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| arange | 3 elements | 276.8 | 131.6 | 2.10× faster |
| integer operator.power | 1,024 elements, int64 | 1,596.1 | 758.4 | 2.10× faster |
| signbit | 1,024 elements | 434.0 | 206.0 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,400.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| integer not equal | 3 elements, int64 | 244.4 | 115.6 | 2.11× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,950.0 | 5,650.0 | 2.12× faster |
| cos | 3 elements | 228.5 | 108.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| size | 1,024 elements | 198.0 | 93.5 | 2.12× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,050.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 5,800.0 | 2.12× faster |
| integer add | 3 elements, int64 | 243.0 | 114.5 | 2.12× faster |
| isscalar | 1,024 elements | 530.0 | 249.5 | 2.12× faster |
| integer greater | 3 elements, int64 | 242.0 | 113.8 | 2.13× faster |
| integer add | 1,024 elements, int64 | 491.0 | 230.6 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,600.0 | 2.13× faster |
| normalize | 1,024 elements | 2,000.5 | 939.0 | 2.13× faster |
| logical and | 3 elements | 245.3 | 115.1 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| logical not | 3 elements | 221.7 | 103.9 | 2.13× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,200.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| split | 3 elements | 4,396.0 | 2,055.5 | 2.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,750.0 | 2.14× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,700.0 | 6,400.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| integer operator.negative | 1,024 elements, int64 | 383.1 | 178.7 | 2.14× faster |
| integer operator.add | 1,024 elements, int64 | 486.5 | 226.9 | 2.14× faster |
| sin | 3 elements | 219.1 | 102.1 | 2.15× faster |
| isscalar | 3 elements | 534.5 | 249.0 | 2.15× faster |
| integer greater equal | 3 elements, int64 | 243.2 | 113.2 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| bitwise and | 3 elements | 247.0 | 114.8 | 2.15× faster |
| 2D vector component-wise division | pre-existing rows | 259.7 | 120.7 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: take | 512 × 3, float64 | 2,025.0 | 940.0 | 2.15× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,035.0 | 480.0 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| integer less equal | 3 elements, int64 | 246.9 | 114.3 | 2.16× faster |
| bitwise xor | 3 elements | 252.8 | 117.0 | 2.16× faster |
| integer equal | 3 elements, int64 | 257.8 | 119.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 258.9 | 119.5 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| left shift | 3 elements | 244.9 | 112.9 | 2.17× faster |
| integer pow | 3 elements, int64 | 257.5 | 118.7 | 2.17× faster |
| tan | 3 elements | 230.1 | 106.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,600.0 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 680.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,050.0 | 1,400.0 | 2.18× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,050.0 | 1,400.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 550.0 | 2.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| integer multiply | 3 elements, int64 | 242.4 | 111.0 | 2.18× faster |
| integer negative | 3 elements, int64 | 215.7 | 98.7 | 2.19× faster |
| less | 3 elements | 250.0 | 114.3 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 3,150.0 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| right shift | 3 elements | 243.9 | 111.1 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer operator.equal | 3 elements, int64 | 267.1 | 121.3 | 2.20× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 580.0 | 2.21× faster |
| Output reuse: power | 8 × 3, float64 | 575.0 | 260.0 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 259.9 | 117.5 | 2.21× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 4,980.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| not equal | 3 elements | 263.6 | 118.9 | 2.22× faster |
| integer remainder | 3 elements, int64 | 241.7 | 108.9 | 2.22× faster |
| copysign | 1,024 elements | 706.5 | 318.0 | 2.22× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| greater equal | 3 elements | 253.2 | 113.8 | 2.22× faster |
| bitwise invert | 3 elements | 215.5 | 96.8 | 2.23× faster |
| bitwise not | 3 elements | 226.3 | 101.6 | 2.23× faster |
| greater | 3 elements | 252.8 | 113.3 | 2.23× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,350.0 | 1,500.0 | 2.23× faster |
| integer operator.less equal | 3 elements, int64 | 270.2 | 120.9 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| integer mod | 3 elements, int64 | 243.5 | 108.9 | 2.24× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,500.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 4,500.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| bitwise or | 3 elements | 253.2 | 112.7 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,350.0 | 600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| invert | 3 elements | 216.5 | 96.1 | 2.25× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 2,720.0 | 2.26× faster |
| integer operator.bitwise or | 3 elements, int64 | 285.3 | 126.2 | 2.26× faster |
| positive | 3 elements | 226.9 | 100.3 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,300.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,300.0 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| sign | 3 elements | 221.9 | 97.7 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| vstack | 1,024 elements | 1,582.0 | 696.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 5,450.5 | 2.28× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 460.0 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 5,600.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,410.0 | 2.29× faster |
| integer maximum | 3 elements, int64 | 239.0 | 104.5 | 2.29× faster |
| integer operator.greater | 3 elements, int64 | 265.9 | 116.2 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.0 | 4,300.0 | 2.29× faster |
| integer minimum | 3 elements, int64 | 238.5 | 104.1 | 2.29× faster |
| integer subtract | 3 elements, int64 | 244.7 | 106.7 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| column stack | 3 elements | 1,138.5 | 496.0 | 2.30× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 3,290.0 | 2.30× faster |
| sqrt | 3 elements | 210.9 | 91.5 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| abs | 3 elements | 219.0 | 94.9 | 2.31× faster |
| Output reuse: stack | 512 × 3, float64 | 4,745.0 | 2,050.0 | 2.31× faster |
| arccos | 3 elements | 230.8 | 99.7 | 2.31× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 1,400.0 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 265.9 | 114.5 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| integer operator.greater equal | 3 elements, int64 | 266.6 | 114.6 | 2.33× faster |
| integer operator.not equal | 3 elements, int64 | 269.8 | 115.9 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,350.0 | 8,300.0 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 3,000.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,600.0 | 2.34× faster |
| log10 | 1,024 elements | 5,261.0 | 2,241.5 | 2.35× faster |
| integer positive | 3 elements, int64 | 226.2 | 96.0 | 2.36× faster |
| integer absolute | 3 elements, int64 | 221.5 | 94.0 | 2.36× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.2 | 116.3 | 2.36× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,150.0 | 6,000.0 | 2.36× faster |
| unravel index | 3 elements | 506.0 | 214.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.positive | 1,024 elements, int64 | 447.2 | 188.8 | 2.37× faster |
| integer absolute | 1,024 elements, int64 | 434.9 | 183.6 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,710.0 | 2.37× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,170.0 | 2.38× faster |
| operator.right shift | 3 elements | 275.9 | 116.0 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 272.5 | 114.4 | 2.38× faster |
| arccos | 1,024 elements | 4,295.3 | 1,802.6 | 2.38× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 5,200.0 | 2.38× faster |
| operator.floordiv | 3 elements | 283.1 | 118.7 | 2.39× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| negative | 3 elements | 217.5 | 90.9 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 990.0 | 2.39× faster |
| integer operator.power | 3 elements, int64 | 267.7 | 111.7 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| where(condition): 2d | 512 × 2 | 4,130.0 | 1,720.0 | 2.40× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 420.0 | 2.40× faster |
| integer abs | 1,024 elements, int64 | 442.4 | 183.9 | 2.41× faster |
| integer operator.negative | 3 elements, int64 | 236.6 | 98.3 | 2.41× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,590.0 | 660.0 | 2.41× faster |
| integer positive | 1,024 elements, int64 | 467.2 | 193.9 | 2.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 830.0 | 2.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 1,950.0 | 2.41× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: fmax | 8 × 3, float64 | 435.0 | 180.0 | 2.42× faster |
| result type | 1,024 elements | 164.3 | 67.9 | 2.42× faster |
| operator.left shift | 3 elements | 272.3 | 112.4 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,055.0 | 435.0 | 2.43× faster |
| invert | 1,024 elements | 444.4 | 183.2 | 2.43× faster |
| result type | 3 elements | 165.0 | 68.0 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 850.0 | 350.0 | 2.43× faster |
| diag | 32 elements | 952.5 | 391.5 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| absolute | 3 elements | 231.9 | 95.1 | 2.44× faster |
| searchsorted | 1,024 elements | 9,153.0 | 3,751.5 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| bitwise not | 1,024 elements | 474.4 | 193.6 | 2.45× faster |
| repeat | 1,024 elements | 1,855.0 | 754.5 | 2.46× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.positive | 3 elements, int64 | 235.5 | 95.6 | 2.46× faster |
| 3D vector unary plus | pre-existing rows | 247.3 | 100.3 | 2.47× faster |
| bitwise invert | 1,024 elements | 452.2 | 183.4 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D vector absolute value | pre-existing rows | 228.5 | 92.3 | 2.48× faster |
| integer abs | 3 elements, int64 | 233.1 | 94.1 | 2.48× faster |
| unravel index | 1,024 elements | 1,780.0 | 717.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,950.0 | 4,000.0 | 2.49× faster |
| array equiv | 1,024 elements | 1,344.0 | 539.5 | 2.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| integer operator.add | 3 elements, int64 | 265.5 | 106.2 | 2.50× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 420.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 300.0 | 2.50× faster |
| 3D vector absolute value | pre-existing rows | 227.8 | 91.0 | 2.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,280.0 | 510.0 | 2.51× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,550.0 | 2.52× faster |
| 2D vector unary plus | pre-existing rows | 243.1 | 96.5 | 2.52× faster |
| nonzero | 3 elements | 421.0 | 167.0 | 2.52× faster |
| around.decimals | 3 elements | 1,572.5 | 623.0 | 2.52× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| integer operator.subtract | 3 elements, int64 | 266.0 | 104.9 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 237.4 | 93.5 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,800.0 | 2.54× faster |
| integer operator.invert | 1,024 elements, int64 | 482.3 | 189.6 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| shape | 1,024 elements | 183.5 | 72.0 | 2.55× faster |
| Array method: max | 3 elements | 380.9 | 149.4 | 2.55× faster |
| round.decimals | 3 elements | 1,598.0 | 626.5 | 2.55× faster |
| operator.xor | 3 elements | 281.2 | 110.2 | 2.55× faster |
| shape | 3 elements | 182.5 | 71.5 | 2.55× faster |
| full | 1,024 elements | 715.5 | 280.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| vstack | 3 elements | 1,246.0 | 487.0 | 2.56× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,570.0 | 1,395.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,250.0 | 2.56× faster |
| integer operator.multiply | 3 elements, int64 | 274.2 | 107.1 | 2.56× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 6,600.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| bool | scalar 1,024 | 186.0 | 72.5 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| integer operator.absolute | 1,024 elements, int64 | 457.9 | 178.1 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 350.0 | 2.57× faster |
| bool | scalar 3 | 186.5 | 72.5 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,550.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,550.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 4,800.0 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.0 | 2,300.0 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 4,850.0 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,500.0 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,714.9 | 2,965.0 | 2.60× faster |
| diag | 3 elements | 752.5 | 288.5 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| reshape | 1,024 elements | 507.5 | 193.5 | 2.62× faster |
| Array method: prod | 3 elements | 467.0 | 178.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,600.0 | 4,800.0 | 2.62× faster |
| array equal | 1,024 elements | 1,145.5 | 435.5 | 2.63× faster |
| cos | 1,024 elements | 4,426.4 | 1,679.1 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 1,370.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| Array method: any | 3 elements | 721.0 | 272.0 | 2.65× faster |
| Output reuse: sum | 512 × 3, float64 | 4,750.0 | 1,790.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,250.0 | 3,850.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| sin out | 512 elements | 2,240.0 | 840.0 | 2.67× faster |
| 2D vector negation | pre-existing rows | 235.1 | 88.0 | 2.67× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 415.0 | 2.67× faster |
| sinh | 1,024 elements | 6,410.0 | 2,395.5 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,020.0 | 6,320.0 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 720.0 | 2.69× faster |
| integer operator.absolute | 3 elements, int64 | 254.8 | 94.5 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: sin | 512 × 3, float64 | 5,870.0 | 2,170.0 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| Arguments: unique equal nan | 512 elements | 6,970.0 | 2,570.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| array equiv | 3 elements | 1,071.0 | 393.5 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,265.0 | 3,760.0 | 2.73× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 560.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 5,500.0 | 2.75× faster |
| transpose | 16 × 64 | 309.0 | 112.5 | 2.75× faster |
| eye | 2 × 2 | 740.5 | 269.5 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: positive | 512 × 3, float64 | 825.0 | 300.0 | 2.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 825.0 | 2.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 291.5 | 105.5 | 2.76× faster |
| transpose | 1 × 3 | 311.0 | 112.5 | 2.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 835.0 | 2.77× faster |
| sin | 1,024 elements | 3,912.4 | 1,412.7 | 2.77× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 400.0 | 2.77× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,165.0 | 780.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 270.0 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 655.0 | 2.78× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,410.0 | 2.79× faster |
| Array method: min | 3 elements | 389.5 | 139.7 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| full like | 1,024 elements | 857.0 | 306.5 | 2.80× faster |
| eye | 32 × 32 | 1,006.0 | 359.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 650.0 | 2.80× faster |
| outer | 1,024 elements | 6,832.0 | 2,436.5 | 2.80× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,125.0 | 400.0 | 2.81× faster |
| 3D vector negation | pre-existing rows | 248.1 | 88.1 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| arctan2 | 1,024 elements | 8,827.4 | 3,123.6 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| nonzero | 1,024 elements | 2,280.5 | 801.0 | 2.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 280.0 | 2.86× faster |
| ones | 1,024 elements | 824.0 | 288.3 | 2.86× faster |
| count nonzero | 3 elements | 227.5 | 79.5 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.5 | 5,300.0 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,050.0 | 4,200.0 | 2.87× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,750.0 | 2.87× faster |
| sort | 3 elements, non-monotonic | 553.0 | 192.5 | 2.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,764.5 | 613.0 | 2.88× faster |
| nanmin | 1,024 elements, finite/NaN | 1,767.5 | 614.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,500.0 | 2.88× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.0 | 420.0 | 2.88× faster |
| diff | 1,024 elements | 1,598.5 | 553.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,750.0 | 4,400.0 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,049.5 | 700.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| all | 1,024 elements | 1,322.5 | 449.9 | 2.94× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,705.0 | 580.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 5,300.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| Arguments: interp period | 512 elements | 9,560.0 | 3,240.0 | 2.95× faster |
| intp | scalar 1,024 | 214.0 | 72.5 | 2.95× faster |
| trace | 32 × 32 | 754.5 | 255.0 | 2.96× faster |
| int64 | scalar 1,024 | 214.0 | 72.0 | 2.97× faster |
| int64 | scalar 3 | 216.0 | 72.5 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 5,000.0 | 2.98× faster |
| isneginf | 1,024 elements | 1,123.5 | 376.0 | 2.99× faster |
| intp | scalar 3 | 215.5 | 72.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,400.0 | 800.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| in-place bitwise and | 3 elements | 900.0 | 300.0 | 3.00× faster |
| Output reuse: clip | 8 × 3, float64 | 1,440.0 | 480.0 | 3.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 605.0 | 3.02× faster |
| Output reuse: stack | 8 × 3, float64 | 1,665.0 | 550.0 | 3.03× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,050.0 | 1,000.0 | 3.05× faster |
| flatnonzero | 1,024 elements | 2,636.0 | 863.0 | 3.05× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,806.0 | 7,458.6 | 3.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 850.0 | 3.06× faster |
| reshape | 3 elements | 533.0 | 174.0 | 3.06× faster |
| Array method: sum | 1,024 elements | 519.7 | 169.3 | 3.07× faster |
| trace | 1 × 3 | 748.5 | 243.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Array protocol: iter | 1,024 int64 elements | 22,711.0 | 7,369.9 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,590.0 | 515.0 | 3.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,300.0 | 3.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,300.0 | 3.12× faster |
| array equal | 3 elements | 903.5 | 290.0 | 3.12× faster |
| fliplr | 3 elements | 274.5 | 88.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,835.0 | 4,700.0 | 3.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,855.0 | 4,700.1 | 3.16× faster |
| squared distance | 1,024 elements | 1,259.0 | 398.0 | 3.16× faster |
| Array protocol: iter | 3 int64 elements | 459.7 | 145.2 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 389.5 | 123.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.5 | 4,800.0 | 3.17× faster |
| divmod | 3 elements | 547.4 | 172.8 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 14,845.0 | 4,675.0 | 3.18× faster |
| random.randint | 1,024 elements | 8,796.5 | 2,768.0 | 3.18× faster |
| fliplr | 1,024 elements | 275.0 | 86.5 | 3.18× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 390.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| flatnonzero | 3 elements | 741.0 | 230.5 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 412.5 | 128.0 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,500.0 | 4,800.0 | 3.23× faster |
| frombuffer.offset | 3 elements | 415.0 | 128.5 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| stack | 1,024 elements | 1,868.9 | 578.2 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| Output reuse: std | 512 × 3, float64 | 15,690.0 | 4,845.0 | 3.24× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| broadcast arrays | 3 elements | 914.0 | 280.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 900.0 | 3.28× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| Array method: any | 1,024 elements | 868.0 | 264.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 4,800.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,150.0 | 4,600.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Output reuse: mean | 512 × 3, float64 | 5,910.0 | 1,790.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| matmul | 3 elements | 446.8 | 134.4 | 3.32× faster |
| broadcast arrays | 1,024 elements | 924.5 | 278.0 | 3.33× faster |
| Array method: sum | 3 elements | 357.4 | 107.4 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 1,900.0 | 3.34× faster |
| positive | 1,024 elements | 640.5 | 191.6 | 3.34× faster |
| Array protocol: repr | 1,024 int64 elements | 19,090.5 | 5,709.8 | 3.34× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 640.0 | 3.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,250.0 | 3.36× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,250.0 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,050.0 | 3.37× faster |
| linspace: dtype=float64 | 512 samples | 3,270.0 | 970.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,750.0 | 2,000.0 | 3.38× faster |
| moveaxis | 16 × 64 | 2,003.0 | 592.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,409.0 | 1,301.7 | 3.39× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 180.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| argmax | 1,024 elements | 1,055.5 | 308.5 | 3.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 630.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,100.0 | 3.45× faster |
| moveaxis | 1 × 3 | 2,033.5 | 588.5 | 3.46× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 555.0 | 3.46× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 650.0 | 3.46× faster |
| random.rand | 3 elements | 451.5 | 130.0 | 3.47× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,250.0 | 645.0 | 3.49× faster |
| ravel multi index | 3 elements | 610.0 | 174.5 | 3.50× faster |
| diff | 3 elements | 1,366.0 | 390.5 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| Arguments: index range | 8 × 3, float64 | 1,470.0 | 420.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,050.0 | 2,000.0 | 3.52× faster |
| meshgrid | two 32-element vectors | 7,724.5 | 2,184.0 | 3.54× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 505.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| vecdot | 3 elements | 402.0 | 113.0 | 3.56× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 590.0 | 3.58× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,900.0 | 3.58× faster |
| ones like | 1,024 elements | 1,023.5 | 285.5 | 3.58× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,640.0 | 1,570.0 | 3.59× faster |
| ix  | 1,024 elements | 1,644.5 | 457.7 | 3.59× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,120.0 | 590.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 2,000.0 | 3.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 560.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| linspace: dtype=int64 | 512 samples | 3,940.0 | 1,080.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,000.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,000.0 | 3.65× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,060.0 | 290.0 | 3.66× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 507.2 | 138.5 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 491.2 | 134.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,800.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| identity | 32 × 32 | 1,408.0 | 384.0 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,815.0 | 490.0 | 3.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 575.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 504.4 | 135.7 | 3.72× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,420.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 230.0 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 544.0 | 145.4 | 3.74× faster |
| stack | 3 elements | 1,316.5 | 351.7 | 3.74× faster |
| broadcast shapes | 1,024 elements | 879.0 | 234.5 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,050.0 | 280.0 | 3.75× faster |
| identity | 2 × 2 | 1,097.0 | 292.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,015.0 | 1,330.0 | 3.77× faster |
| broadcast shapes | 3 elements | 891.5 | 236.0 | 3.78× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 470.0 | 3.79× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.7 | 134.5 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 507.1 | 133.7 | 3.79× faster |
| rollaxis | 1 × 3 | 507.0 | 133.5 | 3.80× faster |
| linspace: dtype=bool | 512 samples | 3,570.0 | 940.0 | 3.80× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 504.5 | 132.8 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,675.0 | 1,230.0 | 3.80× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 205.0 | 3.80× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,030.0 | 1,320.0 | 3.81× faster |
| linspace: retstep=True | 512 samples | 3,055.0 | 800.0 | 3.82× faster |
| where | 3 elements | 483.6 | 126.6 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 522.9 | 135.9 | 3.85× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 750.0 | 3.85× faster |
| 3D vector addition | indexed row, tuple as left operand | 522.9 | 135.5 | 3.86× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 1,225.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 800.0 | 3.88× faster |
| rollaxis | 16 × 64 | 517.5 | 133.5 | 3.88× faster |
| where | 1,024 elements | 1,056.5 | 271.1 | 3.90× faster |
| Output reuse: var | 512 × 3, float64 | 14,225.0 | 3,650.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 507.1 | 129.9 | 3.90× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,485.0 | 380.0 | 3.91× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 521.7 | 133.4 | 3.91× faster |
| take | 3 elements | 680.5 | 174.0 | 3.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 526.2 | 134.2 | 3.92× faster |
| isposinf | 1,024 elements | 1,473.5 | 375.5 | 3.92× faster |
| integer divide | 3 elements, int64 | 519.9 | 132.2 | 3.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,780.0 | 450.0 | 3.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 445.5 | 112.5 | 3.96× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.3 | 133.3 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,000.0 | 3.97× faster |
| ix  | 3 elements | 1,660.9 | 417.4 | 3.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,000.0 | 3,000.0 | 4.00× faster |
| 2D vector addition | indexed row, tuple as right operand | 533.6 | 132.9 | 4.02× faster |
| integer operator.matmul | 3 elements, int64 | 473.1 | 117.7 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.2 | 129.8 | 4.02× faster |
| hstack | 1,024 elements | 1,432.5 | 355.8 | 4.03× faster |
| radians | 1,024 elements | 1,182.2 | 293.6 | 4.03× faster |
| deg2rad | 1,024 elements | 1,185.6 | 293.6 | 4.04× faster |
| Output reuse: amax | 512 × 3, float64 | 8,510.0 | 2,100.0 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 427.1 | 105.3 | 4.06× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 430.0 | 4.07× faster |
| ptp | 1,024 elements | 1,536.0 | 374.5 | 4.10× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 590.0 | 4.10× faster |
| expand dims | 1,024 elements | 1,180.0 | 287.5 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| expand dims | 3 elements | 1,179.0 | 286.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 800.0 | 4.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D vector subtraction | existing row, tuple as left operand | 440.3 | 106.6 | 4.13× faster |
| 3D vector addition | indexed row, tuple as right operand | 554.1 | 133.9 | 4.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.3 | 101.2 | 4.17× faster |
| 2D vector addition | existing row, tuple as left operand | 450.9 | 107.8 | 4.18× faster |
| 3D vector addition | existing row, tuple as left operand | 470.8 | 112.5 | 4.18× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| broadcast to | 1,024 elements | 1,606.0 | 382.0 | 4.20× faster |
| full like | 3 elements | 605.5 | 144.0 | 4.20× faster |
| 2D vector addition | existing row, tuple as right operand | 452.9 | 107.6 | 4.21× faster |
| Arguments: searchsorted right | 8 elements | 800.0 | 190.0 | 4.21× faster |
| distance | 1,024 elements | 1,860.1 | 441.3 | 4.22× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,350.0 | 320.0 | 4.22× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| integer true divide | 3 elements, int64 | 530.2 | 125.5 | 4.22× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 445.0 | 105.3 | 4.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,650.0 | 1,100.0 | 4.23× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 1,000.0 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as right operand | 446.2 | 104.9 | 4.25× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,365.0 | 6,900.0 | 4.26× faster |
| Array method: all | 3 elements | 642.3 | 150.9 | 4.26× faster |
| full | 3 elements | 490.5 | 115.0 | 4.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 450.5 | 105.1 | 4.29× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,360.0 | 3,350.0 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 850.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 1,000.0 | 4.30× faster |
| Arguments: var correction | 512 × 3, float64 | 14,330.0 | 3,330.0 | 4.30× faster |
| 2D vector subtraction | existing row, tuple as right operand | 455.3 | 105.8 | 4.30× faster |
| Output reuse: prod | 512 × 3, float64 | 4,305.0 | 1,000.0 | 4.30× faster |
| matmul | 1,024 elements | 945.0 | 218.4 | 4.33× faster |
| broadcast to | 3 elements | 1,653.5 | 382.0 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 455.7 | 105.2 | 4.33× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 390.0 | 4.33× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,410.0 | 3,315.0 | 4.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 466.3 | 107.2 | 4.35× faster |
| zeros like: dtype=bool | 8 elements | 785.0 | 180.0 | 4.36× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,915.0 | 6,625.0 | 4.36× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,030.0 | 1,610.0 | 4.37× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,980.0 | 910.0 | 4.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,380.0 | 315.0 | 4.38× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.9 | 101.6 | 4.39× faster |
| unique: return index | 512 elements | 8,495.0 | 1,930.0 | 4.40× faster |
| 3D vector subtraction | existing row, tuple as left operand | 471.6 | 106.7 | 4.42× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,385.0 | 5,925.0 | 4.45× faster |
| operator.matmul | 3 elements | 450.0 | 101.0 | 4.46× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,270.0 | 730.0 | 4.48× faster |
| repeat | 3 elements | 635.0 | 141.0 | 4.50× faster |
| 3D vector addition | existing row, tuple as right operand | 473.8 | 105.2 | 4.50× faster |
| interp.unordered | 3 elements | 545.0 | 120.0 | 4.54× faster |
| cumsum | 1,024 elements | 4,858.0 | 1,067.5 | 4.55× faster |
| around | 1,024 elements | 929.0 | 203.5 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,105.1 | 5,910.0 | 4.59× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 950.0 | 4.59× faster |
| interp | 3 elements | 544.0 | 118.5 | 4.59× faster |
| dot | 3 elements | 354.7 | 77.2 | 4.59× faster |
| round | 1,024 elements | 844.2 | 183.0 | 4.61× faster |
| linspace: endpoint=False | 512 samples | 2,865.0 | 620.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 170.0 | 4.65× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,835.0 | 610.0 | 4.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,675.0 | 360.0 | 4.65× faster |
| meshgrid | two 3-element vectors | 7,241.5 | 1,554.0 | 4.66× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,200.0 | 900.0 | 4.67× faster |
| clip | 1,024 elements | 1,640.9 | 350.9 | 4.68× faster |
| 2D vector cross product | pre-existing rows | 339.2 | 72.5 | 4.68× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 380.0 | 4.68× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 170.0 | 4.71× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 380.0 | 4.71× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 180.0 | 4.72× faster |
| integer operator.true divide | 3 elements, int64 | 574.4 | 121.4 | 4.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| 3D vector dot product | pre-existing rows | 371.7 | 78.1 | 4.76× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,430.0 | 510.0 | 4.76× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,725.0 | 990.0 | 4.77× faster |
| zeros like: dtype=float | 512 elements | 955.0 | 200.0 | 4.78× faster |
| Array method: mean | 1,024 elements | 1,569.0 | 328.5 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| 2D vector dot product | pre-existing rows | 372.4 | 77.0 | 4.84× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,200.0 | 2,300.0 | 4.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 450.0 | 4.89× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,690.0 | 955.0 | 4.91× faster |
| operator.matmul | 1,024 elements | 883.0 | 179.5 | 4.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,950.0 | 800.0 | 4.94× faster |
| argwhere | 1,024 elements | 3,660.1 | 739.8 | 4.95× faster |
| rad2deg | 1,024 elements | 1,181.2 | 237.3 | 4.98× faster |
| inner | 3 elements | 461.5 | 92.5 | 4.99× faster |
| inner | 1,024 elements | 892.5 | 178.0 | 5.01× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,695.0 | 935.0 | 5.02× faster |
| dot | 1,024 elements | 829.1 | 165.1 | 5.02× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 195.0 | 5.03× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 1,790.0 | 5.03× faster |
| array | 1,024 elements | 18,429.0 | 3,653.6 | 5.04× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,520.0 | 300.0 | 5.07× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,550.0 | 500.0 | 5.10× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 190.0 | 5.11× faster |
| degrees | 1,024 elements | 1,245.4 | 243.8 | 5.11× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 195.0 | 5.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 440.0 | 5.23× faster |
| determinant | 32 × 32 | 6,490.9 | 1,241.1 | 5.23× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,920.0 | 1,320.0 | 5.24× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,470.0 | 470.0 | 5.26× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| Array method: mean | 3 elements | 1,425.0 | 268.5 | 5.31× faster |
| squared length | 1,024 elements | 823.3 | 154.0 | 5.35× faster |
| std | 1,024 elements | 6,012.0 | 1,123.5 | 5.35× faster |
| diagflat | 32 elements | 2,486.0 | 457.5 | 5.43× faster |
| Output reuse: isneginf | 8 × 3, float64 | 875.0 | 160.0 | 5.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,245.0 | 590.0 | 5.50× faster |
| amax | 1,024 elements | 1,082.3 | 195.7 | 5.53× faster |
| 2D vector squared length | pre-existing rows | 387.8 | 69.1 | 5.61× faster |
| amin | 1,024 elements | 1,051.6 | 186.7 | 5.63× faster |
| argmin | 1,024 elements | 1,059.0 | 187.0 | 5.66× faster |
| 3D vector squared length | pre-existing rows | 394.5 | 69.6 | 5.67× faster |
| squared length | 3 elements | 390.4 | 68.8 | 5.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 470.0 | 5.68× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,015.0 | 530.0 | 5.69× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,775.0 | 310.0 | 5.73× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 230.0 | 5.74× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,779.9 | 310.0 | 5.74× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,310.0 | 1,270.0 | 5.76× faster |
| Output reuse: amin | 512 × 3, float64 | 8,520.0 | 1,480.0 | 5.76× faster |
| linalg.det | 32 × 32 | 6,795.6 | 1,174.4 | 5.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,245.0 | 1,770.0 | 5.79× faster |
| isclose | 1,024 elements | 10,269.5 | 1,765.0 | 5.82× faster |
| ravel multi index | 1,024 elements | 3,768.5 | 647.0 | 5.82× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,055.0 | 180.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,670.0 | 2,990.0 | 5.91× faster |
| Arguments: unique options | 512 elements | 16,459.9 | 2,780.0 | 5.92× faster |
| hstack | 3 elements | 911.2 | 153.2 | 5.95× faster |
| Array protocol: contains | 1,024 int64 elements | 1,286.3 | 214.9 | 5.99× faster |
| Output reuse: amax | 8 × 3, float64 | 1,410.0 | 235.0 | 6.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,270.0 | 1,710.0 | 6.01× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 210.0 | 6.05× faster |
| around | 3 elements | 728.5 | 120.0 | 6.07× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,735.0 | 1,765.0 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,800.0 | 450.0 | 6.22× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,370.0 | 220.0 | 6.23× faster |
| argmax | 3 elements | 775.0 | 124.0 | 6.25× faster |
| ones | 3 elements | 571.9 | 91.3 | 6.26× faster |
| argmin | 3 elements | 774.0 | 123.5 | 6.27× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| searchsorted | 3 elements | 633.5 | 100.0 | 6.33× faster |
| sum | 1,024 elements | 1,118.0 | 175.9 | 6.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,390.0 | 2,100.0 | 6.38× faster |
| Output reuse: any | 8 × 3, float64 | 1,340.0 | 210.0 | 6.38× faster |
| random.uniform | 3 elements | 1,123.0 | 175.0 | 6.42× faster |
| zeros like | 1,024 elements | 916.2 | 142.7 | 6.42× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,670.0 | 260.0 | 6.42× faster |
| diagflat | 3 elements | 2,254.0 | 350.5 | 6.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,260.0 | 195.0 | 6.46× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,940.0 | 300.0 | 6.47× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,720.0 | 420.0 | 6.48× faster |
| ones like | 3 elements | 775.5 | 119.5 | 6.49× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,730.0 | 420.0 | 6.50× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.0 | 800.0 | 6.53× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,685.0 | 410.0 | 6.55× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 200.0 | 6.55× faster |
| Output reuse: amin | 8 × 3, float64 | 1,415.0 | 215.0 | 6.58× faster |
| tile | 1,024 elements | 2,214.0 | 332.0 | 6.67× faster |
| argsort | 3 elements, non-monotonic | 907.5 | 135.0 | 6.72× faster |
| outer | 3 elements | 1,187.5 | 175.5 | 6.77× faster |
| linspace | 1,024 elements | 3,139.4 | 459.6 | 6.83× faster |
| linspace: dtype=int64 | 8 samples | 3,280.0 | 480.0 | 6.83× faster |
| isneginf | 3 elements | 872.0 | 127.5 | 6.84× faster |
| allclose | 1,024 elements | 11,505.0 | 1,653.5 | 6.96× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,290.0 | 185.0 | 6.97× faster |
| unique: return index | 8 elements | 2,825.0 | 400.0 | 7.06× faster |
| ptp | 3 elements | 1,418.5 | 200.0 | 7.09× faster |
| round | 3 elements | 661.8 | 93.2 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 1,700.0 | 7.18× faster |
| any | 3 elements | 1,198.5 | 167.0 | 7.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,250.0 | 1,000.0 | 7.25× faster |
| linspace: dtype=float64 | 8 samples | 2,840.0 | 390.0 | 7.28× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 140.0 | 7.43× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,490.0 | 1,680.0 | 7.43× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,705.0 | 3,440.0 | 7.47× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,800.0 | 240.0 | 7.50× faster |
| cumsum | 3 elements | 1,029.5 | 137.0 | 7.51× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,720.0 | 3,420.0 | 7.52× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 1,600.0 | 7.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 950.0 | 7.58× faster |
| interp.unordered | 1,024 elements | 40,883.5 | 5,385.5 | 7.59× faster |
| linspace: endpoint=False | 8 samples | 2,455.0 | 320.0 | 7.67× faster |
| linspace: dtype=bool | 8 samples | 3,070.0 | 400.0 | 7.67× faster |
| linspace: retstep=True | 8 samples | 2,610.0 | 340.0 | 7.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 950.0 | 7.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,000.0 | 7.70× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 230.0 | 7.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,430.0 | 3,400.0 | 7.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 900.0 | 7.78× faster |
| nansum | 1,024 elements, finite/NaN | 4,357.5 | 559.0 | 7.80× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,715.0 | 3,425.0 | 7.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,060.0 | 3,460.0 | 7.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,050.0 | 900.0 | 7.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,570.1 | 3,610.0 | 7.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,445.0 | 3,440.0 | 7.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 800.0 | 8.06× faster |
| indices | 2 × 2 | 1,670.5 | 206.5 | 8.09× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,525.0 | 3,400.0 | 8.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 900.0 | 8.11× faster |
| any | 1,024 elements | 1,352.5 | 166.0 | 8.15× faster |
| zeros like | 3 elements | 717.1 | 87.6 | 8.19× faster |
| prod | 3 elements | 1,019.5 | 124.0 | 8.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| interp.periodic | 3 elements | 5,653.0 | 677.0 | 8.35× faster |
| mean | 1,024 elements | 1,852.0 | 221.5 | 8.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 800.0 | 8.44× faster |
| squared distance | 3 elements | 620.8 | 72.5 | 8.56× faster |
| cumprod | 3 elements | 937.9 | 109.3 | 8.58× faster |
| amax | 3 elements | 911.4 | 105.7 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| isposinf | 3 elements | 1,106.5 | 127.0 | 8.71× faster |
| sum | 3 elements | 989.2 | 113.4 | 8.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Arguments: interp period | 8 elements | 6,215.0 | 710.0 | 8.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 210.0 | 8.76× faster |
| clip | 3 elements | 1,315.4 | 149.3 | 8.81× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,500.0 | 170.0 | 8.82× faster |
| 2D vector squared distance | pre-existing rows | 639.6 | 72.4 | 8.83× faster |
| amin | 3 elements | 923.6 | 104.4 | 8.85× faster |
| 3D vector squared distance | pre-existing rows | 647.4 | 72.0 | 8.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| cross | 1,024 × 3 | 16,275.0 | 1,806.5 | 9.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| roll | 1,024 elements | 4,589.5 | 501.0 | 9.16× faster |
| 2D vector length (norm) | pre-existing rows | 796.4 | 86.4 | 9.22× faster |
| Output reuse: any | 512 × 3, float64 | 4,920.0 | 530.0 | 9.28× faster |
| 3D vector length (norm) | pre-existing rows | 763.6 | 82.1 | 9.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| linalg.norm | 3 elements | 805.1 | 86.2 | 9.34× faster |
| fabs | 1,024 elements | 2,234.5 | 238.0 | 9.39× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,360.0 | 250.0 | 9.44× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,940.0 | 200.0 | 9.70× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,670.0 | 170.0 | 9.82× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 310.0 | 9.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 600.0 | 10.25× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| all | 3 elements | 1,187.7 | 114.1 | 10.41× faster |
| mean | 3 elements | 1,654.0 | 157.5 | 10.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 600.0 | 10.58× faster |
| nansum | 3 elements, finite/NaN | 2,329.5 | 219.5 | 10.61× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 220.0 | 10.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| distance | 3 elements | 1,131.3 | 105.7 | 10.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,510.0 | 790.0 | 10.77× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,646.0 | 1,805.5 | 10.88× faster |
| 3D vector distance | pre-existing rows | 1,110.6 | 101.5 | 10.94× faster |
| 2D vector distance | pre-existing rows | 1,113.4 | 101.4 | 10.98× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,819.5 | 1,636.5 | 11.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: all | 512 × 3, float64 | 5,900.0 | 490.0 | 12.04× faster |
| random.randint | 3 elements | 2,772.0 | 225.5 | 12.29× faster |
| Output reuse: var | 8 × 3, float64 | 5,260.0 | 420.0 | 12.52× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.0 | 220.0 | 12.64× faster |
| determinant | 3 × 3 | 1,531.0 | 120.7 | 12.68× faster |
| normalize | 3 elements | 1,193.3 | 93.4 | 12.78× faster |
| linalg.det | 3 × 3 | 1,571.7 | 121.5 | 12.94× faster |
| Output reuse: std | 8 × 3, float64 | 5,595.0 | 430.0 | 13.01× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,385.0 | 2,070.0 | 13.23× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,860.0 | 2,180.0 | 13.24× faster |
| 3D vector normalization | pre-existing rows | 1,183.4 | 89.3 | 13.25× faster |
| 2D vector normalization | pre-existing rows | 1,182.8 | 89.2 | 13.26× faster |
| linspace | 3 elements | 2,424.5 | 181.9 | 13.33× faster |
| roll | 3 elements | 4,194.0 | 314.0 | 13.36× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,960.0 | 2,040.0 | 13.71× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,920.0 | 2,030.0 | 13.75× faster |
| tile | 3 elements | 1,977.5 | 140.5 | 14.07× faster |
| unique: return counts | 8 elements | 5,070.0 | 360.0 | 14.08× faster |
| argwhere | 3 elements | 1,536.0 | 106.9 | 14.37× faster |
| Arguments: unique equal nan | 8 elements | 5,030.0 | 350.0 | 14.37× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,055.0 | 560.0 | 14.38× faster |
| nanmax | 3 elements, finite/NaN | 1,666.5 | 110.5 | 15.08× faster |
| nanmin | 3 elements, finite/NaN | 1,690.5 | 109.0 | 15.51× faster |
| Array protocol: contains | 3 int64 elements | 1,066.0 | 68.0 | 15.68× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,230.0 | 580.0 | 15.91× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,495.1 | 1,580.0 | 16.14× faster |
| Arguments: var correction | 8 × 3, float64 | 5,365.0 | 330.0 | 16.26× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,615.1 | 1,570.0 | 16.32× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,780.0 | 350.0 | 16.51× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,140.0 | 360.0 | 17.06× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,445.1 | 1,545.0 | 17.12× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,570.0 | 1,540.0 | 17.25× faster |
| Arguments: std correction | 8 × 3, float64 | 5,700.0 | 330.0 | 17.27× faster |
| Arguments: unique options | 8 elements | 9,320.0 | 530.0 | 17.58× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,650.0 | 320.0 | 17.66× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,360.0 | 300.0 | 17.87× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,210.0 | 840.0 | 19.30× faster |
| std | 3 elements | 5,177.0 | 219.0 | 23.64× faster |
| unique | 3 elements | 4,700.0 | 197.8 | 23.76× faster |
| isclose | 3 elements | 8,394.5 | 269.0 | 31.21× faster |
| unique: axis=0, return counts | 512 × 2 | 136,005.1 | 4,270.0 | 31.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,845.1 | 4,530.1 | 32.86× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,390.0 | 610.0 | 33.43× faster |
| unique: axis=0, return index | 8 × 2 | 16,795.0 | 490.0 | 34.28× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,920.1 | 620.0 | 35.35× faster |
| unique: axis=0, return counts | 8 × 2 | 17,910.0 | 480.0 | 37.31× faster |
| unique: axis=0, return index | 512 × 2 | 148,060.1 | 3,820.0 | 38.76× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,995.0 | 4,970.0 | 39.03× faster |
| allclose | 3 elements | 9,694.5 | 151.0 | 64.20× faster |
| Array protocol: repr | 3 int64 elements | 12,844.5 | 104.4 | 123.03× faster |
| 3D vector cross product | pre-existing rows | 11,396.0 | 91.5 | 124.55× faster |
| cross | 3 elements | 11,564.0 | 91.9 | 125.83× faster |
| coplanar | 4 points | 13,492.5 | 52.0 | 259.47× faster |
| coplanar | 1,024 points | 706,801.6 | 978.0 | 722.70× faster |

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
