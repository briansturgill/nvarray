# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 19:42 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1981/1997**
Median nvarray vs NumPy: **2.20× faster** · Average nvarray vs NumPy: **3.69× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| true divide **NumPy wins** | 1,024 elements | 455.8 | 566.9 | 1.24× slower |
| divide **NumPy wins** | 1,024 elements | 458.7 | 565.3 | 1.23× slower |
| fmin.different **NumPy wins** | 1,024 elements | 427.5 | 514.5 | 1.20× slower |
| fmax **NumPy wins** | 1,024 elements | 464.5 | 546.5 | 1.18× slower |
| fmin **NumPy wins** | 1,024 elements | 468.5 | 543.5 | 1.16× slower |
| Array method: max **NumPy wins** | 1,024 elements | 490.7 | 539.6 | 1.10× slower |
| 2D logical or with broadcast output **NumPy wins** | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,300.0 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.0 | 69.0 | 1.05× slower |
| arctan2 **NumPy wins** | 1,024 elements | 8,382.4 | 8,697.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 69.5 | 1.03× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 21,100.0 | 21,700.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 68.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 68.0 | 68.5 | 1.01× slower |
| arccos **NumPy wins** | 1,024 elements | 4,287.3 | 4,310.3 | 1.01× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 12,000.0 | 12,050.5 | 1.00× slower |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| cos | 1,024 elements | 4,189.0 | 4,187.7 | 1.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,750.5 | 12,700.0 | 1.00× faster |
| minimum | 1,024 elements | 447.1 | 445.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 56.2 | 55.9 | 1.01× faster |
| integer floor divide | 1,024 elements, int64 | 1,182.8 | 1,171.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,501.0 | 15,300.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 20,500.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,200.0 | 1.02× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,231.4 | 1,213.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,800.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 12,000.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,900.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 9,580.1 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,560.1 | 7,420.1 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 18,900.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,550.1 | 10,330.1 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,320.1 | 7,160.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,850.5 | 1.02× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 840.0 | 1.02× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 840.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 16,701.0 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 5,685.1 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,205.1 | 6,050.1 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,435.1 | 6,270.1 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.5 | 13,150.0 | 1.03× faster |
| arcsinh | 1,024 elements | 6,877.6 | 6,697.6 | 1.03× faster |
| maximum | 1,024 elements | 460.7 | 447.9 | 1.03× faster |
| sinh | 1,024 elements | 6,428.6 | 6,240.1 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,700.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.5 | 9,500.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 9,300.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 15,500.0 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,017.3 | 84,246.7 | 1.03× faster |
| Array protocol: len | 3 int64 elements | 56.2 | 54.4 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 4,810.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 5,340.1 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,010.1 | 10,650.1 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.5 | 11,300.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 16,800.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 11,950.5 | 1.04× faster |
| log10 | 1,024 elements | 5,276.6 | 5,082.0 | 1.04× faster |
| log1p | 1,024 elements | 4,983.5 | 4,794.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 209.6 | 201.4 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 11,801.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| integer negative | 1,024 elements, int64 | 367.5 | 350.3 | 1.05× faster |
| arcsin | 1,024 elements | 4,119.5 | 3,915.5 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 5,565.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,298.1 | 15,469.6 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.5 | 11,100.0 | 1.05× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,035.1 | 68,073.6 | 1.06× faster |
| expm1 | 1,024 elements | 3,850.5 | 3,633.5 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,400.0 | 1.06× faster |
| sin | 1,024 elements | 3,918.6 | 3,666.8 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 11,500.0 | 1.07× faster |
| Output reuse: tan | 512 × 3, float64 | 5,905.0 | 5,520.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,200.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| tan | 1,024 elements | 4,362.7 | 4,068.7 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 9,000.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 9,000.0 | 1.08× faster |
| arctan | 1,024 elements | 3,463.0 | 3,209.5 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,816.7 | 71,620.1 | 1.09× faster |
| sin out | 512 elements | 2,370.0 | 2,180.0 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 9,000.0 | 1.09× faster |
| Array method: tolist | 3 elements | 135.0 | 123.9 | 1.09× faster |
| rint | 1,024 elements | 382.5 | 350.0 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.5 | 9,050.5 | 1.09× faster |
| operator.floordiv | 1,024 elements | 1,219.3 | 1,110.8 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 9,000.0 | 1.10× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,280.0 | 6,610.1 | 1.10× faster |
| abs | 1,024 elements | 364.4 | 330.7 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.7 | 87.3 | 1.11× faster |
| absolute | 1,024 elements | 369.6 | 333.2 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| bincount | 1,024 elements | 1,248.0 | 1,117.0 | 1.12× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 850.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.5 | 2,500.0 | 1.12× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 410.0 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 8,900.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 8,900.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| interp | 1,024 elements | 3,351.0 | 2,978.0 | 1.13× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 700.0 | 1.13× faster |
| Output reuse: square | 512 × 3, float64 | 475.0 | 420.0 | 1.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 1,850.0 | 1.14× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,450.5 | 10,901.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,695.5 | 53,098.0 | 1.14× faster |
| Array method: min | 1,024 elements | 510.1 | 444.7 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 1,000.0 | 1.15× faster |
| Output reuse: floor | 512 × 3, float64 | 460.0 | 400.0 | 1.15× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 400.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.5 | 191.0 | 1.15× faster |
| power | 1,024 elements | 6,792.7 | 5,864.9 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,800.0 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,800.0 | 1.16× faster |
| trunc | 1,024 elements | 388.0 | 334.5 | 1.16× faster |
| negative | 1,024 elements | 383.8 | 330.8 | 1.16× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,735.1 | 11,835.1 | 1.16× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.1 | 8,680.1 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 900.0 | 1.17× faster |
| Array method: transpose | 3 elements | 188.5 | 161.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 270.7 | 231.0 | 1.17× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.0 | 122.0 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,400.0 | 1.19× faster |
| Output reuse: ceil | 512 × 3, float64 | 475.0 | 400.0 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,446.7 | 1,215.3 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,300.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,900.0 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.1 | 4,380.0 | 1.21× faster |
| Array method: transpose | 1,024 elements | 191.5 | 158.5 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,565.1 | 11,170.1 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,300.0 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,656.0 | 1,352.0 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 2,650.0 | 1.23× faster |
| pow | 1,024 elements | 7,177.7 | 5,850.3 | 1.23× faster |
| logical and | 1,024 elements | 788.3 | 641.6 | 1.23× faster |
| log2 | 1,024 elements | 3,660.5 | 2,977.5 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,350.0 | 1.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,950.1 | 11,300.1 | 1.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,380.2 | 21,240.2 | 1.24× faster |
| integer operator.negative | 1,024 elements, int64 | 408.1 | 328.4 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 2,250.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 8,901.0 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.1 | 4,230.1 | 1.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 400.0 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,000.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 2,500.0 | 1.26× faster |
| logical xor | 1,024 elements | 851.6 | 675.0 | 1.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.1 | 183.9 | 1.26× faster |
| sqrt out | 512 elements | 500.0 | 395.0 | 1.27× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 750.1 | 1.27× faster |
| right shift | 1,024 elements | 538.2 | 424.3 | 1.27× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,600.0 | 1.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,270.0 | 1,000.0 | 1.27× faster |
| ptp | 1,024 elements | 1,561.0 | 1,229.0 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,670.2 | 20,190.2 | 1.27× faster |
| sqrt | 1,024 elements | 573.4 | 449.4 | 1.28× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,140.3 | 21,250.2 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,500.0 | 1.28× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 3,600.1 | 1.28× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 770.0 | 1.29× faster |
| zeros | 1,024 elements | 200.6 | 155.8 | 1.29× faster |
| log | 1,024 elements | 3,666.0 | 2,826.0 | 1.30× faster |
| Array method: reshape | 1,024 elements | 166.5 | 128.1 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| integer abs | 1,024 elements, int64 | 431.1 | 329.8 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,900.0 | 1.31× faster |
| integer absolute | 1,024 elements, int64 | 431.5 | 329.7 | 1.31× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 800.0 | 1.31× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 800.0 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,585.2 | 20,140.2 | 1.32× faster |
| operator.right shift | 1,024 elements | 560.6 | 424.6 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 705.1 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 450.0 | 1.33× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 480.0 | 360.0 | 1.33× faster |
| Array method: ravel | 3 elements | 112.3 | 84.2 | 1.33× faster |
| Array method: ravel | 1,024 elements | 113.0 | 84.6 | 1.34× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,350.0 | 1,008.1 | 1.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,080.2 | 20,220.2 | 1.34× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,300.0 | 1.34× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 320.0 | 1.34× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,150.0 | 1.35× faster |
| random.rand | 1,024 elements | 3,816.5 | 2,828.0 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 995.0 | 735.0 | 1.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,240.0 | 1,650.0 | 1.36× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,515.2 | 20,200.2 | 1.36× faster |
| add | 1,024 elements | 433.3 | 318.1 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,200.0 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,300.0 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,160.2 | 21,250.2 | 1.37× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 476.1 | 346.9 | 1.37× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.1 | 5,060.1 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,700.0 | 1.38× faster |
| floor | 1,024 elements | 370.7 | 268.7 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| Output reuse: clip | 512 × 3, float64 | 1,785.0 | 1,290.0 | 1.38× faster |
| Output reuse: sign | 512 × 3, float64 | 955.0 | 690.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| isnan | 1,024 elements | 375.0 | 270.0 | 1.39× faster |
| ceil | 1,024 elements | 370.1 | 265.7 | 1.39× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 330.0 | 1.39× faster |
| hypot | 1,024 elements | 4,466.2 | 3,195.6 | 1.40× faster |
| concatenate | 3 elements | 377.0 | 269.5 | 1.40× faster |
| unique | 1,024 elements | 8,610.1 | 6,153.8 | 1.40× faster |
| integer subtract | 1,024 elements, int64 | 472.7 | 337.8 | 1.40× faster |
| isfinite | 1,024 elements | 359.0 | 256.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| count nonzero | 1,024 elements | 508.5 | 362.0 | 1.40× faster |
| random.seed | seed value | 1,338.5 | 952.5 | 1.41× faster |
| atleast 1d | 3 elements | 202.5 | 144.0 | 1.41× faster |
| exp | 1,024 elements | 3,206.5 | 2,277.5 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| square | 1,024 elements | 401.5 | 284.0 | 1.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,050.0 | 1.41× faster |
| divmod | 1,024 elements | 5,168.4 | 3,649.7 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,430.0 | 5,240.1 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.5 | 7,800.0 | 1.42× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,620.1 | 2,540.0 | 1.43× faster |
| squeeze | 1 × 3 | 229.5 | 161.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 280.0 | 1.43× faster |
| integer operator.absolute | 1,024 elements, int64 | 461.6 | 323.0 | 1.43× faster |
| atleast 1d | 1,024 elements | 203.0 | 142.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 8,300.0 | 1.43× faster |
| isinf | 1,024 elements | 365.0 | 254.5 | 1.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,950.2 | 20,180.2 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 215.0 | 1.44× faster |
| subtract | 1,024 elements | 437.6 | 303.3 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 680.0 | 470.0 | 1.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,230.0 | 850.0 | 1.45× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,390.0 | 960.1 | 1.45× faster |
| bitwise or | 1,024 elements | 506.3 | 349.4 | 1.45× faster |
| Output reuse: log10 | 8 × 3, float64 | 435.0 | 300.0 | 1.45× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 400.0 | 1.45× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,450.5 | 1,000.0 | 1.45× faster |
| empty | 1,024 elements | 155.5 | 107.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 7,500.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 7,500.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 755.0 | 1.46× faster |
| nvarray | 1,024 elements | 198.1 | 135.7 | 1.46× faster |
| arange | 1,024 elements | 652.9 | 446.3 | 1.46× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| argmax | 1,024 elements | 1,059.5 | 720.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.5 | 2,000.0 | 1.48× faster |
| empty | 3 elements | 123.7 | 83.7 | 1.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 2,700.0 | 1.48× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 270.0 | 1.48× faster |
| flip | 1,024 elements | 345.0 | 232.5 | 1.48× faster |
| zeros | 3 elements | 127.3 | 85.6 | 1.49× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 470.0 | 1.49× faster |
| Array method: reshape | 3 elements | 166.7 | 111.7 | 1.49× faster |
| multiply | 1,024 elements | 454.3 | 304.1 | 1.49× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,250.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,340.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 600.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 560.0 | 1.50× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| fromiter | 1,024 elements | 14,146.6 | 9,427.6 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,721.8 | 1,813.4 | 1.50× faster |
| concatenate | 1,024 elements | 705.0 | 468.5 | 1.50× faster |
| nvarray | 3 elements | 128.1 | 85.1 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 285.0 | 1.51× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 530.0 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,870.0 | 1,900.0 | 1.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,650.0 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 520.1 | 1.52× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 2,400.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,300.0 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,175.0 | 4,050.1 | 1.52× faster |
| flip | 3 elements | 350.0 | 229.5 | 1.53× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 550.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.0 | 80.5 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 7,650.5 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,145.1 | 4,670.0 | 1.53× faster |
| operator.divmod | 1,024 elements | 2,024.9 | 1,322.3 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,350.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,180.1 | 4,030.0 | 1.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 515.0 | 1.53× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 560.0 | 1.54× faster |
| integer mod | 1,024 elements, int64 | 1,620.0 | 1,053.8 | 1.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 1,893.7 | 1,229.8 | 1.54× faster |
| float64 | scalar 3 | 124.0 | 80.5 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 2,300.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 550.0 | 1.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 730.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| integer remainder | 1,024 elements, int64 | 1,629.7 | 1,047.0 | 1.56× faster |
| var | 1,024 elements | 5,566.0 | 3,571.5 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 250.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| sign | 1,024 elements | 698.6 | 447.3 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,675.1 | 1,710.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.5 | 7,600.0 | 1.57× faster |
| indices | 32 × 32 | 2,338.5 | 1,493.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 8,100.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| iterable | 1,024 elements | 111.0 | 70.5 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 396.7 | 251.5 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 394.3 | 249.6 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,070.0 | 4,470.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| integer less | 1,024 elements, int64 | 395.3 | 249.6 | 1.58× faster |
| Array method: copy | 1,024 elements | 332.0 | 209.3 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 394.6 | 248.4 | 1.59× faster |
| greater | 1,024 elements | 404.7 | 254.7 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| pow | 3 elements | 255.2 | 160.4 | 1.59× faster |
| iterable | 3 elements | 111.5 | 70.0 | 1.59× faster |
| less equal | 1,024 elements | 398.6 | 250.1 | 1.59× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,900.1 | 4,325.0 | 1.60× faster |
| multiply | 3 elements | 242.0 | 151.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| around.decimals | 1,024 elements | 2,143.5 | 1,339.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,300.0 | 1.60× faster |
| Output reuse: log | 8 × 3, float64 | 385.0 | 240.0 | 1.60× faster |
| equal | 1,024 elements | 421.3 | 262.5 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,050.5 | 1,900.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,100.0 | 1.61× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,205.1 | 750.0 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 5,900.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 5,900.0 | 1.61× faster |
| integer greater | 1,024 elements, int64 | 400.9 | 248.9 | 1.61× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 490.0 | 1.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,100.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 6,500.0 | 1.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 650.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 210.1 | 1.62× faster |
| Array method: astype | 1,024 elements | 448.3 | 276.9 | 1.62× faster |
| less | 1,024 elements | 405.2 | 249.7 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 350.1 | 1.63× faster |
| var | 3 elements | 4,847.0 | 2,974.0 | 1.63× faster |
| logical not | 1,024 elements | 700.5 | 429.8 | 1.63× faster |
| where(condition): 1d | 8 elements | 310.0 | 190.0 | 1.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 1,900.0 | 1.63× faster |
| round.decimals | 1,024 elements | 2,176.0 | 1,333.0 | 1.63× faster |
| mod | 1,024 elements | 4,851.3 | 2,970.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 7,100.0 | 1.63× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,747.8 | 1,069.1 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 6,700.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,800.0 | 1.64× faster |
| Array method: copy | 3 elements | 171.2 | 104.2 | 1.64× faster |
| floor divide | 1,024 elements | 4,854.7 | 2,953.7 | 1.64× faster |
| Output reuse: log2 | 8 × 3, float64 | 395.0 | 240.0 | 1.65× faster |
| array | 3 elements | 217.7 | 132.2 | 1.65× faster |
| greater equal | 1,024 elements | 408.4 | 247.8 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 2,441.7 | 1,480.7 | 1.65× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 430.0 | 1.65× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 6,400.0 | 1.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,600.0 | 1.66× faster |
| random.uniform | 1,024 elements | 4,775.0 | 2,879.0 | 1.66× faster |
| subtract | 3 elements | 241.7 | 145.7 | 1.66× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,550.5 | 1.66× faster |
| radians | 3 elements | 224.0 | 134.6 | 1.66× faster |
| Array method: flatten | 1,024 elements | 320.4 | 192.4 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.5 | 1,200.0 | 1.67× faster |
| bincount | 3 elements | 241.5 | 144.5 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 419.2 | 250.5 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,150.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,350.0 | 2,000.0 | 1.68× faster |
| remainder | 1,024 elements | 4,930.4 | 2,943.2 | 1.68× faster |
| left shift | 1,024 elements | 522.4 | 311.6 | 1.68× faster |
| degrees | 3 elements | 215.8 | 128.7 | 1.68× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 780.0 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,750.0 | 6,400.0 | 1.68× faster |
| power | 3 elements | 256.8 | 152.8 | 1.68× faster |
| integer operator.greater | 1,024 elements, int64 | 419.0 | 249.2 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| integer operator.equal | 1,024 elements, int64 | 417.6 | 248.3 | 1.68× faster |
| integer multiply | 1,024 elements, int64 | 613.9 | 364.9 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| add | 3 elements | 241.7 | 143.4 | 1.69× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| prod | 1,024 elements | 2,199.0 | 1,300.5 | 1.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,950.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| in-place floor divide | 3 elements | 850.0 | 500.0 | 1.70× faster |
| in-place mod | 3 elements | 850.5 | 500.0 | 1.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,440.1 | 9,070.1 | 1.70× faster |
| take | 1,024 elements | 1,325.5 | 777.5 | 1.70× faster |
| integer operator.invert | 1,024 elements, int64 | 458.6 | 269.0 | 1.70× faster |
| vecdot | 1,024 elements | 841.0 | 492.5 | 1.71× faster |
| bitwise invert | 1,024 elements | 446.7 | 261.5 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,660.0 | 970.0 | 1.71× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 520.0 | 1.71× faster |
| integer add | 1,024 elements, int64 | 462.7 | 270.2 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| bitwise not | 1,024 elements | 447.8 | 260.5 | 1.72× faster |
| integer minimum | 1,024 elements, int64 | 422.4 | 245.7 | 1.72× faster |
| Array method: all | 1,024 elements | 817.9 | 475.7 | 1.72× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| invert | 1,024 elements | 445.0 | 258.3 | 1.72× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| fromiter | 3 elements | 455.5 | 264.0 | 1.73× faster |
| integer not equal | 1,024 elements, int64 | 431.1 | 249.6 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: invert | 8 × 3, int64 | 295.0 | 170.0 | 1.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 4,200.0 | 1.74× faster |
| integer operator.add | 1,024 elements, int64 | 493.5 | 283.3 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,088.5 | 2,339.3 | 1.75× faster |
| copysign | 3 elements | 258.0 | 147.5 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.5 | 600.0 | 1.75× faster |
| rad2deg | 3 elements | 225.9 | 128.9 | 1.75× faster |
| integer operator.less equal | 1,024 elements, int64 | 438.7 | 249.8 | 1.76× faster |
| not equal | 1,024 elements | 437.9 | 249.1 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 210.0 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 639.6 | 363.0 | 1.76× faster |
| Array method: flatten | 3 elements | 175.4 | 99.4 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| operator.left shift | 1,024 elements | 531.4 | 301.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| integer operator.greater equal | 1,024 elements, int64 | 443.6 | 250.7 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| deg2rad | 3 elements | 225.8 | 127.3 | 1.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 2,000.0 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,870.1 | 4,430.0 | 1.78× faster |
| bitwise xor | 1,024 elements | 496.2 | 279.3 | 1.78× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 486.5 | 273.7 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| frombuffer.writable | 3 elements | 185.0 | 104.0 | 1.78× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 104.5 | 1.78× faster |
| trunc | 3 elements | 240.5 | 135.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,850.0 | 1.78× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| mod | 3 elements | 249.3 | 139.5 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,040.1 | 1,140.0 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 335.0 | 1.79× faster |
| 2D vector subtraction | pre-existing rows | 263.4 | 146.9 | 1.79× faster |
| 3D vector addition | pre-existing rows | 264.9 | 147.7 | 1.79× faster |
| operator.xor | 1,024 elements | 493.0 | 274.7 | 1.79× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 395.0 | 220.0 | 1.80× faster |
| arcsinh | 3 elements | 255.0 | 142.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| fabs | 3 elements | 240.0 | 133.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| logical or | 1,024 elements | 745.7 | 411.7 | 1.81× faster |
| 2D vector addition | pre-existing rows | 264.1 | 145.8 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.1 | 330.0 | 1.82× faster |
| bitwise and | 1,024 elements | 524.7 | 288.4 | 1.82× faster |
| 3D vector subtraction | pre-existing rows | 267.5 | 147.0 | 1.82× faster |
| argmin | 1,024 elements | 1,051.0 | 577.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.5 | 2,250.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,950.0 | 6,000.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 478.0 | 261.7 | 1.83× faster |
| fmin | 3 elements | 268.5 | 147.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 7,100.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 605.0 | 330.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,950.0 | 2,150.0 | 1.84× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,375.2 | 15,970.2 | 1.84× faster |
| sinh | 3 elements | 248.5 | 135.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 260.0 | 1.85× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,400.0 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| fmax | 3 elements | 268.0 | 144.5 | 1.85× faster |
| square | 3 elements | 236.5 | 127.5 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| remainder | 3 elements | 260.6 | 140.2 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.5 | 6,600.0 | 1.86× faster |
| signbit | 1,024 elements | 337.5 | 181.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 6,000.0 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| Arguments: take clip | 8 × 3, float64 | 840.0 | 450.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,145.0 | 3,820.1 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| ndim | 1,024 elements | 159.5 | 85.0 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,950.0 | 2,100.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.1 | 140.9 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 6,400.0 | 1.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| linalg.norm | 1,024 elements | 1,198.5 | 632.6 | 1.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 570.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,150.0 | 5,350.0 | 1.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,400.0 | 3,900.0 | 1.90× faster |
| ndim | 3 elements | 160.5 | 84.5 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 3,200.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| integer operator.subtract | 1,024 elements, int64 | 510.6 | 267.4 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,050.5 | 6,300.0 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,550.3 | 15,945.1 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.5 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.5 | 600.0 | 1.92× faster |
| integer maximum | 1,024 elements, int64 | 443.5 | 231.1 | 1.92× faster |
| copy | 1,024 elements | 460.0 | 239.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.5 | 1.92× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,250.0 | 650.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.5 | 1,300.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,050.0 | 2,100.0 | 1.93× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,400.0 | 1.93× faster |
| empty like | 3 elements | 208.5 | 108.0 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| log10 | 3 elements | 241.5 | 125.0 | 1.93× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,415.1 | 1,250.0 | 1.93× faster |
| diagonal | 1 × 3 | 502.5 | 260.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,100.0 | 1.94× faster |
| expm1 | 3 elements | 241.0 | 124.5 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| 2D vector component-wise multiplication | pre-existing rows | 280.6 | 144.6 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 170.0 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,231.1 | 632.7 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 1,497.3 | 768.6 | 1.95× faster |
| operator.divmod | 3 elements | 575.2 | 294.4 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,558.7 | 797.6 | 1.95× faster |
| rint | 3 elements | 236.5 | 121.0 | 1.95× faster |
| floor divide | 3 elements | 249.2 | 127.2 | 1.96× faster |
| diagonal | 32 × 32 | 500.5 | 255.0 | 1.96× faster |
| integer true divide | 1,024 elements, int64 | 1,215.6 | 618.1 | 1.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.5 | 1,500.0 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| divide | 3 elements | 240.1 | 121.7 | 1.97× faster |
| interp.periodic | 1,024 elements | 24,656.2 | 12,483.1 | 1.98× faster |
| true divide | 3 elements | 247.9 | 125.5 | 1.98× faster |
| atleast 2d | 1,024 elements | 387.5 | 196.0 | 1.98× faster |
| arctan2 | 3 elements | 270.3 | 136.7 | 1.98× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 920.0 | 1.98× faster |
| logical xor | 3 elements | 242.6 | 122.3 | 1.98× faster |
| log1p | 3 elements | 246.5 | 124.0 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,250.0 | 5,650.0 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,950.0 | 6,000.0 | 1.99× faster |
| arcsin | 3 elements | 245.0 | 123.0 | 1.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 550.5 | 2.00× faster |
| hypot | 3 elements | 243.3 | 121.7 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 575.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,200.5 | 600.0 | 2.00× faster |
| atleast 2d | 3 elements | 388.0 | 193.5 | 2.01× faster |
| exp | 3 elements | 239.0 | 119.0 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,310.0 | 1,150.1 | 2.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,560.3 | 15,170.1 | 2.01× faster |
| logical or | 3 elements | 246.6 | 122.4 | 2.01× faster |
| integer operator.power | 1,024 elements, int64 | 1,527.2 | 757.8 | 2.02× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,235.0 | 612.4 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,400.0 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,400.0 | 2.02× faster |
| arctan | 3 elements | 241.0 | 119.0 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,250.0 | 1,600.0 | 2.03× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 290.0 | 2.03× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,635.3 | 15,950.1 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| log | 3 elements | 244.5 | 119.0 | 2.05× faster |
| amax | 1,024 elements | 1,030.5 | 501.0 | 2.06× faster |
| log2 | 3 elements | 246.0 | 119.5 | 2.06× faster |
| signbit | 3 elements | 237.0 | 114.5 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| equal | 3 elements | 246.5 | 119.0 | 2.07× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,805.0 | 870.0 | 2.07× faster |
| normalize | 1,024 elements | 1,876.0 | 903.8 | 2.08× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,060.0 | 510.0 | 2.08× faster |
| right shift | 3 elements | 240.7 | 115.7 | 2.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,250.0 | 600.0 | 2.08× faster |
| integer greater | 3 elements, int64 | 241.1 | 115.7 | 2.08× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,250.5 | 600.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 2,250.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 550.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| minimum | 3 elements | 244.0 | 116.6 | 2.09× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 410.0 | 2.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 700.1 | 2.10× faster |
| Array method: astype | 3 elements | 228.7 | 108.8 | 2.10× faster |
| isnan | 3 elements | 244.0 | 116.0 | 2.10× faster |
| isfinite | 3 elements | 243.0 | 115.5 | 2.10× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.0 | 191.5 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| maximum | 3 elements | 259.1 | 122.8 | 2.11× faster |
| integer divmod | 3 elements, int64 | 560.0 | 265.3 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| floor | 3 elements | 215.5 | 102.0 | 2.11× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 260.0 | 2.12× faster |
| Arguments: astype dtype | 8 × 3, float64 | 275.1 | 130.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| arange | 3 elements | 277.7 | 131.0 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,295.0 | 610.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| bitwise or | 3 elements | 239.9 | 112.4 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: take | 512 × 3, float64 | 2,015.0 | 940.0 | 2.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 7,500.0 | 2.15× faster |
| Array protocol: pickle | 3 int64 elements | 3,940.5 | 1,835.5 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,350.5 | 2.15× faster |
| 3D vector component-wise division | pre-existing rows | 259.8 | 120.8 | 2.15× faster |
| isinf | 3 elements | 247.5 | 115.0 | 2.15× faster |
| integer floor divide | 3 elements, int64 | 242.8 | 112.7 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,550.0 | 3,500.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,900.0 | 2.16× faster |
| frombuffer | 3 elements | 221.5 | 102.5 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| copy | 3 elements | 302.5 | 139.5 | 2.17× faster |
| fmin.different | 3 elements | 244.0 | 112.5 | 2.17× faster |
| bitwise xor | 3 elements | 239.7 | 110.5 | 2.17× faster |
| integer not equal | 3 elements, int64 | 241.7 | 111.4 | 2.17× faster |
| frombuffer | 1,024 elements | 223.5 | 103.0 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 234.5 | 108.0 | 2.17× faster |
| integer less equal | 3 elements, int64 | 241.3 | 111.0 | 2.17× faster |
| integer greater equal | 3 elements, int64 | 241.8 | 111.2 | 2.17× faster |
| integer less | 3 elements, int64 | 242.5 | 111.4 | 2.18× faster |
| left shift | 3 elements | 253.1 | 116.1 | 2.18× faster |
| logical and | 3 elements | 259.5 | 119.0 | 2.18× faster |
| isscalar | 3 elements | 529.0 | 242.5 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| integer maximum | 3 elements, int64 | 239.7 | 109.7 | 2.19× faster |
| cos | 3 elements | 217.9 | 99.7 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 7,000.5 | 2.19× faster |
| column stack | 1,024 elements | 1,696.5 | 776.0 | 2.19× faster |
| isscalar | 1,024 elements | 525.5 | 240.0 | 2.19× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,850.0 | 7,200.0 | 2.20× faster |
| integer power | 3 elements, int64 | 241.1 | 109.5 | 2.20× faster |
| tan | 3 elements | 219.2 | 99.4 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 5,800.0 | 2.21× faster |
| sin | 3 elements | 230.4 | 104.4 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 5,750.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| less | 3 elements | 248.2 | 112.2 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,050.5 | 6,800.0 | 2.21× faster |
| not equal | 3 elements | 246.3 | 111.2 | 2.21× faster |
| positive | 3 elements | 218.5 | 98.6 | 2.22× faster |
| size | 1,024 elements | 198.5 | 89.5 | 2.22× faster |
| integer pow | 3 elements, int64 | 242.7 | 109.4 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| greater | 3 elements | 246.9 | 110.9 | 2.23× faster |
| size | 3 elements | 201.0 | 90.0 | 2.23× faster |
| arccos | 3 elements | 220.1 | 98.5 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 387.3 | 172.9 | 2.24× faster |
| 2D vector component-wise division | pre-existing rows | 270.6 | 120.6 | 2.24× faster |
| integer multiply | 3 elements, int64 | 242.4 | 108.0 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| integer equal | 3 elements, int64 | 253.3 | 112.4 | 2.25× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,510.1 | 670.0 | 2.25× faster |
| less equal | 3 elements | 251.6 | 111.5 | 2.26× faster |
| integer positive | 3 elements, int64 | 214.1 | 94.6 | 2.26× faster |
| empty like | 1,024 elements | 239.0 | 105.5 | 2.27× faster |
| bitwise and | 3 elements | 253.1 | 111.7 | 2.27× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 185.0 | 2.27× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 185.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 5,100.0 | 2.27× faster |
| integer add | 3 elements, int64 | 242.6 | 106.6 | 2.28× faster |
| bitwise not | 3 elements | 215.1 | 94.5 | 2.28× faster |
| ceil | 3 elements | 232.2 | 101.9 | 2.28× faster |
| integer remainder | 3 elements, int64 | 242.6 | 106.3 | 2.28× faster |
| greater equal | 3 elements | 255.6 | 111.9 | 2.28× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| integer subtract | 3 elements, int64 | 243.6 | 106.5 | 2.29× faster |
| sign | 3 elements | 219.4 | 95.9 | 2.29× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,795.0 | 1,220.0 | 2.29× faster |
| where | 1,024 elements | 1,110.8 | 484.4 | 2.29× faster |
| integer abs | 3 elements, int64 | 214.9 | 93.7 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| integer absolute | 3 elements, int64 | 215.0 | 93.7 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 430.3 | 187.5 | 2.29× faster |
| invert | 3 elements | 215.6 | 93.8 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: tobytes order | 512 × 3, float64 | 805.0 | 350.0 | 2.30× faster |
| logical not | 3 elements | 218.8 | 94.8 | 2.31× faster |
| sqrt | 3 elements | 209.3 | 90.3 | 2.32× faster |
| Output reuse: stack | 512 × 3, float64 | 4,780.1 | 2,060.0 | 2.32× faster |
| integer operator.less equal | 3 elements, int64 | 270.8 | 116.7 | 2.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,650.0 | 2,000.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,190.0 | 510.0 | 2.33× faster |
| copysign | 1,024 elements | 707.5 | 303.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,050.0 | 1,300.0 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,300.0 | 2.35× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,160.0 | 920.0 | 2.35× faster |
| Output reuse: hypot | 8 × 3, float64 | 540.0 | 230.0 | 2.35× faster |
| integer mod | 3 elements, int64 | 248.8 | 105.9 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.5 | 2,000.0 | 2.35× faster |
| 2D vector unary plus | pre-existing rows | 231.7 | 98.5 | 2.35× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 195.0 | 2.36× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| integer operator.greater | 3 elements, int64 | 264.8 | 111.3 | 2.38× faster |
| ones | 1,024 elements | 819.9 | 344.4 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 460.8 | 193.3 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| integer operator.not equal | 3 elements, int64 | 265.3 | 111.2 | 2.39× faster |
| integer operator.greater equal | 3 elements, int64 | 264.7 | 110.9 | 2.39× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,150.5 | 2.39× faster |
| negative | 3 elements | 224.3 | 93.8 | 2.39× faster |
| integer operator.equal | 3 elements, int64 | 264.9 | 110.5 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| bitwise invert | 3 elements | 226.9 | 94.3 | 2.41× faster |
| result type | 1,024 elements | 165.1 | 68.6 | 2.41× faster |
| integer minimum | 3 elements, int64 | 252.0 | 104.5 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| integer negative | 3 elements, int64 | 228.8 | 94.6 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Arguments: unique equal nan | 512 elements | 6,940.1 | 2,860.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,128.1 | 3,758.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,150.0 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,120.0 | 870.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.8 | 109.2 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.5 | 4,200.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 3D vector absolute value | pre-existing rows | 229.9 | 93.6 | 2.46× faster |
| operator.right shift | 3 elements | 265.2 | 107.9 | 2.46× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.2 | 109.0 | 2.46× faster |
| abs | 3 elements | 228.4 | 92.7 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,565.1 | 1,040.0 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| absolute | 3 elements | 218.8 | 88.7 | 2.47× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,715.0 | 3,125.0 | 2.47× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,560.0 | 1,440.0 | 2.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| 3D vector unary plus | pre-existing rows | 237.8 | 96.0 | 2.48× faster |
| repeat | 1,024 elements | 1,886.0 | 756.5 | 2.49× faster |
| operator.left shift | 3 elements | 267.8 | 107.2 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,100.0 | 440.0 | 2.50× faster |
| integer operator.add | 3 elements, int64 | 267.3 | 106.7 | 2.51× faster |
| integer operator.less | 3 elements, int64 | 278.7 | 111.0 | 2.51× faster |
| vstack | 1,024 elements | 1,717.5 | 681.0 | 2.52× faster |
| integer operator.remainder | 3 elements, int64 | 265.9 | 105.4 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| integer operator.positive | 3 elements, int64 | 230.0 | 90.8 | 2.53× faster |
| integer operator.negative | 3 elements, int64 | 232.0 | 91.5 | 2.54× faster |
| amin | 1,024 elements | 1,093.3 | 431.1 | 2.54× faster |
| integer operator.power | 3 elements, int64 | 277.0 | 109.1 | 2.54× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,555.1 | 1,400.0 | 2.54× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 680.0 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| operator.floordiv | 3 elements | 280.9 | 109.9 | 2.56× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.0 | 610.0 | 2.56× faster |
| operator.xor | 3 elements | 280.1 | 109.5 | 2.56× faster |
| result type | 3 elements | 175.3 | 68.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,750.5 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| round | 1,024 elements | 845.6 | 327.6 | 2.58× faster |
| array equiv | 1,024 elements | 1,243.0 | 481.5 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| around | 1,024 elements | 886.5 | 343.0 | 2.58× faster |
| unravel index | 3 elements | 509.5 | 197.0 | 2.59× faster |
| Array method: prod | 3 elements | 454.0 | 175.5 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,100.0 | 2.59× faster |
| integer operator.invert | 3 elements, int64 | 235.6 | 90.7 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| trace | 1 × 3 | 751.5 | 289.0 | 2.60× faster |
| Arguments: index range | 512 × 3, float64 | 17,040.2 | 6,545.1 | 2.60× faster |
| bool | scalar 1,024 | 184.0 | 70.5 | 2.61× faster |
| integer operator.absolute | 3 elements, int64 | 232.1 | 88.9 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,315.1 | 1,650.0 | 2.62× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| shape | 3 elements | 182.0 | 69.5 | 2.62× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 290.0 | 2.62× faster |
| bool | scalar 3 | 187.5 | 71.5 | 2.62× faster |
| integer operator.multiply | 3 elements, int64 | 269.6 | 102.8 | 2.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,000.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 4,000.0 | 2.62× faster |
| Output reuse: copysign | 8 × 3, float64 | 460.0 | 175.0 | 2.63× faster |
| unravel index | 1,024 elements | 1,808.5 | 687.5 | 2.63× faster |
| shape | 1,024 elements | 183.0 | 69.5 | 2.63× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 300.0 | 2.63× faster |
| around.decimals | 3 elements | 1,580.5 | 600.0 | 2.63× faster |
| vstack | 3 elements | 1,240.0 | 470.5 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,320.0 | 500.0 | 2.64× faster |
| array equal | 1,024 elements | 1,060.5 | 401.5 | 2.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.5 | 1,100.0 | 2.68× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| nonzero | 3 elements | 415.0 | 154.5 | 2.69× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| column stack | 3 elements | 1,145.0 | 424.5 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,035.0 | 750.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.1 | 585.0 | 2.72× faster |
| integer operator.subtract | 3 elements, int64 | 294.5 | 108.3 | 2.72× faster |
| 3D vector negation | pre-existing rows | 236.8 | 86.9 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,910.0 | 700.0 | 2.73× faster |
| squared distance | 1,024 elements | 1,251.0 | 458.2 | 2.73× faster |
| 2D vector negation | pre-existing rows | 236.0 | 86.3 | 2.73× faster |
| reshape | 1,024 elements | 504.0 | 184.0 | 2.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 303.0 | 110.0 | 2.75× faster |
| diag | 32 elements | 965.0 | 350.0 | 2.76× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,150.5 | 4,750.0 | 2.77× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 830.0 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 700.0 | 2.77× faster |
| Array method: min | 3 elements | 393.2 | 141.7 | 2.77× faster |
| round.decimals | 3 elements | 1,632.0 | 588.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| full | 1,024 elements | 744.5 | 268.0 | 2.78× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,140.0 | 410.0 | 2.78× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,365.0 | 850.0 | 2.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,150.0 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| Output reuse: sum | 512 × 3, float64 | 4,750.0 | 1,700.1 | 2.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,410.0 | 2.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,155.0 | 770.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| nanmin | 1,024 elements, finite/NaN | 1,766.5 | 630.5 | 2.80× faster |
| clip | 1,024 elements | 1,629.7 | 581.1 | 2.80× faster |
| outer | 1,024 elements | 6,392.1 | 2,276.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,500.0 | 4,800.0 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.5 | 1,100.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| Output reuse: not equal | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Output reuse: less | 8 × 3, float64 | 480.0 | 170.0 | 2.82× faster |
| Arguments: interp period | 512 elements | 9,615.1 | 3,405.1 | 2.82× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,765.0 | 625.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| Array method: max | 3 elements | 401.2 | 141.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.5 | 4,200.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.5 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.5 | 700.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| diag | 3 elements | 752.0 | 262.5 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| count nonzero | 3 elements | 219.5 | 76.0 | 2.89× faster |
| full like | 1,024 elements | 855.0 | 296.0 | 2.89× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,185.0 | 410.0 | 2.89× faster |
| nonzero | 1,024 elements | 2,330.5 | 806.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| transpose | 1 × 3 | 308.5 | 106.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.5 | 1,200.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.5 | 700.0 | 2.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,793.5 | 610.5 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| array equiv | 3 elements | 1,028.5 | 348.5 | 2.95× faster |
| eye | 32 × 32 | 999.0 | 338.0 | 2.96× faster |
| transpose | 16 × 64 | 314.0 | 106.0 | 2.96× faster |
| all | 1,024 elements | 1,299.5 | 438.5 | 2.96× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,127.7 | 7,446.8 | 2.97× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 750.0 | 2.97× faster |
| eye | 2 × 2 | 734.0 | 246.5 | 2.98× faster |
| isneginf | 1,024 elements | 1,090.5 | 365.5 | 2.98× faster |
| random.randint | 1,024 elements | 8,761.1 | 2,935.0 | 2.99× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,255.0 | 420.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.5 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.5 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.5 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.5 | 650.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.5 | 600.0 | 3.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,995.1 | 4,975.0 | 3.01× faster |
| int64 | scalar 1,024 | 214.0 | 70.5 | 3.04× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 550.0 | 3.04× faster |
| int64 | scalar 3 | 213.0 | 70.0 | 3.04× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,100.0 | 690.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,100.0 | 3.05× faster |
| Array method: any | 3 elements | 742.0 | 243.5 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| flatnonzero | 1,024 elements | 2,646.0 | 866.0 | 3.06× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,270.2 | 4,990.1 | 3.06× faster |
| Output reuse: std | 512 × 3, float64 | 14,935.2 | 4,870.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| intp | scalar 1,024 | 214.0 | 69.5 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| reshape | 3 elements | 519.0 | 167.5 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| random.rand | 3 elements | 400.0 | 128.5 | 3.11× faster |
| intp | scalar 3 | 216.5 | 69.5 | 3.12× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 740.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,350.5 | 5,200.0 | 3.14× faster |
| stack | 1,024 elements | 1,858.5 | 589.6 | 3.15× faster |
| Array protocol: iter | 1,024 int64 elements | 21,975.7 | 6,969.6 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.5 | 1,900.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,450.0 | 5,200.0 | 3.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.5 | 3.16× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.5 | 3.16× faster |
| divmod | 3 elements | 573.1 | 181.1 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.5 | 900.0 | 3.17× faster |
| linspace: dtype=float64 | 512 samples | 3,360.0 | 1,060.0 | 3.17× faster |
| Array protocol: repr | 1,024 int64 elements | 18,102.2 | 5,702.3 | 3.17× faster |
| array equal | 3 elements | 849.5 | 267.0 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,650.5 | 2,400.0 | 3.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,945.0 | 610.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| trace | 32 × 32 | 751.5 | 234.5 | 3.20× faster |
| Array protocol: iter | 3 int64 elements | 448.5 | 139.8 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,400.0 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 15,110.1 | 4,705.0 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,400.0 | 3.21× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,580.0 | 490.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,650.5 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.0 | 1,900.0 | 3.24× faster |
| positive | 1,024 elements | 604.5 | 186.3 | 3.24× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.5 | 3.25× faster |
| sort | 3 elements, non-monotonic | 615.5 | 189.5 | 3.25× faster |
| diff | 1,024 elements | 1,670.0 | 514.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| Output reuse: clip | 8 × 3, float64 | 1,495.0 | 460.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.5 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.5 | 2,000.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.5 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 440.0 | 3.27× faster |
| Output reuse: argmax | 8 × 3, float64 | 820.0 | 250.0 | 3.28× faster |
| Array method: sum | 1,024 elements | 550.6 | 167.8 | 3.28× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,850.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.5 | 1,000.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,200.0 | 4,600.0 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,995.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 240.0 | 3.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,300.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.5 | 2,000.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| distance | 1,024 elements | 1,724.0 | 512.0 | 3.37× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 640.0 | 190.0 | 3.37× faster |
| matmul | 3 elements | 470.4 | 139.5 | 3.37× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| fliplr | 1,024 elements | 274.5 | 81.0 | 3.39× faster |
| cumprod | 1,024 elements | 4,652.5 | 1,370.9 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| fliplr | 3 elements | 278.0 | 81.5 | 3.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 850.0 | 3.41× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.1 | 640.0 | 3.41× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,240.0 | 655.0 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,575.1 | 750.0 | 3.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 650.0 | 3.45× faster |
| broadcast arrays | 1,024 elements | 910.5 | 264.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,450.5 | 1,000.0 | 3.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,000.0 | 3.48× faster |
| 2D vector absolute value | pre-existing rows | 325.1 | 93.1 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 540.0 | 3.50× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 300.0 | 3.50× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,040.0 | 580.0 | 3.52× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| matmul | 1,024 elements | 936.4 | 265.8 | 3.52× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.1 | 1,580.0 | 3.53× faster |
| frombuffer.offset | 1,024 elements | 411.0 | 116.5 | 3.53× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,025.0 | 290.0 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: mean | 512 × 3, float64 | 6,070.0 | 1,710.0 | 3.55× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.1 | 580.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,050.5 | 1,700.0 | 3.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 530.0 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 220.0 | 3.59× faster |
| Array method: sum | 3 elements | 395.5 | 110.0 | 3.60× faster |
| flatnonzero | 3 elements | 748.0 | 208.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| linspace: dtype=int64 | 512 samples | 4,030.0 | 1,115.1 | 3.61× faster |
| broadcast arrays | 3 elements | 922.5 | 255.0 | 3.62× faster |
| stack | 3 elements | 1,305.9 | 360.2 | 3.63× faster |
| vecdot | 3 elements | 410.0 | 113.0 | 3.63× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.7 | 139.9 | 3.64× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,380.0 | 3.64× faster |
| moveaxis | 16 × 64 | 2,019.0 | 553.0 | 3.65× faster |
| frombuffer.offset | 3 elements | 416.5 | 114.0 | 3.65× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,050.1 | 1,380.0 | 3.66× faster |
| 2D vector addition | indexed row, tuple as left operand | 521.5 | 142.5 | 3.66× faster |
| where | 3 elements | 476.9 | 130.1 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.4 | 144.0 | 3.68× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 225.0 | 3.69× faster |
| Array method: any | 1,024 elements | 861.5 | 233.0 | 3.70× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 502.7 | 135.6 | 3.71× faster |
| Arguments: ones like shape | 8 × 3, float64 | 890.1 | 240.0 | 3.71× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,785.0 | 480.0 | 3.72× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| meshgrid | two 32-element vectors | 7,749.6 | 2,079.5 | 3.73× faster |
| isposinf | 1,024 elements | 1,369.0 | 367.0 | 3.73× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 450.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 523.6 | 140.2 | 3.73× faster |
| ix  | 1,024 elements | 1,676.9 | 448.3 | 3.74× faster |
| ones like | 1,024 elements | 1,035.5 | 276.5 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.5 | 800.0 | 3.75× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,830.0 | 750.0 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 516.8 | 136.9 | 3.78× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 445.0 | 3.78× faster |
| diff | 3 elements | 1,353.5 | 358.5 | 3.78× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 502.8 | 133.1 | 3.78× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,080.1 | 550.0 | 3.78× faster |
| operator.matmul | 1,024 elements | 875.0 | 230.5 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| moveaxis | 1 × 3 | 2,091.5 | 549.5 | 3.81× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 509.4 | 133.7 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.1 | 1,240.0 | 3.82× faster |
| broadcast shapes | 3 elements | 882.0 | 230.5 | 3.83× faster |
| broadcast shapes | 1,024 elements | 886.0 | 231.5 | 3.83× faster |
| inner | 1,024 elements | 878.5 | 229.5 | 3.83× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.1 | 1,240.0 | 3.83× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 523.6 | 136.5 | 3.84× faster |
| 3D vector addition | indexed row, tuple as left operand | 551.8 | 143.7 | 3.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| linspace: dtype=bool | 512 samples | 3,620.0 | 940.0 | 3.85× faster |
| ravel multi index | 3 elements | 619.5 | 160.5 | 3.86× faster |
| identity | 32 × 32 | 1,379.5 | 357.0 | 3.86× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.1 | 750.0 | 3.87× faster |
| dot | 1,024 elements | 798.9 | 206.3 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 529.5 | 136.6 | 3.88× faster |
| integer operator.matmul | 3 elements, int64 | 455.1 | 117.0 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 531.3 | 135.9 | 3.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 418.1 | 106.9 | 3.91× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,005.1 | 2,300.0 | 3.92× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.3 | 134.4 | 3.92× faster |
| hstack | 1,024 elements | 1,359.7 | 346.6 | 3.92× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 531.7 | 135.2 | 3.93× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.1 | 2,150.0 | 3.94× faster |
| radians | 1,024 elements | 1,212.3 | 307.3 | 3.95× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 190.0 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.0 | 130.2 | 3.95× faster |
| linspace: retstep=True | 512 samples | 3,120.1 | 790.0 | 3.95× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 410.9 | 103.9 | 3.95× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 520.8 | 131.3 | 3.97× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,885.3 | 7,280.0 | 3.97× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,270.0 | 320.0 | 3.97× faster |
| ix  | 3 elements | 1,669.0 | 420.3 | 3.97× faster |
| rollaxis | 1 × 3 | 500.0 | 125.5 | 3.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,400.0 | 600.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.5 | 900.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.5 | 500.0 | 4.00× faster |
| squared length | 1,024 elements | 819.2 | 203.4 | 4.03× faster |
| 2D vector subtraction | existing row, tuple as left operand | 427.4 | 106.1 | 4.03× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,205.2 | 4,020.0 | 4.03× faster |
| rad2deg | 1,024 elements | 1,182.9 | 292.6 | 4.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 429.4 | 105.9 | 4.05× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,220.0 | 300.0 | 4.07× faster |
| deg2rad | 1,024 elements | 1,182.9 | 290.7 | 4.07× faster |
| degrees | 1,024 elements | 1,188.3 | 291.9 | 4.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,910.0 | 465.0 | 4.11× faster |
| Output reuse: var | 512 × 3, float64 | 14,470.2 | 3,520.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector addition | existing row, tuple as left operand | 435.6 | 105.9 | 4.11× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,775.2 | 3,585.0 | 4.12× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.9 | 105.0 | 4.12× faster |
| identity | 2 × 2 | 1,100.5 | 266.0 | 4.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.1 | 350.0 | 4.14× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,005.1 | 1,690.0 | 4.15× faster |
| 3D vector subtraction | existing row, tuple as left operand | 442.8 | 106.8 | 4.15× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,990.0 | 720.0 | 4.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 442.7 | 106.5 | 4.16× faster |
| rollaxis | 16 × 64 | 524.5 | 126.0 | 4.16× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,960.1 | 950.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 1,600.0 | 4.19× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 200.0 | 4.20× faster |
| take | 3 elements | 668.0 | 158.5 | 4.21× faster |
| 2D vector addition | existing row, tuple as right operand | 460.1 | 109.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,285.2 | 6,935.0 | 4.22× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,350.1 | 1,030.0 | 4.22× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.0 | 104.4 | 4.23× faster |
| 3D vector addition | existing row, tuple as left operand | 452.8 | 106.5 | 4.25× faster |
| integer divide | 3 elements, int64 | 542.4 | 126.4 | 4.29× faster |
| integer true divide | 3 elements, int64 | 521.4 | 121.3 | 4.30× faster |
| Arguments: var correction | 512 × 3, float64 | 14,560.1 | 3,370.0 | 4.32× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,975.1 | 920.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,435.1 | 330.0 | 4.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,310.2 | 3,510.0 | 4.36× faster |
| 2D vector subtraction | existing row, tuple as right operand | 456.5 | 104.1 | 4.39× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 180.0 | 4.39× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,650.2 | 6,290.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,441.0 | 1,008.5 | 4.40× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,670.1 | 1,060.0 | 4.41× faster |
| unique: return index | 512 elements | 8,620.0 | 1,950.0 | 4.42× faster |
| full | 3 elements | 491.0 | 110.5 | 4.44× faster |
| operator.matmul | 3 elements | 434.5 | 97.5 | 4.46× faster |
| Array method: all | 3 elements | 645.6 | 144.4 | 4.47× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 470.7 | 105.0 | 4.48× faster |
| expand dims | 1,024 elements | 1,189.5 | 265.0 | 4.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,290.0 | 950.0 | 4.52× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.4 | 104.4 | 4.54× faster |
| expand dims | 3 elements | 1,205.5 | 265.0 | 4.55× faster |
| 3D vector addition | existing row, tuple as right operand | 477.0 | 104.8 | 4.55× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,465.3 | 6,470.0 | 4.55× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 510.0 | 4.57× faster |
| std | 1,024 elements | 5,886.5 | 1,284.5 | 4.58× faster |
| full like | 3 elements | 619.0 | 135.0 | 4.59× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 479.7 | 104.4 | 4.59× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 620.0 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| broadcast to | 1,024 elements | 1,598.5 | 347.5 | 4.60× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,400.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,520.0 | 760.0 | 4.63× faster |
| zeros like: dtype=float | 8 elements | 835.0 | 180.0 | 4.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 360.0 | 4.64× faster |
| 2D vector cross product | pre-existing rows | 356.9 | 76.7 | 4.65× faster |
| linspace: endpoint=False | 512 samples | 2,885.0 | 620.0 | 4.65× faster |
| integer operator.true divide | 3 elements, int64 | 544.2 | 116.8 | 4.66× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,330.0 | 500.0 | 4.66× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 1,010.0 | 4.66× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 180.0 | 4.67× faster |
| array | 1,024 elements | 18,440.2 | 3,949.3 | 4.67× faster |
| array split | 1,024 elements | 4,345.5 | 923.5 | 4.71× faster |
| argwhere | 1,024 elements | 3,460.2 | 732.5 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| inner | 3 elements | 438.5 | 92.0 | 4.77× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,550.0 | 325.0 | 4.77× faster |
| interp.unordered | 3 elements | 558.0 | 117.0 | 4.77× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,875.3 | 5,830.1 | 4.78× faster |
| broadcast to | 3 elements | 1,659.0 | 343.5 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,400.0 | 4.83× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,725.3 | 5,930.1 | 4.84× faster |
| array split | 3 elements | 3,859.0 | 796.5 | 4.84× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,085.3 | 5,795.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 210.0 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| split | 1,024 elements | 4,867.5 | 997.5 | 4.88× faster |
| repeat | 3 elements | 642.5 | 131.5 | 4.89× faster |
| interp | 3 elements | 555.0 | 113.5 | 4.89× faster |
| ravel multi index | 1,024 elements | 3,727.0 | 761.0 | 4.90× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,035.0 | 210.0 | 4.93× faster |
| meshgrid | two 3-element vectors | 7,159.6 | 1,443.0 | 4.96× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,095.1 | 220.0 | 4.98× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,555.2 | 5,535.0 | 4.98× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 210.0 | 5.00× faster |
| split | 3 elements | 4,342.0 | 858.5 | 5.06× faster |
| Array method: mean | 1,024 elements | 1,589.5 | 313.5 | 5.07× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,525.0 | 300.0 | 5.08× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,530.2 | 5,800.0 | 5.09× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,045.2 | 5,300.0 | 5.10× faster |
| dot | 3 elements | 374.2 | 73.3 | 5.11× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,700.1 | 920.1 | 5.11× faster |
| zeros like: dtype=int | 512 elements | 1,025.0 | 200.0 | 5.12× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 195.0 | 5.13× faster |
| 3D vector dot product | pre-existing rows | 375.6 | 73.1 | 5.14× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,195.2 | 5,280.0 | 5.15× faster |
| 2D vector dot product | pre-existing rows | 376.0 | 72.7 | 5.17× faster |
| cross | 1,024 × 3 | 17,192.2 | 3,315.1 | 5.19× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,730.1 | 330.0 | 5.24× faster |
| Output reuse: isneginf | 8 × 3, float64 | 840.0 | 160.0 | 5.25× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,000.0 | 570.0 | 5.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,745.0 | 330.0 | 5.29× faster |
| linalg.det | 32 × 32 | 6,299.1 | 1,190.0 | 5.29× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,030.1 | 1,700.0 | 5.31× faster |
| Output reuse: amin | 512 × 3, float64 | 8,485.1 | 1,550.0 | 5.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,270.0 | 590.0 | 5.54× faster |
| determinant | 32 × 32 | 6,638.9 | 1,191.0 | 5.57× faster |
| squared length | 3 elements | 390.5 | 69.7 | 5.60× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,020.2 | 5,000.0 | 5.60× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,055.1 | 1,250.1 | 5.64× faster |
| Output reuse: sum | 8 × 3, float64 | 1,375.0 | 240.0 | 5.73× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,695.0 | 470.0 | 5.73× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,870.0 | 500.0 | 5.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,255.0 | 216.1 | 5.81× faster |
| fabs | 1,024 elements | 2,128.0 | 365.5 | 5.82× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,695.0 | 290.0 | 5.84× faster |
| Output reuse: amax | 8 × 3, float64 | 1,470.1 | 250.0 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| Array method: mean | 3 elements | 1,457.5 | 247.0 | 5.90× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,895.1 | 320.0 | 5.92× faster |
| isclose | 1,024 elements | 10,309.1 | 1,736.0 | 5.94× faster |
| 3D vector squared length | pre-existing rows | 413.5 | 69.5 | 5.95× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,830.1 | 1,820.0 | 5.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,670.1 | 1,780.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,150.1 | 1,690.0 | 6.01× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,410.2 | 2,220.0 | 6.04× faster |
| hstack | 3 elements | 898.4 | 148.6 | 6.05× faster |
| Output reuse: prod | 8 × 3, float64 | 1,330.1 | 220.0 | 6.05× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,340.0 | 220.0 | 6.09× faster |
| ones | 3 elements | 559.8 | 91.7 | 6.10× faster |
| nansum | 1,024 elements, finite/NaN | 4,358.5 | 707.5 | 6.16× faster |
| Output reuse: all | 8 × 3, float64 | 1,360.0 | 220.0 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,055.0 | 170.0 | 6.21× faster |
| Arguments: unique options | 512 elements | 17,185.1 | 2,765.1 | 6.22× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,950.2 | 2,870.0 | 6.25× faster |
| diagflat | 32 elements | 2,609.0 | 414.0 | 6.30× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,710.0 | 430.0 | 6.30× faster |
| around | 3 elements | 718.5 | 114.0 | 6.30× faster |
| Output reuse: any | 8 × 3, float64 | 1,400.0 | 220.0 | 6.36× faster |
| Output reuse: amin | 8 × 3, float64 | 1,465.0 | 230.0 | 6.37× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,340.0 | 210.0 | 6.38× faster |
| random.uniform | 3 elements | 1,089.0 | 168.5 | 6.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.1 | 805.0 | 6.48× faster |
| zeros like | 1,024 elements | 968.9 | 148.7 | 6.52× faster |
| argmax | 3 elements | 770.5 | 118.0 | 6.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,250.5 | 1,100.0 | 6.59× faster |
| sum | 1,024 elements | 1,119.8 | 169.7 | 6.60× faster |
| linspace | 1,024 elements | 3,293.1 | 485.7 | 6.78× faster |
| argmin | 3 elements | 795.0 | 117.0 | 6.79× faster |
| ones like | 3 elements | 775.5 | 112.5 | 6.89× faster |
| linspace: dtype=float64 | 8 samples | 2,915.0 | 420.0 | 6.94× faster |
| unique: return index | 8 elements | 2,790.1 | 400.0 | 6.98× faster |
| tile | 1,024 elements | 2,218.5 | 317.5 | 6.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.5 | 1,100.0 | 7.00× faster |
| allclose | 1,024 elements | 11,489.1 | 1,638.0 | 7.01× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,750.0 | 1,100.0 | 7.05× faster |
| linspace: dtype=int64 | 8 samples | 3,330.0 | 470.0 | 7.09× faster |
| searchsorted | 3 elements | 655.5 | 92.5 | 7.09× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,360.0 | 190.0 | 7.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,300.0 | 180.0 | 7.22× faster |
| argsort | 3 elements, non-monotonic | 918.5 | 126.5 | 7.26× faster |
| round | 3 elements | 663.6 | 91.0 | 7.29× faster |
| outer | 3 elements | 1,094.0 | 150.0 | 7.29× faster |
| isneginf | 3 elements | 826.5 | 113.0 | 7.31× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 190.0 | 7.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,350.0 | 1,000.0 | 7.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,845.1 | 250.0 | 7.38× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,600.0 | 7.44× faster |
| diagflat | 3 elements | 2,307.5 | 310.0 | 7.44× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,850.0 | 1,700.0 | 7.56× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,650.1 | 1,670.0 | 7.57× faster |
| linspace: dtype=bool | 8 samples | 3,120.0 | 410.0 | 7.61× faster |
| prod | 3 elements | 936.5 | 122.5 | 7.64× faster |
| zeros like | 3 elements | 677.5 | 88.6 | 7.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 400.0 | 7.67× faster |
| linspace: retstep=True | 8 samples | 2,710.1 | 350.0 | 7.74× faster |
| linspace: endpoint=False | 8 samples | 2,480.0 | 320.0 | 7.75× faster |
| cumsum | 3 elements | 1,004.5 | 129.0 | 7.79× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 240.0 | 7.79× faster |
| interp.unordered | 1,024 elements | 42,440.9 | 5,392.1 | 7.87× faster |
| 2D vector squared length | pre-existing rows | 554.0 | 68.5 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| any | 3 elements | 1,250.0 | 153.5 | 8.14× faster |
| amin | 3 elements | 912.8 | 111.8 | 8.16× faster |
| Arguments: interp period | 8 elements | 5,810.0 | 710.0 | 8.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| ptp | 3 elements | 1,401.0 | 168.0 | 8.34× faster |
| amax | 3 elements | 935.6 | 111.1 | 8.42× faster |
| squared distance | 3 elements | 611.7 | 72.0 | 8.50× faster |
| mean | 1,024 elements | 1,862.0 | 216.5 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 750.0 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 2D vector squared distance | pre-existing rows | 645.7 | 73.1 | 8.83× faster |
| indices | 2 × 2 | 1,684.5 | 190.0 | 8.87× faster |
| 3D vector squared distance | pre-existing rows | 642.5 | 72.2 | 8.90× faster |
| isposinf | 3 elements | 1,025.5 | 115.0 | 8.92× faster |
| any | 1,024 elements | 1,388.0 | 154.5 | 8.98× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,450.0 | 270.0 | 9.07× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,825.1 | 200.0 | 9.13× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,465.0 | 270.0 | 9.13× faster |
| cumprod | 3 elements | 1,011.4 | 109.6 | 9.23× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,650.0 | 700.0 | 9.50× faster |
| clip | 3 elements | 1,392.6 | 145.5 | 9.57× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 510.0 | 9.59× faster |
| linalg.norm | 3 elements | 756.4 | 78.7 | 9.61× faster |
| interp.periodic | 3 elements | 5,635.1 | 583.5 | 9.66× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,740.0 | 180.0 | 9.67× faster |
| sum | 3 elements | 1,050.1 | 106.6 | 9.85× faster |
| roll | 1,024 elements | 4,515.5 | 457.5 | 9.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 600.0 | 9.92× faster |
| 3D vector length (norm) | pre-existing rows | 802.1 | 79.5 | 10.09× faster |
| 2D vector length (norm) | pre-existing rows | 807.8 | 79.7 | 10.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,480.0 | 240.0 | 10.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,556.7 | 1,889.0 | 10.35× faster |
| 3D vector distance | pre-existing rows | 1,084.9 | 104.5 | 10.38× faster |
| all | 3 elements | 1,137.1 | 109.3 | 10.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| Output reuse: all | 512 × 3, float64 | 5,000.1 | 475.0 | 10.53× faster |
| 2D vector distance | pre-existing rows | 1,092.3 | 103.3 | 10.57× faster |
| distance | 3 elements | 1,093.9 | 102.9 | 10.63× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 600.0 | 10.83× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,515.1 | 780.0 | 10.92× faster |
| mean | 3 elements | 1,685.0 | 152.5 | 11.05× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,110.0 | 190.0 | 11.11× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,736.7 | 1,646.0 | 11.38× faster |
| nansum | 3 elements, finite/NaN | 2,323.0 | 202.5 | 11.47× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,000.0 | 600.0 | 11.67× faster |
| unique: axis=0, return counts | 512 × 2 | 135,466.2 | 11,385.1 | 11.90× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 600.0 | 12.00× faster |
| determinant | 3 × 3 | 1,474.4 | 117.7 | 12.53× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,900.0 | 230.0 | 12.61× faster |
| Output reuse: std | 8 × 3, float64 | 5,810.0 | 460.0 | 12.63× faster |
| random.randint | 3 elements | 2,726.0 | 214.5 | 12.71× faster |
| linalg.det | 3 × 3 | 1,495.4 | 117.3 | 12.75× faster |
| Output reuse: var | 8 × 3, float64 | 5,525.1 | 430.0 | 12.85× faster |
| linspace | 3 elements | 2,467.8 | 191.2 | 12.91× faster |
| normalize | 3 elements | 1,145.8 | 88.3 | 12.98× faster |
| unique: axis=0, return index | 512 × 2 | 140,941.2 | 10,775.1 | 13.08× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,016.4 | 11,440.1 | 13.11× faster |
| Arguments: unique equal nan | 8 elements | 4,940.1 | 370.0 | 13.35× faster |
| 3D vector normalization | pre-existing rows | 1,247.9 | 93.0 | 13.42× faster |
| unique: return counts | 8 elements | 5,050.1 | 360.0 | 14.03× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,885.1 | 560.0 | 14.08× faster |
| argwhere | 3 elements | 1,545.4 | 109.0 | 14.18× faster |
| 2D vector normalization | pre-existing rows | 1,245.8 | 87.6 | 14.22× faster |
| roll | 3 elements | 4,346.0 | 287.0 | 15.14× faster |
| tile | 3 elements | 2,013.5 | 131.5 | 15.31× faster |
| Arguments: var correction | 8 × 3, float64 | 5,370.0 | 350.0 | 15.34× faster |
| nanmax | 3 elements, finite/NaN | 1,663.5 | 106.5 | 15.62× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,825.1 | 560.0 | 15.76× faster |
| nanmin | 3 elements, finite/NaN | 1,668.0 | 105.5 | 15.81× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,896.7 | 12,030.1 | 15.95× faster |
| Array protocol: contains | 3 int64 elements | 1,116.8 | 69.7 | 16.02× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,700.0 | 350.0 | 16.29× faster |
| Arguments: unique options | 8 elements | 8,850.1 | 540.0 | 16.39× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,855.1 | 355.0 | 16.49× faster |
| Arguments: std correction | 8 × 3, float64 | 5,630.1 | 340.0 | 16.56× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,315.0 | 320.0 | 16.61× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,005.1 | 350.0 | 17.16× faster |
| unique | 3 elements | 4,800.0 | 210.2 | 22.84× faster |
| std | 3 elements | 5,172.5 | 199.5 | 25.93× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,450.1 | 640.0 | 30.39× faster |
| unique: axis=0, return index | 8 × 2 | 15,995.1 | 470.0 | 34.03× faster |
| isclose | 3 elements | 8,394.6 | 241.5 | 34.76× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,040.2 | 620.0 | 35.55× faster |
| unique: axis=0, return counts | 8 × 2 | 18,025.2 | 500.0 | 36.05× faster |
| allclose | 3 elements | 9,608.6 | 141.5 | 67.91× faster |
| 3D vector cross product | pre-existing rows | 11,600.1 | 97.2 | 119.34× faster |
| Array protocol: repr | 3 int64 elements | 13,067.1 | 105.3 | 124.09× faster |
| cross | 3 elements | 12,205.6 | 96.7 | 126.22× faster |
| coplanar | 4 points | 13,603.1 | 51.5 | 264.14× faster |
| coplanar | 1,024 points | 689,261.6 | 978.0 | 704.77× faster |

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
