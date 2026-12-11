# nvarray full benchmark (aarch64, linux)

**2026-12-11 05:04 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **2.13× faster** · Average nvarray vs NumPy: **3.76× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| flip **NumPy wins** | 1,024 elements | 369.0 | 475.0 | 1.29× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.0 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 65.5 | 68.5 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 65.5 | 68.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| zeros | 1,024 elements | 202.2 | 199.9 | 1.01× faster |
| fromiter | 3 elements | 463.5 | 455.5 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 211.1 | 205.8 | 1.03× faster |
| Array method: tolist | 3 elements | 127.0 | 123.1 | 1.03× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 135.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 15,994.9 | 14,999.9 | 1.07× faster |
| empty | 1,024 elements | 142.8 | 133.2 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,212.3 | 1,123.4 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,828.9 | 71,031.9 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,033.9 | 66,362.9 | 1.09× faster |
| Array method: tobytes | 3 elements | 96.1 | 87.9 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,437.8 | 1,302.1 | 1.10× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,319.3 | 53,985.8 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 95,198.5 | 84,728.5 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: transpose | 1,024 elements | 198.5 | 174.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 231.0 | 202.0 | 1.14× faster |
| Array method: transpose | 3 elements | 201.5 | 176.0 | 1.14× faster |
| nvarray | 1,024 elements | 202.9 | 176.4 | 1.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 2,500.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 269.1 | 230.6 | 1.17× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 148.5 | 125.5 | 1.18× faster |
| Output reuse: sqrt | 512 × 3, float64 | 830.0 | 700.0 | 1.19× faster |
| fromiter | 1,024 elements | 13,461.6 | 11,275.1 | 1.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,150.0 | 1.21× faster |
| random.rand | 1,024 elements | 3,808.5 | 3,109.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,035.1 | 10,480.1 | 1.24× faster |
| unique: return counts | 512 elements | 7,255.0 | 5,820.1 | 1.25× faster |
| sqrt | 1,024 elements | 578.0 | 463.6 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| integer operator.power | 1,024 elements, int64 | 1,522.3 | 1,217.1 | 1.25× faster |
| subtract | 1,024 elements | 433.3 | 345.2 | 1.26× faster |
| Array method: prod | 1,024 elements | 1,787.0 | 1,420.5 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,700.5 | 1.26× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,970.1 | 10,285.1 | 1.26× faster |
| zeros | 3 elements | 129.3 | 102.5 | 1.26× faster |
| concatenate | 3 elements | 408.5 | 321.0 | 1.27× faster |
| multiply | 1,024 elements | 431.7 | 338.9 | 1.27× faster |
| true divide | 1,024 elements | 454.4 | 355.9 | 1.28× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,800.0 | 1.28× faster |
| divide | 1,024 elements | 456.1 | 356.9 | 1.28× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,215.2 | 10,335.1 | 1.28× faster |
| empty | 3 elements | 130.2 | 101.7 | 1.28× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| add | 1,024 elements | 429.0 | 333.5 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.5 | 700.0 | 1.29× faster |
| nvarray | 3 elements | 135.7 | 105.4 | 1.29× faster |
| interp | 1,024 elements | 3,537.0 | 2,736.0 | 1.29× faster |
| integer power | 1,024 elements, int64 | 1,478.1 | 1,142.9 | 1.29× faster |
| sign | 1,024 elements | 699.8 | 541.1 | 1.29× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 780.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,310.0 | 1,005.0 | 1.30× faster |
| Array method: reshape | 1,024 elements | 165.1 | 126.4 | 1.31× faster |
| Array method: ravel | 3 elements | 111.9 | 85.6 | 1.31× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 260.0 | 1.31× faster |
| hypot | 1,024 elements | 4,218.3 | 3,223.4 | 1.31× faster |
| Array method: ravel | 1,024 elements | 111.7 | 85.3 | 1.31× faster |
| squeeze | 1 × 3 | 243.0 | 185.5 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,250.0 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| unique: return index | 512 elements | 8,520.1 | 6,460.0 | 1.32× faster |
| concatenate | 1,024 elements | 743.0 | 562.5 | 1.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 600.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| in-place power | 1,024 elements | 1,000.0 | 750.0 | 1.33× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 420.0 | 1.33× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 680.0 | 510.0 | 1.33× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 730.0 | 1.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 350.0 | 1.34× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 350.0 | 1.34× faster |
| unique | 1,024 elements | 8,155.9 | 6,029.8 | 1.35× faster |
| arange | 1,024 elements | 649.7 | 479.8 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,850.0 | 2,100.0 | 1.36× faster |
| integer pow | 1,024 elements, int64 | 1,556.3 | 1,143.2 | 1.36× faster |
| integer floor divide | 1,024 elements, int64 | 1,203.6 | 883.9 | 1.36× faster |
| where(condition): 1d | 8 elements | 300.0 | 220.0 | 1.36× faster |
| integer multiply | 1,024 elements, int64 | 647.7 | 474.8 | 1.36× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 950.0 | 1.37× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 730.0 | 1.37× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,185.1 | 1,595.1 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| Array method: copy | 1,024 elements | 332.2 | 240.9 | 1.38× faster |
| minimum | 1,024 elements | 427.3 | 309.7 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 7,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 3,600.0 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 441.8 | 317.0 | 1.39× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 265.0 | 1.40× faster |
| integer less equal | 1,024 elements, int64 | 398.4 | 284.9 | 1.40× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,417.5 | 1,012.8 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 250.0 | 1.40× faster |
| integer maximum | 1,024 elements, int64 | 425.2 | 303.1 | 1.40× faster |
| isinf | 1,024 elements | 383.0 | 273.0 | 1.40× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,325.0 | 1.40× faster |
| integer equal | 1,024 elements, int64 | 396.6 | 282.1 | 1.41× faster |
| logical xor | 1,024 elements | 899.2 | 638.6 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.5 | 7,100.0 | 1.41× faster |
| isnan | 1,024 elements | 386.5 | 273.5 | 1.41× faster |
| integer operator.multiply | 1,024 elements, int64 | 672.2 | 475.3 | 1.41× faster |
| count nonzero | 1,024 elements | 539.0 | 381.0 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 600.0 | 1.42× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 275.0 | 1.42× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 695.0 | 490.0 | 1.42× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.1 | 4,900.1 | 1.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 560.0 | 1.43× faster |
| Array method: flatten | 1,024 elements | 345.5 | 241.5 | 1.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,245.0 | 870.0 | 1.43× faster |
| fmin | 1,024 elements | 498.0 | 348.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,300.0 | 1.43× faster |
| Arguments: fromiter count | 8 Python integers | 560.0 | 390.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| atleast 1d | 1,024 elements | 208.0 | 144.0 | 1.44× faster |
| bitwise and | 1,024 elements | 475.1 | 328.8 | 1.44× faster |
| random.seed | seed value | 1,452.5 | 1,002.5 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| trunc | 1,024 elements | 438.5 | 302.0 | 1.45× faster |
| arctan | 1,024 elements | 3,646.5 | 2,508.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| sqrt out | 512 elements | 480.0 | 330.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| fmax | 1,024 elements | 497.5 | 341.0 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,918.1 | 1,995.9 | 1.46× faster |
| Array method: reshape | 3 elements | 165.2 | 112.8 | 1.46× faster |
| integer operator.greater | 1,024 elements, int64 | 419.8 | 286.4 | 1.47× faster |
| Array method: astype | 1,024 elements | 475.3 | 324.1 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| integer less | 1,024 elements, int64 | 397.5 | 270.6 | 1.47× faster |
| operator.divmod | 1,024 elements | 1,893.3 | 1,288.6 | 1.47× faster |
| atleast 1d | 3 elements | 208.0 | 141.5 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,400.0 | 1.47× faster |
| integer greater | 1,024 elements, int64 | 398.5 | 270.7 | 1.47× faster |
| greater equal | 1,024 elements | 421.8 | 286.5 | 1.47× faster |
| integer greater equal | 1,024 elements, int64 | 419.1 | 284.3 | 1.47× faster |
| equal | 1,024 elements | 400.1 | 271.1 | 1.48× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| fabs | 3 elements | 232.5 | 157.5 | 1.48× faster |
| greater | 1,024 elements | 401.5 | 271.7 | 1.48× faster |
| Array method: copy | 3 elements | 167.6 | 113.4 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| var | 3 elements | 5,195.5 | 3,506.0 | 1.48× faster |
| empty like | 1,024 elements | 236.5 | 159.5 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,590.0 | 2,420.1 | 1.48× faster |
| less equal | 1,024 elements | 401.9 | 270.7 | 1.48× faster |
| square | 1,024 elements | 418.0 | 281.5 | 1.48× faster |
| bincount | 3 elements | 272.5 | 183.5 | 1.49× faster |
| divmod | 1,024 elements | 5,211.3 | 3,505.6 | 1.49× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 840.0 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,263.6 | 847.8 | 1.49× faster |
| flip | 3 elements | 393.5 | 264.0 | 1.49× faster |
| bitwise or | 1,024 elements | 458.3 | 307.3 | 1.49× faster |
| integer mod | 1,024 elements, int64 | 1,616.4 | 1,082.1 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,265.0 | 3,520.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.5 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.5 | 1.50× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.1 | 7,110.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 300.0 | 200.0 | 1.50× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| square | 3 elements | 240.0 | 160.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,900.1 | 1,930.0 | 1.50× faster |
| integer remainder | 1,024 elements, int64 | 1,626.5 | 1,081.1 | 1.50× faster |
| array | 3 elements | 227.5 | 151.2 | 1.50× faster |
| fmin.different | 1,024 elements | 464.5 | 308.5 | 1.51× faster |
| Arguments: bincount weights | 512 elements | 920.0 | 610.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.0 | 3,850.1 | 1.51× faster |
| integer operator.greater equal | 1,024 elements, int64 | 426.8 | 282.7 | 1.51× faster |
| Array method: flatten | 3 elements | 172.3 | 114.0 | 1.51× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 7,900.0 | 1.51× faster |
| radians | 3 elements | 215.7 | 142.4 | 1.51× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,220.0 | 3,440.0 | 1.52× faster |
| integer divmod | 1,024 elements, int64 | 1,924.4 | 1,267.6 | 1.52× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 7,900.0 | 1.52× faster |
| deg2rad | 3 elements | 215.7 | 141.9 | 1.52× faster |
| float64 | scalar 3 | 130.0 | 85.5 | 1.52× faster |
| float64 | scalar 1,024 | 130.0 | 85.5 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,825.0 | 3,830.0 | 1.52× faster |
| vecdot | 1,024 elements | 891.5 | 586.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 2,300.0 | 1.52× faster |
| remainder | 3 elements | 248.0 | 162.9 | 1.52× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 440.0 | 1.52× faster |
| take | 1,024 elements | 1,392.0 | 913.5 | 1.52× faster |
| integer operator.equal | 1,024 elements, int64 | 414.6 | 272.0 | 1.52× faster |
| fmin | 3 elements | 280.5 | 184.0 | 1.52× faster |
| trunc | 3 elements | 257.0 | 168.5 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,520.1 | 4,930.0 | 1.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 590.0 | 1.53× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,935.1 | 5,200.0 | 1.53× faster |
| operator.xor | 1,024 elements | 490.7 | 321.3 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,741.1 | 1,138.2 | 1.53× faster |
| integer operator.less | 1,024 elements, int64 | 417.8 | 273.1 | 1.53× faster |
| subtract | 3 elements | 242.2 | 158.3 | 1.53× faster |
| integer subtract | 1,024 elements, int64 | 473.9 | 309.2 | 1.53× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 7,100.0 | 1.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| rad2deg | 3 elements | 218.4 | 141.7 | 1.54× faster |
| left shift | 1,024 elements | 505.6 | 327.8 | 1.54× faster |
| indices | 32 × 32 | 2,562.0 | 1,659.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| frombuffer.writable | 3 elements | 194.0 | 125.5 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| power | 1,024 elements | 6,803.7 | 4,393.4 | 1.55× faster |
| fmax | 3 elements | 283.5 | 183.0 | 1.55× faster |
| less | 1,024 elements | 421.3 | 271.8 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 295.0 | 190.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| around.decimals | 1,024 elements | 2,330.0 | 1,497.5 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| degrees | 3 elements | 220.9 | 141.7 | 1.56× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,500.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| pow | 3 elements | 269.8 | 172.9 | 1.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| bitwise xor | 1,024 elements | 481.8 | 308.3 | 1.56× faster |
| frombuffer.writable | 1,024 elements | 195.5 | 125.0 | 1.56× faster |
| multiply | 3 elements | 245.9 | 157.2 | 1.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,300.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| power | 3 elements | 257.7 | 163.8 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,050.0 | 1.57× faster |
| var | 1,024 elements | 6,469.5 | 4,108.5 | 1.57× faster |
| copysign | 3 elements | 276.5 | 175.5 | 1.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 820.0 | 520.0 | 1.58× faster |
| round.decimals | 1,024 elements | 2,353.5 | 1,490.0 | 1.58× faster |
| empty like | 3 elements | 208.5 | 132.0 | 1.58× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,800.0 | 1.58× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 600.0 | 1.58× faster |
| pow | 1,024 elements | 7,165.5 | 4,520.4 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| Output reuse: exp | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| Output reuse: maximum | 512 × 3, float64 | 875.0 | 550.0 | 1.59× faster |
| signbit | 1,024 elements | 359.0 | 225.5 | 1.59× faster |
| integer operator.less equal | 1,024 elements, int64 | 434.8 | 273.1 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 810.0 | 1.59× faster |
| integer negative | 1,024 elements, int64 | 351.4 | 220.6 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,490.1 | 4,700.1 | 1.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| random.uniform | 1,024 elements | 5,013.5 | 3,138.0 | 1.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,150.5 | 7,600.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 300.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 500.0 | 1.60× faster |
| Output reuse: minimum | 512 × 3, float64 | 880.0 | 550.0 | 1.60× faster |
| absolute | 1,024 elements | 387.3 | 241.7 | 1.60× faster |
| right shift | 1,024 elements | 538.0 | 335.6 | 1.60× faster |
| iterable | 1,024 elements | 118.0 | 73.5 | 1.61× faster |
| isfinite | 1,024 elements | 383.0 | 238.5 | 1.61× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Array method: all | 1,024 elements | 782.3 | 486.7 | 1.61× faster |
| mod | 1,024 elements | 5,112.8 | 3,180.5 | 1.61× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.7 | 144.1 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 3,280.0 | 1.61× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,900.0 | 1.61× faster |
| integer not equal | 1,024 elements, int64 | 436.1 | 270.7 | 1.61× faster |
| rint | 1,024 elements | 435.0 | 270.0 | 1.61× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.1 | 750.0 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.5 | 9,100.5 | 1.62× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 650.0 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 6,000.5 | 1.62× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 420.0 | 1.62× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.0 | 163.0 | 1.62× faster |
| mod | 3 elements | 252.2 | 155.6 | 1.62× faster |
| not equal | 1,024 elements | 458.4 | 282.7 | 1.62× faster |
| iterable | 3 elements | 120.0 | 74.0 | 1.62× faster |
| 3D vector subtraction | pre-existing rows | 266.3 | 163.9 | 1.62× faster |
| floor | 1,024 elements | 386.4 | 237.8 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| remainder | 1,024 elements | 4,865.1 | 2,987.0 | 1.63× faster |
| add | 3 elements | 257.9 | 158.2 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 545.0 | 1.63× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,949.5 | 6,700.0 | 1.63× faster |
| Array protocol: unpickle | 3 int64 elements | 2,453.3 | 1,501.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,599.5 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| ceil | 1,024 elements | 368.8 | 225.2 | 1.64× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.7 | 162.2 | 1.64× faster |
| expm1 | 3 elements | 245.0 | 149.5 | 1.64× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 305.0 | 1.64× faster |
| Output reuse: round | 512 × 3, float64 | 1,000.0 | 610.0 | 1.64× faster |
| operator.left shift | 1,024 elements | 553.9 | 337.3 | 1.64× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| Output reuse: signbit | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 840.0 | 510.0 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,100.0 | 1.65× faster |
| arcsinh | 3 elements | 255.5 | 155.0 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,000.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 6,000.0 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,000.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,830.0 | 1,710.0 | 1.65× faster |
| sinh | 3 elements | 272.5 | 164.5 | 1.66× faster |
| log1p | 1,024 elements | 5,076.0 | 3,064.0 | 1.66× faster |
| log2 | 1,024 elements | 3,667.0 | 2,213.0 | 1.66× faster |
| integer add | 1,024 elements, int64 | 467.0 | 281.2 | 1.66× faster |
| operator.right shift | 1,024 elements | 571.1 | 343.6 | 1.66× faster |
| arcsin | 3 elements | 246.0 | 148.0 | 1.66× faster |
| arcsinh | 1,024 elements | 7,120.0 | 4,282.0 | 1.66× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.5 | 1.67× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 4,400.0 | 1.67× faster |
| log | 1,024 elements | 3,671.0 | 2,203.5 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 495.3 | 297.2 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.5 | 2,100.0 | 1.67× faster |
| logical and | 1,024 elements | 749.7 | 449.1 | 1.67× faster |
| rint | 3 elements | 250.5 | 150.0 | 1.67× faster |
| copy | 1,024 elements | 509.5 | 305.0 | 1.67× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 514.6 | 307.8 | 1.67× faster |
| log10 | 3 elements | 252.5 | 151.0 | 1.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.5 | 1,700.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,945.1 | 4,140.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| arctan | 3 elements | 256.5 | 152.5 | 1.68× faster |
| log2 | 3 elements | 239.0 | 142.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 285.0 | 1.68× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 920.0 | 1.68× faster |
| fmin.different | 3 elements | 252.0 | 149.5 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| maximum | 1,024 elements | 561.0 | 332.4 | 1.69× faster |
| floor divide | 1,024 elements | 5,030.6 | 2,979.9 | 1.69× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.5 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.2 | 271.6 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,300.0 | 1.70× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Output reuse: log | 512 × 3, float64 | 5,565.1 | 3,280.0 | 1.70× faster |
| negative | 1,024 elements | 370.7 | 218.2 | 1.70× faster |
| exp | 3 elements | 243.0 | 143.0 | 1.70× faster |
| 3D vector addition | pre-existing rows | 264.6 | 155.7 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| log | 3 elements | 242.5 | 142.5 | 1.70× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,297.9 | 762.0 | 1.70× faster |
| Arguments: transpose axes | 8 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| log1p | 3 elements | 253.0 | 148.5 | 1.70× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 440.0 | 1.70× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 170.0 | 1.71× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 5,700.0 | 1.71× faster |
| Output reuse: take | 8 × 3, float64 | 1,130.0 | 660.0 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 530.3 | 309.4 | 1.71× faster |
| prod | 1,024 elements | 2,231.0 | 1,301.5 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| logical xor | 3 elements | 243.7 | 141.9 | 1.72× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 320.0 | 1.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,700.0 | 1.72× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,400.5 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 220.0 | 1.73× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| floor divide | 3 elements | 255.0 | 147.3 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,700.0 | 1.73× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 150.0 | 1.73× faster |
| Output reuse: logical not | 512 × 3, float64 | 980.0 | 565.1 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 470.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,950.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| array split | 1,024 elements | 4,692.0 | 2,681.0 | 1.75× faster |
| signbit | 3 elements | 239.0 | 136.5 | 1.75× faster |
| unravel index | 3 elements | 544.5 | 310.5 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 5,700.0 | 1.75× faster |
| arcsin | 1,024 elements | 4,064.5 | 2,311.5 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: cos | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 6,200.0 | 1.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 1,110.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,650.5 | 6,000.0 | 1.78× faster |
| divide | 3 elements | 236.7 | 133.3 | 1.78× faster |
| integer true divide | 1,024 elements, int64 | 1,195.7 | 673.2 | 1.78× faster |
| integer operator.add | 1,024 elements, int64 | 487.6 | 274.4 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 6,300.0 | 1.78× faster |
| isnan | 3 elements | 244.5 | 137.5 | 1.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,850.3 | 16,215.2 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,132.1 | 2,320.8 | 1.78× faster |
| atleast 2d | 3 elements | 385.5 | 216.5 | 1.78× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 535.1 | 300.0 | 1.78× faster |
| abs | 1,024 elements | 370.4 | 207.6 | 1.78× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,300.1 | 9,130.1 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 5,600.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 6,100.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.5 | 1.79× faster |
| isfinite | 3 elements | 246.0 | 137.5 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| true divide | 3 elements | 237.0 | 132.2 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| arctan2 | 3 elements | 257.6 | 143.6 | 1.79× faster |
| atleast 2d | 1,024 elements | 379.5 | 211.5 | 1.79× faster |
| logical or | 1,024 elements | 772.1 | 430.1 | 1.80× faster |
| isinf | 3 elements | 246.5 | 137.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 6,000.5 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 6,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,000.0 | 1.80× faster |
| integer operator.negative | 1,024 elements, int64 | 376.6 | 209.2 | 1.80× faster |
| floor | 3 elements | 217.9 | 121.0 | 1.80× faster |
| 2D vector subtraction | pre-existing rows | 280.1 | 155.4 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,600.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,550.0 | 1.81× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| bincount | 1,024 elements | 1,331.0 | 735.5 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: abs | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: negative | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D vector addition | pre-existing rows | 280.6 | 154.6 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 6,500.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 6,000.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 645.0 | 355.0 | 1.82× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,300.0 | 1.82× faster |
| interp.periodic | 1,024 elements | 26,324.1 | 14,455.1 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,600.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 2,250.0 | 1.82× faster |
| arange | 3 elements | 283.0 | 155.3 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,950.5 | 6,000.0 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| Array method: astype | 3 elements | 224.6 | 122.7 | 1.83× faster |
| ndim | 1,024 elements | 168.5 | 92.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.5 | 1.83× faster |
| logical not | 1,024 elements | 687.9 | 375.4 | 1.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| integer divide | 1,024 elements, int64 | 1,187.8 | 647.5 | 1.83× faster |
| logical or | 3 elements | 257.5 | 140.3 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,250.5 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.5 | 6,300.0 | 1.84× faster |
| operator.divmod | 3 elements | 569.9 | 309.5 | 1.84× faster |
| integer divmod | 3 elements, int64 | 564.2 | 306.2 | 1.84× faster |
| exp | 1,024 elements | 3,191.5 | 1,730.5 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,450.0 | 6,200.0 | 1.85× faster |
| copy | 3 elements | 321.5 | 174.0 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| diagonal | 1 × 3 | 551.0 | 298.0 | 1.85× faster |
| Output reuse: exp | 512 × 3, float64 | 4,605.0 | 2,490.0 | 1.85× faster |
| Output reuse: sinh | 8 × 3, float64 | 435.0 | 235.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 3,300.0 | 1.85× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,150.5 | 1,700.0 | 1.85× faster |
| frombuffer | 3 elements | 229.0 | 123.5 | 1.85× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.1 | 5,980.1 | 1.85× faster |
| integer operator.remainder | 3 elements, int64 | 264.8 | 142.6 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 5,700.0 | 1.86× faster |
| integer pow | 3 elements, int64 | 242.8 | 130.3 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 3,330.0 | 1.86× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,165.3 | 16,165.2 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,100.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.5 | 6,200.0 | 1.87× faster |
| sin | 3 elements | 219.4 | 117.1 | 1.87× faster |
| greater equal | 3 elements | 248.7 | 132.7 | 1.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,200.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| ndim | 3 elements | 172.5 | 92.0 | 1.88× faster |
| diagonal | 32 × 32 | 559.0 | 298.0 | 1.88× faster |
| ceil | 3 elements | 216.8 | 115.4 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,185.6 | 630.2 | 1.88× faster |
| frombuffer | 1,024 elements | 231.5 | 123.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 6,000.0 | 1.88× faster |
| less | 3 elements | 248.4 | 131.8 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 350.0 | 1.89× faster |
| bitwise not | 3 elements | 216.0 | 114.5 | 1.89× faster |
| bitwise and | 3 elements | 259.9 | 137.5 | 1.89× faster |
| right shift | 3 elements | 241.6 | 127.8 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 280.0 | 1.89× faster |
| bitwise xor | 3 elements | 253.2 | 133.7 | 1.89× faster |
| Output reuse: clip | 512 × 3, float64 | 1,875.0 | 990.0 | 1.89× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 600.0 | 1.90× faster |
| 3D vector component-wise division | pre-existing rows | 259.4 | 136.5 | 1.90× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,600.3 | 15,565.2 | 1.90× faster |
| not equal | 3 elements | 251.5 | 132.0 | 1.91× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,930.1 | 4,160.1 | 1.91× faster |
| split | 1,024 elements | 5,279.0 | 2,769.0 | 1.91× faster |
| Output reuse: remainder | 8 × 3, float64 | 515.0 | 270.0 | 1.91× faster |
| Array method: max | 1,024 elements | 445.3 | 233.4 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,225.0 | 640.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| integer negative | 3 elements, int64 | 212.4 | 110.5 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| logical and | 3 elements | 247.6 | 128.7 | 1.92× faster |
| integer equal | 3 elements, int64 | 243.8 | 126.5 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| cos | 3 elements | 219.5 | 113.6 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| hypot | 3 elements | 249.6 | 129.1 | 1.93× faster |
| cos | 1,024 elements | 4,220.1 | 2,181.2 | 1.93× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,550.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| column stack | 1,024 elements | 1,765.5 | 910.0 | 1.94× faster |
| normalize | 1,024 elements | 1,935.7 | 997.6 | 1.94× faster |
| integer absolute | 3 elements, int64 | 215.6 | 111.0 | 1.94× faster |
| invert | 3 elements | 216.0 | 111.2 | 1.94× faster |
| tan | 3 elements | 220.6 | 113.4 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| integer floor divide | 3 elements, int64 | 255.6 | 131.0 | 1.95× faster |
| integer not equal | 3 elements, int64 | 257.8 | 132.1 | 1.95× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,815.3 | 14,760.1 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 248.0 | 127.0 | 1.95× faster |
| integer less equal | 3 elements, int64 | 244.3 | 125.1 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.5 | 7,700.0 | 1.96× faster |
| array split | 3 elements | 4,079.0 | 2,079.0 | 1.96× faster |
| bitwise or | 3 elements | 250.7 | 127.7 | 1.96× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,000.5 | 5,600.0 | 1.96× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 920.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 6,350.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 6,400.0 | 1.97× faster |
| integer positive | 3 elements, int64 | 224.2 | 113.7 | 1.97× faster |
| integer less | 3 elements, int64 | 259.9 | 131.8 | 1.97× faster |
| integer greater equal | 3 elements, int64 | 247.7 | 125.6 | 1.97× faster |
| greater | 3 elements | 248.3 | 125.7 | 1.98× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 450.0 | 1.98× faster |
| left shift | 3 elements | 252.7 | 127.4 | 1.98× faster |
| bitwise invert | 1,024 elements | 446.3 | 224.8 | 1.99× faster |
| positive | 3 elements | 225.3 | 113.4 | 1.99× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,510.0 | 760.0 | 1.99× faster |
| logical not | 3 elements | 217.6 | 109.4 | 1.99× faster |
| sqrt | 3 elements | 223.1 | 112.0 | 1.99× faster |
| integer abs | 1,024 elements, int64 | 430.8 | 216.2 | 1.99× faster |
| integer positive | 1,024 elements, int64 | 434.5 | 217.8 | 1.99× faster |
| integer power | 3 elements, int64 | 247.2 | 123.9 | 2.00× faster |
| less equal | 3 elements | 250.2 | 125.4 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 390.5 | 195.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 5,800.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 6,000.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,200.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| maximum | 3 elements | 264.8 | 132.4 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 215.0 | 2.00× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 270.0 | 2.00× faster |
| integer multiply | 3 elements, int64 | 241.3 | 120.0 | 2.01× faster |
| integer operator.greater equal | 3 elements, int64 | 266.5 | 132.5 | 2.01× faster |
| sign | 3 elements | 230.1 | 114.4 | 2.01× faster |
| bitwise invert | 3 elements | 221.9 | 110.3 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 6,100.5 | 2.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,300.0 | 2.02× faster |
| copysign | 1,024 elements | 762.5 | 377.5 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,450.0 | 6,150.5 | 2.02× faster |
| integer abs | 3 elements, int64 | 213.2 | 105.3 | 2.02× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 720.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 6,000.0 | 2.03× faster |
| Array method: min | 1,024 elements | 444.3 | 218.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 5,800.0 | 2.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,600.5 | 5,700.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,400.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 3,768.6 | 1,850.8 | 2.04× faster |
| integer greater | 3 elements, int64 | 257.0 | 126.2 | 2.04× faster |
| integer add | 3 elements, int64 | 242.8 | 119.2 | 2.04× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 260.0 | 2.04× faster |
| arccos | 3 elements | 230.8 | 113.1 | 2.04× faster |
| integer operator.positive | 1,024 elements, int64 | 457.4 | 223.9 | 2.04× faster |
| equal | 3 elements | 259.6 | 127.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,101.0 | 2.05× faster |
| integer operator.negative | 3 elements, int64 | 233.9 | 114.1 | 2.05× faster |
| minimum | 3 elements | 257.8 | 125.7 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,425.3 | 14,820.2 | 2.05× faster |
| invert | 1,024 elements | 444.1 | 216.2 | 2.05× faster |
| integer subtract | 3 elements, int64 | 247.6 | 120.5 | 2.05× faster |
| 2D vector component-wise division | pre-existing rows | 277.0 | 134.6 | 2.06× faster |
| integer remainder | 3 elements, int64 | 247.4 | 120.1 | 2.06× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,455.0 | 1,190.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,550.0 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 446.7 | 216.3 | 2.07× faster |
| tan | 1,024 elements | 4,602.5 | 2,226.4 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,450.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| integer operator.invert | 1,024 elements, int64 | 464.2 | 222.4 | 2.09× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.6 | 136.3 | 2.09× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.4 | 129.4 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,500.0 | 2.09× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| split | 3 elements | 4,719.0 | 2,251.0 | 2.10× faster |
| bitwise not | 1,024 elements | 469.1 | 223.7 | 2.10× faster |
| Arguments: unique options | 512 elements | 16,590.1 | 7,900.1 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| operator.xor | 3 elements | 264.6 | 126.0 | 2.10× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 290.0 | 2.10× faster |
| size | 1,024 elements | 208.5 | 99.0 | 2.11× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,400.0 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,400.0 | 2.11× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.5 | 1,400.0 | 2.11× faster |
| integer operator.equal | 3 elements, int64 | 266.5 | 126.4 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| integer mod | 3 elements, int64 | 254.4 | 120.5 | 2.11× faster |
| integer operator.less | 3 elements, int64 | 265.9 | 125.9 | 2.11× faster |
| 3D vector absolute value | pre-existing rows | 216.1 | 102.3 | 2.11× faster |
| operator.floordiv | 3 elements | 275.2 | 130.1 | 2.12× faster |
| integer minimum | 3 elements, int64 | 255.9 | 120.9 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| abs | 3 elements | 216.9 | 102.4 | 2.12× faster |
| negative | 3 elements | 229.4 | 108.2 | 2.12× faster |
| isscalar | 3 elements | 564.0 | 266.0 | 2.12× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,700.5 | 2.12× faster |
| operator.right shift | 3 elements | 265.8 | 125.2 | 2.12× faster |
| integer operator.greater | 3 elements, int64 | 264.0 | 124.3 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 850.0 | 400.0 | 2.12× faster |
| Output reuse: take | 512 × 3, float64 | 2,170.0 | 1,020.0 | 2.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,395.3 | 14,750.1 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,600.0 | 2.13× faster |
| 2D vector absolute value | pre-existing rows | 216.4 | 101.5 | 2.13× faster |
| size | 3 elements | 208.0 | 97.5 | 2.13× faster |
| operator.left shift | 3 elements | 287.2 | 134.6 | 2.13× faster |
| absolute | 3 elements | 218.4 | 102.3 | 2.13× faster |
| isscalar | 1,024 elements | 558.5 | 261.5 | 2.14× faster |
| integer operator.less equal | 3 elements, int64 | 265.7 | 124.4 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.1 | 2,720.0 | 2.14× faster |
| integer maximum | 3 elements, int64 | 253.3 | 118.1 | 2.14× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,100.2 | 7,965.1 | 2.15× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 280.0 | 130.1 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,290.0 | 2.16× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 385.0 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.5 | 600.0 | 2.17× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,610.0 | 5,355.1 | 2.17× faster |
| integer operator.invert | 3 elements, int64 | 240.3 | 110.8 | 2.17× faster |
| round.decimals | 3 elements | 1,682.5 | 775.5 | 2.17× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 230.0 | 2.17× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.5 | 1,400.0 | 2.18× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 380.0 | 2.18× faster |
| integer operator.not equal | 3 elements, int64 | 278.5 | 127.5 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| column stack | 3 elements | 1,193.0 | 545.5 | 2.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.1 | 3,455.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 4,700.0 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,200.0 | 2.19× faster |
| integer operator.positive | 3 elements, int64 | 230.1 | 104.8 | 2.20× faster |
| 2D vector unary plus | pre-existing rows | 235.2 | 107.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 340.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 4,300.0 | 2.21× faster |
| diag | 32 elements | 1,015.5 | 459.5 | 2.21× faster |
| expm1 | 1,024 elements | 4,363.0 | 1,973.5 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 3,300.0 | 2.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,650.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| vstack | 1,024 elements | 1,739.0 | 784.5 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,500.5 | 2.22× faster |
| Output reuse: maximum | 8 × 3, float64 | 445.0 | 200.0 | 2.23× faster |
| integer operator.multiply | 3 elements, int64 | 263.7 | 118.3 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,300.0 | 2.23× faster |
| arccos | 1,024 elements | 4,268.9 | 1,912.1 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,140.0 | 510.0 | 2.24× faster |
| integer operator.absolute | 1,024 elements, int64 | 456.7 | 203.6 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 6,000.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| in-place bitwise xor | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| searchsorted | 1,024 elements | 9,767.6 | 4,320.0 | 2.26× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,500.0 | 2.27× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 450.0 | 2.27× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| integer operator.add | 3 elements, int64 | 266.5 | 117.4 | 2.27× faster |
| full | 1,024 elements | 715.5 | 315.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,550.0 | 4,200.0 | 2.27× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,160.0 | 510.0 | 2.27× faster |
| 2D vector negation | pre-existing rows | 235.3 | 103.3 | 2.28× faster |
| integer operator.absolute | 3 elements, int64 | 247.3 | 108.3 | 2.28× faster |
| Arguments: index range | 512 × 3, float64 | 17,140.1 | 7,505.1 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 4,200.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,600.0 | 700.0 | 2.29× faster |
| nonzero | 3 elements | 447.0 | 195.5 | 2.29× faster |
| unravel index | 1,024 elements | 1,911.0 | 834.0 | 2.29× faster |
| 3D vector negation | pre-existing rows | 234.0 | 102.1 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,800.1 | 2,530.1 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 500.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| integer operator.subtract | 3 elements, int64 | 271.3 | 117.3 | 2.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| repeat | 1,024 elements | 1,991.0 | 856.0 | 2.33× faster |
| 3D vector unary plus | pre-existing rows | 245.1 | 105.1 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 5,100.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,690.1 | 3,290.0 | 2.34× faster |
| around.decimals | 3 elements | 1,687.5 | 719.5 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.5 | 1,000.0 | 2.35× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,105.0 | 470.0 | 2.35× faster |
| full like | 1,024 elements | 877.0 | 372.5 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,950.0 | 2.36× faster |
| log10 | 1,024 elements | 5,282.5 | 2,236.0 | 2.36× faster |
| vstack | 3 elements | 1,251.5 | 529.0 | 2.37× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,500.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 950.0 | 2.37× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 950.5 | 400.0 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,815.0 | 2,860.0 | 2.38× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 465.0 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| eye | 32 × 32 | 1,077.0 | 449.5 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| result type | 1,024 elements | 164.8 | 68.5 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 1,100.0 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,375.1 | 985.0 | 2.41× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 460.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,800.0 | 5,300.0 | 2.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| Output reuse: stack | 512 × 3, float64 | 5,020.0 | 2,070.0 | 2.43× faster |
| result type | 3 elements | 166.0 | 68.4 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 7,000.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 5,100.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,025.0 | 830.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.5 | 5,000.0 | 2.44× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 5,200.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.5 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,900.0 | 2.45× faster |
| diag | 3 elements | 825.0 | 336.5 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.5 | 5,300.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: unique equal nan | 512 elements | 6,950.0 | 2,830.0 | 2.46× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,130.0 | 460.0 | 2.46× faster |
| Array method: max | 3 elements | 355.0 | 143.7 | 2.47× faster |
| Output reuse: not equal | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| Output reuse: less equal | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,050.0 | 2.48× faster |
| eye | 2 × 2 | 757.0 | 305.5 | 2.48× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,800.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,449.5 | 3,000.0 | 2.48× faster |
| array equal | 1,024 elements | 1,116.5 | 447.0 | 2.50× faster |
| Array method: prod | 3 elements | 463.5 | 185.5 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| ones | 1,024 elements | 783.8 | 313.2 | 2.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,090.0 | 430.0 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,755.0 | 1,480.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,450.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Array method: min | 3 elements | 358.4 | 140.2 | 2.56× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,320.0 | 515.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,155.1 | 1,620.1 | 2.56× faster |
| sort | 3 elements, non-monotonic | 603.0 | 235.0 | 2.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,925.0 | 750.0 | 2.57× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,390.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| array equiv | 1,024 elements | 1,389.0 | 539.5 | 2.57× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 465.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| bool | scalar 3 | 193.5 | 74.5 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.0 | 600.0 | 2.60× faster |
| sinh | 1,024 elements | 6,820.5 | 2,622.5 | 2.60× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 610.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,150.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 287.5 | 109.5 | 2.63× faster |
| shape | 3 elements | 192.0 | 73.0 | 2.63× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 300.0 | 2.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| sin | 1,024 elements | 4,201.5 | 1,592.8 | 2.64× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,299.5 | 3,900.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 382.0 | 144.1 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| transpose | 1 × 3 | 322.5 | 121.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| random.rand | 3 elements | 461.0 | 172.5 | 2.67× faster |
| bool | scalar 1,024 | 200.5 | 75.0 | 2.67× faster |
| shape | 1,024 elements | 194.5 | 72.5 | 2.68× faster |
| reshape | 1,024 elements | 549.0 | 204.0 | 2.69× faster |
| sin out | 512 elements | 2,240.0 | 830.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 800.0 | 2.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| array equiv | 3 elements | 1,052.0 | 387.5 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 699.5 | 2.72× faster |
| Array method: any | 3 elements | 777.5 | 284.5 | 2.73× faster |
| Output reuse: sin | 512 × 3, float64 | 6,160.0 | 2,250.0 | 2.74× faster |
| arctan2 | 1,024 elements | 8,400.8 | 3,058.3 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,845.0 | 670.0 | 2.75× faster |
| diff | 1,024 elements | 1,747.0 | 634.0 | 2.76× faster |
| transpose | 16 × 64 | 333.0 | 120.5 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 5,500.0 | 2.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 820.0 | 2.77× faster |
| divmod | 3 elements | 552.7 | 199.4 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.5 | 5,500.0 | 2.78× faster |
| nonzero | 1,024 elements | 2,460.0 | 884.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 660.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,900.0 | 5,700.0 | 2.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 6,200.0 | 2.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 780.0 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 770.0 | 275.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,400.0 | 2.81× faster |
| outer | 1,024 elements | 6,510.5 | 2,312.5 | 2.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 1,400.0 | 2.82× faster |
| squared distance | 1,024 elements | 1,232.4 | 435.2 | 2.83× faster |
| count nonzero | 3 elements | 229.5 | 81.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 5,250.0 | 2.84× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 500.0 | 2.84× faster |
| positive | 1,024 elements | 638.5 | 224.4 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 5,200.0 | 2.85× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,185.0 | 1,470.0 | 2.85× faster |
| Output reuse: positive | 512 × 3, float64 | 870.1 | 305.0 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,700.5 | 5,500.5 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,850.5 | 5,550.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 699.5 | 2.86× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,260.1 | 3,580.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| array equal | 3 elements | 857.5 | 293.5 | 2.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,600.0 | 2,600.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| stack | 1,024 elements | 1,826.6 | 624.1 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.5 | 700.0 | 2.93× faster |
| identity | 32 × 32 | 1,396.5 | 476.5 | 2.93× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 290.0 | 2.93× faster |
| random.randint | 1,024 elements | 9,261.5 | 3,151.5 | 2.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.0 | 760.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| Array method: sum | 1,024 elements | 501.4 | 169.2 | 2.96× faster |
| trace | 32 × 32 | 790.0 | 266.5 | 2.96× faster |
| reshape | 3 elements | 565.5 | 190.5 | 2.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,150.0 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,300.0 | 2.98× faster |
| nanmax | 1,024 elements, finite/NaN | 1,937.5 | 650.0 | 2.98× faster |
| nanmin | 1,024 elements, finite/NaN | 1,937.0 | 646.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.5 | 650.0 | 3.00× faster |
| Arguments: interp period | 512 elements | 9,625.1 | 3,200.0 | 3.01× faster |
| ravel multi index | 3 elements | 672.0 | 223.0 | 3.01× faster |
| all | 1,024 elements | 1,336.2 | 443.1 | 3.02× faster |
| Output reuse: stack | 8 × 3, float64 | 1,780.0 | 590.0 | 3.02× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,334.2 | 7,066.9 | 3.02× faster |
| flatnonzero | 1,024 elements | 2,891.0 | 954.5 | 3.03× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 280.0 | 3.04× faster |
| isneginf | 1,024 elements | 1,178.0 | 386.5 | 3.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.5 | 900.0 | 3.06× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,900.0 | 620.0 | 3.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 280.0 | 3.07× faster |
| intp | scalar 3 | 227.5 | 74.0 | 3.07× faster |
| int64 | scalar 3 | 226.0 | 73.5 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| trace | 1 × 3 | 789.0 | 256.0 | 3.08× faster |
| fliplr | 1,024 elements | 294.5 | 95.5 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| Array protocol: iter | 1,024 int64 elements | 21,602.7 | 6,971.1 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,770.0 | 570.0 | 3.11× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 190.0 | 3.11× faster |
| int64 | scalar 1,024 | 227.5 | 73.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,120.0 | 680.0 | 3.12× faster |
| intp | scalar 1,024 | 232.0 | 74.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 431.5 | 137.5 | 3.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 585.1 | 3.14× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,620.0 | 515.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,150.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,400.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.5 | 600.0 | 3.17× faster |
| ones like | 1,024 elements | 1,048.0 | 330.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 850.0 | 3.18× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 1,030.0 | 3.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,350.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 488.8 | 153.2 | 3.19× faster |
| frombuffer.offset | 3 elements | 441.0 | 138.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| cumprod | 1,024 elements | 4,521.8 | 1,410.7 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,220.0 | 380.0 | 3.21× faster |
| Output reuse: sum | 512 × 3, float64 | 5,460.1 | 1,700.0 | 3.21× faster |
| flatnonzero | 3 elements | 831.5 | 258.5 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| Array protocol: iter | 3 int64 elements | 449.8 | 139.6 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,140.1 | 4,990.0 | 3.23× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 521.9 | 160.8 | 3.25× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 650.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.5 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,300.0 | 3.26× faster |
| Arguments: index range | 8 × 3, float64 | 1,500.0 | 460.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 17,632.2 | 5,399.8 | 3.27× faster |
| broadcast arrays | 1,024 elements | 975.0 | 298.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| Array method: any | 1,024 elements | 928.0 | 283.5 | 3.27× faster |
| broadcast arrays | 3 elements | 974.0 | 297.0 | 3.28× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,250.0 | 3.28× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 505.8 | 154.2 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 505.2 | 153.6 | 3.29× faster |
| stack | 3 elements | 1,295.0 | 393.7 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 505.9 | 152.9 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 615.0 | 3.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,885.1 | 4,755.0 | 3.34× faster |
| Array method: sum | 3 elements | 352.2 | 105.4 | 3.34× faster |
| argmax | 1,024 elements | 1,107.0 | 331.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D vector addition | indexed row, tuple as left operand | 511.5 | 152.6 | 3.35× faster |
| 2D vector addition | indexed row, tuple as right operand | 506.4 | 151.0 | 3.35× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 517.3 | 154.2 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,250.0 | 3.36× faster |
| identity | 2 × 2 | 1,110.0 | 330.0 | 3.36× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.5 | 151.1 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| diff | 3 elements | 1,464.0 | 434.5 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.7 | 151.5 | 3.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,360.2 | 3,950.0 | 3.38× faster |
| deg2rad | 1,024 elements | 1,178.6 | 348.4 | 3.38× faster |
| Output reuse: std | 512 × 3, float64 | 16,750.1 | 4,950.1 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,049.5 | 900.0 | 3.39× faster |
| 3D vector addition | indexed row, tuple as left operand | 523.2 | 154.1 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.1 | 630.0 | 3.40× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| linspace: dtype=int64 | 512 samples | 3,935.1 | 1,150.0 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,850.0 | 2,000.0 | 3.43× faster |
| moveaxis | 1 × 3 | 2,141.0 | 623.5 | 3.43× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 414.1 | 120.5 | 3.44× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 320.0 | 3.44× faster |
| meshgrid | two 32-element vectors | 8,384.5 | 2,436.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.1 | 1,630.0 | 3.45× faster |
| full like | 3 elements | 626.0 | 181.5 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 549.5 | 3.46× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,215.0 | 640.0 | 3.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,300.0 | 3.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.2 | 151.9 | 3.47× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,805.1 | 520.0 | 3.47× faster |
| radians | 1,024 elements | 1,184.5 | 341.2 | 3.47× faster |
| 3D vector addition | indexed row, tuple as right operand | 526.1 | 151.5 | 3.47× faster |
| rad2deg | 1,024 elements | 1,240.6 | 356.4 | 3.48× faster |
| 2D vector subtraction | existing row, tuple as left operand | 424.1 | 121.8 | 3.48× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 528.6 | 151.6 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 220.0 | 3.50× faster |
| degrees | 1,024 elements | 1,179.5 | 336.5 | 3.51× faster |
| Arguments: std correction | 512 × 3, float64 | 16,700.1 | 4,740.0 | 3.52× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 210.0 | 3.52× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,815.0 | 515.0 | 3.52× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 522.4 | 148.2 | 3.52× faster |
| 3D vector subtraction | existing row, tuple as right operand | 444.1 | 125.1 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 431.0 | 121.1 | 3.56× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 795.0 | 3.56× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 426.2 | 119.5 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 430.4 | 120.5 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 523.4 | 146.4 | 3.58× faster |
| hstack | 1,024 elements | 1,372.4 | 382.6 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| distance | 1,024 elements | 1,810.2 | 504.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 575.0 | 3.60× faster |
| vecdot | 3 elements | 423.5 | 117.5 | 3.60× faster |
| take | 3 elements | 731.0 | 202.5 | 3.61× faster |
| where | 3 elements | 521.1 | 144.3 | 3.61× faster |
| 2D vector addition | existing row, tuple as left operand | 435.5 | 120.4 | 3.62× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,230.0 | 340.0 | 3.62× faster |
| 2D vector addition | existing row, tuple as right operand | 428.7 | 118.0 | 3.63× faster |
| rollaxis | 1 × 3 | 505.0 | 139.0 | 3.63× faster |
| full | 3 elements | 476.0 | 131.0 | 3.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| 2D vector subtraction | existing row, tuple as right operand | 432.2 | 118.5 | 3.65× faster |
| 3D vector addition | existing row, tuple as left operand | 444.1 | 121.3 | 3.66× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,135.0 | 310.0 | 3.66× faster |
| linspace: retstep=True | 512 samples | 3,040.0 | 830.1 | 3.66× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,230.1 | 3,330.0 | 3.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,050.0 | 1,100.0 | 3.68× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 448.8 | 121.6 | 3.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| matmul | 3 elements | 489.3 | 132.0 | 3.71× faster |
| linspace: dtype=bool | 512 samples | 3,610.0 | 970.0 | 3.72× faster |
| where | 1,024 elements | 1,120.6 | 299.4 | 3.74× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.1 | 1,350.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 3D vector addition | existing row, tuple as right operand | 446.7 | 119.0 | 3.75× faster |
| 3D vector subtraction | existing row, tuple as left operand | 461.2 | 122.6 | 3.76× faster |
| around | 1,024 elements | 972.5 | 258.5 | 3.76× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 780.0 | 3.77× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 220.0 | 3.77× faster |
| rollaxis | 16 × 64 | 530.5 | 140.5 | 3.78× faster |
| ix  | 1,024 elements | 1,655.6 | 437.5 | 3.78× faster |
| isposinf | 1,024 elements | 1,464.5 | 386.0 | 3.79× faster |
| Output reuse: argmax | 8 × 3, float64 | 835.0 | 220.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| broadcast shapes | 1,024 elements | 936.0 | 246.0 | 3.80× faster |
| integer divide | 3 elements, int64 | 515.8 | 135.1 | 3.82× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| integer operator.true divide | 3 elements, int64 | 553.4 | 144.2 | 3.84× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 550.0 | 3.85× faster |
| integer true divide | 3 elements, int64 | 520.1 | 134.9 | 3.86× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 444.8 | 115.1 | 3.86× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,740.0 | 450.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 449.3 | 115.8 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,400.0 | 360.0 | 3.89× faster |
| ix  | 3 elements | 1,645.4 | 422.9 | 3.89× faster |
| repeat | 3 elements | 680.5 | 174.5 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.5 | 500.0 | 3.90× faster |
| broadcast shapes | 3 elements | 965.5 | 247.0 | 3.91× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 455.0 | 3.91× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,410.0 | 360.0 | 3.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 469.5 | 119.6 | 3.93× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 450.0 | 3.93× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,320.0 | 1,350.1 | 3.94× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,010.0 | 1,270.0 | 3.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.0 | 565.0 | 3.95× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 200.0 | 3.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,780.0 | 450.0 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,000.0 | 3.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 200.0 | 4.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 750.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.1 | 370.0 | 4.00× faster |
| Output reuse: mean | 512 × 3, float64 | 6,860.1 | 1,705.0 | 4.02× faster |
| Array method: all | 3 elements | 618.6 | 153.1 | 4.04× faster |
| moveaxis | 16 × 64 | 2,406.0 | 595.0 | 4.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,140.0 | 1,270.0 | 4.05× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 200.0 | 4.05× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,010.0 | 1,730.0 | 4.05× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 3,000.5 | 4.07× faster |
| fliplr | 3 elements | 386.5 | 95.0 | 4.07× faster |
| clip | 1,024 elements | 1,619.6 | 394.9 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,490.0 | 2,310.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| integer operator.matmul | 3 elements, int64 | 483.1 | 117.5 | 4.11× faster |
| matmul | 1,024 elements | 898.5 | 218.2 | 4.12× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 230.0 | 4.13× faster |
| expand dims | 3 elements | 1,264.5 | 304.5 | 4.15× faster |
| round | 1,024 elements | 900.8 | 216.2 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.1 | 360.0 | 4.17× faster |
| broadcast to | 3 elements | 1,697.5 | 406.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| cumsum | 1,024 elements | 4,459.5 | 1,065.0 | 4.19× faster |
| zeros like: dtype=int | 512 elements | 965.1 | 230.1 | 4.19× faster |
| expand dims | 1,024 elements | 1,271.0 | 302.5 | 4.20× faster |
| linspace: endpoint=False | 512 samples | 2,820.0 | 670.0 | 4.21× faster |
| ptp | 1,024 elements | 1,593.5 | 377.5 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 850.0 | 4.24× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,370.0 | 1,030.0 | 4.24× faster |
| interp.unordered | 3 elements | 629.5 | 148.0 | 4.25× faster |
| 2D vector cross product | pre-existing rows | 327.8 | 76.7 | 4.27× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 400.0 | 4.28× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 420.0 | 4.29× faster |
| broadcast to | 1,024 elements | 1,729.0 | 400.5 | 4.32× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,235.3 | 6,060.1 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| argwhere | 1,024 elements | 3,535.4 | 812.7 | 4.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,495.1 | 3,560.0 | 4.35× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,285.1 | 750.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,975.0 | 905.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| operator.matmul | 3 elements | 458.5 | 104.0 | 4.41× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,750.0 | 850.0 | 4.41× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,065.0 | 920.0 | 4.42× faster |
| Output reuse: amax | 512 × 3, float64 | 8,930.0 | 2,000.0 | 4.46× faster |
| interp | 3 elements | 653.0 | 145.5 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,149.5 | 700.0 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,680.1 | 1,040.0 | 4.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,015.3 | 5,985.0 | 4.51× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 560.0 | 4.55× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,360.1 | 3,360.1 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,475.0 | 760.0 | 4.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.0 | 380.0 | 4.58× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,885.0 | 1,050.0 | 4.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 500.0 | 4.66× faster |
| meshgrid | two 3-element vectors | 7,919.5 | 1,694.0 | 4.68× faster |
| Output reuse: var | 512 × 3, float64 | 16,710.1 | 3,570.0 | 4.68× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,750.0 | 800.0 | 4.69× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 490.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 3D vector dot product | pre-existing rows | 350.7 | 73.6 | 4.76× faster |
| Arguments: var correction | 512 × 3, float64 | 16,165.1 | 3,390.0 | 4.77× faster |
| operator.matmul | 1,024 elements | 913.5 | 191.5 | 4.77× faster |
| Output reuse: prod | 512 × 3, float64 | 4,545.0 | 950.0 | 4.78× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,005.0 | 210.0 | 4.79× faster |
| dot | 3 elements | 373.7 | 78.0 | 4.79× faster |
| 2D vector dot product | pre-existing rows | 354.3 | 72.8 | 4.87× faster |
| Output reuse: isneginf | 8 × 3, float64 | 830.0 | 170.0 | 4.88× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 210.0 | 4.90× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,030.1 | 210.0 | 4.91× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 360.0 | 4.92× faster |
| array | 1,024 elements | 18,664.9 | 3,771.2 | 4.95× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,475.1 | 500.0 | 4.95× faster |
| std | 1,024 elements | 6,571.0 | 1,301.5 | 5.05× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,775.0 | 350.0 | 5.07× faster |
| dot | 1,024 elements | 852.6 | 166.3 | 5.13× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,030.0 | 200.0 | 5.15× faster |
| ones | 3 elements | 543.7 | 105.5 | 5.15× faster |
| inner | 3 elements | 500.0 | 97.0 | 5.15× faster |
| inner | 1,024 elements | 968.5 | 187.5 | 5.17× faster |
| Array method: mean | 1,024 elements | 1,714.5 | 331.5 | 5.17× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,055.0 | 590.0 | 5.18× faster |
| amin | 1,024 elements | 1,014.2 | 195.4 | 5.19× faster |
| around | 3 elements | 761.0 | 145.5 | 5.23× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 450.0 | 5.24× faster |
| Array method: mean | 3 elements | 1,461.0 | 277.0 | 5.27× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,235.1 | 1,370.0 | 5.28× faster |
| squared length | 1,024 elements | 812.9 | 153.8 | 5.29× faster |
| ravel multi index | 1,024 elements | 3,984.0 | 741.5 | 5.37× faster |
| hstack | 3 elements | 915.5 | 170.3 | 5.38× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,990.0 | 370.0 | 5.38× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,585.0 | 480.0 | 5.39× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 315.0 | 5.40× faster |
| squared length | 3 elements | 378.1 | 69.7 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D vector squared length | pre-existing rows | 376.5 | 69.3 | 5.43× faster |
| determinant | 32 × 32 | 6,450.3 | 1,175.5 | 5.49× faster |
| zeros like | 1,024 elements | 917.7 | 166.7 | 5.51× faster |
| 3D vector squared length | pre-existing rows | 382.7 | 69.4 | 5.51× faster |
| diagflat | 32 elements | 2,886.5 | 519.5 | 5.56× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,900.0 | 340.0 | 5.59× faster |
| searchsorted | 3 elements | 677.0 | 121.0 | 5.60× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,520.0 | 1,700.0 | 5.60× faster |
| outer | 3 elements | 1,093.0 | 195.0 | 5.61× faster |
| ones like | 3 elements | 782.0 | 139.5 | 5.61× faster |
| amax | 1,024 elements | 1,029.3 | 183.0 | 5.62× faster |
| argmin | 1,024 elements | 1,147.5 | 204.0 | 5.62× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,380.0 | 245.0 | 5.63× faster |
| linalg.det | 32 × 32 | 6,748.4 | 1,189.7 | 5.67× faster |
| random.uniform | 3 elements | 1,224.0 | 212.5 | 5.76× faster |
| Output reuse: amax | 8 × 3, float64 | 1,385.0 | 240.0 | 5.77× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 220.0 | 5.77× faster |
| unique: return index | 8 elements | 2,775.0 | 480.0 | 5.78× faster |
| Output reuse: sum | 8 × 3, float64 | 1,335.1 | 230.0 | 5.80× faster |
| Array protocol: contains | 1,024 int64 elements | 1,186.2 | 202.8 | 5.85× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| isclose | 1,024 elements | 11,249.6 | 1,896.5 | 5.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,330.1 | 1,740.0 | 5.94× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,465.0 | 920.0 | 5.94× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,035.1 | 1,680.0 | 5.97× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,060.1 | 1,680.0 | 5.99× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| Output reuse: amin | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 220.0 | 6.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,855.1 | 470.1 | 6.07× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,750.0 | 450.0 | 6.11× faster |
| isneginf | 3 elements | 847.5 | 138.0 | 6.14× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,890.0 | 470.0 | 6.15× faster |
| diagflat | 3 elements | 2,474.0 | 401.0 | 6.17× faster |
| linspace: dtype=int64 | 8 samples | 3,280.0 | 530.0 | 6.19× faster |
| tile | 1,024 elements | 2,488.5 | 401.5 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,210.0 | 840.0 | 6.20× faster |
| argsort | 3 elements, non-monotonic | 990.0 | 159.0 | 6.23× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,830.0 | 1,250.0 | 6.26× faster |
| sum | 1,024 elements | 1,111.6 | 177.4 | 6.27× faster |
| linspace | 1,024 elements | 3,314.4 | 528.9 | 6.27× faster |
| argmax | 3 elements | 831.5 | 132.5 | 6.28× faster |
| argmin | 3 elements | 844.5 | 133.5 | 6.33× faster |
| round | 3 elements | 673.7 | 106.4 | 6.33× faster |
| Output reuse: amin | 512 × 3, float64 | 8,950.1 | 1,410.0 | 6.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| indices | 2 × 2 | 1,758.5 | 270.5 | 6.50× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,045.0 | 160.0 | 6.53× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 420.0 | 6.55× faster |
| cumsum | 3 elements | 1,036.0 | 155.0 | 6.68× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 430.0 | 6.70× faster |
| zeros like | 3 elements | 687.5 | 101.5 | 6.77× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 190.0 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| linspace: dtype=bool | 8 samples | 3,080.1 | 450.0 | 6.84× faster |
| ptp | 3 elements | 1,385.0 | 201.0 | 6.89× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 1,050.0 | 7.05× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,410.0 | 200.0 | 7.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,050.5 | 1,000.0 | 7.05× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,810.0 | 250.0 | 7.24× faster |
| allclose | 1,024 elements | 12,895.1 | 1,774.5 | 7.27× faster |
| any | 3 elements | 1,236.5 | 169.5 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| linspace: retstep=True | 8 samples | 2,640.0 | 360.0 | 7.33× faster |
| nansum | 1,024 elements, finite/NaN | 4,510.5 | 614.0 | 7.35× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,400.0 | 190.0 | 7.37× faster |
| linspace: endpoint=False | 8 samples | 2,435.0 | 330.0 | 7.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| interp.periodic | 3 elements | 6,005.5 | 811.5 | 7.40× faster |
| isposinf | 3 elements | 1,024.5 | 136.5 | 7.51× faster |
| Arguments: interp period | 8 elements | 6,165.0 | 820.0 | 7.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 900.0 | 7.56× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,830.0 | 240.0 | 7.62× faster |
| prod | 3 elements | 974.5 | 126.0 | 7.73× faster |
| 2D vector squared distance | pre-existing rows | 602.0 | 76.9 | 7.83× faster |
| cumprod | 3 elements | 941.0 | 119.4 | 7.88× faster |
| fabs | 1,024 elements | 2,182.0 | 276.0 | 7.91× faster |
| 3D vector squared distance | pre-existing rows | 603.9 | 76.3 | 7.91× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,839.9 | 230.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| any | 1,024 elements | 1,368.5 | 167.5 | 8.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,315.3 | 3,440.1 | 8.23× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 29,895.3 | 3,625.0 | 8.25× faster |
| squared distance | 3 elements | 604.0 | 72.4 | 8.34× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,700.5 | 800.0 | 8.38× faster |
| roll | 1,024 elements | 4,561.5 | 544.5 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,750.0 | 800.0 | 8.44× faster |
| mean | 1,024 elements | 1,868.0 | 220.0 | 8.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 750.0 | 8.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,115.4 | 3,410.0 | 8.54× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 29,200.3 | 3,410.0 | 8.56× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,775.3 | 3,460.0 | 8.61× faster |
| clip | 3 elements | 1,322.7 | 153.5 | 8.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,815.0 | 210.0 | 8.64× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,945.3 | 3,460.1 | 8.65× faster |
| interp.unordered | 1,024 elements | 47,557.8 | 5,485.0 | 8.67× faster |
| amax | 3 elements | 911.1 | 104.8 | 8.69× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,920.0 | 220.0 | 8.73× faster |
| cross | 1,024 × 3 | 16,973.1 | 1,941.8 | 8.74× faster |
| amin | 3 elements | 908.4 | 103.7 | 8.76× faster |
| sum | 3 elements | 936.4 | 105.2 | 8.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 30,670.4 | 3,440.0 | 8.92× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 2D vector length (norm) | pre-existing rows | 749.8 | 83.3 | 9.00× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,910.3 | 3,430.0 | 9.01× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| linalg.norm | 3 elements | 737.8 | 80.2 | 9.20× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 250.0 | 9.28× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,505.1 | 890.0 | 9.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 170.0 | 9.65× faster |
| 3D vector length (norm) | pre-existing rows | 789.2 | 81.1 | 9.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 650.0 | 9.77× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 240.0 | 9.83× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,640.6 | 2,091.5 | 9.87× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 700.0 | 9.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.5 | 600.0 | 10.00× faster |
| 2D vector distance | pre-existing rows | 1,036.0 | 103.5 | 10.01× faster |
| 3D vector distance | pre-existing rows | 1,024.4 | 101.7 | 10.07× faster |
| Output reuse: any | 512 × 3, float64 | 5,150.0 | 510.0 | 10.10× faster |
| distance | 3 elements | 1,081.5 | 107.0 | 10.11× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| normalize | 3 elements | 1,145.5 | 106.6 | 10.75× faster |
| all | 3 elements | 1,163.5 | 105.9 | 10.99× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 180.0 | 11.06× faster |
| 3D vector normalization | pre-existing rows | 1,178.6 | 106.1 | 11.11× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 290.0 | 11.17× faster |
| mean | 3 elements | 1,727.0 | 154.5 | 11.18× faster |
| Output reuse: all | 512 × 3, float64 | 5,280.0 | 470.0 | 11.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,907.1 | 1,771.0 | 11.24× faster |
| random.randint | 3 elements | 2,869.5 | 252.0 | 11.39× faster |
| Output reuse: var | 8 × 3, float64 | 5,240.0 | 450.0 | 11.64× faster |
| unique: return counts | 8 elements | 5,125.1 | 440.0 | 11.65× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,000.0 | 600.0 | 11.67× faster |
| 2D vector normalization | pre-existing rows | 1,234.2 | 105.7 | 11.68× faster |
| Output reuse: std | 8 × 3, float64 | 5,550.0 | 475.0 | 11.68× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.0 | 230.0 | 12.09× faster |
| Arguments: unique equal nan | 8 elements | 5,020.0 | 410.0 | 12.24× faster |
| tile | 3 elements | 2,193.0 | 176.5 | 12.42× faster |
| linspace | 3 elements | 2,589.6 | 204.8 | 12.64× faster |
| roll | 3 elements | 4,289.0 | 339.0 | 12.65× faster |
| linalg.det | 3 × 3 | 1,470.3 | 115.7 | 12.71× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,425.3 | 2,235.1 | 12.72× faster |
| determinant | 3 × 3 | 1,481.3 | 116.3 | 12.74× faster |
| argwhere | 3 elements | 1,537.7 | 120.2 | 12.79× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,695.1 | 670.0 | 12.98× faster |
| Arguments: unique options | 8 elements | 8,854.9 | 665.0 | 13.32× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,065.3 | 2,070.1 | 13.56× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,870.0 | 580.0 | 13.57× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,615.3 | 2,175.0 | 13.62× faster |
| Arguments: var correction | 8 × 3, float64 | 5,385.1 | 370.0 | 14.55× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,440.0 | 370.1 | 14.70× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,150.3 | 2,050.1 | 14.71× faster |
| Arguments: std correction | 8 × 3, float64 | 5,670.0 | 380.0 | 14.92× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,720.0 | 370.0 | 15.46× faster |
| Array protocol: contains | 3 int64 elements | 1,018.7 | 65.6 | 15.53× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,639.9 | 360.0 | 15.67× faster |
| nanmax | 3 elements, finite/NaN | 1,812.5 | 115.5 | 15.69× faster |
| nanmin | 3 elements, finite/NaN | 1,809.5 | 112.5 | 16.08× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,340.0 | 330.0 | 16.18× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,405.3 | 1,625.0 | 16.25× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,705.3 | 1,670.0 | 16.59× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,190.3 | 1,600.0 | 16.99× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,050.3 | 1,540.0 | 17.57× faster |
| nansum | 3 elements, finite/NaN | 4,263.0 | 237.0 | 17.99× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,050.1 | 800.0 | 21.31× faster |
| unique | 3 elements | 4,800.0 | 220.6 | 21.76× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 196,196.2 | 8,530.0 | 23.00× faster |
| std | 3 elements | 5,516.5 | 239.5 | 23.03× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,631.5 | 5,955.1 | 24.79× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,654.9 | 735.1 | 26.74× faster |
| unique: axis=0, return index | 8 × 2 | 16,070.1 | 550.0 | 29.22× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,705.3 | 740.0 | 29.33× faster |
| unique: axis=0, return counts | 512 × 2 | 133,046.4 | 4,360.1 | 30.51× faster |
| isclose | 3 elements | 9,337.0 | 303.0 | 30.82× faster |
| unique: axis=0, return counts | 8 × 2 | 18,090.2 | 560.0 | 32.30× faster |
| unique: axis=0, return index | 512 × 2 | 138,651.5 | 4,060.0 | 34.15× faster |
| allclose | 3 elements | 10,326.1 | 159.5 | 64.74× faster |
| 3D vector cross product | pre-existing rows | 10,835.0 | 110.4 | 98.14× faster |
| cross | 3 elements | 10,952.9 | 104.8 | 104.51× faster |
| Array protocol: repr | 3 int64 elements | 12,902.1 | 102.5 | 125.87× faster |
| coplanar | 4 points | 14,225.1 | 54.0 | 263.43× faster |
| coplanar | 1,024 points | 728,454.4 | 977.0 | 745.60× faster |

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
