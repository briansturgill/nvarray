# nvarray common-path full benchmark (aarch64, linux)

**2026-12-14 16:52 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1967/1997**
Median nvarray vs NumPy: **2.12× faster** · Average nvarray vs NumPy: **3.58× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin **NumPy wins** | 1,024 elements | 449.5 | 836.5 | 1.86× slower |
| fmin.different **NumPy wins** | 1,024 elements | 427.5 | 787.0 | 1.84× slower |
| Array method: min **NumPy wins** | 1,024 elements | 463.7 | 837.7 | 1.81× slower |
| Array method: max **NumPy wins** | 1,024 elements | 471.4 | 850.0 | 1.80× slower |
| fmax **NumPy wins** | 1,024 elements | 456.0 | 817.5 | 1.79× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,234.8 | 2,092.1 | 1.69× slower |
| true divide **NumPy wins** | 1,024 elements | 457.4 | 679.9 | 1.49× slower |
| maximum **NumPy wins** | 1,024 elements | 439.5 | 641.6 | 1.46× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,445.8 | 2,103.9 | 1.46× slower |
| minimum **NumPy wins** | 1,024 elements | 470.7 | 673.6 | 1.43× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 800.0 | 1,080.0 | 1.35× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 850.0 | 1,140.0 | 1.34× slower |
| divide **NumPy wins** | 1,024 elements | 486.1 | 645.7 | 1.33× slower |
| ptp **NumPy wins** | 1,024 elements | 1,579.5 | 2,081.0 | 1.32× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 860.0 | 1,080.0 | 1.26× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 860.0 | 1,075.0 | 1.25× slower |
| sqrt **NumPy wins** | 1,024 elements | 583.8 | 703.4 | 1.20× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 860.0 | 1,020.0 | 1.19× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 70.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 69.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 70.0 | 1.04× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 19,350.5 | 20,000.0 | 1.03× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 9,400.0 | 1.03× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,400.0 | 12,650.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 55.9 | 56.3 | 1.01× slower |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 11,900.0 | same speed |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 960.0 | same speed |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 16,800.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,300.0 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 12,000.0 | 1.01× faster |
| Array method: tolist | 1,024 elements | 16,260.5 | 16,109.0 | 1.01× faster |
| Array method: tolist | 3 elements | 127.8 | 126.4 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 15,300.0 | 1.01× faster |
| arctan2 | 1,024 elements | 8,381.0 | 8,272.8 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,850.5 | 21,550.5 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 16,950.5 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,800.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 9,590.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 11,900.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.5 | 11,900.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 7,420.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,850.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 21,700.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,325.0 | 7,150.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 11,900.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,850.0 | 5,680.0 | 1.03× faster |
| arcsinh | 1,024 elements | 6,848.5 | 6,645.0 | 1.03× faster |
| sinh | 1,024 elements | 6,419.5 | 6,225.5 | 1.03× faster |
| log10 | 1,024 elements | 5,233.5 | 5,075.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 212.7 | 206.2 | 1.03× faster |
| Array protocol: len | 3 int64 elements | 55.6 | 53.9 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 15,500.5 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,610.0 | 11,245.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 9,100.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 5,340.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,550.5 | 13,100.0 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 84,288.1 | 80,963.0 | 1.04× faster |
| sqrt out | 512 elements | 480.0 | 460.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 11,300.0 | 1.04× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,025.1 | 4,810.0 | 1.04× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 8,900.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| expm1 | 1,024 elements | 3,813.0 | 3,635.0 | 1.05× faster |
| log1p | 1,024 elements | 4,974.5 | 4,734.5 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 5,560.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,100.0 | 1.05× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,200.0 | 1.05× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,620.0 | 6,270.0 | 1.06× faster |
| cos | 1,024 elements | 4,222.8 | 3,997.3 | 1.06× faster |
| arctan | 1,024 elements | 3,394.0 | 3,209.5 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.0 | 8,600.0 | 1.06× faster |
| arcsin | 1,024 elements | 4,113.5 | 3,880.0 | 1.06× faster |
| tan | 1,024 elements | 4,348.9 | 4,099.8 | 1.06× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 8,700.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 97.3 | 91.0 | 1.07× faster |
| sin | 1,024 elements | 3,926.2 | 3,671.8 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,300.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,200.0 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,900.0 | 1.07× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,105.0 | 10,345.1 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,300.0 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 6,060.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,700.0 | 1.08× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 1,950.0 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 10,900.0 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,345.0 | 6,780.0 | 1.08× faster |
| sin out | 512 elements | 2,240.0 | 2,060.0 | 1.09× faster |
| arccos | 1,024 elements | 4,481.9 | 4,120.7 | 1.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 9,210.1 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,890.5 | 64,327.5 | 1.10× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 770.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,500.0 | 1.11× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 5,520.0 | 1.11× faster |
| Array method: transpose | 3 elements | 180.5 | 162.5 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 770.0 | 1.12× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,762.6 | 68,389.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 270.7 | 241.1 | 1.12× faster |
| sign | 1,024 elements | 709.6 | 631.4 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 6,110.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,350.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 180.5 | 158.5 | 1.14× faster |
| bincount | 1,024 elements | 1,259.0 | 1,105.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,588.5 | 50,492.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 420.0 | 1.14× faster |
| log | 1,024 elements | 3,644.5 | 3,188.0 | 1.14× faster |
| log2 | 1,024 elements | 3,654.0 | 3,192.0 | 1.14× faster |
| pow | 1,024 elements | 6,799.7 | 5,899.1 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 8,300.0 | 1.16× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 380.0 | 1.16× faster |
| zeros | 1,024 elements | 199.5 | 172.1 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 219.0 | 188.5 | 1.16× faster |
| logical and | 1,024 elements | 795.9 | 681.6 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,300.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,300.0 | 1.17× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| interp | 1,024 elements | 3,311.5 | 2,794.5 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,300.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.5 | 120.0 | 1.20× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 400.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 820.0 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 4,380.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 2,400.0 | 1.21× faster |
| Array method: ravel | 3 elements | 111.3 | 92.1 | 1.21× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,300.0 | 1.22× faster |
| power | 1,024 elements | 7,187.1 | 5,885.1 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,700.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,800.0 | 9,650.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,450.0 | 1.22× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 800.0 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,900.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,669.5 | 1,354.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,000.0 | 1.23× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| right shift | 1,024 elements | 550.2 | 442.7 | 1.24× faster |
| Output reuse: log | 512 × 3, float64 | 5,285.0 | 4,230.0 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 165.4 | 132.1 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,000.0 | 1.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,300.0 | 1.26× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 750.0 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,025.1 | 21,295.1 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| Arguments: astype copy | 512 × 3, float64 | 165.0 | 130.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 620.0 | 1.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 1,020.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,500.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 112.2 | 87.5 | 1.28× faster |
| amax | 1,024 elements | 1,041.4 | 811.2 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 350.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 2,600.0 | 1.29× faster |
| amin | 1,024 elements | 1,031.1 | 798.6 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,725.0 | 21,370.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| operator.right shift | 1,024 elements | 563.3 | 432.5 | 1.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,810.0 | 21,280.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,600.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,865.1 | 21,250.0 | 1.31× faster |
| random.rand | 1,024 elements | 3,816.5 | 2,898.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| nvarray | 3 elements | 129.1 | 97.8 | 1.32× faster |
| unique | 1,024 elements | 8,200.0 | 6,209.6 | 1.32× faster |
| trunc | 1,024 elements | 387.5 | 292.5 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,417.8 | 1,068.3 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,185.0 | 11,420.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 750.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,070.0 | 800.0 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,950.0 | 2,200.0 | 1.34× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.1 | 5,570.0 | 1.34× faster |
| subtract | 1,024 elements | 439.1 | 327.1 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,300.0 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,650.0 | 21,300.1 | 1.35× faster |
| add | 1,024 elements | 431.5 | 320.6 | 1.35× faster |
| divmod | 1,024 elements | 5,195.9 | 3,860.3 | 1.35× faster |
| hypot | 1,024 elements | 4,238.3 | 3,146.9 | 1.35× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 485.0 | 360.0 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,305.0 | 11,300.0 | 1.35× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 234.9 | 173.4 | 1.35× faster |
| nvarray | 1,024 elements | 203.9 | 150.5 | 1.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,450.0 | 20,230.0 | 1.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,390.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| ceil | 1,024 elements | 374.8 | 275.5 | 1.36× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,630.0 | 1.36× faster |
| arange | 1,024 elements | 658.2 | 483.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,200.0 | 1.36× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,605.0 | 20,200.1 | 1.37× faster |
| integer negative | 1,024 elements, int64 | 363.4 | 265.9 | 1.37× faster |
| rint | 1,024 elements | 379.5 | 277.5 | 1.37× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,300.0 | 1.37× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 540.0 | 1.37× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 700.0 | 1.37× faster |
| isfinite | 1,024 elements | 349.0 | 254.0 | 1.37× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,510.0 | 11,280.0 | 1.38× faster |
| floor | 1,024 elements | 378.9 | 275.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 2,500.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| logical xor | 1,024 elements | 853.6 | 617.2 | 1.38× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 310.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 265.0 | 1.40× faster |
| square | 1,024 elements | 399.0 | 285.5 | 1.40× faster |
| fromiter | 1,024 elements | 13,445.5 | 9,619.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 750.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 3,700.0 | 1.41× faster |
| random.seed | seed value | 1,337.0 | 951.0 | 1.41× faster |
| negative | 1,024 elements | 372.0 | 264.2 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,000.0 | 710.0 | 1.41× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 560.0 | 1.41× faster |
| count nonzero | 1,024 elements | 512.5 | 363.0 | 1.41× faster |
| abs | 1,024 elements | 370.4 | 262.3 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 7,700.0 | 1.42× faster |
| exp | 1,024 elements | 3,199.5 | 2,258.5 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 850.0 | 600.0 | 1.42× faster |
| Output reuse: degrees | 8 × 3, float64 | 340.0 | 240.0 | 1.42× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 910.0 | 1.42× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 550.0 | 1.42× faster |
| multiply | 1,024 elements | 455.0 | 320.5 | 1.42× faster |
| empty | 3 elements | 124.3 | 87.4 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,995.0 | 3,510.0 | 1.42× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 400.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 280.0 | 1.43× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 280.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,300.0 | 7,900.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 7,600.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 7,800.0 | 1.44× faster |
| integer divmod | 1,024 elements, int64 | 1,902.2 | 1,324.4 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,184.6 | 822.6 | 1.44× faster |
| absolute | 1,024 elements | 377.7 | 262.2 | 1.44× faster |
| isinf | 1,024 elements | 368.5 | 255.5 | 1.44× faster |
| Output reuse: clip | 512 × 3, float64 | 1,905.0 | 1,320.0 | 1.44× faster |
| empty | 1,024 elements | 158.5 | 109.8 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 270.0 | 1.44× faster |
| Array method: reshape | 3 elements | 165.3 | 114.4 | 1.44× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 795.0 | 550.0 | 1.45× faster |
| isnan | 1,024 elements | 369.5 | 255.0 | 1.45× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 420.0 | 1.45× faster |
| argmax | 1,024 elements | 1,050.5 | 723.0 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,910.0 | 1.45× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| flip | 3 elements | 343.0 | 235.5 | 1.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,400.0 | 1.46× faster |
| integer greater | 1,024 elements, int64 | 398.8 | 273.3 | 1.46× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 280.0 | 1.46× faster |
| operator.floordiv | 1,024 elements | 1,210.6 | 822.3 | 1.47× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,670.6 | 1,134.7 | 1.47× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 570.0 | 1.47× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 31,425.1 | 21,300.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,842.5 | 1,926.6 | 1.48× faster |
| where(condition): 1d | 8 elements | 310.0 | 210.0 | 1.48× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 840.0 | 1.48× faster |
| zeros | 3 elements | 133.2 | 90.1 | 1.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,110.0 | 750.0 | 1.48× faster |
| Output reuse: right shift | 512 × 3, int64 | 800.0 | 540.0 | 1.48× faster |
| greater equal | 1,024 elements | 404.1 | 272.5 | 1.48× faster |
| flip | 1,024 elements | 345.0 | 232.5 | 1.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 760.0 | 1.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,150.0 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 8,100.0 | 1.49× faster |
| concatenate | 1,024 elements | 695.5 | 464.5 | 1.50× faster |
| integer operator.negative | 1,024 elements, int64 | 398.1 | 265.8 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 750.0 | 500.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: signbit | 512 × 3, float64 | 405.0 | 270.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,940.0 | 1.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,090.0 | 4,700.0 | 1.51× faster |
| array | 3 elements | 218.6 | 144.8 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,840.1 | 3,860.0 | 1.51× faster |
| operator.divmod | 1,024 elements | 1,935.2 | 1,277.6 | 1.51× faster |
| atleast 1d | 1,024 elements | 205.5 | 135.5 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| logical not | 1,024 elements | 676.2 | 445.0 | 1.52× faster |
| float64 | scalar 3 | 124.0 | 81.5 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 460.0 | 1.52× faster |
| deg2rad | 3 elements | 214.4 | 140.8 | 1.52× faster |
| subtract | 3 elements | 243.4 | 159.8 | 1.52× faster |
| integer mod | 1,024 elements, int64 | 1,613.3 | 1,058.6 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 3,830.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,900.0 | 1.53× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 380.0 | 1.53× faster |
| float64 | scalar 1,024 | 124.0 | 81.0 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 398.8 | 260.3 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 430.0 | 1.53× faster |
| radians | 3 elements | 213.7 | 139.2 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| Arguments: take clip | 512 × 3, float64 | 1,890.0 | 1,230.0 | 1.54× faster |
| degrees | 3 elements | 215.2 | 139.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 2,300.0 | 1.54× faster |
| integer operator.less equal | 1,024 elements, int64 | 421.3 | 272.7 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 421.8 | 272.9 | 1.55× faster |
| concatenate | 3 elements | 404.5 | 261.5 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 420.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 780.0 | 1.55× faster |
| iterable | 3 elements | 112.5 | 72.5 | 1.55× faster |
| iterable | 1,024 elements | 111.0 | 71.5 | 1.55× faster |
| greater | 1,024 elements | 403.8 | 260.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 450.0 | 1.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 610.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| less equal | 1,024 elements | 403.0 | 258.3 | 1.56× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,810.0 | 2,440.0 | 1.56× faster |
| integer less | 1,024 elements, int64 | 403.6 | 258.4 | 1.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,720.0 | 1.56× faster |
| equal | 1,024 elements | 405.3 | 259.1 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| rad2deg | 3 elements | 216.5 | 138.3 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 2,200.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,450.0 | 2,200.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 7,700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,320.0 | 840.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| in-place power | 3 elements | 550.0 | 350.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,750.0 | 6,200.0 | 1.57× faster |
| pow | 3 elements | 257.5 | 163.7 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 418.6 | 265.6 | 1.58× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 450.0 | 1.58× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 285.0 | 1.58× faster |
| power | 3 elements | 257.3 | 162.9 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 7,400.0 | 1.58× faster |
| squeeze | 1 × 3 | 244.5 | 154.5 | 1.58× faster |
| less | 1,024 elements | 408.4 | 258.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 6,000.0 | 1.58× faster |
| left shift | 1,024 elements | 513.4 | 324.2 | 1.58× faster |
| Array method: copy | 3 elements | 170.8 | 107.7 | 1.59× faster |
| remainder | 3 elements | 250.1 | 157.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,200.0 | 1.59× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 490.0 | 1.59× faster |
| Array method: astype | 1,024 elements | 463.8 | 291.2 | 1.59× faster |
| Array method: all | 1,024 elements | 810.7 | 509.0 | 1.59× faster |
| add | 3 elements | 243.7 | 153.0 | 1.59× faster |
| var | 1,024 elements | 5,609.5 | 3,520.0 | 1.59× faster |
| around.decimals | 1,024 elements | 2,161.0 | 1,353.5 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 6,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,600.0 | 3,500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: log2 | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 6,800.0 | 1.60× faster |
| mod | 3 elements | 268.7 | 167.5 | 1.60× faster |
| Output reuse: add | 512 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| integer remainder | 1,024 elements, int64 | 1,697.1 | 1,057.2 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| indices | 32 × 32 | 2,399.5 | 1,493.0 | 1.61× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 255.0 | 1.61× faster |
| round.decimals | 1,024 elements | 2,172.5 | 1,350.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 5,900.0 | 1.61× faster |
| atleast 1d | 3 elements | 226.5 | 140.5 | 1.61× faster |
| floor divide | 1,024 elements | 4,879.5 | 3,023.4 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 419.7 | 259.7 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,540.3 | 1,561.1 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,900.0 | 1.63× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 424.5 | 259.1 | 1.64× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 6,700.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| vecdot | 1,024 elements | 847.0 | 515.5 | 1.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 340.0 | 1.65× faster |
| bincount | 3 elements | 241.5 | 146.5 | 1.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 7,400.0 | 1.65× faster |
| bitwise and | 1,024 elements | 470.2 | 285.2 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 430.8 | 260.6 | 1.65× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 290.0 | 1.66× faster |
| mod | 1,024 elements | 5,143.4 | 3,106.0 | 1.66× faster |
| remainder | 1,024 elements | 4,859.5 | 2,928.8 | 1.66× faster |
| random.uniform | 1,024 elements | 4,785.5 | 2,882.0 | 1.66× faster |
| integer maximum | 1,024 elements, int64 | 425.4 | 256.1 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,530.0 | 920.0 | 1.66× faster |
| integer absolute | 1,024 elements, int64 | 436.8 | 262.6 | 1.66× faster |
| integer abs | 1,024 elements, int64 | 436.6 | 262.2 | 1.67× faster |
| var | 3 elements | 4,819.5 | 2,892.0 | 1.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 327.3 | 196.2 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 6,400.0 | 1.67× faster |
| bitwise not | 1,024 elements | 444.4 | 265.8 | 1.67× faster |
| multiply | 3 elements | 262.6 | 157.0 | 1.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,230.0 | 9,700.0 | 1.67× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 483.4 | 288.7 | 1.67× faster |
| operator.left shift | 1,024 elements | 526.1 | 314.0 | 1.68× faster |
| sin out | 8 elements | 310.0 | 185.0 | 1.68× faster |
| Array method: copy | 1,024 elements | 329.0 | 196.3 | 1.68× faster |
| integer add | 1,024 elements, int64 | 497.5 | 295.7 | 1.68× faster |
| bitwise invert | 1,024 elements | 450.1 | 267.4 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,935.0 | 4,120.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,850.0 | 1.68× faster |
| Output reuse: trunc | 8 × 3, float64 | 320.0 | 190.0 | 1.68× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 484.4 | 287.6 | 1.68× faster |
| prod | 1,024 elements | 2,188.0 | 1,298.0 | 1.69× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| integer subtract | 1,024 elements, int64 | 471.6 | 279.1 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.5 | 272.1 | 1.69× faster |
| Array method: flatten | 3 elements | 183.7 | 108.2 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 440.6 | 259.2 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,500.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 300.0 | 1.70× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,844.0 | 11,066.5 | 1.70× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 640.0 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,700.0 | 1.71× faster |
| operator.xor | 1,024 elements | 511.1 | 299.4 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 240.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| invert | 1,024 elements | 453.7 | 264.3 | 1.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,350.0 | 6,600.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 405.0 | 235.0 | 1.72× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 145.0 | 1.72× faster |
| floor divide | 3 elements | 248.8 | 144.3 | 1.72× faster |
| integer operator.multiply | 1,024 elements, int64 | 645.1 | 374.1 | 1.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 4,000.0 | 1.72× faster |
| not equal | 1,024 elements | 446.1 | 258.6 | 1.73× faster |
| 2D vector subtraction | pre-existing rows | 265.1 | 153.5 | 1.73× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| bitwise or | 1,024 elements | 495.9 | 286.9 | 1.73× faster |
| Output reuse: greater | 512 × 3, float64 | 605.0 | 350.0 | 1.73× faster |
| Output reuse: greater equal | 512 × 3, float64 | 605.0 | 350.0 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,267.4 | 2,465.9 | 1.73× faster |
| integer operator.add | 1,024 elements, int64 | 513.3 | 296.6 | 1.73× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.7 | 153.1 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| integer not equal | 1,024 elements, int64 | 447.4 | 257.5 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| bitwise xor | 1,024 elements | 500.7 | 287.7 | 1.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 1,130.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,950.0 | 1.74× faster |
| logical or | 1,024 elements | 753.1 | 431.3 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D vector addition | pre-existing rows | 264.9 | 151.2 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| integer operator.absolute | 1,024 elements, int64 | 459.8 | 260.8 | 1.76× faster |
| fromiter | 3 elements | 439.0 | 249.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,350.0 | 1,900.0 | 1.76× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 465.0 | 1.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 6,800.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 3D vector component-wise multiplication | pre-existing rows | 270.5 | 153.1 | 1.77× faster |
| fabs | 3 elements | 235.0 | 133.0 | 1.77× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 345.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 269.0 | 151.6 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 2,250.0 | 1.78× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,250.0 | 700.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| take | 1,024 elements | 1,397.0 | 779.0 | 1.79× faster |
| trunc | 3 elements | 242.0 | 134.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 6,800.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| integer multiply | 1,024 elements, int64 | 649.0 | 358.6 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| minimum | 3 elements | 244.9 | 135.1 | 1.81× faster |
| argmin | 1,024 elements | 1,050.0 | 579.0 | 1.81× faster |
| integer operator.subtract | 1,024 elements, int64 | 532.7 | 293.3 | 1.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 550.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,100.0 | 1.82× faster |
| arange | 3 elements | 273.1 | 150.2 | 1.82× faster |
| copysign | 3 elements | 262.0 | 144.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| arctan2 | 3 elements | 256.7 | 140.7 | 1.82× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 6,600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,150.0 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 437.6 | 239.6 | 1.83× faster |
| integer operator.invert | 1,024 elements, int64 | 484.8 | 265.4 | 1.83× faster |
| 3D vector addition | pre-existing rows | 276.6 | 151.3 | 1.83× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,415.0 | 1,320.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| fmin | 3 elements | 266.5 | 145.0 | 1.84× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| ndim | 3 elements | 160.0 | 87.0 | 1.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 3,800.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,522.5 | 10,583.5 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 6,500.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| signbit | 1,024 elements | 332.5 | 179.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,050.0 | 1.85× faster |
| operator.divmod | 3 elements | 568.2 | 306.3 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 5,600.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,350.0 | 1,800.0 | 1.86× faster |
| ndim | 1,024 elements | 162.0 | 87.0 | 1.86× faster |
| integer divmod | 3 elements, int64 | 535.2 | 287.2 | 1.86× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 970.0 | 1.87× faster |
| square | 3 elements | 237.0 | 127.0 | 1.87× faster |
| fmax | 3 elements | 267.0 | 143.0 | 1.87× faster |
| frombuffer.writable | 3 elements | 192.5 | 103.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,400.0 | 1.87× faster |
| arcsinh | 3 elements | 255.5 | 136.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 2,000.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| divide | 3 elements | 237.3 | 126.4 | 1.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,400.0 | 6,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| array split | 1,024 elements | 4,382.0 | 2,327.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,610.0 | 4,040.0 | 1.88× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,705.1 | 15,225.0 | 1.89× faster |
| logical xor | 3 elements | 257.4 | 136.5 | 1.89× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 350.0 | 1.89× faster |
| logical or | 3 elements | 263.3 | 139.5 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,900.0 | 1.89× faster |
| sinh | 3 elements | 254.0 | 134.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 500.0 | 1.90× faster |
| frombuffer.writable | 1,024 elements | 195.0 | 102.5 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 1,543.4 | 811.2 | 1.90× faster |
| integer true divide | 1,024 elements, int64 | 1,202.0 | 631.2 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 3,200.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,350.0 | 2,800.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,300.0 | 675.0 | 1.93× faster |
| Array method: astype | 3 elements | 222.0 | 115.1 | 1.93× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,570.1 | 15,845.1 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,100.0 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 165.0 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,224.4 | 631.3 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,700.0 | 15,275.1 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 580.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,497.6 | 767.8 | 1.95× faster |
| atleast 2d | 3 elements | 381.0 | 195.0 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,511.1 | 772.5 | 1.96× faster |
| true divide | 3 elements | 248.6 | 126.8 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 260.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,600.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| interp.periodic | 1,024 elements | 24,847.0 | 12,649.0 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,350.0 | 1,700.0 | 1.97× faster |
| integer equal | 3 elements, int64 | 242.8 | 123.2 | 1.97× faster |
| empty like | 3 elements | 211.5 | 107.0 | 1.98× faster |
| Output reuse: take | 512 × 3, float64 | 2,040.0 | 1,030.0 | 1.98× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,700.0 | 6,400.0 | 1.98× faster |
| rint | 3 elements | 233.0 | 117.0 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,950.0 | 6,000.0 | 1.99× faster |
| expm1 | 3 elements | 241.0 | 121.0 | 1.99× faster |
| copy | 1,024 elements | 456.5 | 229.0 | 1.99× faster |
| maximum | 3 elements | 244.8 | 122.8 | 1.99× faster |
| diagonal | 32 × 32 | 500.5 | 251.0 | 1.99× faster |
| hypot | 3 elements | 243.7 | 122.2 | 1.99× faster |
| integer less equal | 3 elements, int64 | 244.1 | 122.4 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 250.0 | 125.2 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| log10 | 3 elements | 248.0 | 124.0 | 2.00× faster |
| arcsin | 3 elements | 245.5 | 122.5 | 2.00× faster |
| log1p | 3 elements | 244.5 | 122.0 | 2.00× faster |
| logical and | 3 elements | 249.0 | 123.9 | 2.01× faster |
| diagonal | 1 × 3 | 505.5 | 251.5 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 5,600.0 | 2.02× faster |
| linalg.norm | 1,024 elements | 1,194.6 | 591.6 | 2.02× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 510.0 | 2.02× faster |
| where | 1,024 elements | 1,062.8 | 525.3 | 2.02× faster |
| integer less | 3 elements, int64 | 242.9 | 120.0 | 2.02× faster |
| floor | 3 elements | 218.0 | 107.5 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,450.0 | 1,700.0 | 2.03× faster |
| normalize | 1,024 elements | 1,889.6 | 929.5 | 2.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,590.1 | 16,030.1 | 2.03× faster |
| integer pow | 3 elements, int64 | 239.8 | 117.8 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 260.0 | 2.04× faster |
| copy | 3 elements | 299.0 | 146.5 | 2.04× faster |
| bitwise or | 3 elements | 240.0 | 117.5 | 2.04× faster |
| ceil | 3 elements | 218.0 | 106.7 | 2.04× faster |
| integer power | 3 elements, int64 | 252.2 | 123.3 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,050.0 | 5,400.0 | 2.05× faster |
| bitwise xor | 3 elements | 240.7 | 117.5 | 2.05× faster |
| bitwise and | 3 elements | 241.8 | 118.0 | 2.05× faster |
| 3D vector component-wise division | pre-existing rows | 258.1 | 125.8 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,320.0 | 1,130.0 | 2.05× faster |
| log2 | 3 elements | 243.5 | 118.0 | 2.06× faster |
| log | 3 elements | 241.5 | 117.0 | 2.06× faster |
| split | 1,024 elements | 4,895.5 | 2,371.5 | 2.06× faster |
| atleast 2d | 1,024 elements | 409.0 | 198.0 | 2.07× faster |
| integer not equal | 3 elements, int64 | 243.4 | 117.8 | 2.07× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,615.0 | 780.0 | 2.07× faster |
| invert | 3 elements | 213.7 | 103.2 | 2.07× faster |
| 2D vector component-wise division | pre-existing rows | 258.4 | 124.7 | 2.07× faster |
| arctan | 3 elements | 241.5 | 116.5 | 2.07× faster |
| exp | 3 elements | 239.5 | 115.5 | 2.07× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,315.4 | 633.8 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| integer multiply | 3 elements, int64 | 240.7 | 115.7 | 2.08× faster |
| integer greater | 3 elements, int64 | 245.0 | 117.7 | 2.08× faster |
| isinf | 3 elements | 240.5 | 115.5 | 2.08× faster |
| integer add | 3 elements, int64 | 241.2 | 115.6 | 2.09× faster |
| integer greater equal | 3 elements, int64 | 258.8 | 124.0 | 2.09× faster |
| sin | 3 elements | 219.6 | 105.2 | 2.09× faster |
| right shift | 3 elements | 242.5 | 116.1 | 2.09× faster |
| tan | 3 elements | 217.8 | 104.2 | 2.09× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 381.5 | 182.5 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| signbit | 3 elements | 238.5 | 114.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 5,400.5 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 370.3 | 176.7 | 2.10× faster |
| equal | 3 elements | 249.2 | 118.9 | 2.10× faster |
| greater equal | 3 elements | 248.8 | 118.7 | 2.10× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,050.0 | 500.0 | 2.10× faster |
| less equal | 3 elements | 247.2 | 117.7 | 2.10× faster |
| not equal | 3 elements | 248.1 | 118.1 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| cos | 3 elements | 219.3 | 104.0 | 2.11× faster |
| Array protocol: pickle | 3 int64 elements | 4,150.4 | 1,966.6 | 2.11× faster |
| integer remainder | 3 elements, int64 | 238.7 | 113.0 | 2.11× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,790.0 | 4,160.0 | 2.11× faster |
| array split | 3 elements | 3,876.0 | 1,833.5 | 2.11× faster |
| greater | 3 elements | 249.2 | 117.8 | 2.12× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 690.0 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer abs | 3 elements, int64 | 214.9 | 101.3 | 2.12× faster |
| isnan | 3 elements | 244.5 | 115.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,200.0 | 7,600.0 | 2.13× faster |
| operator.floordiv | 3 elements | 261.0 | 122.0 | 2.14× faster |
| integer mod | 3 elements, int64 | 241.4 | 112.8 | 2.14× faster |
| integer maximum | 3 elements, int64 | 239.6 | 111.9 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| squeeze | 1 × 16 × 64 | 232.5 | 108.5 | 2.14× faster |
| column stack | 1,024 elements | 1,684.5 | 783.0 | 2.15× faster |
| arccos | 3 elements | 222.9 | 103.6 | 2.15× faster |
| integer positive | 3 elements, int64 | 214.2 | 99.5 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: stack | 512 × 3, float64 | 4,760.0 | 2,210.0 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 7,100.0 | 2.15× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,815.0 | 840.0 | 2.16× faster |
| frombuffer | 1,024 elements | 219.5 | 101.5 | 2.16× faster |
| fmin.different | 3 elements | 237.0 | 109.5 | 2.16× faster |
| isscalar | 1,024 elements | 530.5 | 245.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| integer negative | 3 elements, int64 | 215.5 | 99.3 | 2.17× faster |
| isscalar | 3 elements | 528.5 | 243.5 | 2.17× faster |
| size | 1,024 elements | 200.0 | 92.0 | 2.17× faster |
| bitwise invert | 3 elements | 213.3 | 98.1 | 2.17× faster |
| size | 3 elements | 199.0 | 91.5 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| frombuffer | 3 elements | 221.0 | 101.5 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,050.0 | 1,400.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,950.0 | 6,850.5 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,850.0 | 6,800.0 | 2.18× faster |
| bitwise not | 3 elements | 215.2 | 98.3 | 2.19× faster |
| sign | 3 elements | 219.1 | 99.9 | 2.19× faster |
| integer subtract | 3 elements, int64 | 246.0 | 112.0 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,650.0 | 5,300.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,500.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| less | 3 elements | 262.5 | 119.1 | 2.20× faster |
| logical not | 3 elements | 220.1 | 99.7 | 2.21× faster |
| Arguments: tobytes order | 512 × 3, float64 | 795.0 | 360.0 | 2.21× faster |
| integer minimum | 3 elements, int64 | 253.4 | 114.7 | 2.21× faster |
| integer operator.less | 3 elements, int64 | 264.7 | 119.7 | 2.21× faster |
| positive | 3 elements | 229.8 | 103.7 | 2.22× faster |
| isfinite | 3 elements | 252.0 | 113.5 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| integer operator.greater equal | 3 elements, int64 | 278.1 | 125.1 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 5,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.remainder | 3 elements, int64 | 260.4 | 116.7 | 2.23× faster |
| integer absolute | 3 elements, int64 | 215.4 | 96.5 | 2.23× faster |
| integer operator.greater | 3 elements, int64 | 266.8 | 119.1 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 266.2 | 118.8 | 2.24× faster |
| left shift | 3 elements | 260.5 | 116.1 | 2.24× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,190.0 | 530.0 | 2.25× faster |
| integer operator.multiply | 3 elements, int64 | 272.8 | 121.4 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 433.9 | 193.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,150.0 | 5,400.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.4 | 119.0 | 2.26× faster |
| split | 3 elements | 4,334.5 | 1,910.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,200.0 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| sqrt | 3 elements | 210.1 | 92.2 | 2.28× faster |
| empty like | 1,024 elements | 240.5 | 105.5 | 2.28× faster |
| integer operator.not equal | 3 elements, int64 | 270.0 | 118.3 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,240.0 | 980.0 | 2.29× faster |
| operator.xor | 3 elements | 266.5 | 116.2 | 2.29× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,210.0 | 2.30× faster |
| integer operator.add | 3 elements, int64 | 265.9 | 115.6 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.positive | 1,024 elements, int64 | 457.8 | 198.2 | 2.31× faster |
| integer operator.equal | 3 elements, int64 | 275.4 | 119.2 | 2.31× faster |
| negative | 3 elements | 217.5 | 94.0 | 2.31× faster |
| integer operator.power | 3 elements, int64 | 274.4 | 118.4 | 2.32× faster |
| integer operator.invert | 3 elements, int64 | 234.7 | 101.2 | 2.32× faster |
| copysign | 1,024 elements | 708.5 | 304.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 440.0 | 2.34× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,280.0 | 545.0 | 2.35× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 315.0 | 2.35× faster |
| 3D vector absolute value | pre-existing rows | 217.6 | 92.6 | 2.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,350.0 | 1,000.0 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 218.6 | 93.0 | 2.35× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,700.0 | 2.35× faster |
| operator.left shift | 3 elements | 279.5 | 118.7 | 2.35× faster |
| integer operator.positive | 3 elements, int64 | 231.6 | 98.1 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: unique equal nan | 512 elements | 6,915.0 | 2,920.0 | 2.37× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 450.0 | 190.0 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| absolute | 3 elements | 220.3 | 92.6 | 2.38× faster |
| abs | 3 elements | 220.2 | 92.5 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: hypot | 8 × 3, float64 | 525.0 | 220.0 | 2.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,550.0 | 2.39× faster |
| integer operator.bitwise and | 3 elements, int64 | 281.2 | 117.8 | 2.39× faster |
| result type | 1,024 elements | 164.6 | 68.8 | 2.39× faster |
| operator.right shift | 3 elements | 278.8 | 116.5 | 2.39× faster |
| Output reuse: maximum | 8 × 3, float64 | 455.0 | 190.0 | 2.39× faster |
| Output reuse: fmax | 8 × 3, float64 | 455.0 | 190.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D vector unary plus | pre-existing rows | 236.0 | 98.0 | 2.41× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.0 | 440.0 | 2.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 830.0 | 2.41× faster |
| result type | 3 elements | 165.9 | 68.7 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,820.0 | 750.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,405.0 | 990.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,500.0 | 2.43× faster |
| Array method: max | 3 elements | 361.9 | 148.7 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 3D vector unary plus | pre-existing rows | 239.6 | 98.2 | 2.44× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,735.0 | 3,170.0 | 2.44× faster |
| integer operator.absolute | 3 elements, int64 | 246.1 | 100.7 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,214.5 | 3,755.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Array method: min | 3 elements | 356.9 | 145.4 | 2.45× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 480.0 | 195.0 | 2.46× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,730.0 | 1,510.0 | 2.47× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| vstack | 1,024 elements | 1,631.5 | 656.0 | 2.49× faster |
| repeat | 1,024 elements | 1,859.0 | 745.5 | 2.49× faster |
| integer operator.subtract | 3 elements, int64 | 278.5 | 111.5 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 240.2 | 96.1 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,830.0 | 730.0 | 2.51× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,150.0 | 2.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| Output reuse: minimum | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 850.0 | 2.53× faster |
| bool | scalar 1,024 | 186.0 | 73.5 | 2.53× faster |
| bool | scalar 3 | 187.5 | 74.0 | 2.53× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,115.0 | 440.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 440.0 | 2.55× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 470.0 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: copysign | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| column stack | 3 elements | 1,126.0 | 440.0 | 2.56× faster |
| round.decimals | 3 elements | 1,601.0 | 625.0 | 2.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 630.0 | 2.57× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 630.0 | 2.57× faster |
| 3D vector negation | pre-existing rows | 238.7 | 92.2 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,100.0 | 2.59× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,140.0 | 440.0 | 2.59× faster |
| diag | 32 elements | 945.0 | 363.5 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D vector negation | pre-existing rows | 239.1 | 91.6 | 2.61× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| unravel index | 1,024 elements | 1,811.5 | 693.5 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,165.0 | 1,590.0 | 2.62× faster |
| Array method: prod | 3 elements | 428.5 | 163.5 | 2.62× faster |
| Output reuse: sum | 512 × 3, float64 | 4,720.0 | 1,800.0 | 2.62× faster |
| unravel index | 3 elements | 511.5 | 195.0 | 2.62× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 300.0 | 2.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,190.0 | 830.0 | 2.64× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,045.0 | 775.0 | 2.64× faster |
| shape | 1,024 elements | 183.5 | 69.5 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| array equiv | 1,024 elements | 1,272.0 | 479.5 | 2.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 850.0 | 2.65× faster |
| squared distance | 1,024 elements | 1,254.3 | 472.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 690.0 | 2.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,100.0 | 2.68× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 175.0 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,150.5 | 800.0 | 2.69× faster |
| nonzero | 3 elements | 415.5 | 154.5 | 2.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 680.0 | 2.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 810.0 | 2.69× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,750.0 | 650.0 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| around.decimals | 3 elements | 1,572.0 | 583.5 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 18,040.0 | 6,695.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,300.0 | 480.0 | 2.71× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,770.1 | 1,390.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| full | 1,024 elements | 722.0 | 266.0 | 2.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 283.5 | 104.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,440.0 | 2.73× faster |
| ones | 1,024 elements | 771.2 | 282.5 | 2.73× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 750.0 | 2.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,500.0 | 2.73× faster |
| divmod | 3 elements | 539.4 | 196.4 | 2.75× faster |
| vstack | 3 elements | 1,236.0 | 450.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,500.0 | 2.76× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 300.0 | 2.77× faster |
| array equal | 1,024 elements | 1,096.0 | 395.5 | 2.77× faster |
| clip | 1,024 elements | 1,627.1 | 586.9 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 300.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,200.0 | 4,700.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| outer | 1,024 elements | 6,375.0 | 2,257.0 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| Array method: any | 3 elements | 707.0 | 249.5 | 2.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 650.0 | 2.85× faster |
| diag | 3 elements | 748.0 | 262.0 | 2.85× faster |
| transpose | 1 × 3 | 305.5 | 107.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: stack | 8 × 3, float64 | 1,700.0 | 595.0 | 2.86× faster |
| count nonzero | 3 elements | 226.5 | 79.0 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,150.0 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,200.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,776.5 | 614.0 | 2.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| reshape | 1,024 elements | 533.0 | 184.0 | 2.90× faster |
| full like | 1,024 elements | 865.0 | 298.5 | 2.90× faster |
| stack | 1,024 elements | 1,795.6 | 618.5 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| Arguments: interp period | 512 elements | 9,630.0 | 3,310.0 | 2.91× faster |
| nonzero | 1,024 elements | 2,289.0 | 786.5 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,590.0 | 545.0 | 2.92× faster |
| Output reuse: clip | 8 × 3, float64 | 1,430.0 | 490.0 | 2.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 770.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| transpose | 16 × 64 | 314.0 | 107.0 | 2.93× faster |
| intp | scalar 1,024 | 212.0 | 72.0 | 2.94× faster |
| intp | scalar 3 | 213.5 | 72.5 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| all | 1,024 elements | 1,311.2 | 442.8 | 2.96× faster |
| int64 | scalar 1,024 | 214.0 | 72.0 | 2.97× faster |
| eye | 32 × 32 | 1,021.0 | 343.5 | 2.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,150.0 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,300.0 | 2.98× faster |
| Array protocol: iter | 3 int64 elements | 449.3 | 150.7 | 2.98× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 630.0 | 3.00× faster |
| random.randint | 1,024 elements | 8,815.5 | 2,937.5 | 3.00× faster |
| isneginf | 1,024 elements | 1,106.0 | 367.0 | 3.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 610.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,250.0 | 2,400.0 | 3.02× faster |
| Array protocol: repr | 1,024 int64 elements | 17,538.0 | 5,784.5 | 3.03× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.0 | 755.0 | 3.03× faster |
| Output reuse: std | 512 × 3, float64 | 14,780.0 | 4,855.0 | 3.04× faster |
| eye | 2 × 2 | 754.0 | 247.5 | 3.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 5,000.0 | 3.06× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 2,000.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| int64 | scalar 3 | 220.5 | 71.5 | 3.08× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 470.0 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 690.0 | 3.09× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,949.0 | 7,101.4 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| linspace: dtype=float64 | 512 samples | 3,340.0 | 1,080.0 | 3.09× faster |
| array equiv | 3 elements | 1,058.5 | 342.0 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,145.0 | 690.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| diff | 1,024 elements | 1,590.0 | 511.0 | 3.11× faster |
| Array method: sum | 1,024 elements | 525.5 | 168.5 | 3.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.5 | 2,100.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| flatnonzero | 1,024 elements | 2,668.0 | 852.0 | 3.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| reshape | 3 elements | 524.5 | 166.0 | 3.16× faster |
| Arguments: std correction | 512 × 3, float64 | 15,710.0 | 4,970.0 | 3.16× faster |
| Array protocol: iter | 1,024 int64 elements | 22,112.0 | 6,987.6 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,950.1 | 4,715.0 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,000.0 | 2,500.0 | 3.20× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,025.0 | 320.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 4,700.0 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,300.0 | 3.22× faster |
| fliplr | 1,024 elements | 273.5 | 85.0 | 3.22× faster |
| matmul | 1,024 elements | 888.7 | 275.9 | 3.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 470.0 | 3.23× faster |
| positive | 1,024 elements | 612.4 | 188.8 | 3.24× faster |
| trace | 32 × 32 | 752.0 | 231.5 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,150.0 | 3.26× faster |
| matmul | 3 elements | 459.2 | 140.7 | 3.26× faster |
| array equal | 3 elements | 842.5 | 258.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 660.0 | 3.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 550.0 | 3.27× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,560.0 | 780.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Output reuse: mean | 512 × 3, float64 | 5,940.0 | 1,800.0 | 3.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,215.0 | 670.0 | 3.31× faster |
| 2D vector addition | indexed row, tuple as left operand | 515.1 | 155.6 | 3.31× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,645.0 | 4,725.0 | 3.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 540.0 | 3.31× faster |
| fliplr | 3 elements | 282.0 | 85.0 | 3.32× faster |
| sort | 3 elements, non-monotonic | 569.0 | 171.5 | 3.32× faster |
| trace | 1 × 3 | 747.5 | 224.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Array method: any | 1,024 elements | 864.0 | 257.5 | 3.36× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,110.0 | 330.0 | 3.36× faster |
| stack | 3 elements | 1,387.6 | 412.3 | 3.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,500.5 | 4,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| random.rand | 3 elements | 422.0 | 125.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 610.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| around | 1,024 elements | 928.0 | 272.0 | 3.41× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 512.8 | 150.3 | 3.41× faster |
| ix  | 1,024 elements | 1,650.0 | 483.4 | 3.41× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,750.0 | 3.43× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 513.5 | 149.6 | 3.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 800.0 | 3.44× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.1 | 150.5 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| cumprod | 1,024 elements | 4,763.5 | 1,382.4 | 3.45× faster |
| frombuffer.offset | 1,024 elements | 415.5 | 120.5 | 3.45× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,830.0 | 530.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| linspace: dtype=int64 | 512 samples | 4,010.0 | 1,160.0 | 3.46× faster |
| distance | 1,024 elements | 1,758.4 | 508.3 | 3.46× faster |
| frombuffer.offset | 3 elements | 416.5 | 120.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| Array method: sum | 3 elements | 364.9 | 104.9 | 3.48× faster |
| round | 1,024 elements | 910.4 | 261.7 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.5 | 1,250.0 | 3.48× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 509.2 | 146.2 | 3.48× faster |
| flatnonzero | 3 elements | 748.5 | 214.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 245.0 | 3.51× faster |
| 3D vector addition | indexed row, tuple as left operand | 525.0 | 149.2 | 3.52× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 480.0 | 3.54× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 531.8 | 149.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 470.0 | 3.57× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 532.0 | 148.4 | 3.58× faster |
| vecdot | 3 elements | 410.5 | 114.5 | 3.59× faster |
| ix  | 3 elements | 1,642.8 | 458.1 | 3.59× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 850.0 | 3.59× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 534.4 | 148.1 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.0 | 800.0 | 3.61× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,610.0 | 1,550.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| Output reuse: argmin | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| broadcast arrays | 3 elements | 921.0 | 252.5 | 3.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 421.1 | 114.8 | 3.67× faster |
| 2D vector addition | indexed row, tuple as right operand | 543.5 | 147.9 | 3.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,720.0 | 740.0 | 3.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 580.0 | 3.68× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 549.8 | 149.1 | 3.69× faster |
| moveaxis | 16 × 64 | 2,029.0 | 549.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| ones like | 1,024 elements | 1,042.5 | 281.0 | 3.71× faster |
| linspace: retstep=True | 512 samples | 3,045.0 | 820.0 | 3.71× faster |
| linspace: dtype=bool | 512 samples | 3,610.0 | 970.0 | 3.72× faster |
| where | 3 elements | 486.8 | 130.8 | 3.72× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 552.0 | 148.3 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: amax | 512 × 3, float64 | 8,490.0 | 2,270.0 | 3.74× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,050.0 | 1,350.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| moveaxis | 1 × 3 | 2,068.5 | 551.5 | 3.75× faster |
| operator.matmul | 1,024 elements | 867.0 | 231.0 | 3.75× faster |
| broadcast arrays | 1,024 elements | 943.0 | 251.0 | 3.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 434.7 | 115.7 | 3.76× faster |
| 2D vector subtraction | existing row, tuple as right operand | 422.9 | 112.2 | 3.77× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,260.0 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 559.3 | 148.0 | 3.78× faster |
| integer operator.matmul | 3 elements, int64 | 476.4 | 125.8 | 3.79× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 432.6 | 114.1 | 3.79× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,275.0 | 4,290.0 | 3.79× faster |
| nanmin | 1,024 elements, finite/NaN | 2,333.5 | 615.0 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 566.5 | 149.2 | 3.80× faster |
| isposinf | 1,024 elements | 1,386.5 | 365.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector addition | existing row, tuple as left operand | 430.2 | 113.1 | 3.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.1 | 470.0 | 3.81× faster |
| 3D vector addition | indexed row, tuple as right operand | 565.2 | 148.3 | 3.81× faster |
| Arguments: searchsorted right | 512 elements | 840.0 | 220.0 | 3.82× faster |
| broadcast shapes | 1,024 elements | 886.0 | 232.0 | 3.82× faster |
| hstack | 1,024 elements | 1,384.1 | 361.5 | 3.83× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,380.0 | 360.0 | 3.83× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 360.0 | 3.83× faster |
| diff | 3 elements | 1,364.0 | 355.5 | 3.84× faster |
| integer true divide | 3 elements, int64 | 516.1 | 134.3 | 3.84× faster |
| deg2rad | 1,024 elements | 1,188.9 | 309.0 | 3.85× faster |
| integer divide | 3 elements, int64 | 520.7 | 135.1 | 3.85× faster |
| inner | 1,024 elements | 884.0 | 229.0 | 3.86× faster |
| meshgrid | two 32-element vectors | 7,964.0 | 2,063.0 | 3.86× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 850.0 | 220.0 | 3.86× faster |
| dot | 1,024 elements | 792.0 | 204.9 | 3.87× faster |
| broadcast shapes | 3 elements | 881.0 | 227.5 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| radians | 1,024 elements | 1,186.0 | 305.8 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.4 | 110.9 | 3.88× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 454.9 | 117.1 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.0 | 2,310.0 | 3.89× faster |
| identity | 32 × 32 | 1,398.5 | 358.0 | 3.91× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 585.8 | 149.6 | 3.92× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,925.0 | 1,760.0 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 440.8 | 112.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 720.0 | 3.94× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 950.0 | 3.95× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,995.0 | 1,265.0 | 3.95× faster |
| ravel multi index | 3 elements | 638.0 | 161.5 | 3.95× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,345.1 | 1,350.0 | 3.96× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.9 | 110.5 | 3.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.0 | 111.9 | 3.98× faster |
| 2D vector addition | existing row, tuple as right operand | 442.1 | 111.0 | 3.98× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.9 | 112.1 | 3.99× faster |
| 3D vector addition | existing row, tuple as right operand | 443.7 | 111.2 | 3.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 447.3 | 112.1 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,380.0 | 595.0 | 4.00× faster |
| rollaxis | 1 × 3 | 504.0 | 125.5 | 4.02× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,005.0 | 995.0 | 4.03× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 461.4 | 114.6 | 4.03× faster |
| squared length | 1,024 elements | 823.4 | 203.6 | 4.04× faster |
| Array method: all | 3 elements | 615.8 | 152.1 | 4.05× faster |
| 3D vector addition | existing row, tuple as left operand | 455.2 | 111.7 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| Output reuse: var | 512 × 3, float64 | 14,285.0 | 3,480.0 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 190.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,320.0 | 320.0 | 4.12× faster |
| rollaxis | 16 × 64 | 520.5 | 125.5 | 4.15× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,010.0 | 6,975.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,195.0 | 1,000.0 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,715.0 | 7,270.1 | 4.22× faster |
| identity | 2 × 2 | 1,126.5 | 265.5 | 4.24× faster |
| integer operator.true divide | 3 elements, int64 | 562.9 | 132.3 | 4.25× faster |
| Arguments: var correction | 512 × 3, float64 | 15,110.0 | 3,545.0 | 4.26× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 190.0 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 1,500.0 | 4.27× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,305.0 | 540.0 | 4.27× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 670.0 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,500.1 | 3,390.0 | 4.28× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,310.0 | 770.0 | 4.30× faster |
| take | 3 elements | 683.5 | 159.0 | 4.30× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,420.0 | 3,345.0 | 4.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| cumsum | 1,024 elements | 4,388.0 | 1,008.5 | 4.35× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,655.1 | 6,330.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 900.0 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| unique: return index | 512 elements | 9,020.0 | 2,050.0 | 4.40× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 190.0 | 4.42× faster |
| expand dims | 3 elements | 1,184.0 | 266.5 | 4.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 640.0 | 4.45× faster |
| operator.matmul | 3 elements | 447.0 | 100.0 | 4.47× faster |
| zeros like: dtype=int | 8 elements | 805.0 | 180.0 | 4.47× faster |
| expand dims | 1,024 elements | 1,192.0 | 266.5 | 4.47× faster |
| Output reuse: prod | 512 × 3, float64 | 4,525.0 | 1,010.0 | 4.48× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,450.0 | 4.49× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 970.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 1,040.0 | 4.53× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 370.0 | 4.54× faster |
| 2D vector cross product | pre-existing rows | 329.8 | 72.6 | 4.54× faster |
| rad2deg | 1,024 elements | 1,187.3 | 260.2 | 4.56× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 370.0 | 4.57× faster |
| full like | 3 elements | 629.5 | 137.5 | 4.58× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,115.1 | 5,920.1 | 4.58× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| std | 1,024 elements | 5,990.5 | 1,292.0 | 4.64× faster |
| broadcast to | 3 elements | 1,587.0 | 342.0 | 4.64× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,560.0 | 335.0 | 4.66× faster |
| argwhere | 1,024 elements | 3,459.9 | 738.6 | 4.68× faster |
| degrees | 1,024 elements | 1,197.9 | 253.1 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| interp.unordered | 3 elements | 555.0 | 116.0 | 4.78× faster |
| full | 3 elements | 490.5 | 102.0 | 4.81× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,680.0 | 970.0 | 4.82× faster |
| linalg.det | 32 × 32 | 6,206.7 | 1,279.7 | 4.85× faster |
| interp | 3 elements | 550.5 | 113.5 | 4.85× faster |
| broadcast to | 1,024 elements | 1,674.0 | 344.5 | 4.86× faster |
| repeat | 3 elements | 648.5 | 132.5 | 4.89× faster |
| 3D vector dot product | pre-existing rows | 360.5 | 73.6 | 4.90× faster |
| inner | 3 elements | 451.0 | 92.0 | 4.90× faster |
| array | 1,024 elements | 18,437.0 | 3,750.2 | 4.92× faster |
| 2D vector dot product | pre-existing rows | 359.5 | 72.8 | 4.94× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,400.0 | 2,300.0 | 4.96× faster |
| dot | 3 elements | 362.1 | 73.0 | 4.96× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,695.1 | 5,550.0 | 4.99× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,700.1 | 5,550.0 | 4.99× faster |
| Array method: mean | 1,024 elements | 1,550.0 | 309.5 | 5.01× faster |
| meshgrid | two 3-element vectors | 7,227.5 | 1,440.0 | 5.02× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,060.0 | 210.0 | 5.05× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,450.0 | 680.0 | 5.07× faster |
| Output reuse: isneginf | 8 × 3, float64 | 865.0 | 170.0 | 5.09× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,095.0 | 5,505.0 | 5.10× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,125.1 | 5,310.0 | 5.11× faster |
| determinant | 32 × 32 | 6,243.3 | 1,216.2 | 5.13× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,275.0 | 5,310.0 | 5.14× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 370.0 | 5.16× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,690.0 | 5,170.0 | 5.16× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,160.0 | 610.0 | 5.18× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 200.0 | 5.20× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,040.0 | 200.0 | 5.20× faster |
| Output reuse: amin | 512 × 3, float64 | 8,485.0 | 1,630.0 | 5.21× faster |
| zeros like: dtype=int | 512 elements | 990.0 | 190.0 | 5.21× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,880.0 | 360.0 | 5.22× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 490.0 | 5.24× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,490.0 | 1,800.0 | 5.27× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,870.0 | 5,280.0 | 5.28× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,905.0 | 545.0 | 5.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,830.0 | 530.0 | 5.34× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,520.1 | 5,500.0 | 5.37× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 190.0 | 5.37× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| hstack | 3 elements | 902.9 | 165.9 | 5.44× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,265.0 | 1,330.0 | 5.46× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 340.0 | 5.47× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| cross | 1,024 × 3 | 17,559.0 | 3,144.9 | 5.58× faster |
| Arguments: unique options | 512 elements | 16,450.0 | 2,915.0 | 5.64× faster |
| squared length | 3 elements | 402.5 | 70.6 | 5.70× faster |
| Output reuse: amax | 8 × 3, float64 | 1,370.0 | 240.0 | 5.71× faster |
| 3D vector squared length | pre-existing rows | 400.4 | 69.7 | 5.74× faster |
| Array method: mean | 3 elements | 1,464.0 | 254.5 | 5.75× faster |
| 2D vector squared length | pre-existing rows | 395.8 | 68.8 | 5.75× faster |
| Output reuse: sum | 8 × 3, float64 | 1,405.0 | 240.0 | 5.85× faster |
| ones | 3 elements | 542.6 | 92.4 | 5.87× faster |
| Array protocol: contains | 1,024 int64 elements | 1,255.5 | 213.0 | 5.89× faster |
| isclose | 1,024 elements | 10,346.5 | 1,751.5 | 5.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,945.0 | 3,030.0 | 5.92× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,450.0 | 2,260.0 | 5.95× faster |
| ravel multi index | 1,024 elements | 3,744.5 | 628.0 | 5.96× faster |
| Output reuse: prod | 8 × 3, float64 | 1,350.0 | 225.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 175.0 | 6.11× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,020.0 | 330.0 | 6.12× faster |
| nansum | 1,024 elements, finite/NaN | 4,351.5 | 708.5 | 6.14× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,720.0 | 280.0 | 6.14× faster |
| zeros like | 1,024 elements | 919.2 | 149.1 | 6.16× faster |
| diagflat | 32 elements | 2,556.5 | 414.5 | 6.17× faster |
| unique: return index | 8 elements | 2,940.0 | 470.0 | 6.26× faster |
| Output reuse: any | 8 × 3, float64 | 1,315.0 | 210.0 | 6.26× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| argmax | 3 elements | 769.5 | 121.5 | 6.33× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,215.0 | 820.0 | 6.36× faster |
| linspace: dtype=int64 | 8 samples | 3,285.0 | 515.0 | 6.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| random.uniform | 3 elements | 1,075.5 | 168.0 | 6.40× faster |
| Output reuse: amin | 8 × 3, float64 | 1,475.0 | 230.0 | 6.41× faster |
| argmin | 3 elements | 775.0 | 120.5 | 6.43× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 11,225.0 | 1,740.0 | 6.45× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 11,170.0 | 1,730.0 | 6.46× faster |
| Output reuse: all | 8 × 3, float64 | 1,360.0 | 210.0 | 6.48× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,445.0 | 1,765.0 | 6.48× faster |
| Arguments: prod dtype | 512 × 3, float64 | 6,715.0 | 1,030.0 | 6.52× faster |
| sum | 1,024 elements | 1,126.2 | 172.5 | 6.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| around | 3 elements | 747.5 | 114.0 | 6.56× faster |
| linspace | 1,024 elements | 3,126.9 | 475.7 | 6.57× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,250.0 | 185.0 | 6.76× faster |
| ones like | 3 elements | 767.5 | 112.5 | 6.82× faster |
| linspace: dtype=float64 | 8 samples | 2,870.0 | 420.0 | 6.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 1,000.0 | 6.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,100.0 | 160.0 | 6.88× faster |
| argsort | 3 elements, non-monotonic | 896.5 | 130.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| searchsorted | 3 elements | 656.0 | 94.5 | 6.94× faster |
| round | 3 elements | 702.8 | 101.0 | 6.96× faster |
| allclose | 1,024 elements | 11,452.0 | 1,642.5 | 6.97× faster |
| linspace: retstep=True | 8 samples | 2,610.0 | 370.0 | 7.05× faster |
| linspace: dtype=bool | 8 samples | 3,105.0 | 440.0 | 7.06× faster |
| zeros like | 3 elements | 676.5 | 95.3 | 7.10× faster |
| tile | 1,024 elements | 2,243.0 | 315.5 | 7.11× faster |
| isneginf | 3 elements | 827.5 | 116.0 | 7.13× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,320.0 | 1,720.0 | 7.16× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| fabs | 1,024 elements | 2,130.5 | 297.0 | 7.17× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 245.0 | 7.18× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 340.0 | 7.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| Arguments: interp period | 8 elements | 6,130.0 | 830.0 | 7.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,485.0 | 200.0 | 7.42× faster |
| diagflat | 3 elements | 2,325.0 | 312.5 | 7.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| any | 3 elements | 1,176.5 | 155.0 | 7.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,250.0 | 950.0 | 7.63× faster |
| prod | 3 elements | 946.5 | 123.0 | 7.70× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 230.0 | 7.70× faster |
| 3D vector squared distance | pre-existing rows | 620.7 | 77.9 | 7.97× faster |
| cumprod | 3 elements | 942.2 | 117.8 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| 2D vector squared distance | pre-existing rows | 625.0 | 77.9 | 8.02× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 400.0 | 8.12× faster |
| cumsum | 3 elements | 1,034.5 | 126.0 | 8.21× faster |
| interp.unordered | 1,024 elements | 44,615.5 | 5,413.5 | 8.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| ptp | 3 elements | 1,379.5 | 167.0 | 8.26× faster |
| amax | 3 elements | 917.1 | 110.4 | 8.31× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 220.0 | 8.32× faster |
| amin | 3 elements | 903.9 | 107.5 | 8.41× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,945.0 | 230.0 | 8.46× faster |
| squared distance | 3 elements | 629.3 | 73.1 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| any | 1,024 elements | 1,342.5 | 155.0 | 8.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 750.0 | 8.67× faster |
| sum | 3 elements | 949.1 | 109.4 | 8.68× faster |
| mean | 1,024 elements | 1,867.5 | 214.0 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 750.0 | 8.80× faster |
| isposinf | 3 elements | 1,017.5 | 114.5 | 8.89× faster |
| indices | 2 × 2 | 1,661.0 | 186.0 | 8.93× faster |
| Output reuse: any | 512 × 3, float64 | 4,900.0 | 540.0 | 9.07× faster |
| clip | 3 elements | 1,315.3 | 144.8 | 9.08× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 180.0 | 9.22× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| 2D vector length (norm) | pre-existing rows | 749.0 | 79.4 | 9.43× faster |
| 3D vector length (norm) | pre-existing rows | 759.3 | 79.4 | 9.56× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| linalg.norm | 3 elements | 758.5 | 78.8 | 9.63× faster |
| interp.periodic | 3 elements | 5,574.0 | 577.5 | 9.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,495.0 | 870.0 | 9.76× faster |
| all | 3 elements | 1,121.7 | 113.7 | 9.87× faster |
| 2D vector distance | pre-existing rows | 1,040.7 | 104.2 | 9.99× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| 3D vector distance | pre-existing rows | 1,046.1 | 104.0 | 10.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| distance | 3 elements | 1,060.4 | 103.8 | 10.22× faster |
| roll | 1,024 elements | 4,623.5 | 451.0 | 10.25× faster |
| Output reuse: mean | 8 × 3, float64 | 2,465.0 | 240.0 | 10.27× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,350.0 | 700.0 | 10.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| mean | 3 elements | 1,662.0 | 150.0 | 11.08× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,995.0 | 180.0 | 11.08× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| linalg.det | 3 × 3 | 1,472.8 | 129.6 | 11.36× faster |
| determinant | 3 × 3 | 1,471.5 | 129.4 | 11.37× faster |
| nansum | 3 elements, finite/NaN | 2,339.5 | 204.5 | 11.44× faster |
| Output reuse: all | 512 × 3, float64 | 5,835.0 | 500.0 | 11.67× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,900.0 | 240.0 | 12.08× faster |
| Output reuse: std | 8 × 3, float64 | 5,560.0 | 460.0 | 12.09× faster |
| 3D vector normalization | pre-existing rows | 1,187.8 | 97.8 | 12.15× faster |
| linspace | 3 elements | 2,424.7 | 198.9 | 12.19× faster |
| 2D vector normalization | pre-existing rows | 1,176.9 | 96.1 | 12.25× faster |
| Output reuse: var | 8 × 3, float64 | 5,285.0 | 430.0 | 12.29× faster |
| unique: axis=0, return counts | 512 × 2 | 136,005.1 | 11,000.0 | 12.36× faster |
| unique: return counts | 8 elements | 5,350.0 | 430.0 | 12.44× faster |
| outer | 3 elements | 1,911.0 | 152.0 | 12.57× faster |
| normalize | 3 elements | 1,154.9 | 91.3 | 12.65× faster |
| argwhere | 3 elements | 1,529.1 | 119.7 | 12.77× faster |
| random.randint | 3 elements | 2,724.0 | 212.5 | 12.82× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,535.1 | 11,340.1 | 13.19× faster |
| Arguments: unique equal nan | 8 elements | 5,285.0 | 400.0 | 13.21× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,870.0 | 585.0 | 13.45× faster |
| unique: axis=0, return index | 512 × 2 | 148,295.1 | 10,620.0 | 13.96× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,265.0 | 650.0 | 14.25× faster |
| roll | 3 elements | 4,188.5 | 289.0 | 14.49× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,440.0 | 370.0 | 14.70× faster |
| tile | 3 elements | 1,956.5 | 132.0 | 14.82× faster |
| nanmax | 3 elements, finite/NaN | 1,691.5 | 112.0 | 15.10× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,735.0 | 370.0 | 15.50× faster |
| Array protocol: contains | 3 int64 elements | 1,070.4 | 68.3 | 15.67× faster |
| Arguments: std correction | 8 × 3, float64 | 5,690.0 | 360.0 | 15.81× faster |
| Arguments: var correction | 8 × 3, float64 | 5,390.0 | 340.0 | 15.85× faster |
| Arguments: unique options | 8 elements | 9,300.0 | 580.0 | 16.03× faster |
| nanmin | 3 elements, finite/NaN | 1,737.0 | 107.0 | 16.23× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,610.1 | 11,475.0 | 16.87× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,960.0 | 350.0 | 17.03× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,670.0 | 320.0 | 17.72× faster |
| unique | 3 elements | 4,500.0 | 219.5 | 20.50× faster |
| std | 3 elements | 5,115.0 | 207.5 | 24.65× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,885.0 | 670.0 | 31.17× faster |
| unique: axis=0, return index | 8 × 2 | 16,930.0 | 540.0 | 31.35× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,010.0 | 690.0 | 31.90× faster |
| unique: axis=0, return counts | 8 × 2 | 17,915.0 | 530.0 | 33.80× faster |
| isclose | 3 elements | 8,438.0 | 244.5 | 34.51× faster |
| allclose | 3 elements | 9,521.0 | 143.0 | 66.58× faster |
| cross | 3 elements | 11,078.5 | 95.9 | 115.52× faster |
| 3D vector cross product | pre-existing rows | 10,964.0 | 94.1 | 116.51× faster |
| Array protocol: repr | 3 int64 elements | 12,966.5 | 106.7 | 121.52× faster |
| coplanar | 4 points | 13,519.5 | 51.0 | 265.09× faster |
| coplanar | 1,024 points | 692,664.4 | 1,034.5 | 669.56× faster |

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
