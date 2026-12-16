# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 17:36 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1972/1997**
Median nvarray vs NumPy: **2.19× faster** · Average nvarray vs NumPy: **3.68× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: max **NumPy wins** | 1,024 elements | 486.8 | 895.8 | 1.84× slower |
| Array method: min **NumPy wins** | 1,024 elements | 456.4 | 837.3 | 1.83× slower |
| divide **NumPy wins** | 1,024 elements | 457.5 | 631.8 | 1.38× slower |
| true divide **NumPy wins** | 1,024 elements | 458.4 | 629.9 | 1.37× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,377.5 | 1,891.6 | 1.37× slower |
| ptp **NumPy wins** | 1,024 elements | 1,535.5 | 2,052.0 | 1.34× slower |
| fmin.different **NumPy wins** | 1,024 elements | 415.0 | 524.0 | 1.26× slower |
| fmax **NumPy wins** | 1,024 elements | 452.5 | 557.0 | 1.23× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,208.9 | 1,481.2 | 1.23× slower |
| fmin **NumPy wins** | 1,024 elements | 460.5 | 562.0 | 1.22× slower |
| arcsinh **NumPy wins** | 1,024 elements | 6,909.6 | 7,464.1 | 1.08× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 800.0 | 840.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 69.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 70.0 | 1.04× slower |
| minimum **NumPy wins** | 1,024 elements | 440.8 | 456.5 | 1.04× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 9,750.2 | 10,090.2 | 1.03× slower |
| log1p **NumPy wins** | 1,024 elements | 5,036.6 | 5,192.1 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 68.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.5 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 4,970.1 | 5,060.2 | 1.02× slower |
| maximum **NumPy wins** | 1,024 elements | 442.9 | 448.3 | 1.01× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,500.0 | 9,600.0 | 1.01× slower |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,950.0 | 11,900.0 | 1.00× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,500.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 15,900.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,500.0 | 1.01× faster |
| arctan2 | 1,024 elements | 8,842.2 | 8,719.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,200.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,800.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 11,900.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.2 | 10,330.2 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.2 | 7,420.1 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 18,900.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,050.0 | 20,600.0 | 1.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 13,200.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.2 | 7,160.2 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 16,100.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 11,900.0 | 1.03× faster |
| sinh | 1,024 elements | 6,764.1 | 6,595.1 | 1.03× faster |
| log10 | 1,024 elements | 5,251.1 | 5,111.6 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.1 | 5,680.1 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.1 | 6,260.1 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,700.0 | 1.03× faster |
| expm1 | 1,024 elements | 3,847.6 | 3,730.1 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.1 | 5,340.1 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 9,300.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 14,600.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,615.3 | 11,225.2 | 1.03× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 870.0 | 840.1 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 97.0 | 93.6 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 10,900.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,650.0 | 9,300.0 | 1.04× faster |
| arccos | 1,024 elements | 4,483.1 | 4,307.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 11,900.0 | 1.04× faster |
| Array method: tolist | 3 elements | 135.6 | 130.1 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,200.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,127.1 | 3,932.6 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,357.7 | 82,281.1 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,694.4 | 69,217.4 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,805.1 | 5,520.1 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.1 | 5,570.1 | 1.05× faster |
| cos | 1,024 elements | 4,200.6 | 3,967.0 | 1.06× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 880.0 | 830.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,400.0 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 228.8 | 215.5 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 11,200.0 | 1.06× faster |
| arctan | 1,024 elements | 3,495.1 | 3,284.6 | 1.06× faster |
| tan | 1,024 elements | 4,372.8 | 4,103.2 | 1.07× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 440.0 | 1.07× faster |
| sqrt | 1,024 elements | 574.9 | 537.9 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,600.0 | 1.07× faster |
| sin | 1,024 elements | 4,140.1 | 3,859.6 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 11,000.0 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,900.0 | 1.07× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,300.2 | 6,790.1 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,535.1 | 6,050.1 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 10,900.0 | 1.08× faster |
| Array method: tolist | 1,024 elements | 17,096.7 | 15,750.6 | 1.09× faster |
| sin out | 512 elements | 2,250.0 | 2,060.0 | 1.09× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 420.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 8,400.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 8,400.0 | 1.11× faster |
| Output reuse: floor | 512 × 3, float64 | 465.1 | 420.0 | 1.11× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.2 | 9,120.2 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 430.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 850.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,400.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 410.0 | 1.12× faster |
| bincount | 1,024 elements | 1,258.0 | 1,120.0 | 1.12× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 400.0 | 1.12× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 400.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,340.2 | 51,844.5 | 1.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,210.0 | 1,950.0 | 1.13× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,110.0 | 11,560.0 | 1.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 2,500.0 | 1.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,120.0 | 11,490.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 263.5 | 230.7 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 420.0 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 74,681.5 | 64,944.8 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 8,300.0 | 1.16× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 492.8 | 425.6 | 1.16× faster |
| Array method: transpose | 1,024 elements | 186.0 | 160.5 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 810.0 | 1.16× faster |
| bitwise and | 1,024 elements | 495.5 | 425.6 | 1.16× faster |
| Array method: tolist.rows | 3 × 3 float64 | 229.0 | 196.5 | 1.17× faster |
| power | 1,024 elements | 6,820.5 | 5,849.4 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| pow | 1,024 elements | 6,857.7 | 5,843.6 | 1.17× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 8,400.0 | 1.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,900.0 | 1.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,200.0 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,200.0 | 1.18× faster |
| logical and | 1,024 elements | 755.1 | 637.3 | 1.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,750.0 | 8,200.0 | 1.19× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,900.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.1 | 4,380.1 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 148.5 | 122.5 | 1.21× faster |
| Array method: transpose | 3 elements | 199.0 | 164.0 | 1.21× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,550.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 2,300.0 | 1.22× faster |
| log2 | 1,024 elements | 3,648.1 | 2,992.1 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| fromiter | 1,024 elements | 13,855.8 | 11,330.7 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,200.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,900.0 | 1.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,600.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,969.9 | 11,350.0 | 1.23× faster |
| interp | 1,024 elements | 3,419.6 | 2,778.1 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| sqrt out | 512 elements | 470.0 | 380.0 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,674.5 | 1,352.5 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| Output reuse: logical not | 512 × 3, float64 | 930.0 | 750.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,600.0 | 1.24× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.1 | 4,230.1 | 1.25× faster |
| Array method: ravel | 3 elements | 113.3 | 90.7 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| amax | 1,024 elements | 1,029.9 | 821.8 | 1.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,200.0 | 1.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 550.0 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,760.0 | 20,200.0 | 1.28× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,760.0 | 20,180.0 | 1.28× faster |
| log | 1,024 elements | 3,647.1 | 2,854.1 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,250.0 | 1.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| amin | 1,024 elements | 1,027.4 | 798.6 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| zeros | 1,024 elements | 200.5 | 154.2 | 1.30× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,300.0 | 1.30× faster |
| square | 1,024 elements | 389.0 | 297.5 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| random.rand | 1,024 elements | 3,757.1 | 2,870.1 | 1.31× faster |
| right shift | 1,024 elements | 559.3 | 427.2 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,405.0 | 20,160.0 | 1.31× faster |
| trunc | 1,024 elements | 418.0 | 319.0 | 1.31× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 800.0 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,490.0 | 20,140.0 | 1.32× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.1 | 166.9 | 1.32× faster |
| concatenate | 3 elements | 413.5 | 313.5 | 1.32× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 735.1 | 1.32× faster |
| subtract | 1,024 elements | 431.5 | 327.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 176.8 | 133.6 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,415.3 | 1,063.2 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 360.0 | 1.33× faster |
| exp | 1,024 elements | 3,195.6 | 2,395.1 | 1.33× faster |
| operator.right shift | 1,024 elements | 593.7 | 444.4 | 1.34× faster |
| rint | 1,024 elements | 381.0 | 284.5 | 1.34× faster |
| squeeze | 1 × 3 | 246.5 | 184.0 | 1.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,150.0 | 20,220.0 | 1.34× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 320.0 | 1.34× faster |
| Array method: ravel | 1,024 elements | 113.6 | 84.4 | 1.35× faster |
| floor | 1,024 elements | 374.5 | 278.2 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 740.0 | 1.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,755.0 | 21,270.0 | 1.35× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| isfinite | 1,024 elements | 352.5 | 259.5 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.1 | 3,390.1 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,515.0 | 20,205.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,050.0 | 1.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,050.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 3,800.0 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,140.0 | 21,235.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| unique | 1,024 elements | 8,595.8 | 6,232.3 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| Array method: reshape | 3 elements | 168.7 | 121.8 | 1.39× faster |
| ceil | 1,024 elements | 368.4 | 265.5 | 1.39× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 935.0 | 1.39× faster |
| arange | 1,024 elements | 625.6 | 449.2 | 1.39× faster |
| flip | 1,024 elements | 365.0 | 262.0 | 1.39× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 330.0 | 1.39× faster |
| isnan | 1,024 elements | 362.5 | 259.5 | 1.40× faster |
| integer floor divide | 1,024 elements, int64 | 1,192.3 | 852.9 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.1 | 250.0 | 1.40× faster |
| count nonzero | 1,024 elements | 506.5 | 361.5 | 1.40× faster |
| flip | 3 elements | 361.5 | 257.5 | 1.40× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.1 | 890.0 | 1.40× faster |
| isinf | 1,024 elements | 366.0 | 260.5 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,700.0 | 1.41× faster |
| abs | 1,024 elements | 364.3 | 258.6 | 1.41× faster |
| add | 1,024 elements | 434.6 | 308.3 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 290.0 | 1.41× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 290.0 | 1.41× faster |
| multiply | 1,024 elements | 430.1 | 304.2 | 1.41× faster |
| hypot | 1,024 elements | 4,458.8 | 3,143.7 | 1.42× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 740.0 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,900.0 | 1.42× faster |
| nvarray | 1,024 elements | 202.5 | 142.3 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.1 | 3,510.1 | 1.42× faster |
| negative | 1,024 elements | 369.5 | 259.0 | 1.43× faster |
| atleast 1d | 3 elements | 214.0 | 150.0 | 1.43× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,370.0 | 960.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| concatenate | 1,024 elements | 736.0 | 513.5 | 1.43× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 600.0 | 1.43× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 600.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 7,800.0 | 1.44× faster |
| atleast 1d | 1,024 elements | 219.5 | 152.5 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 6,955.2 | 4,830.1 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 7,500.0 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 7,550.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 450.0 | 1.44× faster |
| Output reuse: round | 512 × 3, float64 | 1,000.0 | 690.0 | 1.45× faster |
| empty | 3 elements | 124.5 | 85.6 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 7,700.0 | 1.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 715.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 550.0 | 1.45× faster |
| argmax | 1,024 elements | 1,060.5 | 729.0 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,145.1 | 4,910.1 | 1.46× faster |
| random.seed | seed value | 1,383.5 | 950.5 | 1.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,400.0 | 1.46× faster |
| logical xor | 1,024 elements | 933.6 | 639.4 | 1.46× faster |
| absolute | 1,024 elements | 377.2 | 257.9 | 1.46× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 820.0 | 560.0 | 1.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 450.0 | 1.47× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 470.0 | 1.47× faster |
| integer negative | 1,024 elements, int64 | 379.4 | 257.7 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| Output reuse: clip | 512 × 3, float64 | 1,890.0 | 1,280.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| var | 1,024 elements | 5,576.6 | 3,764.1 | 1.48× faster |
| integer remainder | 1,024 elements, int64 | 1,627.4 | 1,098.4 | 1.48× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 445.0 | 1.48× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.1 | 1,510.0 | 1.48× faster |
| var | 3 elements | 4,831.1 | 3,244.1 | 1.49× faster |
| divmod | 1,024 elements | 5,220.4 | 3,505.4 | 1.49× faster |
| empty | 1,024 elements | 150.3 | 100.5 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,610.0 | 2,410.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: tan | 8 × 3, float64 | 405.0 | 270.0 | 1.50× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: fmin | 512 × 3, float64 | 900.1 | 600.0 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,216.1 | 810.0 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,873.8 | 1,908.3 | 1.51× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,880.2 | 5,230.1 | 1.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,085.1 | 4,700.1 | 1.51× faster |
| logical not | 1,024 elements | 670.1 | 443.5 | 1.51× faster |
| nvarray | 3 elements | 128.8 | 84.9 | 1.52× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| prod | 1,024 elements | 2,256.5 | 1,483.0 | 1.52× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 210.1 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 400.0 | 1.53× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,880.0 | 3,850.0 | 1.53× faster |
| float64 | scalar 3 | 123.0 | 80.5 | 1.53× faster |
| integer operator.negative | 1,024 elements, int64 | 391.0 | 255.8 | 1.53× faster |
| around.decimals | 1,024 elements | 2,209.0 | 1,445.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| indices | 32 × 32 | 2,351.0 | 1,530.0 | 1.54× faster |
| floor divide | 1,024 elements | 4,995.4 | 3,248.6 | 1.54× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 400.0 | 260.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 1,916.6 | 1,245.2 | 1.54× faster |
| integer mod | 1,024 elements, int64 | 1,617.4 | 1,050.2 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,915.0 | 3,835.0 | 1.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,065.0 | 690.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,950.0 | 3,200.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 2,100.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| sign | 1,024 elements | 697.2 | 449.5 | 1.55× faster |
| frombuffer.writable | 1,024 elements | 188.5 | 121.5 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 450.0 | 1.56× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,945.1 | 1,890.1 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 250.0 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| zeros | 3 elements | 129.1 | 82.7 | 1.56× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 365.1 | 1.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,636.3 | 1,048.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| round.decimals | 1,024 elements | 2,244.0 | 1,436.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 705.0 | 450.0 | 1.57× faster |
| Output reuse: fmax | 512 × 3, float64 | 910.0 | 580.0 | 1.57× faster |
| Arguments: fromiter count | 8 Python integers | 565.0 | 360.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.1 | 1,190.0 | 1.57× faster |
| greater equal | 1,024 elements | 425.7 | 270.5 | 1.57× faster |
| Output reuse: cos | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| Output reuse: arcsin | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| bincount | 3 elements | 243.0 | 154.0 | 1.58× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 950.0 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 393.3 | 248.5 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| random.uniform | 1,024 elements | 4,744.6 | 2,987.6 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 415.2 | 261.4 | 1.59× faster |
| frombuffer.writable | 3 elements | 193.0 | 121.5 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 7,300.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 7,600.0 | 1.59× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 895.0 | 560.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 7,500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| vecdot | 1,024 elements | 847.5 | 529.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,300.0 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 402.1 | 250.6 | 1.60× faster |
| iterable | 1,024 elements | 118.0 | 73.5 | 1.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 835.1 | 520.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 6,100.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| less equal | 1,024 elements | 407.3 | 253.4 | 1.61× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,270.0 | 790.0 | 1.61× faster |
| Array method: all | 1,024 elements | 768.0 | 477.7 | 1.61× faster |
| integer less | 1,024 elements, int64 | 413.9 | 257.2 | 1.61× faster |
| where(condition): 1d | 8 elements | 330.0 | 205.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 5,900.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 5,900.0 | 1.61× faster |
| greater | 1,024 elements | 409.1 | 253.9 | 1.61× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,100.0 | 1.61× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 440.0 | 1.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 520.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| mod | 1,024 elements | 4,915.7 | 3,036.0 | 1.62× faster |
| fromiter | 3 elements | 436.5 | 269.5 | 1.62× faster |
| radians | 3 elements | 213.5 | 131.8 | 1.62× faster |
| equal | 1,024 elements | 406.2 | 250.3 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 6,100.0 | 1.62× faster |
| iterable | 3 elements | 118.5 | 73.0 | 1.62× faster |
| left shift | 1,024 elements | 527.6 | 324.9 | 1.62× faster |
| deg2rad | 3 elements | 213.1 | 131.2 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.1 | 510.0 | 1.63× faster |
| pow | 3 elements | 264.2 | 162.3 | 1.63× faster |
| integer greater equal | 1,024 elements, int64 | 425.6 | 261.3 | 1.63× faster |
| less | 1,024 elements | 423.9 | 260.1 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,430.3 | 9,430.2 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 414.4 | 253.2 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,245.0 | 760.0 | 1.64× faster |
| degrees | 3 elements | 214.7 | 130.9 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 6,700.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,607.9 | 1,582.3 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,850.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 260.1 | 1.65× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,830.0 | 1,710.1 | 1.65× faster |
| integer divmod | 1,024 elements, int64 | 2,035.3 | 1,229.2 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 6,400.0 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 418.6 | 251.3 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| rad2deg | 3 elements | 228.9 | 137.1 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 6,400.0 | 1.67× faster |
| take | 1,024 elements | 1,316.0 | 787.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 318.9 | 190.6 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 920.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,050.0 | 6,600.0 | 1.67× faster |
| trunc | 3 elements | 249.5 | 149.0 | 1.67× faster |
| Arguments: empty like shape | 8 × 3, float64 | 335.1 | 200.0 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 417.7 | 249.2 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| fabs | 3 elements | 230.5 | 137.0 | 1.68× faster |
| add | 3 elements | 242.8 | 144.2 | 1.68× faster |
| integer absolute | 1,024 elements, int64 | 457.5 | 271.2 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,350.0 | 800.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,759.4 | 11,110.7 | 1.69× faster |
| array | 3 elements | 219.2 | 129.8 | 1.69× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,930.1 | 4,090.1 | 1.69× faster |
| Array method: astype | 1,024 elements | 474.8 | 280.1 | 1.70× faster |
| integer operator.greater equal | 1,024 elements, int64 | 446.4 | 263.0 | 1.70× faster |
| multiply | 3 elements | 245.2 | 144.4 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 493.1 | 289.3 | 1.70× faster |
| subtract | 3 elements | 254.0 | 148.9 | 1.71× faster |
| fmax | 3 elements | 265.5 | 155.5 | 1.71× faster |
| invert | 1,024 elements | 464.0 | 270.9 | 1.71× faster |
| power | 3 elements | 263.1 | 153.5 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 490.0 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| bitwise not | 1,024 elements | 447.0 | 259.2 | 1.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 4,000.0 | 1.72× faster |
| integer subtract | 1,024 elements, int64 | 469.6 | 272.1 | 1.73× faster |
| atleast 2d | 3 elements | 397.0 | 230.0 | 1.73× faster |
| integer not equal | 1,024 elements, int64 | 429.9 | 249.0 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,200.0 | 1.73× faster |
| integer add | 1,024 elements, int64 | 468.9 | 271.2 | 1.73× faster |
| not equal | 1,024 elements | 440.3 | 253.7 | 1.74× faster |
| copysign | 3 elements | 260.5 | 150.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| integer operator.less | 1,024 elements, int64 | 435.0 | 249.9 | 1.74× faster |
| remainder | 1,024 elements | 5,123.0 | 2,939.3 | 1.74× faster |
| square | 3 elements | 240.0 | 137.5 | 1.75× faster |
| remainder | 3 elements | 249.5 | 142.6 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 315.0 | 180.0 | 1.75× faster |
| Output reuse: exp | 8 × 3, float64 | 385.0 | 220.0 | 1.75× faster |
| Array method: copy | 1,024 elements | 334.7 | 191.0 | 1.75× faster |
| fmin | 3 elements | 265.5 | 151.5 | 1.75× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 285.1 | 1.75× faster |
| Array method: copy | 3 elements | 172.3 | 98.2 | 1.75× faster |
| integer abs | 1,024 elements, int64 | 461.6 | 263.0 | 1.76× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 450.0 | 1.76× faster |
| operator.left shift | 1,024 elements | 539.9 | 306.9 | 1.76× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 426.5 | 242.0 | 1.76× faster |
| array split | 1,024 elements | 4,575.1 | 2,595.1 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,750.0 | 1.77× faster |
| Output reuse: greater | 512 × 3, float64 | 620.0 | 350.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| diagonal | 1 × 3 | 495.5 | 279.0 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| signbit | 1,024 elements | 332.0 | 186.5 | 1.78× faster |
| mod | 3 elements | 262.6 | 147.5 | 1.78× faster |
| atleast 2d | 1,024 elements | 401.5 | 225.5 | 1.78× faster |
| Array method: flatten | 3 elements | 175.7 | 98.6 | 1.78× faster |
| bitwise or | 1,024 elements | 496.7 | 278.2 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,080.0 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 950.0 | 1.79× faster |
| integer operator.absolute | 1,024 elements, int64 | 453.2 | 252.7 | 1.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 320.0 | 1.80× faster |
| integer multiply | 1,024 elements, int64 | 616.2 | 342.7 | 1.80× faster |
| diagonal | 32 × 32 | 503.0 | 279.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,050.0 | 1.80× faster |
| integer operator.add | 1,024 elements, int64 | 493.3 | 273.1 | 1.81× faster |
| bitwise xor | 1,024 elements | 501.6 | 277.3 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 215.0 | 1.81× faster |
| operator.xor | 1,024 elements | 495.5 | 273.1 | 1.81× faster |
| 2D vector addition | pre-existing rows | 264.7 | 145.6 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 550.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| where(condition): 2d | 8 × 2 | 510.0 | 280.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 350.1 | 1.83× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| frombuffer | 3 elements | 219.5 | 120.0 | 1.83× faster |
| frombuffer | 1,024 elements | 219.5 | 120.0 | 1.83× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,539.4 | 2,478.3 | 1.83× faster |
| sinh | 3 elements | 251.0 | 137.0 | 1.83× faster |
| integer operator.subtract | 1,024 elements, int64 | 500.5 | 273.1 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,300.0 | 6,700.0 | 1.84× faster |
| logical or | 1,024 elements | 747.0 | 406.4 | 1.84× faster |
| bitwise invert | 1,024 elements | 475.1 | 258.1 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| integer operator.multiply | 1,024 elements, int64 | 636.7 | 345.2 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| argmin | 1,024 elements | 1,133.0 | 613.5 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 6,600.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| integer minimum | 1,024 elements, int64 | 429.7 | 231.2 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,950.0 | 3,200.0 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 6,400.0 | 1.86× faster |
| empty like | 3 elements | 205.5 | 110.5 | 1.86× faster |
| arcsinh | 3 elements | 262.5 | 141.0 | 1.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,897.4 | 10,679.7 | 1.86× faster |
| integer operator.invert | 1,024 elements, int64 | 476.9 | 255.9 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 2,200.0 | 1.86× faster |
| copy | 1,024 elements | 474.5 | 254.5 | 1.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,700.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.1 | 300.0 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,485.0 | 15,210.0 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 590.0 | 1.88× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| integer operator.power | 1,024 elements, int64 | 1,500.7 | 797.1 | 1.88× faster |
| log10 | 3 elements | 243.0 | 129.0 | 1.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 6,300.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 6,350.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,500.0 | 1.89× faster |
| unique: return counts | 512 elements | 7,225.0 | 3,820.0 | 1.89× faster |
| ndim | 1,024 elements | 168.5 | 89.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| expm1 | 3 elements | 238.0 | 125.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| rint | 3 elements | 230.0 | 121.0 | 1.90× faster |
| 3D vector addition | pre-existing rows | 264.0 | 138.8 | 1.90× faster |
| Arguments: take wrap | 8 × 3, float64 | 800.0 | 420.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 210.0 | 1.90× faster |
| linalg.norm | 1,024 elements | 1,188.8 | 623.7 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| arcsin | 3 elements | 244.5 | 128.0 | 1.91× faster |
| Output reuse: isnan | 8 × 3, float64 | 325.0 | 170.0 | 1.91× faster |
| integer divide | 1,024 elements, int64 | 1,189.5 | 622.0 | 1.91× faster |
| array split | 3 elements | 3,915.1 | 2,047.0 | 1.91× faster |
| integer operator.not equal | 1,024 elements, int64 | 477.2 | 249.5 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,020.0 | 15,170.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| split | 1,024 elements | 5,198.6 | 2,717.0 | 1.91× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,910.1 | 4,130.1 | 1.92× faster |
| ndim | 3 elements | 169.5 | 88.5 | 1.92× faster |
| floor divide | 3 elements | 254.5 | 132.8 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| integer true divide | 1,024 elements, int64 | 1,192.4 | 621.9 | 1.92× faster |
| log2 | 3 elements | 237.0 | 123.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.0 | 3,100.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,300.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,300.0 | 1.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.4 | 138.3 | 1.93× faster |
| log1p | 3 elements | 250.5 | 130.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| isnan | 3 elements | 244.5 | 126.5 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 6,250.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 315.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 268.2 | 138.2 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,750.0 | 1.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 1,310.1 | 1.95× faster |
| operator.divmod | 3 elements | 573.6 | 294.1 | 1.95× faster |
| split | 3 elements | 4,380.6 | 2,244.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 1,490.7 | 758.2 | 1.97× faster |
| interp.periodic | 1,024 elements | 24,671.5 | 12,546.7 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 610.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 248.0 | 126.0 | 1.97× faster |
| integer power | 1,024 elements, int64 | 1,491.9 | 757.9 | 1.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,910.1 | 970.0 | 1.97× faster |
| log | 3 elements | 243.0 | 123.0 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 3,835.9 | 1,939.7 | 1.98× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 2,600.0 | 1.98× faster |
| column stack | 1,024 elements | 1,672.0 | 842.5 | 1.98× faster |
| arctan | 3 elements | 260.5 | 130.5 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| exp | 3 elements | 243.0 | 121.5 | 2.00× faster |
| arctan2 | 3 elements | 270.9 | 135.4 | 2.00× faster |
| Array method: astype | 3 elements | 214.6 | 107.1 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 377.0 | 188.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 5,650.0 | 2.02× faster |
| signbit | 3 elements | 237.0 | 117.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,950.0 | 5,400.0 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 690.0 | 340.0 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 280.8 | 138.3 | 2.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,520.0 | 15,990.0 | 2.03× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 290.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 5,600.0 | 2.04× faster |
| divide | 3 elements | 242.7 | 119.2 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 5,400.0 | 2.04× faster |
| copy | 3 elements | 319.5 | 156.0 | 2.05× faster |
| fmin.different | 3 elements | 240.5 | 117.0 | 2.06× faster |
| Output reuse: isfinite | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,320.0 | 15,170.0 | 2.06× faster |
| empty like | 1,024 elements | 231.5 | 112.0 | 2.07× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,110.0 | 2.07× faster |
| logical or | 3 elements | 248.7 | 119.8 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,304.3 | 627.3 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| isinf | 3 elements | 243.0 | 116.5 | 2.09× faster |
| logical xor | 3 elements | 247.1 | 118.3 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| normalize | 1,024 elements | 1,867.9 | 892.6 | 2.09× faster |
| isfinite | 3 elements | 245.0 | 117.0 | 2.09× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 480.0 | 2.10× faster |
| arange | 3 elements | 271.6 | 129.0 | 2.11× faster |
| hypot | 3 elements | 248.6 | 117.9 | 2.11× faster |
| integer less | 3 elements, int64 | 241.5 | 114.3 | 2.11× faster |
| bitwise or | 3 elements | 243.0 | 114.8 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| true divide | 3 elements | 251.6 | 118.8 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 580.0 | 2.12× faster |
| isscalar | 3 elements | 532.5 | 251.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| sin | 3 elements | 218.8 | 102.5 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| less equal | 3 elements | 247.2 | 115.2 | 2.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: floor divide | 8 × 3, float64 | 560.0 | 260.0 | 2.15× faster |
| minimum | 3 elements | 245.0 | 113.6 | 2.16× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.1 | 250.0 | 2.16× faster |
| where | 1,024 elements | 1,051.7 | 486.4 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 238.1 | 110.1 | 2.16× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,795.1 | 830.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,150.0 | 3,300.0 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| integer divmod | 3 elements, int64 | 571.8 | 263.9 | 2.17× faster |
| integer greater equal | 3 elements, int64 | 250.7 | 115.7 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 7,000.0 | 2.17× faster |
| maximum | 3 elements | 258.0 | 118.8 | 2.17× faster |
| logical and | 3 elements | 252.8 | 116.3 | 2.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 550.0 | 2.18× faster |
| integer pow | 3 elements, int64 | 238.7 | 109.4 | 2.18× faster |
| floor | 3 elements | 230.1 | 105.4 | 2.18× faster |
| arccos | 3 elements | 226.1 | 103.4 | 2.19× faster |
| left shift | 3 elements | 244.9 | 111.9 | 2.19× faster |
| less | 3 elements | 249.1 | 113.8 | 2.19× faster |
| integer multiply | 3 elements, int64 | 240.4 | 109.8 | 2.19× faster |
| size | 3 elements | 208.5 | 95.0 | 2.19× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,130.1 | 970.0 | 2.20× faster |
| integer equal | 3 elements, int64 | 240.1 | 109.3 | 2.20× faster |
| integer not equal | 3 elements, int64 | 240.1 | 109.3 | 2.20× faster |
| isscalar | 1,024 elements | 540.5 | 246.0 | 2.20× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 6,800.0 | 2.21× faster |
| cos | 3 elements | 217.9 | 98.6 | 2.21× faster |
| bitwise xor | 3 elements | 242.1 | 109.4 | 2.21× faster |
| size | 1,024 elements | 212.5 | 96.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| ceil | 3 elements | 222.2 | 100.3 | 2.22× faster |
| integer less equal | 3 elements, int64 | 242.6 | 109.4 | 2.22× faster |
| bitwise and | 3 elements | 246.4 | 111.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| integer abs | 3 elements, int64 | 215.9 | 97.1 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 6,700.0 | 2.22× faster |
| integer remainder | 3 elements, int64 | 239.3 | 107.6 | 2.22× faster |
| integer greater | 3 elements, int64 | 245.4 | 110.3 | 2.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 665.0 | 2.23× faster |
| integer mod | 3 elements, int64 | 239.4 | 107.5 | 2.23× faster |
| not equal | 3 elements | 248.5 | 111.5 | 2.23× faster |
| right shift | 3 elements | 242.1 | 108.5 | 2.23× faster |
| 2D vector subtraction | pre-existing rows | 307.8 | 137.8 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| tan | 3 elements | 218.2 | 97.6 | 2.24× faster |
| copysign | 1,024 elements | 705.5 | 315.5 | 2.24× faster |
| integer power | 3 elements, int64 | 251.7 | 112.4 | 2.24× faster |
| equal | 3 elements | 246.6 | 110.1 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 5,400.0 | 2.24× faster |
| integer add | 3 elements, int64 | 243.5 | 108.5 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| integer subtract | 3 elements, int64 | 239.3 | 106.1 | 2.26× faster |
| greater equal | 3 elements | 249.0 | 110.2 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 5,200.0 | 2.27× faster |
| Arguments: tobytes order | 512 × 3, float64 | 795.0 | 350.0 | 2.27× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 180.1 | 2.28× faster |
| sqrt | 3 elements | 211.9 | 92.8 | 2.28× faster |
| bitwise not | 3 elements | 212.6 | 93.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,150.0 | 500.0 | 2.30× faster |
| invert | 3 elements | 213.5 | 92.7 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| sign | 3 elements | 218.9 | 94.8 | 2.31× faster |
| logical not | 3 elements | 219.5 | 95.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,250.0 | 5,300.0 | 2.31× faster |
| Output reuse: take | 512 × 3, float64 | 2,150.0 | 930.0 | 2.31× faster |
| 3D vector absolute value | pre-existing rows | 215.8 | 93.3 | 2.31× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 383.7 | 165.5 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,250.0 | 7,000.0 | 2.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,250.0 | 1,400.0 | 2.32× faster |
| bitwise invert | 3 elements | 224.8 | 96.7 | 2.32× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,560.0 | 670.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| integer maximum | 3 elements, int64 | 238.6 | 102.2 | 2.33× faster |
| positive | 3 elements | 216.0 | 92.3 | 2.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,450.0 | 1,900.0 | 2.34× faster |
| column stack | 3 elements | 1,156.0 | 493.5 | 2.34× faster |
| integer minimum | 3 elements, int64 | 254.5 | 108.6 | 2.34× faster |
| greater | 3 elements | 262.5 | 111.9 | 2.35× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,050.0 | 1,300.0 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| integer positive | 3 elements, int64 | 218.2 | 92.6 | 2.36× faster |
| integer positive | 1,024 elements, int64 | 438.1 | 185.7 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,115.0 | 470.0 | 2.37× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,490.2 | 4,000.1 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 270.9 | 114.1 | 2.37× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,310.0 | 550.0 | 2.38× faster |
| integer operator.less | 3 elements, int64 | 276.8 | 116.2 | 2.38× faster |
| 3D vector component-wise division | pre-existing rows | 275.0 | 115.4 | 2.38× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,160.0 | 2.39× faster |
| Array method: prod | 3 elements | 441.0 | 184.0 | 2.40× faster |
| unravel index | 3 elements | 509.5 | 212.5 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| integer operator.power | 3 elements, int64 | 261.6 | 108.8 | 2.40× faster |
| integer operator.not equal | 3 elements, int64 | 263.9 | 109.7 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| integer operator.less equal | 3 elements, int64 | 263.5 | 109.5 | 2.41× faster |
| integer absolute | 3 elements, int64 | 226.8 | 94.2 | 2.41× faster |
| vstack | 1,024 elements | 1,709.5 | 710.0 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,100.0 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.1 | 220.0 | 2.41× faster |
| integer operator.greater | 3 elements, int64 | 263.6 | 109.3 | 2.41× faster |
| integer operator.greater equal | 3 elements, int64 | 278.0 | 115.2 | 2.41× faster |
| integer operator.equal | 3 elements, int64 | 279.0 | 115.5 | 2.42× faster |
| result type | 3 elements | 173.8 | 71.8 | 2.42× faster |
| integer negative | 3 elements, int64 | 226.6 | 93.6 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| result type | 1,024 elements | 165.4 | 68.3 | 2.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,110.0 | 870.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| operator.floordiv | 3 elements | 264.3 | 108.7 | 2.43× faster |
| full | 1,024 elements | 712.5 | 293.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| Output reuse: stack | 512 × 3, float64 | 5,040.1 | 2,070.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| integer operator.bitwise or | 3 elements, int64 | 264.5 | 108.2 | 2.44× faster |
| integer operator.invert | 3 elements, int64 | 230.9 | 94.2 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| searchsorted | 1,024 elements | 9,226.7 | 3,757.1 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 300.0 | 2.47× faster |
| 2D vector absolute value | pre-existing rows | 216.6 | 87.8 | 2.47× faster |
| negative | 3 elements | 218.6 | 88.6 | 2.47× faster |
| absolute | 3 elements | 217.5 | 88.0 | 2.47× faster |
| operator.right shift | 3 elements | 267.0 | 108.0 | 2.47× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| abs | 3 elements | 218.3 | 88.2 | 2.48× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| operator.left shift | 3 elements | 268.9 | 108.5 | 2.48× faster |
| integer operator.remainder | 3 elements, int64 | 260.4 | 104.9 | 2.48× faster |
| repeat | 1,024 elements | 1,872.5 | 753.5 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,950.0 | 4,000.0 | 2.49× faster |
| operator.xor | 3 elements | 266.3 | 107.0 | 2.49× faster |
| outer | 1,024 elements | 6,411.1 | 2,573.1 | 2.49× faster |
| integer operator.positive | 1,024 elements, int64 | 451.1 | 181.0 | 2.49× faster |
| diag | 32 elements | 953.5 | 382.5 | 2.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| vstack | 3 elements | 1,322.0 | 528.5 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,350.0 | 2.52× faster |
| integer operator.bitwise and | 3 elements, int64 | 281.4 | 111.7 | 2.52× faster |
| unravel index | 1,024 elements | 1,799.0 | 711.0 | 2.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 680.0 | 2.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Array method: min | 3 elements | 356.9 | 140.2 | 2.55× faster |
| integer operator.multiply | 3 elements, int64 | 264.4 | 103.7 | 2.55× faster |
| Array method: max | 3 elements | 358.6 | 140.6 | 2.55× faster |
| Arguments: unique equal nan | 512 elements | 6,990.1 | 2,740.0 | 2.55× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,450.0 | 960.0 | 2.55× faster |
| Arguments: index range | 512 × 3, float64 | 17,085.3 | 6,690.1 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,100.1 | 430.0 | 2.56× faster |
| array equiv | 1,024 elements | 1,282.5 | 500.0 | 2.56× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| nonzero | 3 elements | 423.0 | 164.5 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,550.0 | 3,700.0 | 2.58× faster |
| bool | scalar 1,024 | 185.0 | 71.5 | 2.59× faster |
| integer operator.add | 3 elements, int64 | 265.7 | 102.5 | 2.59× faster |
| array equal | 1,024 elements | 1,067.0 | 411.5 | 2.59× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,115.1 | 430.0 | 2.59× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.1 | 1,370.0 | 2.60× faster |
| around.decimals | 3 elements | 1,636.5 | 629.5 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 267.1 | 102.5 | 2.61× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 180.1 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| shape | 1,024 elements | 192.0 | 73.5 | 2.61× faster |
| bool | scalar 3 | 185.5 | 71.0 | 2.61× faster |
| round.decimals | 3 elements | 1,640.5 | 627.5 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 236.0 | 90.2 | 2.62× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 3,700.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 230.8 | 88.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.0 | 430.0 | 2.63× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,700.2 | 2,930.1 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| diag | 3 elements | 762.5 | 289.0 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 4,390.0 | 1,660.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| integer operator.negative | 3 elements, int64 | 240.4 | 90.7 | 2.65× faster |
| shape | 3 elements | 192.5 | 72.5 | 2.66× faster |
| squared distance | 1,024 elements | 1,270.8 | 477.4 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,745.1 | 1,400.0 | 2.68× faster |
| clip | 1,024 elements | 1,629.6 | 607.9 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,100.0 | 2.68× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,950.0 | 725.0 | 2.69× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 475.0 | 2.69× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,755.0 | 650.0 | 2.70× faster |
| ones | 1,024 elements | 777.8 | 287.9 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| eye | 32 × 32 | 1,054.5 | 388.5 | 2.71× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 286.5 | 105.5 | 2.72× faster |
| reshape | 1,024 elements | 553.5 | 203.5 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,585.1 | 580.0 | 2.73× faster |
| Output reuse: equal | 8 × 3, float64 | 465.0 | 170.0 | 2.74× faster |
| Output reuse: greater equal | 8 × 3, float64 | 465.0 | 170.0 | 2.74× faster |
| transpose | 1 × 3 | 328.5 | 119.5 | 2.75× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| diff | 1,024 elements | 1,600.5 | 581.5 | 2.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,205.0 | 800.0 | 2.76× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,600.0 | 580.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.1 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 660.0 | 2.77× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,249.9 | 810.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 270.0 | 2.78× faster |
| Output reuse: sum | 512 × 3, float64 | 4,980.1 | 1,790.1 | 2.78× faster |
| eye | 2 × 2 | 794.5 | 285.5 | 2.78× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 280.0 | 2.79× faster |
| transpose | 16 × 64 | 333.0 | 119.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,190.0 | 780.0 | 2.81× faster |
| 2D vector unary plus | pre-existing rows | 252.2 | 89.8 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 2,100.0 | 2.81× faster |
| 3D vector unary plus | pre-existing rows | 252.4 | 89.7 | 2.81× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.0 | 430.0 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 660.0 | 2.82× faster |
| Array method: any | 3 elements | 728.0 | 258.0 | 2.82× faster |
| array equiv | 3 elements | 1,029.0 | 364.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,150.0 | 2.83× faster |
| count nonzero | 3 elements | 218.0 | 77.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,400.0 | 2.84× faster |
| full like | 1,024 elements | 902.5 | 317.5 | 2.84× faster |
| Output reuse: positive | 512 × 3, float64 | 825.0 | 290.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,550.0 | 4,400.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,200.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,200.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| nonzero | 1,024 elements | 2,301.5 | 794.0 | 2.90× faster |
| 3D vector negation | pre-existing rows | 249.5 | 85.8 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,200.0 | 1,100.0 | 2.91× faster |
| trace | 32 × 32 | 739.0 | 254.0 | 2.91× faster |
| 2D vector negation | pre-existing rows | 248.2 | 85.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| sort | 3 elements, non-monotonic | 559.0 | 191.0 | 2.93× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,150.1 | 1,410.1 | 2.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,803.0 | 612.5 | 2.94× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| flatnonzero | 1,024 elements | 2,650.6 | 893.0 | 2.97× faster |
| Arguments: std correction | 512 × 3, float64 | 14,830.3 | 4,990.1 | 2.97× faster |
| Arguments: interp period | 512 elements | 9,600.2 | 3,210.1 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 900.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 550.0 | 3.00× faster |
| isneginf | 1,024 elements | 1,116.5 | 372.0 | 3.00× faster |
| reshape | 3 elements | 553.5 | 183.5 | 3.02× faster |
| random.randint | 1,024 elements | 8,974.2 | 2,964.1 | 3.03× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 750.0 | 3.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,681.0 | 7,098.6 | 3.05× faster |
| Array method: sum | 1,024 elements | 516.8 | 168.3 | 3.07× faster |
| all | 1,024 elements | 1,394.4 | 453.7 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Output reuse: stack | 8 × 3, float64 | 1,725.0 | 560.0 | 3.08× faster |
| array equal | 3 elements | 843.0 | 273.5 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| trace | 1 × 3 | 754.5 | 244.5 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| intp | scalar 1,024 | 215.5 | 69.5 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,200.0 | 3.11× faster |
| frombuffer.offset | 1,024 elements | 413.5 | 132.5 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,050.0 | 3.12× faster |
| int64 | scalar 1,024 | 217.5 | 69.5 | 3.13× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,875.3 | 4,750.1 | 3.13× faster |
| int64 | scalar 3 | 219.5 | 70.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,440.0 | 775.0 | 3.15× faster |
| fliplr | 1,024 elements | 293.0 | 93.0 | 3.15× faster |
| divmod | 3 elements | 544.3 | 172.7 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| frombuffer.offset | 3 elements | 418.0 | 132.5 | 3.15× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 450.1 | 3.15× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 580.0 | 3.16× faster |
| intp | scalar 3 | 219.5 | 69.5 | 3.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,885.3 | 4,710.1 | 3.16× faster |
| linspace: dtype=float64 | 512 samples | 3,320.0 | 1,050.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| fliplr | 3 elements | 295.0 | 93.0 | 3.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,450.0 | 4,850.0 | 3.19× faster |
| Array protocol: iter | 3 int64 elements | 466.1 | 146.0 | 3.19× faster |
| nanmin | 1,024 elements, finite/NaN | 1,958.5 | 611.5 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 4,800.0 | 3.21× faster |
| Output reuse: std | 512 × 3, float64 | 15,560.3 | 4,840.1 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| Array protocol: repr | 1,024 int64 elements | 17,594.0 | 5,443.0 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,250.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,950.0 | 4,600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| around | 1,024 elements | 907.0 | 278.5 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| Array protocol: iter | 1,024 int64 elements | 23,030.0 | 7,050.4 | 3.27× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.1 | 645.1 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,050.0 | 4,600.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| broadcast arrays | 1,024 elements | 957.5 | 292.5 | 3.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,065.0 | 630.0 | 3.28× faster |
| positive | 1,024 elements | 607.0 | 184.5 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| flatnonzero | 3 elements | 748.0 | 226.5 | 3.30× faster |
| matmul | 1,024 elements | 882.0 | 267.0 | 3.30× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,520.0 | 460.0 | 3.30× faster |
| broadcast arrays | 3 elements | 976.5 | 295.5 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| random.rand | 3 elements | 426.5 | 128.5 | 3.32× faster |
| stack | 1,024 elements | 1,879.5 | 564.9 | 3.33× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.1 | 640.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,950.0 | 3.33× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,900.0 | 570.0 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 230.0 | 3.35× faster |
| diff | 3 elements | 1,369.5 | 408.5 | 3.35× faster |
| matmul | 3 elements | 447.8 | 133.4 | 3.36× faster |
| cumprod | 1,024 elements | 4,405.9 | 1,308.6 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 630.0 | 3.39× faster |
| moveaxis | 16 × 64 | 2,122.5 | 623.0 | 3.41× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 420.0 | 3.43× faster |
| Array method: sum | 3 elements | 360.4 | 104.9 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,250.0 | 1,800.0 | 3.47× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 550.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| identity | 32 × 32 | 1,455.0 | 418.5 | 3.48× faster |
| round | 1,024 elements | 894.6 | 257.2 | 3.48× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 230.0 | 3.48× faster |
| distance | 1,024 elements | 1,734.9 | 497.5 | 3.49× faster |
| moveaxis | 1 × 3 | 2,169.0 | 620.5 | 3.50× faster |
| linspace: dtype=int64 | 512 samples | 3,985.0 | 1,140.0 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 486.4 | 139.1 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,610.0 | 745.0 | 3.50× faster |
| vecdot | 3 elements | 425.0 | 121.0 | 3.51× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,020.0 | 290.0 | 3.52× faster |
| Output reuse: mean | 512 × 3, float64 | 6,300.1 | 1,790.1 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,050.0 | 2,000.0 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,050.0 | 2,000.0 | 3.52× faster |
| stack | 3 elements | 1,334.5 | 377.3 | 3.54× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,789.9 | 505.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 505.3 | 141.7 | 3.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 510.0 | 3.57× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 470.0 | 3.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 570.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,010.1 | 1,390.1 | 3.60× faster |
| 2D vector addition | indexed row, tuple as right operand | 506.4 | 140.3 | 3.61× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 506.6 | 140.3 | 3.61× faster |
| ravel multi index | 3 elements | 617.0 | 170.5 | 3.62× faster |
| meshgrid | two 32-element vectors | 7,845.7 | 2,161.0 | 3.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,055.1 | 1,380.0 | 3.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 215.0 | 3.67× faster |
| broadcast to | 3 elements | 1,669.0 | 452.5 | 3.69× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 835.0 | 3.69× faster |
| isposinf | 1,024 elements | 1,369.5 | 370.5 | 3.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| identity | 2 × 2 | 1,152.5 | 311.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| ones like | 1,024 elements | 1,044.0 | 280.5 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 498.6 | 133.7 | 3.73× faster |
| ix  | 1,024 elements | 1,733.9 | 464.0 | 3.74× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 230.0 | 3.74× faster |
| broadcast shapes | 3 elements | 926.5 | 247.5 | 3.74× faster |
| rollaxis | 1 × 3 | 524.5 | 140.0 | 3.75× faster |
| operator.matmul | 1,024 elements | 865.5 | 231.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 280.0 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 530.3 | 141.1 | 3.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,605.1 | 1,490.0 | 3.76× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,695.0 | 450.0 | 3.77× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.4 | 134.4 | 3.78× faster |
| Arguments: searchsorted right | 512 elements | 795.0 | 210.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| take | 3 elements | 657.5 | 172.5 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,600.0 | 3.81× faster |
| rollaxis | 16 × 64 | 530.5 | 139.0 | 3.82× faster |
| hstack | 1,024 elements | 1,356.5 | 354.9 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 514.9 | 134.7 | 3.82× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 230.0 | 3.83× faster |
| 3D vector addition | indexed row, tuple as left operand | 519.8 | 135.7 | 3.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 546.5 | 142.5 | 3.84× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.5 | 132.6 | 3.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.0 | 1,000.0 | 3.85× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 518.8 | 134.4 | 3.86× faster |
| linspace: dtype=bool | 512 samples | 3,590.0 | 930.0 | 3.86× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,090.0 | 800.0 | 3.86× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 499.1 | 129.2 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| inner | 1,024 elements | 884.0 | 228.0 | 3.88× faster |
| dot | 1,024 elements | 793.1 | 204.4 | 3.88× faster |
| integer operator.matmul | 3 elements, int64 | 479.8 | 123.4 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 519.7 | 133.3 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 540.0 | 3.91× faster |
| broadcast shapes | 1,024 elements | 958.0 | 245.0 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 512.0 | 130.6 | 3.92× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 190.0 | 3.95× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 556.3 | 140.9 | 3.95× faster |
| where | 3 elements | 481.3 | 121.2 | 3.97× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 411.6 | 103.3 | 3.98× faster |
| squared length | 1,024 elements | 872.9 | 218.6 | 3.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| expand dims | 1,024 elements | 1,254.0 | 313.0 | 4.01× faster |
| radians | 1,024 elements | 1,183.4 | 294.3 | 4.02× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,090.3 | 4,245.1 | 4.03× faster |
| Arguments: var correction | 512 × 3, float64 | 14,415.2 | 3,580.1 | 4.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,000.1 | 1,240.0 | 4.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,010.1 | 1,240.0 | 4.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 422.5 | 104.2 | 4.05× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.1 | 103.8 | 4.08× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,960.1 | 1,705.1 | 4.08× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 440.0 | 4.09× faster |
| 2D vector addition | existing row, tuple as right operand | 424.7 | 103.8 | 4.09× faster |
| broadcast to | 1,024 elements | 1,670.0 | 408.0 | 4.09× faster |
| ix  | 3 elements | 1,749.8 | 426.9 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 427.2 | 103.9 | 4.11× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,880.0 | 700.0 | 4.11× faster |
| 3D vector addition | existing row, tuple as right operand | 446.9 | 108.5 | 4.12× faster |
| 2D vector addition | existing row, tuple as left operand | 432.1 | 104.9 | 4.12× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,360.1 | 330.0 | 4.12× faster |
| 2D vector subtraction | existing row, tuple as right operand | 423.0 | 102.4 | 4.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 1,500.0 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,910.0 | 6,985.0 | 4.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.1 | 300.0 | 4.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 424.9 | 101.9 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as left operand | 438.2 | 105.0 | 4.17× faster |
| deg2rad | 1,024 elements | 1,232.0 | 295.2 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 325.1 | 4.18× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 415.9 | 99.3 | 4.19× faster |
| Array method: all | 3 elements | 603.6 | 144.1 | 4.19× faster |
| expand dims | 3 elements | 1,283.0 | 305.0 | 4.21× faster |
| integer divide | 3 elements, int64 | 508.2 | 120.7 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,150.0 | 6,910.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,040.0 | 720.0 | 4.22× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 442.9 | 104.7 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 850.0 | 4.24× faster |
| Output reuse: var | 512 × 3, float64 | 15,005.3 | 3,525.0 | 4.26× faster |
| integer true divide | 3 elements, int64 | 517.8 | 121.5 | 4.26× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,405.3 | 3,360.1 | 4.29× faster |
| 3D vector subtraction | existing row, tuple as right operand | 441.2 | 102.3 | 4.31× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,535.3 | 3,365.0 | 4.32× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,020.1 | 930.0 | 4.32× faster |
| Array method: any | 1,024 elements | 1,132.0 | 261.0 | 4.34× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 445.1 | 102.6 | 4.34× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,995.1 | 920.0 | 4.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 850.0 | 4.35× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 434.4 | 99.7 | 4.36× faster |
| full like | 3 elements | 641.5 | 147.0 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,433.6 | 1,011.0 | 4.39× faster |
| 3D vector addition | existing row, tuple as left operand | 463.4 | 105.5 | 4.39× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,345.0 | 5,960.0 | 4.42× faster |
| unique: return index | 512 elements | 9,000.0 | 2,030.0 | 4.43× faster |
| full | 3 elements | 492.5 | 111.0 | 4.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 380.0 | 4.45× faster |
| zeros like: dtype=bool | 8 elements | 850.0 | 190.0 | 4.47× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,715.1 | 1,050.0 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| operator.matmul | 3 elements | 441.0 | 98.0 | 4.50× faster |
| 2D vector cross product | pre-existing rows | 326.0 | 72.4 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,540.1 | 1,005.0 | 4.52× faster |
| integer operator.true divide | 3 elements, int64 | 536.5 | 118.6 | 4.52× faster |
| meshgrid | two 3-element vectors | 7,172.1 | 1,581.5 | 4.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 800.0 | 4.56× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.1 | 955.0 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,110.0 | 5,930.0 | 4.57× faster |
| std | 1,024 elements | 5,950.1 | 1,296.5 | 4.59× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,485.0 | 540.0 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,330.0 | 720.0 | 4.62× faster |
| repeat | 3 elements | 637.5 | 137.5 | 4.64× faster |
| Output reuse: amax | 512 × 3, float64 | 10,490.2 | 2,260.1 | 4.64× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 495.0 | 4.69× faster |
| argwhere | 1,024 elements | 3,433.8 | 730.7 | 4.70× faster |
| linspace: endpoint=False | 512 samples | 2,920.0 | 620.0 | 4.71× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,045.0 | 645.0 | 4.72× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| zeros like: dtype=float | 8 elements | 860.0 | 180.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| zeros like: dtype=bool | 512 elements | 910.0 | 190.0 | 4.79× faster |
| interp | 3 elements | 548.5 | 114.5 | 4.79× faster |
| interp.unordered | 3 elements | 561.0 | 117.0 | 4.79× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,880.0 | 5,800.0 | 4.81× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.1 | 970.0 | 4.86× faster |
| 2D vector dot product | pre-existing rows | 353.6 | 72.7 | 4.86× faster |
| Array method: mean | 1,024 elements | 1,573.0 | 323.0 | 4.87× faster |
| dot | 3 elements | 355.6 | 73.0 | 4.87× faster |
| degrees | 1,024 elements | 1,181.7 | 240.7 | 4.91× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 360.0 | 4.92× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,900.0 | 5,830.0 | 4.96× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.1 | 300.0 | 4.97× faster |
| rad2deg | 1,024 elements | 1,188.5 | 238.9 | 4.97× faster |
| inner | 3 elements | 450.5 | 90.5 | 4.98× faster |
| zeros like: dtype=float | 512 elements | 1,050.0 | 210.0 | 5.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,095.0 | 5,815.0 | 5.00× faster |
| array | 1,024 elements | 18,477.7 | 3,688.9 | 5.01× faster |
| cross | 1,024 × 3 | 16,486.6 | 3,264.3 | 5.05× faster |
| 3D vector dot product | pre-existing rows | 371.4 | 73.4 | 5.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,870.0 | 5,490.0 | 5.08× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,735.0 | 5,030.0 | 5.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 170.0 | 5.12× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,915.0 | 5,020.0 | 5.16× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,035.0 | 200.0 | 5.17× faster |
| zeros like: dtype=int | 512 elements | 995.0 | 190.0 | 5.24× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.1 | 200.0 | 5.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| determinant | 32 × 32 | 6,225.7 | 1,182.0 | 5.27× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,485.2 | 1,790.0 | 5.30× faster |
| linalg.det | 32 × 32 | 6,245.9 | 1,178.5 | 5.30× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,495.0 | 4,990.0 | 5.31× faster |
| 3D vector squared length | pre-existing rows | 390.0 | 73.3 | 5.32× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,660.0 | 5,000.0 | 5.33× faster |
| ravel multi index | 1,024 elements | 3,773.1 | 707.0 | 5.34× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,985.1 | 930.0 | 5.36× faster |
| squared length | 3 elements | 391.6 | 73.0 | 5.36× faster |
| Array method: mean | 3 elements | 1,441.5 | 268.0 | 5.38× faster |
| 2D vector squared length | pre-existing rows | 384.7 | 70.7 | 5.44× faster |
| Output reuse: amin | 512 × 3, float64 | 9,035.2 | 1,630.1 | 5.54× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,330.2 | 1,320.0 | 5.55× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 360.0 | 5.56× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 590.0 | 5.56× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,010.1 | 530.0 | 5.68× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,955.0 | 2,980.0 | 5.69× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,735.0 | 480.0 | 5.70× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,775.1 | 310.1 | 5.72× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,580.0 | 450.0 | 5.73× faster |
| diagflat | 32 elements | 2,582.6 | 448.0 | 5.76× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 220.0 | 5.77× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.1 | 220.0 | 5.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,177.7 | 203.7 | 5.78× faster |
| Arguments: unique options | 512 elements | 16,475.4 | 2,830.1 | 5.82× faster |
| isclose | 1,024 elements | 10,291.2 | 1,762.5 | 5.84× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,750.0 | 470.0 | 5.85× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,830.0 | 310.0 | 5.90× faster |
| nansum | 1,024 elements, finite/NaN | 4,413.1 | 746.5 | 5.91× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,190.0 | 1,700.0 | 5.99× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,165.0 | 1,690.0 | 6.01× faster |
| Output reuse: amax | 8 × 3, float64 | 1,385.0 | 230.0 | 6.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,420.0 | 1,730.0 | 6.02× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,445.0 | 2,230.0 | 6.03× faster |
| Output reuse: sum | 8 × 3, float64 | 1,400.0 | 230.0 | 6.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| Output reuse: all | 8 × 3, float64 | 1,295.0 | 210.0 | 6.17× faster |
| hstack | 3 elements | 912.1 | 147.6 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| around | 3 elements | 713.0 | 115.0 | 6.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| Output reuse: amin | 8 × 3, float64 | 1,385.0 | 220.0 | 6.30× faster |
| argmax | 3 elements | 765.5 | 121.5 | 6.30× faster |
| Output reuse: any | 8 × 3, float64 | 1,325.1 | 210.0 | 6.31× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,730.1 | 270.0 | 6.41× faster |
| ones | 3 elements | 542.3 | 84.6 | 6.41× faster |
| random.uniform | 3 elements | 1,126.0 | 175.0 | 6.43× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,950.0 | 300.0 | 6.50× faster |
| sum | 1,024 elements | 1,131.1 | 174.0 | 6.50× faster |
| zeros like | 1,024 elements | 919.3 | 141.1 | 6.52× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,255.1 | 800.0 | 6.57× faster |
| argmin | 3 elements | 823.0 | 125.0 | 6.58× faster |
| diagflat | 3 elements | 2,356.1 | 356.0 | 6.62× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,260.1 | 190.0 | 6.63× faster |
| argsort | 3 elements, non-monotonic | 875.0 | 130.5 | 6.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,755.0 | 260.0 | 6.75× faster |
| ones like | 3 elements | 781.5 | 115.5 | 6.77× faster |
| unique: return index | 8 elements | 2,845.0 | 420.0 | 6.77× faster |
| linspace | 1,024 elements | 3,152.3 | 459.2 | 6.86× faster |
| allclose | 1,024 elements | 11,412.7 | 1,650.0 | 6.92× faster |
| interp.unordered | 1,024 elements | 42,490.8 | 6,136.6 | 6.92× faster |
| tile | 1,024 elements | 2,294.0 | 327.0 | 7.02× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 410.0 | 7.02× faster |
| linspace: dtype=int64 | 8 samples | 3,305.0 | 470.0 | 7.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 950.0 | 7.05× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 180.0 | 7.06× faster |
| outer | 3 elements | 1,202.5 | 169.0 | 7.12× faster |
| fabs | 1,024 elements | 2,178.0 | 302.0 | 7.21× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.1 | 145.0 | 7.24× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 425.0 | 7.25× faster |
| isneginf | 3 elements | 841.0 | 116.0 | 7.25× faster |
| any | 3 elements | 1,195.0 | 164.5 | 7.26× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,280.0 | 1,670.0 | 7.35× faster |
| round | 3 elements | 678.1 | 90.2 | 7.52× faster |
| cumsum | 3 elements | 1,039.5 | 138.0 | 7.53× faster |
| searchsorted | 3 elements | 720.0 | 95.5 | 7.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 950.0 | 7.58× faster |
| linspace: dtype=bool | 8 samples | 3,110.0 | 410.0 | 7.59× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 350.0 | 7.63× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.1 | 230.0 | 7.70× faster |
| prod | 3 elements | 949.5 | 123.0 | 7.72× faster |
| ptp | 3 elements | 1,363.0 | 176.5 | 7.72× faster |
| zeros like | 3 elements | 681.3 | 86.0 | 7.92× faster |
| linspace: endpoint=False | 8 samples | 2,475.0 | 310.0 | 7.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| indices | 2 × 2 | 1,681.5 | 208.0 | 8.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 170.0 | 8.18× faster |
| 3D vector squared distance | pre-existing rows | 636.0 | 76.7 | 8.29× faster |
| 2D vector squared distance | pre-existing rows | 643.5 | 76.5 | 8.41× faster |
| Arguments: interp period | 8 elements | 5,890.1 | 700.0 | 8.41× faster |
| any | 1,024 elements | 1,383.5 | 164.0 | 8.44× faster |
| mean | 1,024 elements | 1,863.0 | 218.5 | 8.53× faster |
| amax | 3 elements | 909.3 | 106.2 | 8.56× faster |
| squared distance | 3 elements | 619.6 | 72.0 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| sum | 3 elements | 945.1 | 108.1 | 8.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 750.0 | 8.80× faster |
| cumprod | 3 elements | 947.6 | 107.4 | 8.82× faster |
| isposinf | 3 elements | 1,028.5 | 116.0 | 8.87× faster |
| amin | 3 elements | 968.5 | 108.9 | 8.89× faster |
| interp.periodic | 3 elements | 5,788.6 | 637.0 | 9.09× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,820.1 | 200.0 | 9.10× faster |
| linalg.norm | 3 elements | 752.2 | 82.6 | 9.11× faster |
| 2D vector length (norm) | pre-existing rows | 754.1 | 82.5 | 9.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| roll | 1,024 elements | 4,768.1 | 513.5 | 9.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 650.0 | 9.38× faster |
| Output reuse: any | 512 × 3, float64 | 5,205.2 | 540.0 | 9.64× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 180.0 | 9.72× faster |
| clip | 3 elements | 1,333.4 | 136.5 | 9.77× faster |
| 3D vector length (norm) | pre-existing rows | 786.7 | 79.4 | 9.91× faster |
| 2D vector distance | pre-existing rows | 1,032.9 | 102.2 | 10.11× faster |
| 3D vector distance | pre-existing rows | 1,036.4 | 102.4 | 10.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| distance | 3 elements | 1,046.9 | 102.2 | 10.24× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| all | 3 elements | 1,231.1 | 115.1 | 10.70× faster |
| nansum | 3 elements, finite/NaN | 2,332.0 | 215.5 | 10.82× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,450.0 | 780.0 | 10.83× faster |
| Output reuse: all | 512 × 3, float64 | 5,420.1 | 500.0 | 10.84× faster |
| Output reuse: mean | 8 × 3, float64 | 2,565.0 | 230.0 | 11.15× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,120.0 | 190.0 | 11.16× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| mean | 3 elements | 1,739.5 | 155.0 | 11.22× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| random.randint | 3 elements | 2,766.6 | 228.0 | 12.13× faster |
| unique: axis=0, return counts | 512 × 2 | 142,725.0 | 11,550.0 | 12.36× faster |
| determinant | 3 × 3 | 1,526.1 | 122.7 | 12.44× faster |
| Output reuse: var | 8 × 3, float64 | 5,330.2 | 420.0 | 12.69× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,800.1 | 220.0 | 12.73× faster |
| Output reuse: std | 8 × 3, float64 | 5,550.1 | 435.0 | 12.76× faster |
| linalg.det | 3 × 3 | 1,599.9 | 122.6 | 13.05× faster |
| normalize | 3 elements | 1,157.2 | 87.9 | 13.16× faster |
| 3D vector normalization | pre-existing rows | 1,169.6 | 88.4 | 13.23× faster |
| roll | 3 elements | 4,441.6 | 331.5 | 13.40× faster |
| 2D vector normalization | pre-existing rows | 1,220.6 | 88.0 | 13.87× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 155,930.0 | 11,230.0 | 13.89× faster |
| unique: axis=0, return index | 512 × 2 | 155,060.0 | 11,090.0 | 13.98× faster |
| argwhere | 3 elements | 1,523.7 | 107.4 | 14.19× faster |
| linspace | 3 elements | 2,569.0 | 180.2 | 14.26× faster |
| unique: return counts | 8 elements | 5,280.0 | 370.0 | 14.27× faster |
| tile | 3 elements | 2,081.5 | 145.5 | 14.31× faster |
| Arguments: unique equal nan | 8 elements | 5,050.1 | 350.0 | 14.43× faster |
| nanmax | 3 elements, finite/NaN | 1,678.0 | 108.0 | 15.54× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,455.1 | 350.0 | 15.59× faster |
| Array protocol: contains | 3 int64 elements | 1,008.8 | 64.6 | 15.62× faster |
| nanmin | 3 elements, finite/NaN | 1,680.0 | 107.5 | 15.63× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,310.0 | 530.0 | 15.68× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,850.0 | 550.0 | 16.09× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,760.1 | 350.0 | 16.46× faster |
| Arguments: var correction | 8 × 3, float64 | 5,375.1 | 325.0 | 16.54× faster |
| Arguments: std correction | 8 × 3, float64 | 5,650.1 | 340.0 | 16.62× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,838.9 | 11,450.2 | 16.75× faster |
| Arguments: unique options | 8 elements | 8,905.1 | 530.0 | 16.80× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,635.1 | 330.0 | 17.08× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,380.1 | 300.0 | 17.93× faster |
| std | 3 elements | 5,107.6 | 222.0 | 23.01× faster |
| unique | 3 elements | 4,800.0 | 195.4 | 24.56× faster |
| isclose | 3 elements | 8,316.7 | 264.5 | 31.44× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,085.4 | 620.0 | 32.40× faster |
| unique: axis=0, return index | 8 × 2 | 17,265.0 | 470.0 | 36.73× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,195.0 | 630.0 | 36.82× faster |
| unique: axis=0, return counts | 8 × 2 | 19,475.0 | 510.0 | 38.19× faster |
| allclose | 3 elements | 9,598.7 | 148.0 | 64.86× faster |
| cross | 3 elements | 11,049.9 | 90.5 | 122.10× faster |
| Array protocol: repr | 3 int64 elements | 12,859.0 | 104.3 | 123.29× faster |
| 3D vector cross product | pre-existing rows | 11,383.0 | 89.7 | 126.90× faster |
| coplanar | 4 points | 13,598.3 | 50.5 | 269.27× faster |
| coplanar | 1,024 points | 703,962.8 | 980.5 | 717.96× faster |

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
