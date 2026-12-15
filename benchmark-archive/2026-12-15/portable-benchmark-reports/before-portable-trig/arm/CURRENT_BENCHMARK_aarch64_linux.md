# nvarray full benchmark (aarch64, linux)

**2026-12-15 12:43 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.29× faster** · Average nvarray vs NumPy: **3.93× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 65.5 | 67.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| Array method: tolist **NumPy wins** | 3 elements | 129.7 | 131.9 | 1.02× slower |
| Array protocol: len | 3 int64 elements | 53.7 | 53.7 | same speed |
| Array protocol: len | 1,024 int64 elements | 55.6 | 53.4 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,480.0 | 68,201.5 | 1.05× faster |
| Array method: tobytes | 3 elements | 96.8 | 92.0 | 1.05× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,664.5 | 66,905.5 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,509.5 | 83,208.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 17,151.5 | 16,100.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: transpose | 3 elements | 185.0 | 172.0 | 1.08× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,584.5 | 53,536.5 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows | 3 × 3 float64 | 230.0 | 211.0 | 1.09× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,210.5 | 1,108.4 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 219.9 | 200.3 | 1.10× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 180.5 | 157.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 830.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 270.0 | 232.6 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,470.5 | 1,253.2 | 1.17× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 670.0 | 1.19× faster |
| interp | 1,024 elements | 3,310.0 | 2,758.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,900.0 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| fromiter | 1,024 elements | 13,457.5 | 11,086.5 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.0 | 118.5 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 3,900.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,770.5 | 1,425.0 | 1.24× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 360.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,970.0 | 10,310.0 | 1.26× faster |
| Array method: reshape | 1,024 elements | 167.1 | 132.4 | 1.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,020.0 | 10,270.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,700.0 | 1.27× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 350.0 | 1.29× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,300.0 | 10,325.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,700.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 750.0 | 1.31× faster |
| zeros | 1,024 elements | 203.3 | 155.5 | 1.31× faster |
| Array method: ravel | 3 elements | 117.4 | 89.5 | 1.31× faster |
| concatenate | 3 elements | 394.0 | 300.0 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,341.8 | 1,017.0 | 1.32× faster |
| integer remainder | 1,024 elements, int64 | 1,617.0 | 1,222.9 | 1.32× faster |
| Array method: ravel | 1,024 elements | 118.0 | 89.2 | 1.32× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,270.0 | 960.0 | 1.32× faster |
| arctan | 1,024 elements | 3,451.0 | 2,606.0 | 1.32× faster |
| sqrt | 1,024 elements | 606.3 | 457.5 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,655.0 | 1,222.1 | 1.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| unique | 1,024 elements | 8,232.2 | 6,041.4 | 1.36× faster |
| empty | 1,024 elements | 142.0 | 104.2 | 1.36× faster |
| squeeze | 1 × 3 | 237.0 | 173.5 | 1.37× faster |
| maximum | 1,024 elements | 428.5 | 313.6 | 1.37× faster |
| hypot | 1,024 elements | 4,452.8 | 3,255.5 | 1.37× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,205.0 | 4,520.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| minimum | 1,024 elements | 431.5 | 313.2 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 6,700.0 | 1.39× faster |
| log2 | 1,024 elements | 3,604.0 | 2,595.0 | 1.39× faster |
| integer mod | 1,024 elements, int64 | 1,700.4 | 1,223.5 | 1.39× faster |
| count nonzero | 1,024 elements | 507.0 | 362.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,400.0 | 6,700.0 | 1.40× faster |
| flip | 1,024 elements | 348.5 | 247.5 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| flip | 3 elements | 349.0 | 247.5 | 1.41× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,520.0 | 1.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 740.0 | 1.42× faster |
| atleast 1d | 3 elements | 206.5 | 145.0 | 1.42× faster |
| arange | 1,024 elements | 648.6 | 455.4 | 1.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 560.0 | 1.43× faster |
| log | 1,024 elements | 3,625.0 | 2,536.5 | 1.43× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 3,690.0 | 1.43× faster |
| sqrt out | 512 elements | 480.0 | 335.0 | 1.43× faster |
| atleast 1d | 1,024 elements | 205.0 | 143.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,221.7 | 852.1 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,480.0 | 5,209.9 | 1.44× faster |
| random.seed | seed value | 1,376.0 | 952.0 | 1.45× faster |
| multiply | 1,024 elements | 437.7 | 302.7 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,189.1 | 813.3 | 1.46× faster |
| sign | 1,024 elements | 742.9 | 508.1 | 1.46× faster |
| true divide | 1,024 elements | 472.2 | 322.3 | 1.47× faster |
| concatenate | 1,024 elements | 707.0 | 482.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 3,580.0 | 1.48× faster |
| divide | 1,024 elements | 473.3 | 319.7 | 1.48× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| logical xor | 1,024 elements | 909.5 | 613.3 | 1.48× faster |
| var | 1,024 elements | 5,629.0 | 3,785.0 | 1.49× faster |
| arctan2 | 1,024 elements | 8,403.3 | 5,646.1 | 1.49× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,330.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,790.0 | 2,530.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 9,000.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 7,649.5 | 1.50× faster |
| var | 3 elements | 4,847.5 | 3,224.0 | 1.50× faster |
| divmod | 1,024 elements | 5,201.9 | 3,458.3 | 1.50× faster |
| arcsin | 1,024 elements | 4,152.0 | 2,759.5 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,450.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,250.0 | 1.51× faster |
| float64 | scalar 1,024 | 122.5 | 81.0 | 1.51× faster |
| nvarray | 3 elements | 136.0 | 89.9 | 1.51× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 4,250.0 | 1.51× faster |
| Arguments: fromiter count | 512 Python integers | 7,320.0 | 4,835.0 | 1.51× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 8,800.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Array method: reshape | 3 elements | 175.9 | 115.3 | 1.53× faster |
| add | 1,024 elements | 460.6 | 301.9 | 1.53× faster |
| empty | 3 elements | 124.2 | 81.4 | 1.53× faster |
| float64 | scalar 3 | 123.0 | 80.5 | 1.53× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,835.0 | 4,470.0 | 1.53× faster |
| isnan | 1,024 elements | 367.0 | 240.0 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 425.0 | 1.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 510.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,860.0 | 3,830.0 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 1,876.9 | 1,225.6 | 1.53× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 235.0 | 1.53× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 7,190.0 | 1.53× faster |
| zeros | 3 elements | 127.9 | 83.4 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 430.0 | 1.53× faster |
| Output reuse: multiply | 512 × 3, float64 | 645.0 | 420.0 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,930.0 | 3,860.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 1,917.4 | 1,247.6 | 1.54× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| nvarray | 1,024 elements | 208.8 | 135.7 | 1.54× faster |
| isinf | 1,024 elements | 372.0 | 241.5 | 1.54× faster |
| subtract | 1,024 elements | 464.8 | 301.7 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 120.0 | 1.54× faster |
| random.rand | 1,024 elements | 3,864.0 | 2,506.0 | 1.54× faster |
| indices | 32 × 32 | 2,341.0 | 1,517.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 2,300.0 | 1.54× faster |
| take | 1,024 elements | 1,341.5 | 868.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 6,545.0 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 405.1 | 261.9 | 1.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,550.0 | 1,000.0 | 1.55× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 445.0 | 1.55× faster |
| Arguments: fromiter count | 8 Python integers | 590.0 | 380.0 | 1.55× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 470.0 | 1.55× faster |
| array | 3 elements | 216.5 | 139.2 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,720.0 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,766.4 | 1,773.4 | 1.56× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 800.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| log1p | 1,024 elements | 4,926.5 | 3,146.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,200.0 | 1.57× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| iterable | 1,024 elements | 110.0 | 70.0 | 1.57× faster |
| Array method: all | 1,024 elements | 785.8 | 499.7 | 1.57× faster |
| frombuffer.writable | 3 elements | 188.0 | 119.5 | 1.57× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 830.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 5,700.0 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 419.8 | 265.8 | 1.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,750.0 | 3,000.0 | 1.58× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 600.0 | 1.58× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| greater | 1,024 elements | 425.6 | 268.7 | 1.58× faster |
| mod | 1,024 elements | 4,897.7 | 3,091.0 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,800.0 | 1.59× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 750.0 | 1.59× faster |
| Array method: astype | 1,024 elements | 466.6 | 293.8 | 1.59× faster |
| sin out | 512 elements | 2,240.0 | 1,410.0 | 1.59× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 7,300.0 | 1.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 7,100.0 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 295.0 | 1.59× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.0 | 5,700.0 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,700.0 | 1.60× faster |
| bincount | 3 elements | 248.5 | 155.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| less | 1,024 elements | 422.6 | 263.9 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 401.5 | 249.1 | 1.61× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,540.0 | 4,660.0 | 1.62× faster |
| around.decimals | 1,024 elements | 2,143.5 | 1,324.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| fmax | 1,024 elements | 446.5 | 275.5 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.less | 1,024 elements, int64 | 429.1 | 263.9 | 1.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,220.0 | 750.0 | 1.63× faster |
| rad2deg | 3 elements | 218.6 | 134.2 | 1.63× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,080.0 | 1,890.0 | 1.63× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,320.0 | 810.0 | 1.63× faster |
| where(condition): 1d | 8 elements | 310.0 | 190.0 | 1.63× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 6,800.0 | 1.63× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 6,600.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 6,600.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,150.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| less equal | 1,024 elements | 409.0 | 249.8 | 1.64× faster |
| Array method: flatten | 1,024 elements | 327.0 | 199.7 | 1.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 6,900.0 | 1.64× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 580.0 | 1.64× faster |
| fromiter | 3 elements | 432.5 | 264.0 | 1.64× faster |
| floor divide | 1,024 elements | 4,823.4 | 2,942.7 | 1.64× faster |
| power | 1,024 elements | 6,823.2 | 4,162.2 | 1.64× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| vecdot | 1,024 elements | 847.5 | 516.5 | 1.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| degrees | 3 elements | 214.9 | 130.8 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| integer operator.greater equal | 1,024 elements, int64 | 420.4 | 255.2 | 1.65× faster |
| integer operator.less equal | 1,024 elements, int64 | 425.2 | 258.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| pow | 1,024 elements | 6,849.7 | 4,141.9 | 1.65× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,320.0 | 1,400.0 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,300.0 | 1.66× faster |
| remainder | 1,024 elements | 5,133.2 | 3,094.1 | 1.66× faster |
| iterable | 3 elements | 117.0 | 70.5 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 4,420.0 | 1.66× faster |
| Arguments: bincount weights | 512 elements | 980.0 | 590.0 | 1.66× faster |
| integer less equal | 1,024 elements, int64 | 420.4 | 252.3 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 5,700.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place power | 3 elements | 500.0 | 300.0 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| equal | 1,024 elements | 417.2 | 250.0 | 1.67× faster |
| deg2rad | 3 elements | 216.5 | 129.2 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,890.0 | 4,110.0 | 1.68× faster |
| integer equal | 1,024 elements, int64 | 420.0 | 250.3 | 1.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 560.0 | 1.68× faster |
| fmin | 1,024 elements | 458.5 | 273.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,506.3 | 1,492.0 | 1.68× faster |
| Array method: copy | 1,024 elements | 323.2 | 191.8 | 1.69× faster |
| copysign | 3 elements | 258.0 | 153.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 420.0 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| atleast 2d | 1,024 elements | 377.5 | 223.0 | 1.69× faster |
| prod | 1,024 elements | 2,195.5 | 1,296.0 | 1.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 5,400.0 | 1.69× faster |
| Arguments: astype dtype | 512 × 3, float64 | 610.0 | 360.0 | 1.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| not equal | 1,024 elements | 443.1 | 260.4 | 1.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 5,700.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| Output reuse: exp | 8 × 3, float64 | 375.0 | 220.0 | 1.70× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 870.0 | 510.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 240.0 | 1.71× faster |
| integer operator.greater | 1,024 elements, int64 | 433.2 | 253.1 | 1.71× faster |
| fabs | 3 elements | 234.5 | 137.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 175.0 | 1.71× faster |
| subtract | 3 elements | 243.5 | 141.8 | 1.72× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,580.0 | 920.0 | 1.72× faster |
| square | 1,024 elements | 387.5 | 225.5 | 1.72× faster |
| trunc | 1,024 elements | 396.0 | 230.0 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 431.9 | 250.6 | 1.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,450.0 | 1.72× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,900.0 | 1.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,485.0 | 8,980.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 2,000.0 | 1.72× faster |
| add | 3 elements | 260.4 | 150.8 | 1.73× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 502.4 | 290.5 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 482.5 | 278.5 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 225.0 | 1.73× faster |
| fmin.different | 1,024 elements | 419.0 | 241.5 | 1.73× faster |
| multiply | 3 elements | 245.9 | 141.6 | 1.74× faster |
| square | 3 elements | 239.0 | 137.5 | 1.74× faster |
| trunc | 3 elements | 243.5 | 140.0 | 1.74× faster |
| fmax | 3 elements | 267.0 | 153.5 | 1.74× faster |
| Array method: copy | 3 elements | 170.3 | 97.9 | 1.74× faster |
| pow | 3 elements | 273.3 | 157.1 | 1.74× faster |
| greater equal | 1,024 elements | 433.0 | 248.3 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 458.3 | 262.3 | 1.75× faster |
| signbit | 1,024 elements | 333.0 | 190.5 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| integer subtract | 1,024 elements, int64 | 477.6 | 272.9 | 1.75× faster |
| power | 3 elements | 263.7 | 150.3 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,650.0 | 1.76× faster |
| radians | 3 elements | 232.1 | 131.8 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 6,300.0 | 1.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 5,300.0 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| bitwise or | 1,024 elements | 492.5 | 277.8 | 1.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 5,300.0 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 6,200.0 | 1.77× faster |
| bitwise and | 1,024 elements | 493.8 | 277.7 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 6,400.0 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 6,400.0 | 1.78× faster |
| isfinite | 1,024 elements | 362.5 | 203.5 | 1.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,450.0 | 5,300.0 | 1.78× faster |
| operator.xor | 1,024 elements | 489.6 | 274.4 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| diagonal | 1 × 3 | 508.0 | 283.5 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,050.0 | 1,700.0 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| diagonal | 32 × 32 | 508.0 | 283.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,950.0 | 2,200.0 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,080.0 | 1.80× faster |
| integer multiply | 1,024 elements, int64 | 623.9 | 347.2 | 1.80× faster |
| mod | 3 elements | 254.3 | 141.4 | 1.80× faster |
| exp | 1,024 elements | 3,154.0 | 1,752.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,250.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: take clip | 8 × 3, float64 | 810.0 | 450.0 | 1.80× faster |
| rint | 1,024 elements | 382.0 | 212.0 | 1.80× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 505.0 | 280.0 | 1.80× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.7 | 147.1 | 1.81× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 260.0 | 1.81× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.6 | 146.8 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,620.0 | 4,210.0 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,300.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: isfinite | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| fmin | 3 elements | 268.5 | 148.0 | 1.81× faster |
| log | 3 elements | 236.0 | 130.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| log1p | 3 elements | 245.5 | 135.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 508.7 | 279.2 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| integer maximum | 1,024 elements, int64 | 425.6 | 233.1 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 445.2 | 243.8 | 1.83× faster |
| Array method: flatten | 3 elements | 183.2 | 100.3 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,189.2 | 2,292.8 | 1.83× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 3,190.0 | 1.83× faster |
| logical and | 1,024 elements | 789.2 | 430.9 | 1.83× faster |
| remainder | 3 elements | 268.2 | 146.3 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 480.7 | 262.1 | 1.83× faster |
| empty like | 3 elements | 203.0 | 110.5 | 1.84× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| operator.left shift | 1,024 elements | 531.4 | 288.9 | 1.84× faster |
| integer operator.multiply | 1,024 elements, int64 | 647.9 | 352.2 | 1.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| expm1 | 3 elements | 241.5 | 131.0 | 1.84× faster |
| exp | 3 elements | 238.0 | 129.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| atleast 2d | 3 elements | 388.0 | 210.0 | 1.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,065.0 | 15,185.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| integer operator.subtract | 1,024 elements, int64 | 500.1 | 270.4 | 1.85× faster |
| logical or | 1,024 elements | 788.2 | 426.0 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| left shift | 1,024 elements | 537.1 | 289.6 | 1.85× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,590.0 | 4,090.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,000.0 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 5,805.0 | 3,120.0 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,100.0 | 1.86× faster |
| split | 1,024 elements | 4,930.0 | 2,646.5 | 1.86× faster |
| rint | 3 elements | 231.0 | 124.0 | 1.86× faster |
| operator.right shift | 1,024 elements | 594.1 | 318.8 | 1.86× faster |
| frombuffer | 3 elements | 219.0 | 117.5 | 1.86× faster |
| random.uniform | 1,024 elements | 4,680.0 | 2,509.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,175.0 | 3,845.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| log10 | 3 elements | 245.0 | 131.0 | 1.87× faster |
| frombuffer | 1,024 elements | 219.0 | 117.0 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| ndim | 3 elements | 159.5 | 85.0 | 1.88× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| sin out | 8 elements | 330.0 | 175.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,300.0 | 1.89× faster |
| 3D vector addition | pre-existing rows | 278.9 | 147.8 | 1.89× faster |
| ndim | 1,024 elements | 159.5 | 84.5 | 1.89× faster |
| log2 | 3 elements | 244.5 | 129.5 | 1.89× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.6 | 117.9 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,650.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 280.0 | 1.89× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| integer divide | 1,024 elements, int64 | 1,226.2 | 646.4 | 1.90× faster |
| Output reuse: less | 512 × 3, float64 | 645.0 | 340.0 | 1.90× faster |
| right shift | 1,024 elements | 580.7 | 305.7 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| bincount | 1,024 elements | 1,247.5 | 654.5 | 1.91× faster |
| arcsin | 3 elements | 245.0 | 128.5 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 550.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| expm1 | 1,024 elements | 3,813.5 | 1,994.5 | 1.91× faster |
| size | 1,024 elements | 196.0 | 102.5 | 1.91× faster |
| log10 | 1,024 elements | 5,265.0 | 2,752.5 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| arctan | 3 elements | 246.0 | 128.5 | 1.91× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 905.0 | 470.0 | 1.93× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 940.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| array split | 3 elements | 3,836.0 | 1,989.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 5,700.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 5,700.0 | 1.93× faster |
| Arguments: take wrap | 8 × 3, float64 | 830.0 | 430.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,294.9 | 15,139.9 | 1.93× faster |
| interp.periodic | 1,024 elements | 24,564.5 | 12,694.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,700.0 | 1.94× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,250.0 | 6,300.0 | 1.94× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,830.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,490.2 | 763.6 | 1.95× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,100.0 | 6,200.0 | 1.95× faster |
| tan | 1,024 elements | 4,593.2 | 2,350.7 | 1.95× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 1,483.4 | 758.1 | 1.96× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,350.0 | 1,200.0 | 1.96× faster |
| floor divide | 3 elements | 252.2 | 128.6 | 1.96× faster |
| 2D vector addition | pre-existing rows | 273.6 | 139.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 260.0 | 1.96× faster |
| integer true divide | 1,024 elements, int64 | 1,224.4 | 624.2 | 1.96× faster |
| copy | 1,024 elements | 470.0 | 239.5 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 5,400.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 5,400.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| Output reuse: take | 8 × 3, float64 | 1,120.0 | 570.0 | 1.96× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 290.0 | 1.97× faster |
| array split | 1,024 elements | 4,999.5 | 2,542.5 | 1.97× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| true divide | 3 elements | 239.4 | 121.7 | 1.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 920.0 | 1.97× faster |
| linalg.norm | 1,024 elements | 1,204.7 | 612.0 | 1.97× faster |
| logical not | 1,024 elements | 685.6 | 348.1 | 1.97× faster |
| 3D vector subtraction | pre-existing rows | 278.5 | 141.3 | 1.97× faster |
| ceil | 1,024 elements | 392.2 | 198.9 | 1.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 371.0 | 188.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 234.0 | 118.5 | 1.97× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 430.0 | 1.98× faster |
| integer negative | 1,024 elements, int64 | 367.6 | 185.4 | 1.98× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,940.0 | 1.99× faster |
| floor | 1,024 elements | 402.6 | 201.8 | 2.00× faster |
| logical xor | 3 elements | 248.1 | 124.3 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 278.7 | 139.6 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,550.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 5,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 570.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| integer operator.power | 1,024 elements, int64 | 1,521.4 | 760.6 | 2.00× faster |
| operator.divmod | 3 elements | 570.2 | 285.0 | 2.00× faster |
| absolute | 1,024 elements | 374.7 | 187.2 | 2.00× faster |
| fmin.different | 3 elements | 239.0 | 119.0 | 2.01× faster |
| column stack | 1,024 elements | 1,689.5 | 838.0 | 2.02× faster |
| copy | 3 elements | 299.5 | 148.5 | 2.02× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,260.0 | 624.5 | 2.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,500.0 | 2.02× faster |
| round.decimals | 1,024 elements | 2,673.5 | 1,323.5 | 2.02× faster |
| signbit | 3 elements | 237.5 | 117.5 | 2.02× faster |
| sinh | 3 elements | 258.0 | 127.5 | 2.02× faster |
| arcsinh | 3 elements | 259.5 | 128.0 | 2.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,779.9 | 15,170.0 | 2.03× faster |
| floor | 3 elements | 221.6 | 109.1 | 2.03× faster |
| integer divmod | 3 elements, int64 | 540.1 | 265.0 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,300.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,100.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| isinf | 3 elements | 241.0 | 117.0 | 2.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,210.0 | 15,130.0 | 2.06× faster |
| arange | 3 elements | 285.5 | 138.2 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 910.0 | 440.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,800.0 | 2.07× faster |
| Array method: astype | 3 elements | 236.8 | 114.4 | 2.07× faster |
| Array protocol: pickle | 3 int64 elements | 3,889.1 | 1,878.1 | 2.07× faster |
| isnan | 3 elements | 247.5 | 119.5 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,350.0 | 2,100.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 2,100.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| integer add | 1,024 elements, int64 | 471.1 | 227.1 | 2.07× faster |
| isfinite | 3 elements | 244.0 | 117.5 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Array method: max | 1,024 elements | 459.9 | 221.3 | 2.08× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 380.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,250.0 | 600.0 | 2.08× faster |
| ceil | 3 elements | 225.4 | 108.0 | 2.09× faster |
| Array method: min | 1,024 elements | 489.9 | 234.6 | 2.09× faster |
| logical or | 3 elements | 251.2 | 120.2 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,299.5 | 1,100.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| divide | 3 elements | 254.5 | 121.7 | 2.09× faster |
| normalize | 1,024 elements | 1,905.6 | 910.9 | 2.09× faster |
| empty like | 1,024 elements | 231.5 | 110.5 | 2.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| integer pow | 3 elements, int64 | 243.8 | 115.9 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 5,700.0 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,400.0 | 2.11× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 5,500.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,350.0 | 2.11× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,350.0 | 2.11× faster |
| abs | 1,024 elements | 392.3 | 185.7 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,750.0 | 2.11× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,100.0 | 5,700.0 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| in-place bitwise and | 3 elements | 850.0 | 400.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,500.0 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,500.0 | 2.13× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| bitwise or | 3 elements | 241.0 | 113.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 242.7 | 113.5 | 2.14× faster |
| hypot | 3 elements | 244.9 | 114.5 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| split | 3 elements | 4,479.5 | 2,090.0 | 2.14× faster |
| integer operator.add | 1,024 elements, int64 | 513.6 | 239.6 | 2.14× faster |
| isscalar | 1,024 elements | 529.5 | 247.0 | 2.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,650.0 | 1,700.0 | 2.15× faster |
| arctan2 | 3 elements | 258.6 | 120.3 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| bitwise xor | 3 elements | 243.1 | 112.7 | 2.16× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,700.0 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| minimum | 3 elements | 245.6 | 113.8 | 2.16× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 125.0 | 2.16× faster |
| size | 3 elements | 195.5 | 90.5 | 2.16× faster |
| isscalar | 3 elements | 538.0 | 249.0 | 2.16× faster |
| bitwise and | 3 elements | 242.4 | 112.1 | 2.16× faster |
| cos | 3 elements | 218.9 | 101.1 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| integer operator.negative | 1,024 elements, int64 | 398.1 | 183.6 | 2.17× faster |
| integer less | 3 elements, int64 | 244.8 | 112.7 | 2.17× faster |
| integer less equal | 3 elements, int64 | 253.3 | 116.6 | 2.17× faster |
| integer greater | 3 elements, int64 | 248.1 | 114.1 | 2.17× faster |
| logical and | 3 elements | 250.2 | 115.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 3D vector component-wise division | pre-existing rows | 259.0 | 118.9 | 2.18× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,600.0 | 2.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| 2D vector component-wise division | pre-existing rows | 259.2 | 118.4 | 2.19× faster |
| integer power | 3 elements, int64 | 254.8 | 116.2 | 2.19× faster |
| integer not equal | 3 elements, int64 | 243.6 | 111.0 | 2.19× faster |
| less | 3 elements | 251.0 | 114.3 | 2.20× faster |
| left shift | 3 elements | 245.2 | 111.6 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| not equal | 3 elements | 247.0 | 112.1 | 2.20× faster |
| tan | 3 elements | 231.7 | 105.1 | 2.20× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,450.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,200.0 | 2.21× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 670.0 | 2.21× faster |
| integer operator.not equal | 3 elements, int64 | 264.7 | 119.8 | 2.21× faster |
| sin | 3 elements | 229.8 | 104.0 | 2.21× faster |
| Output reuse: exp | 512 × 3, float64 | 4,600.0 | 2,080.0 | 2.21× faster |
| Output reuse: take | 512 × 3, float64 | 2,035.0 | 920.0 | 2.21× faster |
| equal | 3 elements | 249.8 | 112.9 | 2.21× faster |
| positive | 3 elements | 219.7 | 99.1 | 2.22× faster |
| integer remainder | 3 elements, int64 | 244.5 | 110.1 | 2.22× faster |
| right shift | 3 elements | 259.1 | 116.6 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 4,400.0 | 2.23× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,430.0 | 1,090.0 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 248.0 | 111.2 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer negative | 3 elements, int64 | 214.4 | 96.0 | 2.23× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,610.0 | 720.0 | 2.24× faster |
| maximum | 3 elements | 257.4 | 115.1 | 2.24× faster |
| integer mod | 3 elements, int64 | 244.3 | 109.2 | 2.24× faster |
| greater | 3 elements | 264.3 | 117.8 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| vstack | 1,024 elements | 1,634.5 | 721.0 | 2.27× faster |
| copysign | 1,024 elements | 704.0 | 309.5 | 2.27× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| logical not | 3 elements | 220.9 | 96.8 | 2.28× faster |
| integer positive | 3 elements, int64 | 212.3 | 93.0 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 5,300.0 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| sin | 1,024 elements | 3,995.8 | 1,743.3 | 2.29× faster |
| greater equal | 3 elements | 271.1 | 117.9 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,100.0 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| integer subtract | 3 elements, int64 | 243.1 | 105.4 | 2.31× faster |
| integer equal | 3 elements, int64 | 259.1 | 112.3 | 2.31× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.8 | 116.5 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 460.7 | 199.4 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 5,150.0 | 2.31× faster |
| invert | 3 elements | 222.2 | 96.1 | 2.31× faster |
| bitwise not | 3 elements | 217.3 | 93.9 | 2.31× faster |
| bitwise invert | 3 elements | 217.4 | 93.9 | 2.32× faster |
| Output reuse: stack | 512 × 3, float64 | 4,770.0 | 2,060.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 4,100.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 4,100.0 | 2.32× faster |
| integer maximum | 3 elements, int64 | 238.7 | 102.9 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 5,300.0 | 2.32× faster |
| less equal | 3 elements | 260.5 | 112.1 | 2.32× faster |
| abs | 3 elements | 218.2 | 93.8 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| vstack | 3 elements | 1,232.5 | 528.0 | 2.33× faster |
| Output reuse: minimum | 8 × 3, float64 | 445.0 | 190.0 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 220.0 | 93.8 | 2.35× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| arccos | 3 elements | 228.0 | 97.0 | 2.35× faster |
| integer multiply | 3 elements, int64 | 249.5 | 106.1 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 335.0 | 2.36× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 195.0 | 2.36× faster |
| integer abs | 3 elements, int64 | 214.6 | 90.9 | 2.36× faster |
| integer absolute | 3 elements, int64 | 215.7 | 91.1 | 2.37× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.power | 3 elements, int64 | 262.4 | 110.5 | 2.37× faster |
| sqrt | 3 elements | 213.0 | 89.6 | 2.38× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 457.0 | 192.1 | 2.38× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,790.0 | 1,170.0 | 2.38× faster |
| integer operator.less | 3 elements, int64 | 268.3 | 112.5 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 4,400.0 | 2.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,550.0 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| integer operator.greater equal | 3 elements, int64 | 270.1 | 113.0 | 2.39× faster |
| bitwise not | 1,024 elements | 448.0 | 187.3 | 2.39× faster |
| sign | 3 elements | 228.6 | 95.4 | 2.40× faster |
| integer operator.less equal | 3 elements, int64 | 269.1 | 112.2 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| result type | 3 elements | 173.3 | 72.2 | 2.40× faster |
| operator.floordiv | 3 elements | 266.7 | 111.1 | 2.40× faster |
| 2D vector absolute value | pre-existing rows | 216.9 | 90.3 | 2.40× faster |
| integer operator.equal | 3 elements, int64 | 283.0 | 117.6 | 2.41× faster |
| Array method: prod | 3 elements | 444.0 | 184.5 | 2.41× faster |
| result type | 1,024 elements | 165.1 | 68.5 | 2.41× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.8 | 110.6 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| unravel index | 3 elements | 516.0 | 213.5 | 2.42× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 310.0 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,400.0 | 990.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 420.0 | 2.43× faster |
| integer minimum | 3 elements, int64 | 250.8 | 103.2 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,020.0 | 830.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| integer add | 3 elements, int64 | 261.8 | 107.3 | 2.44× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 520.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 420.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| column stack | 3 elements | 1,183.5 | 480.5 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,400.0 | 2.46× faster |
| integer operator.add | 3 elements, int64 | 269.6 | 109.3 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| searchsorted | 1,024 elements | 9,176.5 | 3,719.5 | 2.47× faster |
| absolute | 3 elements | 220.0 | 89.0 | 2.47× faster |
| negative | 3 elements | 232.7 | 94.1 | 2.47× faster |
| operator.left shift | 3 elements | 286.2 | 115.7 | 2.47× faster |
| nonzero | 3 elements | 411.5 | 166.0 | 2.48× faster |
| arcsinh | 1,024 elements | 6,868.0 | 2,766.5 | 2.48× faster |
| integer operator.negative | 3 elements, int64 | 237.1 | 95.5 | 2.48× faster |
| repeat | 1,024 elements | 1,887.0 | 759.5 | 2.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 1,850.0 | 2.49× faster |
| bitwise invert | 1,024 elements | 453.4 | 181.4 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| integer absolute | 1,024 elements, int64 | 460.8 | 184.2 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 457.8 | 182.9 | 2.50× faster |
| operator.right shift | 3 elements | 273.6 | 109.2 | 2.51× faster |
| integer operator.greater | 3 elements, int64 | 279.7 | 111.6 | 2.51× faster |
| diag | 32 elements | 977.5 | 390.0 | 2.51× faster |
| integer operator.multiply | 3 elements, int64 | 266.1 | 105.8 | 2.52× faster |
| integer operator.remainder | 3 elements, int64 | 268.3 | 106.6 | 2.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,350.0 | 2.52× faster |
| array equiv | 1,024 elements | 1,268.0 | 503.0 | 2.52× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| operator.xor | 3 elements | 288.8 | 113.8 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 3,900.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: fmin | 8 × 3, float64 | 470.0 | 185.0 | 2.54× faster |
| integer operator.invert | 1,024 elements, int64 | 455.3 | 179.1 | 2.54× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,400.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,250.0 | 4,800.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Array method: min | 3 elements | 373.1 | 145.8 | 2.56× faster |
| Array method: max | 3 elements | 360.7 | 140.7 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,800.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D vector unary plus | pre-existing rows | 231.6 | 89.8 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,549.5 | 3,700.0 | 2.58× faster |
| unravel index | 1,024 elements | 1,818.0 | 703.5 | 2.58× faster |
| full | 1,024 elements | 722.0 | 279.0 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| integer operator.invert | 3 elements, int64 | 235.3 | 90.8 | 2.59× faster |
| bool | scalar 1,024 | 184.0 | 71.0 | 2.59× faster |
| integer operator.positive | 3 elements, int64 | 232.5 | 89.7 | 2.59× faster |
| round.decimals | 3 elements | 1,608.5 | 620.0 | 2.59× faster |
| cos | 1,024 elements | 4,441.3 | 1,711.4 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,700.0 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 271.9 | 104.6 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| bool | scalar 3 | 186.0 | 71.5 | 2.60× faster |
| invert | 1,024 elements | 482.4 | 185.4 | 2.60× faster |
| around.decimals | 3 elements | 1,586.5 | 607.5 | 2.61× faster |
| array equal | 1,024 elements | 1,083.0 | 414.5 | 2.61× faster |
| eye | 32 × 32 | 999.0 | 382.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| reshape | 1,024 elements | 505.0 | 193.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| transpose | 16 × 64 | 326.0 | 123.5 | 2.64× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,140.0 | 3,080.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,500.0 | 2.64× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| shape | 1,024 elements | 184.0 | 69.5 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,050.0 | 4,550.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| shape | 3 elements | 183.0 | 69.0 | 2.65× faster |
| diag | 3 elements | 774.0 | 291.0 | 2.66× faster |
| where(condition): 2d | 512 × 2 | 4,150.0 | 1,560.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| in-place bitwise xor | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 282.0 | 105.5 | 2.67× faster |
| arccos | 1,024 elements | 4,285.3 | 1,601.8 | 2.68× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,850.0 | 2.68× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,250.0 | 4,200.0 | 2.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,030.0 | 6,330.0 | 2.69× faster |
| integer operator.absolute | 3 elements, int64 | 248.9 | 92.3 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.0 | 2,200.0 | 2.70× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 440.0 | 2.70× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| integer operator.absolute | 1,024 elements, int64 | 477.9 | 176.5 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 720.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| 3D vector unary plus | pre-existing rows | 246.8 | 90.6 | 2.72× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 290.0 | 2.72× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,635.0 | 600.0 | 2.72× faster |
| 3D vector negation | pre-existing rows | 235.8 | 86.5 | 2.73× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,520.0 | 3,854.9 | 2.73× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,755.0 | 1,370.0 | 2.74× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 580.0 | 2.74× faster |
| eye | 2 × 2 | 750.0 | 273.5 | 2.74× faster |
| ones | 1,024 elements | 790.0 | 288.0 | 2.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,430.0 | 2.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| Array method: any | 3 elements | 727.0 | 264.0 | 2.75× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 3,800.0 | 2.76× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 405.0 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| outer | 1,024 elements | 6,357.5 | 2,292.0 | 2.77× faster |
| negative | 1,024 elements | 508.1 | 183.1 | 2.77× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 780.0 | 2.78× faster |
| sinh | 1,024 elements | 6,423.5 | 2,307.5 | 2.78× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: sum | 512 × 3, float64 | 4,739.9 | 1,700.0 | 2.79× faster |
| 2D vector negation | pre-existing rows | 236.4 | 84.5 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| transpose | 1 × 3 | 312.5 | 111.5 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 660.0 | 2.80× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,150.0 | 410.0 | 2.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 650.0 | 2.82× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 3,800.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 770.0 | 2.82× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,265.0 | 800.0 | 2.83× faster |
| Arguments: unique equal nan | 512 elements | 7,335.0 | 2,590.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,550.0 | 900.0 | 2.83× faster |
| array equiv | 3 elements | 1,045.0 | 368.5 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,400.0 | 2.84× faster |
| Output reuse: positive | 512 × 3, float64 | 825.0 | 290.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,250.0 | 5,300.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,200.0 | 2.88× faster |
| count nonzero | 3 elements | 220.5 | 76.5 | 2.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 5,200.0 | 2.88× faster |
| full like | 1,024 elements | 865.0 | 299.5 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,175.0 | 405.0 | 2.90× faster |
| sort | 3 elements, non-monotonic | 564.0 | 194.0 | 2.91× faster |
| nonzero | 1,024 elements | 2,288.0 | 786.5 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,785.5 | 612.5 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 3,800.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,200.0 | 2.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 5,200.0 | 2.92× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 6,600.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,650.0 | 900.0 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 5,000.0 | 2.96× faster |
| all | 1,024 elements | 1,326.9 | 448.1 | 2.96× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 393.5 | 132.6 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,750.0 | 1,600.0 | 2.97× faster |
| Array protocol: iter | 3 int64 elements | 443.2 | 148.9 | 2.98× faster |
| nanmin | 1,024 elements, finite/NaN | 1,835.0 | 614.0 | 2.99× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 6,350.0 | 2.99× faster |
| trace | 32 × 32 | 753.0 | 251.5 | 2.99× faster |
| diff | 1,024 elements | 1,674.0 | 558.5 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: stack | 8 × 3, float64 | 1,650.0 | 550.0 | 3.00× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 520.0 | 3.00× faster |
| reshape | 3 elements | 523.5 | 174.0 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,050.0 | 5,000.0 | 3.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,210.0 | 3.04× faster |
| Array method: sum | 1,024 elements | 513.9 | 169.0 | 3.04× faster |
| Arguments: std correction | 512 × 3, float64 | 14,815.0 | 4,865.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 14,775.0 | 4,850.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| trace | 1 × 3 | 740.5 | 242.5 | 3.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 740.0 | 3.07× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,781.0 | 7,086.7 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 195.0 | 3.08× faster |
| flatnonzero | 1,024 elements | 2,634.0 | 855.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| intp | scalar 3 | 213.5 | 69.0 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| array equal | 3 elements | 854.5 | 275.5 | 3.10× faster |
| isneginf | 1,024 elements | 1,089.5 | 351.0 | 3.10× faster |
| Array protocol: repr | 1,024 int64 elements | 17,825.0 | 5,731.4 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| fliplr | 3 elements | 276.0 | 88.5 | 3.12× faster |
| fliplr | 1,024 elements | 276.0 | 88.5 | 3.12× faster |
| intp | scalar 1,024 | 218.5 | 70.0 | 3.12× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,735.0 | 4,700.0 | 3.14× faster |
| int64 | scalar 3 | 218.0 | 69.5 | 3.14× faster |
| Arguments: interp period | 512 elements | 10,130.0 | 3,220.0 | 3.15× faster |
| stack | 1,024 elements | 1,793.2 | 568.6 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| Array protocol: iter | 1,024 int64 elements | 23,005.0 | 7,289.8 | 3.16× faster |
| int64 | scalar 1,024 | 219.5 | 69.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| squared distance | 1,024 elements | 1,263.5 | 398.7 | 3.17× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,155.0 | 680.0 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,970.0 | 4,715.0 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 410.5 | 129.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| matmul | 3 elements | 454.9 | 142.1 | 3.20× faster |
| frombuffer.offset | 3 elements | 411.5 | 128.5 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 4,800.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 4,800.0 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 570.0 | 3.21× faster |
| Array method: any | 1,024 elements | 867.0 | 270.0 | 3.21× faster |
| Output reuse: clip | 8 × 3, float64 | 1,480.0 | 460.0 | 3.22× faster |
| divmod | 3 elements | 578.7 | 179.5 | 3.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| random.rand | 3 elements | 433.0 | 133.5 | 3.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| broadcast arrays | 1,024 elements | 907.5 | 278.5 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,049.5 | 4,600.0 | 3.27× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 650.0 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 4,550.0 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,950.0 | 2,100.0 | 3.31× faster |
| identity | 32 × 32 | 1,362.0 | 411.5 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,650.0 | 800.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 800.0 | 3.31× faster |
| argmax | 1,024 elements | 1,058.5 | 319.5 | 3.31× faster |
| Array method: sum | 3 elements | 355.5 | 107.1 | 3.32× faster |
| broadcast arrays | 3 elements | 932.0 | 280.0 | 3.33× faster |
| cumprod | 1,024 elements | 4,389.0 | 1,317.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| random.randint | 1,024 elements | 9,198.5 | 2,758.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 1,900.0 | 3.34× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 380.0 | 3.34× faster |
| flatnonzero | 3 elements | 768.0 | 228.5 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| positive | 1,024 elements | 645.0 | 191.4 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,150.0 | 2,100.0 | 3.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,049.5 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,850.0 | 2,000.0 | 3.43× faster |
| linspace: dtype=float64 | 512 samples | 3,295.0 | 960.0 | 3.43× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 6,050.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: index range | 8 × 3, float64 | 1,520.0 | 440.0 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,885.0 | 1,700.0 | 3.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,050.0 | 3.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,100.0 | 3.48× faster |
| moveaxis | 1 × 3 | 2,063.5 | 592.0 | 3.49× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,750.0 | 3.49× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.0 | 590.0 | 3.49× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,100.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,050.0 | 6,000.0 | 3.51× faster |
| moveaxis | 16 × 64 | 2,061.5 | 586.0 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,100.0 | 3.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 610.0 | 3.52× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 550.0 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 750.0 | 3.53× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 500.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| diff | 3 elements | 1,402.5 | 394.5 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| meshgrid | two 32-element vectors | 7,880.0 | 2,198.5 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,080.0 | 300.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| Output reuse: argmin | 8 × 3, float64 | 795.0 | 220.0 | 3.61× faster |
| vecdot | 3 elements | 403.0 | 111.5 | 3.61× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,100.0 | 580.0 | 3.62× faster |
| stack | 3 elements | 1,317.0 | 362.9 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| linspace: dtype=int64 | 512 samples | 3,980.0 | 1,090.0 | 3.65× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 460.0 | 3.65× faster |
| ones like | 1,024 elements | 1,024.5 | 280.5 | 3.65× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,120.0 | 580.0 | 3.66× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 560.0 | 3.66× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 502.7 | 137.2 | 3.66× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 280.0 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,650.0 | 3.70× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,905.0 | 515.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| broadcast shapes | 1,024 elements | 875.5 | 236.5 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 509.8 | 137.6 | 3.70× faster |
| distance | 1,024 elements | 1,751.5 | 471.0 | 3.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,900.0 | 3.74× faster |
| ix  | 1,024 elements | 1,678.8 | 449.2 | 3.74× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,570.0 | 1,220.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.2 | 136.7 | 3.75× faster |
| identity | 2 × 2 | 1,116.5 | 295.0 | 3.78× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.0 | 134.4 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,635.0 | 1,480.0 | 3.81× faster |
| rollaxis | 16 × 64 | 503.0 | 132.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,830.0 | 480.0 | 3.81× faster |
| hstack | 1,024 elements | 1,361.9 | 356.9 | 3.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 220.0 | 3.82× faster |
| rollaxis | 1 × 3 | 502.5 | 131.5 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,050.0 | 1,320.0 | 3.83× faster |
| matmul | 1,024 elements | 883.8 | 231.0 | 3.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 516.9 | 135.1 | 3.83× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 522.9 | 136.5 | 3.83× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.0 | 134.3 | 3.83× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,915.0 | 760.0 | 3.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,025.0 | 1,310.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 513.4 | 133.8 | 3.84× faster |
| ravel multi index | 3 elements | 637.0 | 165.5 | 3.85× faster |
| where | 1,024 elements | 1,061.6 | 273.8 | 3.88× faster |
| 3D vector addition | indexed row, tuple as left operand | 529.3 | 136.5 | 3.88× faster |
| isposinf | 1,024 elements | 1,367.5 | 352.5 | 3.88× faster |
| linspace: retstep=True | 512 samples | 3,105.0 | 800.0 | 3.88× faster |
| integer operator.matmul | 3 elements, int64 | 474.4 | 122.2 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 528.6 | 136.1 | 3.88× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 1,220.0 | 3.89× faster |
| take | 3 elements | 676.5 | 174.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector addition | indexed row, tuple as right operand | 525.6 | 135.1 | 3.89× faster |
| linspace: dtype=bool | 512 samples | 3,620.0 | 930.0 | 3.89× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 380.0 | 3.89× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 521.3 | 133.5 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,300.0 | 3.91× faster |
| Arguments: ones like shape | 8 × 3, float64 | 900.0 | 230.0 | 3.91× faster |
| where | 3 elements | 495.7 | 126.6 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 539.0 | 137.1 | 3.93× faster |
| broadcast shapes | 3 elements | 923.5 | 234.5 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.7 | 134.7 | 3.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 540.0 | 3.94× faster |
| Arguments: searchsorted right | 512 elements | 830.0 | 210.0 | 3.95× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 230.0 | 3.96× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 230.0 | 3.96× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 2,950.0 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 532.6 | 133.7 | 3.98× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 555.6 | 139.3 | 3.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.0 | 2,110.0 | 4.01× faster |
| Array method: all | 3 elements | 613.3 | 152.7 | 4.02× faster |
| radians | 1,024 elements | 1,211.9 | 301.5 | 4.02× faster |
| ix  | 3 elements | 1,685.0 | 417.7 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,900.0 | 4.03× faster |
| deg2rad | 1,024 elements | 1,183.9 | 291.3 | 4.06× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 415.0 | 4.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,450.0 | 600.0 | 4.08× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,950.0 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,900.0 | 4.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 433.8 | 105.7 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| Output reuse: var | 512 × 3, float64 | 14,290.0 | 3,480.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| expand dims | 3 elements | 1,197.5 | 291.0 | 4.12× faster |
| 2D vector addition | existing row, tuple as left operand | 435.1 | 105.3 | 4.13× faster |
| 2D vector subtraction | existing row, tuple as left operand | 434.9 | 105.2 | 4.13× faster |
| broadcast to | 3 elements | 1,606.0 | 388.0 | 4.14× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 580.0 | 4.16× faster |
| Arguments: searchsorted right | 8 elements | 790.0 | 190.0 | 4.16× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,959.9 | 6,964.9 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| ptp | 1,024 elements | 1,565.0 | 375.5 | 4.17× faster |
| broadcast to | 1,024 elements | 1,614.5 | 387.0 | 4.17× faster |
| expand dims | 1,024 elements | 1,205.5 | 288.5 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,380.0 | 330.0 | 4.18× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,760.0 | 420.0 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 437.1 | 103.8 | 4.21× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,390.0 | 330.0 | 4.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,950.0 | 700.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,445.0 | 6,945.0 | 4.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 434.9 | 102.5 | 4.24× faster |
| Arguments: var correction | 512 × 3, float64 | 14,280.0 | 3,365.0 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as left operand | 453.3 | 106.6 | 4.25× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 3,800.0 | 4.26× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,490.0 | 3,385.0 | 4.28× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,235.0 | 3,320.0 | 4.29× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 448.4 | 104.2 | 4.30× faster |
| 3D vector addition | existing row, tuple as left operand | 452.8 | 105.2 | 4.30× faster |
| integer divide | 3 elements, int64 | 527.1 | 122.0 | 4.32× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,370.0 | 1,010.0 | 4.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,450.0 | 3,800.0 | 4.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| integer true divide | 3 elements, int64 | 555.8 | 127.7 | 4.35× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| full like | 3 elements | 608.5 | 139.5 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 446.3 | 102.0 | 4.38× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,055.0 | 1,610.0 | 4.38× faster |
| 2D vector subtraction | existing row, tuple as right operand | 455.1 | 103.7 | 4.39× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,715.0 | 390.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,444.0 | 1,010.5 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,320.0 | 300.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,315.0 | 5,980.0 | 4.40× faster |
| 2D vector addition | existing row, tuple as right operand | 455.3 | 103.0 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 459.4 | 103.2 | 4.45× faster |
| full | 3 elements | 497.0 | 111.5 | 4.46× faster |
| 3D vector subtraction | existing row, tuple as right operand | 460.0 | 103.0 | 4.47× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.0 | 960.0 | 4.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 850.0 | 4.47× faster |
| operator.matmul | 3 elements | 437.0 | 97.5 | 4.48× faster |
| unique: return index | 512 elements | 8,620.0 | 1,920.0 | 4.49× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 510.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| around | 1,024 elements | 920.0 | 203.5 | 4.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.0 | 105.5 | 4.52× faster |
| round | 1,024 elements | 861.8 | 190.6 | 4.52× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 472.5 | 104.2 | 4.53× faster |
| linspace: endpoint=False | 512 samples | 2,875.0 | 630.0 | 4.56× faster |
| repeat | 3 elements | 638.0 | 139.5 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,229.9 | 5,945.0 | 4.58× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,270.0 | 930.0 | 4.59× faster |
| integer operator.true divide | 3 elements, int64 | 551.9 | 120.1 | 4.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 720.0 | 4.60× faster |
| meshgrid | two 3-element vectors | 7,255.5 | 1,575.5 | 4.61× faster |
| 2D vector cross product | pre-existing rows | 334.7 | 72.5 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 3D vector addition | existing row, tuple as right operand | 476.5 | 103.0 | 4.63× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,880.0 | 620.0 | 4.65× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 185.0 | 4.65× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,685.0 | 360.0 | 4.68× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,250.0 | 905.0 | 4.70× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 170.0 | 4.71× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 170.0 | 4.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,665.0 | 990.0 | 4.71× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,715.0 | 1,000.0 | 4.71× faster |
| rad2deg | 1,024 elements | 1,207.3 | 255.4 | 4.73× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 205.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,200.0 | 2,349.5 | 4.77× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 180.0 | 4.78× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,005.0 | 210.0 | 4.79× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,820.0 | 380.0 | 4.79× faster |
| interp.unordered | 3 elements | 558.5 | 116.5 | 4.79× faster |
| clip | 1,024 elements | 1,719.6 | 357.0 | 4.82× faster |
| interp | 3 elements | 556.5 | 115.5 | 4.82× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 165.0 | 4.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| dot | 3 elements | 360.9 | 73.9 | 4.88× faster |
| argwhere | 1,024 elements | 3,578.1 | 731.6 | 4.89× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 200.0 | 4.90× faster |
| 2D vector dot product | pre-existing rows | 360.3 | 73.2 | 4.92× faster |
| operator.matmul | 1,024 elements | 882.0 | 178.5 | 4.94× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,400.0 | 2,300.0 | 4.96× faster |
| array | 1,024 elements | 18,684.0 | 3,758.6 | 4.97× faster |
| inner | 3 elements | 450.5 | 90.5 | 4.98× faster |
| 3D vector dot product | pre-existing rows | 371.7 | 74.0 | 5.02× faster |
| Array method: mean | 1,024 elements | 1,626.5 | 323.5 | 5.03× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 200.0 | 5.05× faster |
| degrees | 1,024 elements | 1,253.6 | 247.7 | 5.06× faster |
| inner | 1,024 elements | 893.0 | 176.0 | 5.07× faster |
| dot | 1,024 elements | 800.2 | 156.8 | 5.10× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,360.0 | 460.0 | 5.13× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 475.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 190.0 | 5.16× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,305.0 | 445.0 | 5.18× faster |
| squared length | 1,024 elements | 827.5 | 157.7 | 5.25× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,580.0 | 300.0 | 5.27× faster |
| linalg.det | 32 × 32 | 6,254.0 | 1,187.0 | 5.27× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,015.0 | 1,710.0 | 5.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| std | 1,024 elements | 6,016.5 | 1,136.0 | 5.30× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,930.0 | 930.0 | 5.30× faster |
| amin | 1,024 elements | 1,037.1 | 194.7 | 5.33× faster |
| squared length | 3 elements | 389.1 | 72.9 | 5.34× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,070.0 | 200.0 | 5.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 595.0 | 5.46× faster |
| determinant | 32 × 32 | 6,498.0 | 1,186.7 | 5.48× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,935.0 | 1,260.0 | 5.50× faster |
| 3D vector squared length | pre-existing rows | 383.8 | 69.4 | 5.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,665.0 | 480.0 | 5.55× faster |
| Output reuse: sum | 8 × 3, float64 | 1,340.0 | 240.0 | 5.58× faster |
| 2D vector squared length | pre-existing rows | 389.1 | 69.2 | 5.62× faster |
| amax | 1,024 elements | 1,042.5 | 185.0 | 5.64× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 220.0 | 5.68× faster |
| Array method: mean | 3 elements | 1,447.5 | 254.5 | 5.69× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,295.0 | 1,280.0 | 5.70× faster |
| argmin | 1,024 elements | 1,054.0 | 184.0 | 5.73× faster |
| Output reuse: amin | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,183.9 | 204.6 | 5.79× faster |
| isclose | 1,024 elements | 10,221.5 | 1,761.5 | 5.80× faster |
| ravel multi index | 1,024 elements | 3,712.0 | 639.5 | 5.80× faster |
| diagflat | 32 elements | 2,749.0 | 469.5 | 5.86× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,290.0 | 220.0 | 5.86× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,880.0 | 320.0 | 5.88× faster |
| Output reuse: all | 8 × 3, float64 | 1,295.0 | 220.0 | 5.89× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,190.0 | 540.0 | 5.91× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,850.0 | 310.0 | 5.97× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,420.0 | 5.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,285.0 | 1,720.0 | 5.98× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,034.9 | 1,675.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 430.0 | 6.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 220.0 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,055.0 | 1,670.0 | 6.02× faster |
| ones | 3 elements | 541.3 | 89.5 | 6.05× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,925.0 | 2,790.0 | 6.07× faster |
| Arguments: unique options | 512 elements | 17,530.0 | 2,835.0 | 6.18× faster |
| around | 3 elements | 728.0 | 117.0 | 6.22× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| hstack | 3 elements | 926.1 | 147.5 | 6.28× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 445.0 | 6.36× faster |
| argmax | 3 elements | 772.0 | 121.0 | 6.38× faster |
| argmin | 3 elements | 774.5 | 120.5 | 6.43× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,485.0 | 2,090.0 | 6.45× faster |
| zeros like | 1,024 elements | 962.4 | 148.9 | 6.46× faster |
| random.uniform | 3 elements | 1,128.5 | 174.0 | 6.49× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,725.0 | 420.0 | 6.49× faster |
| diagflat | 3 elements | 2,264.5 | 348.0 | 6.51× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 410.0 | 6.54× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,275.0 | 195.0 | 6.54× faster |
| ones like | 3 elements | 772.5 | 117.5 | 6.57× faster |
| outer | 3 elements | 1,102.5 | 167.0 | 6.60× faster |
| searchsorted | 3 elements | 646.5 | 97.5 | 6.63× faster |
| argsort | 3 elements, non-monotonic | 878.5 | 132.0 | 6.66× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,805.0 | 270.0 | 6.69× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,020.0 | 300.0 | 6.73× faster |
| sum | 1,024 elements | 1,147.6 | 169.8 | 6.76× faster |
| linspace | 1,024 elements | 3,192.9 | 466.2 | 6.85× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,490.0 | 800.0 | 6.86× faster |
| unique: return index | 8 elements | 2,750.0 | 400.0 | 6.88× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,260.0 | 180.0 | 7.00× faster |
| ptp | 3 elements | 1,402.5 | 200.0 | 7.01× faster |
| linspace: dtype=int64 | 8 samples | 3,300.0 | 470.0 | 7.02× faster |
| allclose | 1,024 elements | 11,629.0 | 1,650.5 | 7.05× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 250.0 | 7.08× faster |
| isneginf | 3 elements | 836.0 | 116.5 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 400.0 | 7.20× faster |
| tile | 1,024 elements | 2,352.5 | 325.0 | 7.24× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 950.0 | 7.26× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,310.0 | 180.0 | 7.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| any | 3 elements | 1,189.5 | 162.5 | 7.32× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,100.0 | 150.0 | 7.33× faster |
| round | 3 elements | 716.2 | 97.5 | 7.35× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,300.0 | 1,670.0 | 7.37× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,440.0 | 3,555.0 | 7.44× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,665.0 | 3,440.0 | 7.46× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,690.0 | 3,420.0 | 7.51× faster |
| cumsum | 3 elements | 1,014.0 | 134.5 | 7.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 900.0 | 7.56× faster |
| linspace: retstep=True | 8 samples | 2,675.0 | 350.0 | 7.64× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 320.0 | 7.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| prod | 3 elements | 952.5 | 123.5 | 7.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,379.9 | 3,410.0 | 7.74× faster |
| linspace: dtype=bool | 8 samples | 3,110.0 | 400.0 | 7.78× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,905.0 | 245.0 | 7.78× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,019.9 | 3,470.0 | 7.79× faster |
| nansum | 1,024 elements, finite/NaN | 4,371.0 | 558.0 | 7.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,175.0 | 3,445.0 | 7.89× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,370.0 | 3,440.0 | 7.96× faster |
| 2D vector squared distance | pre-existing rows | 622.1 | 78.1 | 7.97× faster |
| zeros like | 3 elements | 689.3 | 86.4 | 7.98× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,604.9 | 3,410.0 | 8.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 900.0 | 8.11× faster |
| indices | 2 × 2 | 1,675.0 | 206.5 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| any | 1,024 elements | 1,357.5 | 164.0 | 8.28× faster |
| 3D vector squared distance | pre-existing rows | 618.9 | 74.7 | 8.29× faster |
| squared distance | 3 elements | 615.5 | 73.5 | 8.37× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,470.0 | 175.0 | 8.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| sum | 3 elements | 953.7 | 112.2 | 8.50× faster |
| interp.periodic | 3 elements | 5,636.5 | 656.5 | 8.59× faster |
| Arguments: interp period | 8 elements | 6,145.0 | 710.0 | 8.65× faster |
| amin | 3 elements | 903.6 | 104.1 | 8.68× faster |
| interp.unordered | 1,024 elements | 48,535.5 | 5,577.0 | 8.70× faster |
| amax | 3 elements | 929.5 | 106.7 | 8.71× faster |
| cumprod | 3 elements | 982.6 | 112.5 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 205.0 | 8.83× faster |
| mean | 1,024 elements | 1,924.0 | 217.5 | 8.85× faster |
| isposinf | 3 elements | 1,020.0 | 115.0 | 8.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| 3D vector length (norm) | pre-existing rows | 762.7 | 84.7 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 750.0 | 9.07× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,000.0 | 220.0 | 9.09× faster |
| cross | 1,024 × 3 | 16,458.0 | 1,805.3 | 9.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| clip | 3 elements | 1,361.1 | 148.1 | 9.19× faster |
| 2D vector length (norm) | pre-existing rows | 793.9 | 85.2 | 9.32× faster |
| roll | 1,024 elements | 4,560.5 | 489.0 | 9.33× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| fabs | 1,024 elements | 2,136.0 | 227.0 | 9.41× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,360.0 | 250.0 | 9.44× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 510.0 | 9.57× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,925.0 | 200.0 | 9.62× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 240.0 | 9.75× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,665.0 | 170.0 | 9.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| linalg.norm | 3 elements | 801.3 | 80.1 | 10.00× faster |
| 2D vector distance | pre-existing rows | 1,052.9 | 103.8 | 10.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 3D vector distance | pre-existing rows | 1,048.8 | 103.0 | 10.18× faster |
| all | 3 elements | 1,132.2 | 110.8 | 10.22× faster |
| distance | 3 elements | 1,072.5 | 103.6 | 10.35× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,473.0 | 1,864.5 | 10.44× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 290.0 | 10.59× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,444.9 | 780.0 | 10.83× faster |
| nansum | 3 elements, finite/NaN | 2,367.5 | 217.0 | 10.91× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,690.0 | 1,664.0 | 11.23× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| mean | 3 elements | 1,787.5 | 154.0 | 11.61× faster |
| Output reuse: std | 8 × 3, float64 | 5,590.0 | 460.0 | 12.15× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,300.0 | 600.0 | 12.17× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,810.0 | 230.0 | 12.22× faster |
| determinant | 3 × 3 | 1,506.4 | 123.0 | 12.25× faster |
| Output reuse: all | 512 × 3, float64 | 5,855.0 | 475.0 | 12.33× faster |
| random.randint | 3 elements | 2,796.0 | 225.0 | 12.43× faster |
| Output reuse: var | 8 × 3, float64 | 5,270.0 | 410.0 | 12.85× faster |
| 2D vector normalization | pre-existing rows | 1,184.2 | 91.4 | 12.96× faster |
| 3D vector normalization | pre-existing rows | 1,201.5 | 92.1 | 13.05× faster |
| normalize | 3 elements | 1,153.7 | 87.1 | 13.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,430.0 | 2,070.0 | 13.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,340.0 | 2,060.0 | 13.27× faster |
| roll | 3 elements | 4,235.5 | 319.0 | 13.28× faster |
| linspace | 3 elements | 2,470.0 | 183.8 | 13.44× faster |
| linalg.det | 3 × 3 | 1,565.6 | 116.5 | 13.44× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,765.0 | 2,050.0 | 13.54× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,695.0 | 2,030.0 | 13.64× faster |
| unique: return counts | 8 elements | 5,050.0 | 360.0 | 14.03× faster |
| Arguments: unique equal nan | 8 elements | 5,245.0 | 370.0 | 14.18× faster |
| argwhere | 3 elements | 1,550.8 | 107.1 | 14.48× faster |
| nanmax | 3 elements, finite/NaN | 1,629.5 | 108.0 | 15.09× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,860.0 | 520.0 | 15.12× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,410.0 | 350.0 | 15.46× faster |
| nanmin | 3 elements, finite/NaN | 1,656.5 | 106.5 | 15.55× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,780.0 | 560.0 | 15.68× faster |
| Arguments: var correction | 8 × 3, float64 | 5,680.0 | 350.0 | 16.23× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,669.9 | 1,580.0 | 16.25× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,740.0 | 1,580.0 | 16.29× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,745.0 | 350.0 | 16.41× faster |
| Array protocol: contains | 3 int64 elements | 1,069.1 | 64.6 | 16.55× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,625.0 | 330.0 | 17.05× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,494.9 | 1,550.0 | 17.09× faster |
| tile | 3 elements | 3,092.5 | 180.0 | 17.18× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,915.0 | 340.0 | 17.40× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,245.0 | 1,550.0 | 17.58× faster |
| Arguments: unique options | 8 elements | 9,370.0 | 530.0 | 17.68× faster |
| Arguments: std correction | 8 × 3, float64 | 5,980.0 | 320.0 | 18.69× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,195.0 | 810.0 | 19.99× faster |
| std | 3 elements | 5,227.5 | 223.5 | 23.39× faster |
| unique | 3 elements | 5,000.0 | 198.7 | 25.16× faster |
| isclose | 3 elements | 8,307.0 | 268.0 | 31.00× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,755.0 | 650.0 | 31.93× faster |
| unique: axis=0, return counts | 512 × 2 | 137,309.9 | 4,250.0 | 32.31× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,654.9 | 4,530.0 | 33.26× faster |
| unique: axis=0, return index | 8 × 2 | 16,235.0 | 460.0 | 35.29× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,925.0 | 620.0 | 35.36× faster |
| unique: axis=0, return index | 512 × 2 | 143,169.9 | 3,870.0 | 36.99× faster |
| unique: axis=0, return counts | 8 × 2 | 18,145.0 | 480.0 | 37.80× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 204,200.0 | 4,980.0 | 41.00× faster |
| allclose | 3 elements | 9,474.0 | 149.5 | 63.37× faster |
| cross | 3 elements | 11,171.5 | 90.7 | 123.17× faster |
| Array protocol: repr | 3 int64 elements | 12,923.0 | 103.3 | 125.10× faster |
| 3D vector cross product | pre-existing rows | 11,764.5 | 90.7 | 129.71× faster |
| coplanar | 4 points | 13,604.0 | 51.5 | 264.16× faster |
| coplanar | 1,024 points | 718,894.4 | 1,028.5 | 698.97× faster |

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
