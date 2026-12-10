# nvarray full benchmark (aarch64, linux)

**2026-12-10 10:16 MST** · **4018 benchmark measurements** · **2009 NumPy comparisons**

nvarray faster than NumPy: **2001/2009**
Median nvarray vs NumPy: **2.08× faster** · Average nvarray vs NumPy: **3.63× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 65.5 | 69.5 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| empty **NumPy wins** | 1,024 elements | 142.7 | 147.9 | 1.04× slower |
| zeros **NumPy wins** | 1,024 elements | 202.6 | 209.7 | 1.04× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 211.2 | 218.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 69.0 | 1.02× slower |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Array protocol: len | 3 int64 elements | 53.5 | 53.4 | 1.00× faster |
| Array method: tolist | 3 elements | 128.5 | 125.6 | 1.02× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,056.8 | 70,451.2 | 1.05× faster |
| Array method: tolist | 1,024 elements | 15,828.1 | 15,043.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,824.3 | 84,295.8 | 1.05× faster |
| nvarray | 1,024 elements | 205.2 | 192.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,243.1 | 1,136.5 | 1.09× faster |
| Array method: tobytes | 3 elements | 96.8 | 87.6 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,714.3 | 65,649.7 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 281.3 | 251.6 | 1.12× faster |
| nvarray | 3 elements | 130.3 | 115.8 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 223.0 | 196.5 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,421.7 | 1,251.7 | 1.14× faster |
| empty | 3 elements | 125.3 | 110.1 | 1.14× faster |
| Array method: transpose | 1,024 elements | 183.0 | 160.5 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,793.7 | 51,352.7 | 1.14× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 840.0 | 1.15× faster |
| zeros | 3 elements | 130.3 | 112.1 | 1.16× faster |
| Array method: transpose | 3 elements | 186.5 | 157.5 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.0 | 124.0 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| divide | 1,024 elements | 462.9 | 388.9 | 1.19× faster |
| true divide | 1,024 elements | 478.3 | 397.8 | 1.20× faster |
| fromiter | 1,024 elements | 13,508.6 | 11,226.0 | 1.20× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 370.0 | 1.22× faster |
| add | 1,024 elements | 438.5 | 360.3 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| arange | 1,024 elements | 613.9 | 499.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| unique: return counts | 512 elements | 7,165.0 | 5,820.0 | 1.23× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,830.1 | 11,170.1 | 1.24× faster |
| subtract | 1,024 elements | 460.2 | 371.1 | 1.24× faster |
| integer multiply | 1,024 elements, int64 | 617.2 | 495.9 | 1.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,765.1 | 11,035.1 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,690.0 | 1,353.5 | 1.25× faster |
| concatenate | 3 elements | 396.5 | 317.5 | 1.25× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,010.0 | 11,190.1 | 1.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 790.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 166.6 | 132.9 | 1.25× faster |
| interp | 1,024 elements | 3,289.0 | 2,617.0 | 1.26× faster |
| Arguments: empty like shape | 512 × 3, float64 | 340.0 | 270.0 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 7,700.0 | 1.26× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 790.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,200.0 | 1.27× faster |
| Arguments: fromiter count | 512 Python integers | 7,320.1 | 5,730.1 | 1.28× faster |
| Output reuse: sqrt | 512 × 3, float64 | 850.0 | 665.0 | 1.28× faster |
| sign | 1,024 elements | 705.8 | 551.6 | 1.28× faster |
| arctan | 1,024 elements | 3,456.0 | 2,698.0 | 1.28× faster |
| Array method: flatten | 1,024 elements | 320.8 | 250.4 | 1.28× faster |
| multiply | 1,024 elements | 451.1 | 352.1 | 1.28× faster |
| integer power | 1,024 elements, int64 | 1,481.5 | 1,155.8 | 1.28× faster |
| integer pow | 1,024 elements, int64 | 1,483.2 | 1,155.6 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,100.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 3 elements | 112.0 | 86.8 | 1.29× faster |
| Array method: ravel | 1,024 elements | 111.9 | 86.7 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| random.rand | 1,024 elements | 3,881.5 | 2,999.0 | 1.29× faster |
| minimum | 1,024 elements | 442.2 | 341.3 | 1.30× faster |
| Array method: copy | 1,024 elements | 308.4 | 237.8 | 1.30× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 7,300.0 | 1.30× faster |
| integer operator.power | 1,024 elements, int64 | 1,512.7 | 1,158.9 | 1.31× faster |
| unique: return index | 512 elements | 8,580.1 | 6,490.0 | 1.32× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,590.0 | 2,715.0 | 1.32× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 520.0 | 1.33× faster |
| integer maximum | 1,024 elements, int64 | 444.4 | 334.4 | 1.33× faster |
| Array method: copy | 3 elements | 167.4 | 125.9 | 1.33× faster |
| squeeze | 1 × 3 | 236.5 | 177.5 | 1.33× faster |
| imag | 1,024 elements | 300.5 | 225.5 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| sqrt out | 512 elements | 480.0 | 360.0 | 1.33× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 270.0 | 1.33× faster |
| concatenate | 1,024 elements | 732.5 | 546.0 | 1.34× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 350.0 | 1.34× faster |
| count nonzero | 1,024 elements | 513.5 | 381.0 | 1.35× faster |
| where(condition): 1d | 8 elements | 310.0 | 230.0 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,368.1 | 1,014.6 | 1.35× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| sqrt | 1,024 elements | 617.2 | 457.0 | 1.35× faster |
| unique | 1,024 elements | 8,187.7 | 6,057.9 | 1.35× faster |
| Array method: flatten | 3 elements | 180.5 | 133.5 | 1.35× faster |
| Array method: astype | 1,024 elements | 451.9 | 334.1 | 1.35× faster |
| integer less equal | 1,024 elements, int64 | 402.4 | 296.9 | 1.36× faster |
| integer operator.multiply | 1,024 elements, int64 | 647.5 | 477.3 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 950.0 | 700.0 | 1.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 700.0 | 1.36× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 280.0 | 1.36× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 420.0 | 1.36× faster |
| maximum | 1,024 elements | 461.6 | 339.5 | 1.36× faster |
| Arguments: empty like shape | 8 × 3, float64 | 355.0 | 260.0 | 1.37× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,630.0 | 1.37× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 350.0 | 1.37× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,750.0 | 2,000.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| logical xor | 1,024 elements | 860.4 | 624.6 | 1.38× faster |
| trunc | 1,024 elements | 415.5 | 301.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| atleast 1d | 3 elements | 202.5 | 146.0 | 1.39× faster |
| isnan | 1,024 elements | 380.5 | 273.0 | 1.39× faster |
| atleast 1d | 1,024 elements | 203.5 | 146.0 | 1.39× faster |
| isinf | 1,024 elements | 387.0 | 277.5 | 1.39× faster |
| hypot | 1,024 elements | 4,488.6 | 3,216.8 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 6,800.0 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,800.0 | 1.40× faster |
| mod | 3 elements | 256.3 | 183.1 | 1.40× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 750.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| less | 1,024 elements | 408.0 | 291.4 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,197.2 | 853.8 | 1.40× faster |
| array | 3 elements | 227.3 | 162.1 | 1.40× faster |
| multiply | 3 elements | 252.6 | 180.1 | 1.40× faster |
| Output reuse: isfinite | 512 × 3, float64 | 435.0 | 310.0 | 1.40× faster |
| radians | 3 elements | 227.9 | 162.3 | 1.40× faster |
| flip | 1,024 elements | 348.5 | 248.0 | 1.41× faster |
| integer equal | 1,024 elements, int64 | 401.6 | 285.3 | 1.41× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| integer greater | 1,024 elements, int64 | 403.0 | 284.9 | 1.41× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,330.0 | 940.0 | 1.41× faster |
| deg2rad | 3 elements | 219.7 | 155.2 | 1.42× faster |
| greater equal | 1,024 elements | 405.6 | 286.5 | 1.42× faster |
| flip | 3 elements | 350.5 | 247.5 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 850.0 | 600.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 600.0 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| bincount | 3 elements | 253.0 | 178.5 | 1.42× faster |
| integer minimum | 1,024 elements, int64 | 448.5 | 316.4 | 1.42× faster |
| fmin | 1,024 elements | 467.5 | 329.0 | 1.42× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 570.0 | 1.42× faster |
| integer operator.greater equal | 1,024 elements, int64 | 431.9 | 303.9 | 1.42× faster |
| remainder | 3 elements | 255.4 | 179.7 | 1.42× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 910.0 | 640.0 | 1.42× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 450.0 | 1.42× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 450.0 | 1.42× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 450.0 | 1.42× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| integer less | 1,024 elements, int64 | 421.9 | 296.0 | 1.43× faster |
| rad2deg | 3 elements | 221.1 | 155.1 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,235.0 | 1.43× faster |
| degrees | 3 elements | 222.2 | 155.6 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.5 | 700.0 | 1.43× faster |
| divmod | 1,024 elements | 5,251.3 | 3,669.8 | 1.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 2,200.0 | 1.43× faster |
| operator.divmod | 1,024 elements | 1,899.3 | 1,324.5 | 1.43× faster |
| integer greater equal | 1,024 elements, int64 | 410.3 | 286.1 | 1.43× faster |
| equal | 1,024 elements | 432.5 | 301.5 | 1.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.0 | 850.0 | 1.44× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 410.0 | 1.44× faster |
| where(condition): 2d | 8 × 2 | 475.0 | 330.0 | 1.44× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 500.0 | 1.44× faster |
| random.seed | seed value | 1,376.0 | 955.5 | 1.44× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,300.0 | 900.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,725.5 | 1,884.1 | 1.45× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 290.0 | 1.45× faster |
| integer operator.less | 1,024 elements, int64 | 423.7 | 292.5 | 1.45× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 3,450.5 | 1.45× faster |
| add | 3 elements | 249.0 | 171.7 | 1.45× faster |
| var | 1,024 elements | 5,634.0 | 3,879.5 | 1.45× faster |
| var | 3 elements | 4,816.0 | 3,312.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 550.0 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,155.0 | 4,910.0 | 1.46× faster |
| fabs | 3 elements | 234.0 | 160.5 | 1.46× faster |
| less equal | 1,024 elements | 419.0 | 286.7 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,600.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,600.0 | 1.46× faster |
| bitwise or | 1,024 elements | 481.4 | 329.1 | 1.46× faster |
| greater | 1,024 elements | 424.0 | 289.6 | 1.46× faster |
| bitwise and | 1,024 elements | 468.5 | 319.9 | 1.46× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 750.0 | 1.47× faster |
| integer divmod | 1,024 elements, int64 | 1,917.0 | 1,305.2 | 1.47× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 3,400.0 | 1.47× faster |
| Array method: reshape | 3 elements | 174.7 | 118.7 | 1.47× faster |
| pow | 3 elements | 270.0 | 183.4 | 1.47× faster |
| bitwise xor | 1,024 elements | 478.5 | 325.0 | 1.47× faster |
| trunc | 3 elements | 239.0 | 162.0 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,266.4 | 857.5 | 1.48× faster |
| fmax | 1,024 elements | 478.5 | 324.0 | 1.48× faster |
| integer operator.greater | 1,024 elements, int64 | 423.8 | 286.8 | 1.48× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.9 | 178.4 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 2,500.0 | 1.48× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.5 | 2,500.0 | 1.48× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 770.0 | 520.0 | 1.48× faster |
| integer remainder | 1,024 elements, int64 | 1,619.7 | 1,093.7 | 1.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,340.0 | 1,580.0 | 1.48× faster |
| array split | 1,024 elements | 4,452.0 | 3,004.5 | 1.48× faster |
| 3D vector subtraction | pre-existing rows | 265.5 | 179.1 | 1.48× faster |
| floor divide | 3 elements | 258.4 | 174.3 | 1.48× faster |
| fmax | 3 elements | 264.0 | 178.0 | 1.48× faster |
| log1p | 1,024 elements | 4,996.0 | 3,368.5 | 1.48× faster |
| integer mod | 1,024 elements, int64 | 1,625.5 | 1,093.0 | 1.49× faster |
| fmin.different | 1,024 elements | 438.0 | 294.5 | 1.49× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 8,000.0 | 1.49× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 470.0 | 1.49× faster |
| integer subtract | 1,024 elements, int64 | 476.5 | 319.9 | 1.49× faster |
| square | 1,024 elements | 414.5 | 277.5 | 1.49× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,950.0 | 8,000.0 | 1.49× faster |
| vecdot | 1,024 elements | 844.0 | 565.0 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,340.0 | 1.49× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,315.0 | 880.0 | 1.49× faster |
| empty like | 1,024 elements | 241.0 | 161.0 | 1.50× faster |
| integer operator.less equal | 1,024 elements, int64 | 429.3 | 286.3 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,350.0 | 900.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,350.0 | 900.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,400.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 3,400.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.5 | 700.0 | 1.50× faster |
| floor | 1,024 elements | 394.5 | 262.7 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 525.0 | 1.50× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,735.2 | 1,152.8 | 1.51× faster |
| iterable | 3 elements | 110.0 | 73.0 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,450.0 | 1.51× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,450.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,250.0 | 1.51× faster |
| subtract | 3 elements | 257.2 | 170.4 | 1.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,095.1 | 4,700.0 | 1.51× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 506.4 | 335.4 | 1.51× faster |
| round.decimals | 1,024 elements | 2,180.0 | 1,442.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,155.0 | 4,060.0 | 1.52× faster |
| indices | 32 × 32 | 2,383.5 | 1,570.0 | 1.52× faster |
| float64 | scalar 3 | 124.5 | 82.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,150.1 | 4,030.0 | 1.53× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| square | 3 elements | 240.5 | 157.5 | 1.53× faster |
| conjugate | 3 elements | 237.5 | 155.5 | 1.53× faster |
| Array method: all | 1,024 elements | 784.0 | 513.2 | 1.53× faster |
| fromiter | 3 elements | 435.0 | 284.5 | 1.53× faster |
| integer not equal | 1,024 elements, int64 | 436.9 | 285.7 | 1.53× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 170.0 | 1.53× faster |
| power | 3 elements | 281.9 | 184.3 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 1,990.0 | 1,300.0 | 1.53× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,200.0 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| iterable | 1,024 elements | 111.5 | 72.5 | 1.54× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 7,150.0 | 1.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| float64 | scalar 1,024 | 125.5 | 81.5 | 1.54× faster |
| operator.xor | 1,024 elements | 492.0 | 319.4 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,050.0 | 1.54× faster |
| floor divide | 1,024 elements | 4,939.3 | 3,202.0 | 1.54× faster |
| fmin | 3 elements | 267.0 | 173.0 | 1.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,060.0 | 1,980.0 | 1.55× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 550.0 | 1.55× faster |
| Arguments: take wrap | 8 × 3, float64 | 805.0 | 520.0 | 1.55× faster |
| 3D vector addition | pre-existing rows | 265.9 | 171.6 | 1.55× faster |
| 2D vector addition | pre-existing rows | 278.7 | 179.4 | 1.55× faster |
| integer operator.subtract | 1,024 elements, int64 | 505.4 | 325.3 | 1.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.9 | 170.4 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| around.decimals | 1,024 elements | 2,208.5 | 1,419.5 | 1.56× faster |
| 2D vector subtraction | pre-existing rows | 264.9 | 170.2 | 1.56× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,500.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| integer operator.equal | 1,024 elements, int64 | 447.9 | 287.1 | 1.56× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 550.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,720.0 | 1.56× faster |
| absolute | 1,024 elements | 375.9 | 240.2 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| right shift | 1,024 elements | 558.4 | 356.4 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.5 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: round | 512 × 3, float64 | 990.0 | 630.0 | 1.57× faster |
| copysign | 3 elements | 258.5 | 164.5 | 1.57× faster |
| take | 1,024 elements | 1,366.5 | 869.5 | 1.57× faster |
| left shift | 1,024 elements | 532.1 | 337.7 | 1.58× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 4,650.0 | 1.58× faster |
| operator.left shift | 1,024 elements | 529.7 | 335.2 | 1.58× faster |
| log | 1,024 elements | 3,677.5 | 2,326.5 | 1.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,150.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 3,350.0 | 1.58× faster |
| logical or | 1,024 elements | 752.6 | 475.6 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 950.0 | 600.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,800.0 | 1.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,243.1 | 783.8 | 1.59× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 750.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| isfinite | 1,024 elements | 376.5 | 237.0 | 1.59× faster |
| rint | 1,024 elements | 414.0 | 260.5 | 1.59× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 237.0 | 149.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,200.0 | 1.59× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,370.0 | 860.0 | 1.59× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 590.0 | 1.59× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 690.0 | 1.59× faster |
| signbit | 1,024 elements | 356.0 | 223.0 | 1.60× faster |
| operator.right shift | 1,024 elements | 576.0 | 360.7 | 1.60× faster |
| log2 | 1,024 elements | 3,675.5 | 2,301.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,250.0 | 1.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 8,000.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| random.uniform | 1,024 elements | 4,876.0 | 3,047.0 | 1.60× faster |
| pow | 1,024 elements | 6,827.6 | 4,262.2 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,750.0 | 9,200.0 | 1.60× faster |
| frombuffer.writable | 1,024 elements | 194.0 | 121.0 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,800.0 | 1.60× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,800.0 | 1.60× faster |
| arcsinh | 3 elements | 249.0 | 155.0 | 1.61× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,800.0 | 1.61× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| Arguments: bincount weights | 512 elements | 975.1 | 605.0 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 5,800.0 | 1.61× faster |
| rint | 3 elements | 231.5 | 143.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,550.0 | 2,200.0 | 1.61× faster |
| logical and | 1,024 elements | 755.1 | 467.9 | 1.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 650.0 | 1.62× faster |
| divide | 3 elements | 241.8 | 149.4 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| frombuffer.writable | 3 elements | 197.0 | 121.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,650.0 | 2,250.0 | 1.62× faster |
| sinh | 3 elements | 251.5 | 155.0 | 1.62× faster |
| integer operator.not equal | 1,024 elements, int64 | 465.8 | 287.0 | 1.62× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 521.4 | 321.1 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| negative | 1,024 elements | 366.3 | 225.3 | 1.63× faster |
| power | 1,024 elements | 7,184.5 | 4,417.5 | 1.63× faster |
| not equal | 1,024 elements | 467.1 | 287.2 | 1.63× faster |
| mod | 1,024 elements | 5,148.2 | 3,164.4 | 1.63× faster |
| expm1 | 3 elements | 239.5 | 147.0 | 1.63× faster |
| empty like | 3 elements | 213.5 | 131.0 | 1.63× faster |
| hypot | 3 elements | 246.7 | 151.3 | 1.63× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.5 | 6,800.0 | 1.63× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,750.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| arctan2 | 3 elements | 267.4 | 163.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,524.6 | 1,537.3 | 1.64× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| arctan | 3 elements | 236.0 | 143.5 | 1.64× faster |
| arcsin | 1,024 elements | 4,136.5 | 2,514.0 | 1.65× faster |
| arcsin | 3 elements | 243.0 | 147.5 | 1.65× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,600.0 | 970.0 | 1.65× faster |
| where(condition): 1d | 512 elements | 1,155.0 | 700.0 | 1.65× faster |
| Array method: astype | 3 elements | 219.3 | 132.9 | 1.65× faster |
| ceil | 1,024 elements | 394.0 | 238.6 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,500.0 | 1.65× faster |
| integer negative | 1,024 elements, int64 | 384.0 | 232.2 | 1.65× faster |
| arcsinh | 1,024 elements | 6,894.0 | 4,163.5 | 1.66× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,600.0 | 1.66× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,005.2 | 17,495.0 | 1.66× faster |
| true divide | 3 elements | 250.1 | 150.8 | 1.66× faster |
| log1p | 3 elements | 243.0 | 146.5 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 2,200.0 | 1.66× faster |
| logical or | 3 elements | 248.1 | 149.5 | 1.66× faster |
| remainder | 1,024 elements | 4,956.4 | 2,986.4 | 1.66× faster |
| logical xor | 3 elements | 251.1 | 151.1 | 1.66× faster |
| log10 | 3 elements | 247.0 | 148.5 | 1.66× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,930.0 | 4,160.0 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,300.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.1 | 6,310.0 | 1.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| fmin.different | 3 elements | 237.5 | 141.5 | 1.68× faster |
| imag | 3 elements | 211.5 | 126.0 | 1.68× faster |
| integer pow | 3 elements, int64 | 241.3 | 143.5 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| prod | 1,024 elements | 2,187.5 | 1,300.5 | 1.68× faster |
| maximum | 3 elements | 248.8 | 147.7 | 1.68× faster |
| atleast 2d | 3 elements | 382.5 | 227.0 | 1.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 800.0 | 1.69× faster |
| integer add | 1,024 elements, int64 | 499.0 | 295.7 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,250.0 | 1.69× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 225.0 | 1.69× faster |
| bitwise or | 3 elements | 243.4 | 144.1 | 1.69× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 490.0 | 290.0 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| ceil | 3 elements | 226.6 | 134.1 | 1.69× faster |
| log | 3 elements | 238.5 | 141.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 3,290.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,300.0 | 1.70× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| copy | 1,024 elements | 487.5 | 287.5 | 1.70× faster |
| log2 | 3 elements | 239.5 | 141.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| integer equal | 3 elements, int64 | 246.8 | 145.0 | 1.70× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 235.0 | 1.70× faster |
| exp | 3 elements | 241.0 | 141.5 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,400.0 | 1.70× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 540.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,050.0 | 1.71× faster |
| signbit | 3 elements | 236.5 | 138.5 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 6,500.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,985.0 | 1,160.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| bitwise and | 3 elements | 246.9 | 144.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.5 | 6,700.0 | 1.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,120.0 | 9,390.0 | 1.72× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,335.1 | 17,080.1 | 1.72× faster |
| integer operator.add | 1,024 elements, int64 | 494.8 | 287.9 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 2,500.0 | 1.72× faster |
| floor | 3 elements | 222.2 | 128.9 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| abs | 1,024 elements | 378.3 | 219.0 | 1.73× faster |
| isfinite | 3 elements | 240.5 | 139.0 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.5 | 6,700.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,250.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,500.0 | 1.73× faster |
| arange | 3 elements | 293.7 | 169.4 | 1.73× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| logical and | 3 elements | 247.9 | 142.6 | 1.74× faster |
| integer less | 3 elements, int64 | 252.3 | 145.0 | 1.74× faster |
| integer operator.negative | 1,024 elements, int64 | 381.2 | 219.0 | 1.74× faster |
| integer greater equal | 3 elements, int64 | 251.6 | 144.4 | 1.74× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,645.0 | 1.74× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 235.0 | 1.74× faster |
| isinf | 3 elements | 243.0 | 139.0 | 1.75× faster |
| minimum | 3 elements | 246.3 | 140.8 | 1.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| isnan | 3 elements | 246.0 | 140.0 | 1.76× faster |
| integer floor divide | 3 elements, int64 | 244.4 | 139.0 | 1.76× faster |
| integer divmod | 3 elements, int64 | 563.2 | 319.6 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| copy | 3 elements | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.1 | 170.0 | 1.77× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.1 | 3,510.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| ndim | 1,024 elements | 160.0 | 90.5 | 1.77× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 690.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 350.0 | 1.77× faster |
| integer power | 3 elements, int64 | 242.7 | 137.0 | 1.77× faster |
| ndim | 3 elements | 160.5 | 90.5 | 1.77× faster |
| integer not equal | 3 elements, int64 | 243.7 | 137.4 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.0 | 5,800.0 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| bitwise xor | 3 elements | 247.9 | 139.1 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 6,000.0 | 1.78× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 3,120.0 | 1.79× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,250.0 | 700.0 | 1.79× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 1,196.5 | 670.0 | 1.79× faster |
| not equal | 3 elements | 248.9 | 139.3 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,450.0 | 6,400.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| left shift | 3 elements | 248.2 | 138.7 | 1.79× faster |
| equal | 3 elements | 253.6 | 141.7 | 1.79× faster |
| integer divide | 1,024 elements, int64 | 1,211.6 | 676.9 | 1.79× faster |
| Output reuse: clip | 512 × 3, float64 | 1,790.0 | 1,000.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 6,300.0 | 1.79× faster |
| sin | 3 elements | 225.8 | 125.8 | 1.79× faster |
| greater equal | 3 elements | 250.4 | 139.4 | 1.80× faster |
| arccos | 3 elements | 224.5 | 124.9 | 1.80× faster |
| logical not | 1,024 elements | 693.3 | 385.6 | 1.80× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,000.5 | 1.80× faster |
| 3D vector component-wise division | pre-existing rows | 258.3 | 143.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 1,750.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| integer mod | 3 elements, int64 | 244.6 | 135.8 | 1.80× faster |
| less equal | 3 elements | 262.1 | 145.5 | 1.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,300.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,300.0 | 1.80× faster |
| right shift | 3 elements | 248.5 | 137.9 | 1.80× faster |
| operator.divmod | 3 elements | 605.3 | 335.6 | 1.80× faster |
| greater | 3 elements | 262.5 | 145.4 | 1.81× faster |
| integer minimum | 3 elements, int64 | 244.7 | 135.5 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 6,200.0 | 1.81× faster |
| bincount | 1,024 elements | 1,269.5 | 702.5 | 1.81× faster |
| cos | 3 elements | 227.5 | 125.7 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,800.0 | 1.81× faster |
| integer greater | 3 elements, int64 | 247.9 | 136.9 | 1.81× faster |
| less | 3 elements | 251.9 | 139.1 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,300.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,050.0 | 6,100.0 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 6,400.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D vector component-wise division | pre-existing rows | 260.4 | 143.6 | 1.81× faster |
| atleast 2d | 1,024 elements | 391.5 | 215.5 | 1.82× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 6,150.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 6,200.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,300.0 | 1.83× faster |
| expm1 | 1,024 elements | 3,884.0 | 2,127.5 | 1.83× faster |
| diagonal | 32 × 32 | 552.0 | 302.0 | 1.83× faster |
| frombuffer | 3 elements | 218.5 | 119.5 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| integer operator.less | 3 elements, int64 | 269.0 | 146.4 | 1.84× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,800.0 | 6,400.0 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| interp.periodic | 1,024 elements | 24,843.6 | 13,447.6 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 5,900.0 | 1.85× faster |
| frombuffer | 1,024 elements | 220.0 | 119.0 | 1.85× faster |
| 3D vector absolute value | pre-existing rows | 217.8 | 117.8 | 1.85× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,413.1 | 2,384.8 | 1.85× faster |
| integer less equal | 3 elements, int64 | 260.2 | 140.6 | 1.85× faster |
| integer subtract | 3 elements, int64 | 244.1 | 131.8 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 6,100.5 | 1.85× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,540.0 | 830.0 | 1.86× faster |
| integer add | 3 elements, int64 | 245.5 | 132.2 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| integer positive | 3 elements, int64 | 230.8 | 124.1 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,800.0 | 5,800.0 | 1.86× faster |
| exp | 1,024 elements | 3,222.0 | 1,727.5 | 1.87× faster |
| integer multiply | 3 elements, int64 | 244.3 | 130.7 | 1.87× faster |
| positive | 3 elements | 221.9 | 118.7 | 1.87× faster |
| operator.floordiv | 3 elements | 262.5 | 140.4 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 6,400.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: conjugate | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 373.5 | 198.5 | 1.88× faster |
| Output reuse: take | 512 × 3, float64 | 1,995.1 | 1,060.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,750.0 | 1.89× faster |
| integer positive | 1,024 elements, int64 | 440.4 | 233.5 | 1.89× faster |
| diagonal | 1 × 3 | 571.0 | 302.5 | 1.89× faster |
| split | 1,024 elements | 4,946.5 | 2,619.5 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| logical not | 3 elements | 223.9 | 118.4 | 1.89× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,950.1 | 4,200.0 | 1.89× faster |
| iscomplexobj | 1,024 elements | 198.0 | 104.5 | 1.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 5,340.0 | 1.90× faster |
| 2D vector absolute value | pre-existing rows | 216.2 | 113.9 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| integer operator.not equal | 3 elements, int64 | 266.7 | 140.3 | 1.90× faster |
| tan | 3 elements | 241.8 | 127.0 | 1.90× faster |
| integer negative | 3 elements, int64 | 234.8 | 123.3 | 1.90× faster |
| unravel index | 3 elements | 518.0 | 272.0 | 1.90× faster |
| integer operator.power | 3 elements, int64 | 263.4 | 138.3 | 1.90× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| integer maximum | 3 elements, int64 | 246.9 | 129.6 | 1.91× faster |
| bitwise not | 3 elements | 225.6 | 118.4 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 6,400.0 | 1.91× faster |
| integer absolute | 3 elements, int64 | 222.4 | 116.6 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| column stack | 1,024 elements | 1,717.0 | 899.0 | 1.91× faster |
| bitwise invert | 3 elements | 225.7 | 118.1 | 1.91× faster |
| sign | 3 elements | 226.0 | 118.1 | 1.91× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.2 | 141.1 | 1.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| invert | 3 elements | 237.9 | 124.1 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| iscomplexobj | 3 elements | 202.0 | 105.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,050.0 | 2,100.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| sqrt | 3 elements | 217.7 | 112.7 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| integer abs | 3 elements, int64 | 222.5 | 115.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 6,150.0 | 1.93× faster |
| integer operator.greater | 3 elements, int64 | 282.4 | 145.9 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| operator.right shift | 3 elements | 269.4 | 139.0 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 335.0 | 1.94× faster |
| integer operator.remainder | 3 elements, int64 | 271.6 | 139.8 | 1.94× faster |
| integer remainder | 3 elements, int64 | 259.5 | 133.4 | 1.95× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,635.1 | 15,205.1 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| integer operator.equal | 3 elements, int64 | 269.2 | 137.9 | 1.95× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,865.1 | 14,780.1 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 119.5 | 1.95× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.2 | 139.3 | 1.95× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,130.0 | 1.96× faster |
| cos | 1,024 elements | 4,333.9 | 2,215.0 | 1.96× faster |
| array split | 3 elements | 3,928.0 | 2,005.0 | 1.96× faster |
| integer operator.greater equal | 3 elements, int64 | 274.0 | 139.8 | 1.96× faster |
| bitwise invert | 1,024 elements | 455.1 | 232.2 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 260.0 | 1.96× faster |
| operator.left shift | 3 elements | 273.1 | 139.1 | 1.96× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.5 | 1,450.0 | 1.97× faster |
| operator.xor | 3 elements | 273.0 | 138.5 | 1.97× faster |
| bitwise not | 1,024 elements | 456.1 | 231.3 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,310.0 | 1,170.0 | 1.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 915.0 | 1.98× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,550.5 | 2,300.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,900.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 6,000.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 6,200.0 | 1.98× faster |
| integer absolute | 1,024 elements, int64 | 444.9 | 224.1 | 1.99× faster |
| normalize | 1,024 elements | 1,950.7 | 982.4 | 1.99× faster |
| absolute | 3 elements | 224.0 | 112.7 | 1.99× faster |
| integer operator.positive | 3 elements, int64 | 244.2 | 122.8 | 1.99× faster |
| integer abs | 1,024 elements, int64 | 465.8 | 233.9 | 1.99× faster |
| 3D vector unary plus | pre-existing rows | 234.8 | 117.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,450.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 260.0 | 2.00× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.5 | 2,300.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.5 | 1,400.0 | 2.00× faster |
| Array method: max | 1,024 elements | 469.6 | 234.2 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 3,903.0 | 1,944.6 | 2.01× faster |
| integer operator.negative | 3 elements, int64 | 236.1 | 117.2 | 2.01× faster |
| integer operator.multiply | 3 elements, int64 | 267.2 | 132.6 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 6,200.0 | 2.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 6,200.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 6,100.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 6,000.0 | 2.02× faster |
| Output reuse: invert | 512 × 3, int64 | 585.0 | 290.0 | 2.02× faster |
| negative | 3 elements | 238.5 | 118.2 | 2.02× faster |
| Array method: min | 1,024 elements | 482.0 | 238.7 | 2.02× faster |
| integer operator.subtract | 3 elements, int64 | 268.2 | 132.6 | 2.02× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 445.0 | 220.0 | 2.02× faster |
| copysign | 1,024 elements | 726.5 | 359.0 | 2.02× faster |
| 2D vector unary plus | pre-existing rows | 237.7 | 117.1 | 2.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.1 | 2,870.0 | 2.03× faster |
| integer operator.add | 3 elements, int64 | 269.0 | 132.4 | 2.03× faster |
| integer operator.less equal | 3 elements, int64 | 283.2 | 139.3 | 2.03× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 10,150.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,900.0 | 2.04× faster |
| iscomplex | 1,024 elements | 438.0 | 214.5 | 2.04× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 900.0 | 440.0 | 2.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,050.0 | 1,000.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,750.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,150.0 | 5,900.0 | 2.06× faster |
| isscalar | 1,024 elements | 534.5 | 259.5 | 2.06× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,540.1 | 14,810.1 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| Output reuse: left shift | 512 × 3, int64 | 785.0 | 380.0 | 2.07× faster |
| integer operator.invert | 3 elements, int64 | 241.1 | 116.7 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,450.0 | 2.07× faster |
| split | 3 elements | 4,394.5 | 2,123.0 | 2.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,050.0 | 4,850.0 | 2.07× faster |
| tan | 1,024 elements | 4,422.4 | 2,134.1 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.5 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 520.0 | 2.08× faster |
| size | 3 elements | 197.5 | 95.0 | 2.08× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,440.1 | 15,590.1 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| abs | 3 elements | 234.0 | 112.1 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 6,500.0 | 2.09× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| linalg.norm | 1,024 elements | 1,239.9 | 591.7 | 2.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,650.0 | 4,600.0 | 2.10× faster |
| integer operator.positive | 1,024 elements, int64 | 464.3 | 221.1 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 6,000.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| in-place bitwise or | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,050.5 | 500.0 | 2.10× faster |
| vstack | 1,024 elements | 1,659.0 | 787.5 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| integer operator.absolute | 1,024 elements, int64 | 480.7 | 227.6 | 2.11× faster |
| invert | 1,024 elements | 468.3 | 221.3 | 2.12× faster |
| integer operator.invert | 1,024 elements, int64 | 465.9 | 219.9 | 2.12× faster |
| size | 1,024 elements | 200.5 | 94.5 | 2.12× faster |
| iscomplex | 3 elements | 409.5 | 193.0 | 2.12× faster |
| isscalar | 3 elements | 537.0 | 253.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 3D vector negation | pre-existing rows | 238.1 | 111.9 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,200.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 500.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,195.0 | 8,020.0 | 2.14× faster |
| 2D vector negation | pre-existing rows | 237.5 | 110.6 | 2.15× faster |
| integer operator.absolute | 3 elements, int64 | 246.7 | 114.6 | 2.15× faster |
| Arguments: unique options | 512 elements | 17,265.0 | 8,020.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.5 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,500.0 | 695.0 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,800.0 | 5,000.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,700.0 | 2.17× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 340.0 | 2.18× faster |
| log10 | 1,024 elements | 5,276.5 | 2,422.5 | 2.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,400.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,050.0 | 1,400.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| Arguments: tobytes order | 8 × 3, float64 | 350.0 | 160.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| column stack | 3 elements | 1,134.5 | 514.5 | 2.21× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 195.0 | 2.21× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 5,800.0 | 2.21× faster |
| real | 3 elements | 157.0 | 71.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,100.0 | 2,300.0 | 2.22× faster |
| real | 1,024 elements | 157.5 | 71.0 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,090.0 | 490.0 | 2.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 445.0 | 200.0 | 2.23× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,350.5 | 6,000.0 | 2.23× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,025.0 | 460.0 | 2.23× faster |
| nonzero | 3 elements | 413.5 | 185.5 | 2.23× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,500.0 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,050.0 | 9,400.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,400.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,080.0 | 480.0 | 2.25× faster |
| Output reuse: stack | 512 × 3, float64 | 4,770.0 | 2,110.0 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| Arguments: index range | 512 × 3, float64 | 17,050.0 | 7,520.1 | 2.27× faster |
| full | 1,024 elements | 721.0 | 318.0 | 2.27× faster |
| eye | 32 × 32 | 1,007.5 | 444.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,400.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.5 | 5,500.0 | 2.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| full like | 1,024 elements | 869.0 | 379.0 | 2.29× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 1,270.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: power | 8 × 3, float64 | 600.0 | 260.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,250.0 | 5,300.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 670.0 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 470.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,400.0 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.5 | 1,400.0 | 2.32× faster |
| repeat | 1,024 elements | 1,852.0 | 797.0 | 2.32× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,300.0 | 2.33× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,015.0 | 4,730.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 470.0 | 2.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,450.0 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 5,200.0 | 2.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,150.0 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 2,000.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,700.0 | 2.35× faster |
| ones | 1,024 elements | 812.0 | 345.0 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| vstack | 3 elements | 1,275.5 | 541.0 | 2.36× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 670.0 | 2.36× faster |
| conjugate | 1,024 elements | 643.0 | 272.5 | 2.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,070.0 | 875.0 | 2.37× faster |
| where(condition): 2d | 512 × 2 | 4,095.1 | 1,730.0 | 2.37× faster |
| arccos | 1,024 elements | 4,513.5 | 1,903.5 | 2.37× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| array equiv | 1,024 elements | 1,299.5 | 547.0 | 2.38× faster |
| round.decimals | 3 elements | 1,623.5 | 680.0 | 2.39× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 810.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 5,300.0 | 2.40× faster |
| array equal | 1,024 elements | 1,085.5 | 453.0 | 2.40× faster |
| unravel index | 1,024 elements | 1,874.5 | 782.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| result type | 3 elements | 166.4 | 69.2 | 2.40× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,400.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,600.0 | 4,400.0 | 2.41× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 2,410.0 | 2.41× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,550.0 | 5,200.0 | 2.41× faster |
| diag | 3 elements | 811.0 | 336.0 | 2.41× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,065.0 | 3,340.0 | 2.41× faster |
| sinh | 1,024 elements | 6,447.0 | 2,667.0 | 2.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,600.0 | 5,200.0 | 2.42× faster |
| Array method: min | 3 elements | 359.6 | 148.4 | 2.42× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,975.0 | 3,290.0 | 2.42× faster |
| Array method: max | 3 elements | 382.2 | 157.5 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,150.0 | 5,000.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,500.0 | 2.43× faster |
| result type | 1,024 elements | 174.3 | 71.6 | 2.43× faster |
| around.decimals | 3 elements | 1,642.0 | 674.5 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,171.0 | 3,765.5 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 320.0 | 2.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 6,600.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,800.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 5,000.0 | 2.46× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 2,600.0 | 2.46× faster |
| divmod | 3 elements | 571.8 | 231.8 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 2,500.0 | 2.48× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,530.0 | 1,020.0 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 8,200.0 | 3,300.0 | 2.48× faster |
| eye | 2 × 2 | 764.5 | 307.5 | 2.49× faster |
| bool | scalar 3 | 184.0 | 74.0 | 2.49× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 510.0 | 2.49× faster |
| Array method: prod | 3 elements | 436.0 | 175.0 | 2.49× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 2,720.0 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,000.0 | 2,000.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| bool | scalar 1,024 | 185.0 | 74.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.1 | 1,420.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,150.0 | 2.52× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 475.0 | 2.53× faster |
| diag | 32 elements | 1,172.5 | 464.0 | 2.53× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,565.0 | 1,410.0 | 2.53× faster |
| Output reuse: equal | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| Arguments: unique equal nan | 512 elements | 6,970.1 | 2,750.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.5 | 1,300.0 | 2.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,550.0 | 1,000.0 | 2.55× faster |
| Output reuse: less | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| Output reuse: greater | 8 × 3, float64 | 435.0 | 170.0 | 2.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 295.0 | 2.58× faster |
| random.rand | 3 elements | 450.0 | 174.5 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,200.0 | 2.58× faster |
| positive | 1,024 elements | 604.3 | 233.9 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| nonzero | 1,024 elements | 2,293.5 | 885.0 | 2.59× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,760.1 | 2.60× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 404.2 | 155.6 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 2,500.0 | 2.60× faster |
| Arguments: tobytes order | 512 × 3, float64 | 860.0 | 330.0 | 2.61× faster |
| shape | 1,024 elements | 181.5 | 69.5 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 650.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| sort | 3 elements, non-monotonic | 589.5 | 225.0 | 2.62× faster |
| shape | 3 elements | 182.5 | 69.5 | 2.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,950.0 | 740.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,900.0 | 2.64× faster |
| stack | 1,024 elements | 1,779.6 | 673.7 | 2.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| Output reuse: conjugate | 512 × 3, float64 | 820.0 | 310.0 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,100.0 | 5,700.0 | 2.65× faster |
| transpose | 16 × 64 | 306.0 | 115.5 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.5 | 5,800.0 | 2.66× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,480.0 | 2.66× faster |
| squared distance | 1,024 elements | 1,272.3 | 478.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| in-place left shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| array equiv | 3 elements | 1,039.0 | 389.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,250.0 | 5,700.0 | 2.68× faster |
| Array method: any | 3 elements | 735.0 | 274.5 | 2.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 855.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,600.0 | 2.69× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,990.0 | 740.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 5,800.0 | 2.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 870.0 | 2.69× faster |
| reshape | 1,024 elements | 525.5 | 195.0 | 2.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,400.0 | 2.71× faster |
| arctan2 | 1,024 elements | 8,740.1 | 3,227.1 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,400.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| transpose | 1 × 3 | 314.0 | 115.5 | 2.72× faster |
| sin out | 512 elements | 2,250.0 | 825.0 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,100.0 | 2.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,200.0 | 3,000.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,401.0 | 6,000.0 | 2.73× faster |
| outer | 1,024 elements | 6,453.5 | 2,360.5 | 2.73× faster |
| sin | 1,024 elements | 4,012.8 | 1,463.7 | 2.74× faster |
| diff | 1,024 elements | 1,805.5 | 655.0 | 2.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,550.0 | 2.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 510.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 296.0 | 105.5 | 2.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,400.0 | 2.83× faster |
| Output reuse: stack | 8 × 3, float64 | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 950.0 | 2.84× faster |
| Output reuse: positive | 512 × 3, float64 | 825.0 | 290.0 | 2.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| count nonzero | 3 elements | 226.5 | 79.0 | 2.87× faster |
| array equal | 3 elements | 853.0 | 297.5 | 2.87× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 5,300.5 | 2.87× faster |
| flatnonzero | 1,024 elements | 2,739.5 | 954.0 | 2.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| Output reuse: sin | 512 × 3, float64 | 6,170.0 | 2,140.0 | 2.88× faster |
| random.randint | 1,024 elements | 8,917.0 | 3,090.5 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 360.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 17,050.0 | 5,900.0 | 2.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,400.0 | 830.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 491.5 | 168.9 | 2.91× faster |
| all | 1,024 elements | 1,327.8 | 455.8 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,925.0 | 660.0 | 2.92× faster |
| reshape | 3 elements | 519.5 | 178.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.3 | 173.7 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 2,100.0 | 2.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.5 | 700.0 | 2.93× faster |
| identity | 32 × 32 | 1,388.5 | 472.0 | 2.94× faster |
| int64 | scalar 1,024 | 215.0 | 73.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| nanmax | 1,024 elements, finite/NaN | 1,819.5 | 615.0 | 2.96× faster |
| stack | 3 elements | 1,330.8 | 448.9 | 2.96× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,845.0 | 620.0 | 2.98× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 503.5 | 169.1 | 2.98× faster |
| intp | scalar 1,024 | 215.0 | 72.0 | 2.99× faster |
| intp | scalar 3 | 216.5 | 72.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,800.0 | 1,600.0 | 3.00× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 300.0 | 3.00× faster |
| fliplr | 3 elements | 274.5 | 91.5 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.5 | 700.0 | 3.00× faster |
| isneginf | 1,024 elements | 1,145.5 | 381.0 | 3.01× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,570.0 | 520.0 | 3.02× faster |
| Arguments: interp period | 512 elements | 10,050.0 | 3,320.0 | 3.03× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 512.2 | 168.8 | 3.03× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.6 | 167.6 | 3.03× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,695.6 | 7,452.8 | 3.05× faster |
| ravel multi index | 3 elements | 643.5 | 211.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 950.0 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 950.0 | 3.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 508.7 | 166.5 | 3.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 360.0 | 3.06× faster |
| int64 | scalar 3 | 218.5 | 71.5 | 3.06× faster |
| Arguments: index range | 8 × 3, float64 | 1,530.0 | 500.0 | 3.06× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 521.7 | 170.4 | 3.06× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 524.8 | 171.3 | 3.06× faster |
| trace | 32 × 32 | 796.5 | 259.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 2,100.0 | 3.07× faster |
| trace | 1 × 3 | 800.5 | 260.5 | 3.07× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 517.9 | 168.5 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,150.0 | 2,000.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| Array method: sum | 1,024 elements | 520.8 | 168.4 | 3.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 521.2 | 168.4 | 3.10× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 523.6 | 169.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 680.0 | 3.10× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 290.0 | 3.10× faster |
| 2D vector subtraction | existing row, tuple as left operand | 436.1 | 140.5 | 3.10× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 190.0 | 3.11× faster |
| nanmin | 1,024 elements, finite/NaN | 1,907.5 | 614.0 | 3.11× faster |
| flatnonzero | 3 elements | 786.0 | 253.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 530.6 | 170.2 | 3.12× faster |
| 2D vector addition | indexed row, tuple as left operand | 529.9 | 169.8 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,250.0 | 2,000.0 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| Array protocol: iter | 1,024 int64 elements | 21,844.6 | 6,972.1 | 3.13× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,285.0 | 410.0 | 3.13× faster |
| 2D vector subtraction | existing row, tuple as right operand | 431.2 | 137.5 | 3.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 290.0 | 3.14× faster |
| 2D vector addition | existing row, tuple as right operand | 433.7 | 138.2 | 3.14× faster |
| fliplr | 1,024 elements | 282.5 | 90.0 | 3.14× faster |
| broadcast arrays | 1,024 elements | 908.0 | 289.0 | 3.14× faster |
| Array protocol: iter | 3 int64 elements | 473.0 | 150.3 | 3.15× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 437.6 | 139.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.0 | 660.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| linspace: dtype=float64 | 512 samples | 3,540.0 | 1,120.0 | 3.16× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| diff | 3 elements | 1,376.0 | 433.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,350.0 | 1,050.0 | 3.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 670.0 | 3.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 427.2 | 133.7 | 3.20× faster |
| ones like | 1,024 elements | 1,063.0 | 332.5 | 3.20× faster |
| 2D vector addition | existing row, tuple as left operand | 429.1 | 134.2 | 3.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 3D vector addition | existing row, tuple as right operand | 447.8 | 139.6 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| frombuffer.offset | 3 elements | 418.0 | 129.5 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 418.0 | 129.5 | 3.23× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 3D vector addition | indexed row, tuple as right operand | 546.1 | 168.4 | 3.24× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.4 | 169.2 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| where | 3 elements | 499.0 | 152.1 | 3.28× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.5 | 133.3 | 3.28× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 660.0 | 3.29× faster |
| distance | 1,024 elements | 1,728.7 | 525.2 | 3.29× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,400.0 | 2,550.0 | 3.29× faster |
| degrees | 1,024 elements | 1,187.9 | 360.4 | 3.30× faster |
| integer divide | 3 elements, int64 | 516.4 | 156.3 | 3.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,920.0 | 580.0 | 3.31× faster |
| linspace: dtype=int64 | 512 samples | 4,305.0 | 1,300.0 | 3.31× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,270.0 | 685.0 | 3.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 551.6 | 166.1 | 3.32× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,860.0 | 560.0 | 3.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 444.6 | 133.8 | 3.32× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.2 | 134.4 | 3.33× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.9 | 126.9 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| argmax | 1,024 elements | 1,054.0 | 316.0 | 3.34× faster |
| integer true divide | 3 elements, int64 | 520.6 | 156.0 | 3.34× faster |
| 3D vector addition | existing row, tuple as left operand | 450.2 | 134.7 | 3.34× faster |
| 3D vector subtraction | existing row, tuple as right operand | 462.6 | 138.4 | 3.34× faster |
| rad2deg | 1,024 elements | 1,183.2 | 353.3 | 3.35× faster |
| full like | 3 elements | 633.0 | 189.0 | 3.35× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,000.0 | 3.35× faster |
| Array method: any | 1,024 elements | 898.0 | 268.0 | 3.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,950.0 | 580.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 220.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| where | 1,024 elements | 1,065.0 | 315.9 | 3.37× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,050.0 | 1,200.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Array method: sum | 3 elements | 373.7 | 110.6 | 3.38× faster |
| identity | 2 × 2 | 1,120.5 | 331.5 | 3.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,365.0 | 4,240.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.5 | 900.0 | 3.39× faster |
| meshgrid | two 32-element vectors | 7,813.0 | 2,302.5 | 3.39× faster |
| deg2rad | 1,024 elements | 1,189.1 | 350.4 | 3.39× faster |
| matmul | 3 elements | 483.5 | 141.8 | 3.41× faster |
| linspace: retstep=True | 512 samples | 3,140.0 | 920.0 | 3.41× faster |
| Array protocol: repr | 1,024 int64 elements | 18,541.1 | 5,422.4 | 3.42× faster |
| moveaxis | 16 × 64 | 2,018.0 | 590.0 | 3.42× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,225.0 | 650.0 | 3.42× faster |
| broadcast arrays | 3 elements | 941.5 | 275.0 | 3.42× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.0 | 875.0 | 3.43× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 19,650.0 | 5,700.0 | 3.45× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.9 | 130.5 | 3.45× faster |
| cumprod | 1,024 elements | 4,650.7 | 1,348.6 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| Output reuse: sum | 512 × 3, float64 | 5,910.0 | 1,710.0 | 3.46× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,880.0 | 830.1 | 3.47× faster |
| moveaxis | 1 × 3 | 2,039.0 | 587.5 | 3.47× faster |
| Output reuse: std | 512 × 3, float64 | 17,170.1 | 4,910.1 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 220.0 | 3.50× faster |
| hstack | 1,024 elements | 1,415.8 | 403.2 | 3.51× faster |
| take | 3 elements | 679.5 | 193.0 | 3.52× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 480.0 | 3.52× faster |
| zeros like: dtype=bool | 512 elements | 845.1 | 240.0 | 3.52× faster |
| Arguments: searchsorted right | 512 elements | 810.0 | 230.0 | 3.52× faster |
| ix  | 1,024 elements | 1,651.5 | 467.9 | 3.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 490.0 | 3.53× faster |
| integer operator.true divide | 3 elements, int64 | 539.8 | 152.7 | 3.54× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 465.6 | 131.4 | 3.54× faster |
| radians | 1,024 elements | 1,202.4 | 339.3 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| Arguments: std dtype | 512 × 3, float64 | 17,085.1 | 4,810.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| Output reuse: argmin | 8 × 3, float64 | 785.1 | 220.0 | 3.57× faster |
| full | 3 elements | 482.0 | 135.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 470.0 | 3.57× faster |
| around | 1,024 elements | 903.5 | 252.5 | 3.58× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 380.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,200.0 | 3.58× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,365.0 | 380.0 | 3.59× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,005.1 | 1,390.0 | 3.60× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 459.9 | 127.6 | 3.60× faster |
| linspace: dtype=bool | 512 samples | 3,860.1 | 1,070.0 | 3.61× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,040.0 | 1,390.0 | 3.63× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 620.0 | 3.63× faster |
| vecdot | 3 elements | 408.5 | 112.5 | 3.63× faster |
| integer operator.matmul | 3 elements, int64 | 472.1 | 130.0 | 3.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,360.0 | 4,750.0 | 3.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,885.0 | 1,600.1 | 3.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| rollaxis | 16 × 64 | 498.0 | 134.5 | 3.70× faster |
| rollaxis | 1 × 3 | 500.5 | 135.0 | 3.71× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,780.0 | 480.0 | 3.71× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,335.0 | 360.0 | 3.71× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,280.0 | 3.71× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,280.0 | 3.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,330.1 | 3,580.1 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 800.0 | 3.75× faster |
| broadcast shapes | 1,024 elements | 885.5 | 236.0 | 3.75× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 220.0 | 3.77× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 220.0 | 3.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 220.0 | 3.82× faster |
| isposinf | 1,024 elements | 1,473.0 | 382.5 | 3.85× faster |
| ix  | 3 elements | 1,755.8 | 455.9 | 3.85× faster |
| round | 1,024 elements | 889.3 | 230.6 | 3.86× faster |
| Arguments: std correction | 512 × 3, float64 | 18,205.1 | 4,720.0 | 3.86× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 850.0 | 220.0 | 3.86× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,780.0 | 460.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| broadcast shapes | 3 elements | 907.5 | 234.0 | 3.88× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,300.0 | 850.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,015.0 | 2,310.0 | 3.90× faster |
| interp.unordered | 3 elements | 593.0 | 150.5 | 3.94× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 260.0 | 3.96× faster |
| interp | 3 elements | 560.0 | 140.5 | 3.99× faster |
| clip | 1,024 elements | 1,696.4 | 425.4 | 3.99× faster |
| repeat | 3 elements | 675.0 | 169.0 | 3.99× faster |
| matmul | 1,024 elements | 896.8 | 224.3 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 3,000.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,560.0 | 390.0 | 4.00× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,975.0 | 1,740.0 | 4.01× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,100.0 | 3,000.0 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,150.0 | 3,000.0 | 4.05× faster |
| Array method: all | 3 elements | 617.3 | 152.4 | 4.05× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,990.0 | 985.0 | 4.05× faster |
| expand dims | 1,024 elements | 1,172.0 | 289.0 | 4.06× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,985.0 | 980.0 | 4.07× faster |
| expand dims | 3 elements | 1,186.0 | 291.5 | 4.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| broadcast to | 3 elements | 1,602.0 | 389.0 | 4.12× faster |
| Output reuse: mean | 512 × 3, float64 | 7,060.1 | 1,710.0 | 4.13× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 380.0 | 4.13× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,380.0 | 810.0 | 4.17× faster |
| broadcast to | 1,024 elements | 1,596.5 | 381.0 | 4.19× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 575.0 | 4.19× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| cumsum | 1,024 elements | 4,462.5 | 1,059.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.0 | 2,010.0 | 4.22× faster |
| ptp | 1,024 elements | 1,605.5 | 377.5 | 4.25× faster |
| argwhere | 1,024 elements | 3,497.4 | 822.0 | 4.25× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,150.0 | 500.0 | 4.30× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,280.0 | 530.0 | 4.30× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,265.1 | 6,080.0 | 4.32× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 530.0 | 4.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| zeros like: dtype=float | 512 elements | 1,040.0 | 240.0 | 4.33× faster |
| linspace: endpoint=False | 512 samples | 3,085.1 | 710.0 | 4.35× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 1,000.0 | 4.36× faster |
| operator.matmul | 3 elements | 435.0 | 99.5 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,700.0 | 1,060.0 | 4.43× faster |
| meshgrid | two 3-element vectors | 7,159.5 | 1,610.5 | 4.45× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,450.0 | 550.0 | 4.45× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.0 | 960.0 | 4.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 800.0 | 4.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,125.1 | 5,995.0 | 4.52× faster |
| hstack | 3 elements | 902.5 | 198.7 | 4.54× faster |
| operator.matmul | 1,024 elements | 868.0 | 188.5 | 4.60× faster |
| 2D vector cross product | pre-existing rows | 336.3 | 72.9 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| array | 1,024 elements | 18,527.1 | 3,964.5 | 4.67× faster |
| 3D vector dot product | pre-existing rows | 345.9 | 73.6 | 4.70× faster |
| ones | 3 elements | 544.3 | 115.1 | 4.73× faster |
| Output reuse: var | 512 × 3, float64 | 16,725.1 | 3,530.0 | 4.74× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,130.0 | 660.0 | 4.74× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,860.0 | 390.0 | 4.77× faster |
| 2D vector dot product | pre-existing rows | 349.5 | 72.6 | 4.81× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,830.0 | 380.0 | 4.82× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 480.0 | 4.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,680.0 | 3,400.0 | 4.91× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 220.0 | 4.91× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,795.1 | 3,410.0 | 4.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 750.0 | 4.93× faster |
| dot | 3 elements | 367.7 | 74.4 | 4.94× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 520.0 | 4.94× faster |
| dot | 1,024 elements | 788.8 | 158.9 | 4.96× faster |
| Array method: mean | 1,024 elements | 1,597.5 | 320.5 | 4.98× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 260.0 | 5.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| diagflat | 32 elements | 2,711.0 | 537.5 | 5.04× faster |
| zeros like | 1,024 elements | 905.9 | 178.3 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| std | 1,024 elements | 6,002.0 | 1,178.0 | 5.10× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 190.0 | 5.16× faster |
| Arguments: var correction | 512 × 3, float64 | 17,595.1 | 3,385.0 | 5.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 360.0 | 5.25× faster |
| squared length | 1,024 elements | 820.4 | 156.0 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 1,710.0 | 5.27× faster |
| amax | 1,024 elements | 1,080.8 | 202.9 | 5.33× faster |
| ravel multi index | 1,024 elements | 3,739.5 | 699.5 | 5.35× faster |
| unique: return index | 8 elements | 2,780.1 | 520.0 | 5.35× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,285.0 | 1,360.0 | 5.36× faster |
| inner | 3 elements | 487.5 | 91.0 | 5.36× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 500.0 | 5.38× faster |
| Array method: mean | 3 elements | 1,400.0 | 258.5 | 5.42× faster |
| amin | 1,024 elements | 1,111.8 | 205.1 | 5.42× faster |
| inner | 1,024 elements | 924.5 | 170.0 | 5.44× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,720.0 | 500.0 | 5.44× faster |
| 3D vector squared length | pre-existing rows | 385.3 | 70.3 | 5.48× faster |
| determinant | 32 × 32 | 6,558.3 | 1,196.1 | 5.48× faster |
| argmin | 1,024 elements | 1,065.5 | 194.0 | 5.49× faster |
| Output reuse: isneginf | 8 × 3, float64 | 880.0 | 160.0 | 5.50× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,870.0 | 520.0 | 5.52× faster |
| round | 3 elements | 670.6 | 121.0 | 5.54× faster |
| outer | 3 elements | 1,086.5 | 196.0 | 5.54× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 180.0 | 5.56× faster |
| searchsorted | 3 elements | 657.0 | 118.0 | 5.57× faster |
| 2D vector squared length | pre-existing rows | 385.9 | 69.1 | 5.58× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,015.0 | 360.0 | 5.60× faster |
| linalg.det | 32 × 32 | 6,710.6 | 1,195.5 | 5.61× faster |
| random.uniform | 3 elements | 1,143.0 | 201.5 | 5.67× faster |
| around | 3 elements | 772.5 | 136.0 | 5.68× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 220.0 | 5.68× faster |
| linspace: dtype=int64 | 8 samples | 3,580.0 | 630.0 | 5.68× faster |
| squared length | 3 elements | 401.8 | 70.4 | 5.71× faster |
| Output reuse: amax | 8 × 3, float64 | 1,370.0 | 240.0 | 5.71× faster |
| ones like | 3 elements | 789.0 | 138.0 | 5.72× faster |
| Output reuse: sum | 8 × 3, float64 | 1,385.0 | 240.0 | 5.77× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,890.0 | 1,880.0 | 5.79× faster |
| Array protocol: contains | 1,024 int64 elements | 1,186.1 | 203.8 | 5.82× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,665.0 | 1,830.0 | 5.83× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,690.0 | 1,830.0 | 5.84× faster |
| argmax | 3 elements | 775.0 | 131.5 | 5.89× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| isclose | 1,024 elements | 11,332.5 | 1,907.0 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.1 | 1,420.0 | 5.98× faster |
| zeros like | 3 elements | 674.4 | 112.7 | 5.98× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,805.0 | 300.0 | 6.02× faster |
| diagflat | 3 elements | 2,400.0 | 397.0 | 6.05× faster |
| argsort | 3 elements, non-monotonic | 925.0 | 153.0 | 6.05× faster |
| isneginf | 3 elements | 817.0 | 135.0 | 6.05× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,890.0 | 475.0 | 6.08× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 215.0 | 6.09× faster |
| tile | 1,024 elements | 2,270.0 | 371.0 | 6.12× faster |
| linspace: dtype=float64 | 8 samples | 3,060.0 | 500.0 | 6.12× faster |
| Output reuse: amin | 8 × 3, float64 | 1,410.0 | 230.0 | 6.13× faster |
| linspace | 1,024 elements | 3,195.4 | 520.5 | 6.14× faster |
| Arguments: interp period | 8 elements | 5,715.0 | 930.0 | 6.15× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| sum | 1,024 elements | 1,160.6 | 184.8 | 6.28× faster |
| cumsum | 3 elements | 986.5 | 155.5 | 6.34× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,900.0 | 930.0 | 6.34× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,475.0 | 860.0 | 6.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| linspace: dtype=bool | 8 samples | 3,280.0 | 510.0 | 6.43× faster |
| Output reuse: nansum | 512 × 3, float64 | 8,115.0 | 1,260.0 | 6.44× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,355.0 | 210.0 | 6.45× faster |
| linspace: endpoint=False | 8 samples | 2,500.0 | 380.0 | 6.58× faster |
| indices | 2 × 2 | 1,690.0 | 256.0 | 6.60× faster |
| argmin | 3 elements | 847.5 | 128.0 | 6.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,100.0 | 6.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,200.1 | 3,920.0 | 6.68× faster |
| cumprod | 3 elements | 941.9 | 140.5 | 6.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,100.0 | 6.73× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,280.0 | 190.0 | 6.74× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,080.0 | 160.0 | 6.75× faster |
| linspace: retstep=True | 8 samples | 2,710.0 | 400.0 | 6.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.5 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,050.0 | 6.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| any | 3 elements | 1,186.5 | 170.5 | 6.96× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| ptp | 3 elements | 1,429.5 | 203.0 | 7.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,410.0 | 200.0 | 7.05× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,340.0 | 190.0 | 7.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,710.0 | 1,065.0 | 7.24× faster |
| nansum | 1,024 elements, finite/NaN | 4,374.0 | 602.5 | 7.26× faster |
| interp.periodic | 3 elements | 5,641.5 | 772.0 | 7.31× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 900.0 | 7.33× faster |
| allclose | 1,024 elements | 12,265.5 | 1,647.0 | 7.45× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,180.1 | 3,480.0 | 7.52× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 235.0 | 7.53× faster |
| isposinf | 3 elements | 1,033.5 | 137.0 | 7.54× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 240.0 | 7.62× faster |
| prod | 3 elements | 988.5 | 129.5 | 7.63× faster |
| fabs | 1,024 elements | 2,153.0 | 282.0 | 7.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,910.1 | 3,450.0 | 7.80× faster |
| clip | 3 elements | 1,373.8 | 175.8 | 7.81× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,990.1 | 3,440.0 | 7.85× faster |
| interp.unordered | 1,024 elements | 41,681.1 | 5,311.5 | 7.85× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,645.1 | 3,490.0 | 7.92× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,825.1 | 3,500.0 | 7.95× faster |
| any | 1,024 elements | 1,364.0 | 169.5 | 8.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,010.1 | 3,465.0 | 8.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,230.1 | 3,470.0 | 8.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,550.0 | 800.0 | 8.19× faster |
| 2D vector squared distance | pre-existing rows | 599.0 | 72.9 | 8.22× faster |
| amax | 3 elements | 911.1 | 110.3 | 8.26× faster |
| 3D vector squared distance | pre-existing rows | 601.7 | 72.8 | 8.27× faster |
| mean | 1,024 elements | 1,871.5 | 223.5 | 8.37× faster |
| amin | 3 elements | 916.3 | 109.1 | 8.40× faster |
| squared distance | 3 elements | 608.7 | 72.3 | 8.42× faster |
| roll | 1,024 elements | 4,580.0 | 539.5 | 8.49× faster |
| sum | 3 elements | 946.0 | 110.7 | 8.55× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 220.0 | 8.59× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 210.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,250.0 | 700.0 | 8.93× faster |
| cross | 1,024 × 3 | 16,420.1 | 1,835.8 | 8.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,255.0 | 1,025.0 | 9.03× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,470.0 | 270.0 | 9.15× faster |
| linalg.norm | 3 elements | 740.4 | 80.5 | 9.20× faster |
| normalize | 3 elements | 1,141.5 | 122.4 | 9.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 330.0 | 9.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,500.0 | 800.0 | 9.38× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 650.0 | 9.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,490.0 | 265.0 | 9.40× faster |
| 3D vector normalization | pre-existing rows | 1,174.9 | 124.2 | 9.46× faster |
| 3D vector distance | pre-existing rows | 1,015.3 | 106.1 | 9.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,630.0 | 170.0 | 9.59× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 510.0 | 9.59× faster |
| 2D vector length (norm) | pre-existing rows | 766.4 | 79.1 | 9.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| 2D vector distance | pre-existing rows | 1,010.9 | 103.3 | 9.79× faster |
| 3D vector length (norm) | pre-existing rows | 775.9 | 79.1 | 9.81× faster |
| nansum | 3 elements, finite/NaN | 2,376.5 | 242.0 | 9.82× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 700.0 | 9.86× faster |
| Output reuse: mean | 8 × 3, float64 | 2,375.0 | 240.0 | 9.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 650.0 | 10.00× faster |
| all | 3 elements | 1,139.8 | 112.6 | 10.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,623.1 | 1,922.0 | 10.21× faster |
| distance | 3 elements | 1,078.6 | 103.9 | 10.38× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.0 | 480.0 | 10.46× faster |
| mean | 3 elements | 1,683.0 | 159.5 | 10.55× faster |
| unique: return counts | 8 elements | 5,035.0 | 470.0 | 10.71× faster |
| 2D vector normalization | pre-existing rows | 1,237.1 | 113.8 | 10.87× faster |
| Arguments: unique equal nan | 8 elements | 4,940.0 | 450.0 | 10.98× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,100.0 | 190.0 | 11.05× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,808.6 | 1,684.0 | 11.17× faster |
| Output reuse: std | 8 × 3, float64 | 5,535.1 | 490.0 | 11.30× faster |
| random.randint | 3 elements | 2,750.5 | 241.5 | 11.39× faster |
| argwhere | 3 elements | 1,530.9 | 133.2 | 11.49× faster |
| linspace | 3 elements | 2,491.0 | 215.8 | 11.54× faster |
| linalg.det | 3 × 3 | 1,561.4 | 135.1 | 11.56× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,950.0 | 600.0 | 11.58× faster |
| determinant | 3 × 3 | 1,493.5 | 128.4 | 11.63× faster |
| Output reuse: var | 8 × 3, float64 | 5,270.0 | 450.0 | 11.71× faster |
| Arguments: unique options | 8 elements | 8,640.1 | 730.0 | 11.84× faster |
| tile | 3 elements | 2,019.5 | 170.0 | 11.88× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,650.1 | 720.0 | 12.01× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,855.1 | 2,145.0 | 12.05× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,815.0 | 230.0 | 12.24× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,820.1 | 2,090.1 | 12.35× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,215.1 | 2,110.0 | 12.42× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,390.0 | 660.0 | 12.71× faster |
| roll | 3 elements | 4,276.0 | 330.5 | 12.94× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,675.1 | 2,070.0 | 13.37× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,440.0 | 390.0 | 13.95× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,450.1 | 1,745.0 | 14.58× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,760.1 | 390.0 | 14.77× faster |
| nanmax | 3 elements, finite/NaN | 1,675.5 | 112.0 | 14.96× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,085.1 | 1,600.0 | 15.05× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 24,995.1 | 1,620.0 | 15.43× faster |
| Arguments: var correction | 8 × 3, float64 | 5,720.0 | 370.0 | 15.46× faster |
| Array protocol: contains | 3 int64 elements | 1,007.8 | 64.6 | 15.60× faster |
| nanmin | 3 elements, finite/NaN | 1,730.5 | 110.5 | 15.66× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,955.0 | 380.0 | 15.67× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,355.0 | 340.0 | 15.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,830.1 | 1,550.0 | 16.02× faster |
| Arguments: std correction | 8 × 3, float64 | 6,005.0 | 370.0 | 16.23× faster |
| std | 3 elements | 5,187.0 | 303.0 | 17.12× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,230.1 | 810.0 | 20.04× faster |
| unique | 3 elements | 5,200.0 | 258.8 | 20.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 188,495.7 | 8,160.0 | 23.10× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 146,390.6 | 5,830.1 | 25.11× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,810.0 | 790.1 | 26.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,770.1 | 815.0 | 26.71× faster |
| unique: axis=0, return index | 8 × 2 | 16,050.1 | 595.0 | 26.97× faster |
| unique: axis=0, return counts | 8 × 2 | 18,170.1 | 600.0 | 30.28× faster |
| unique: axis=0, return counts | 512 × 2 | 133,385.5 | 4,385.0 | 30.42× faster |
| isclose | 3 elements | 9,054.5 | 297.0 | 30.49× faster |
| unique: axis=0, return index | 512 × 2 | 138,255.5 | 3,950.0 | 35.00× faster |
| allclose | 3 elements | 10,243.0 | 161.5 | 63.42× faster |
| 3D vector cross product | pre-existing rows | 10,863.0 | 112.8 | 96.30× faster |
| cross | 3 elements | 11,074.5 | 114.0 | 97.14× faster |
| Array protocol: repr | 3 int64 elements | 12,927.0 | 113.2 | 114.20× faster |
| coplanar | 4 points | 13,716.5 | 51.0 | 268.95× faster |
| coplanar | 1,024 points | 705,314.1 | 979.0 | 720.44× faster |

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
