# nvarray full benchmark (aarch64, linux)

**2026-12-16 15:07 MST** · **4022 benchmark measurements** · **2011 NumPy comparisons**

nvarray faster than NumPy: **2004/2011**
Median nvarray vs NumPy: **2.80× faster** · Average nvarray vs NumPy: **4.37× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 56.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 71.0 | 73.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 70.0 | 71.5 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 70.5 | 71.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.8 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 68.5 | 1.01× slower |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist | 3 elements | 127.6 | 125.0 | 1.02× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,290.5 | 84,621.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 216.6 | 205.1 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,377.0 | 15,435.0 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,591.5 | 71,719.0 | 1.08× faster |
| Array method: transpose | 1,024 elements | 195.5 | 180.5 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,446.0 | 67,824.5 | 1.11× faster |
| Array method: tobytes | 3 elements | 102.5 | 92.1 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,514.0 | 52,323.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 236.0 | 203.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,209.3 | 1,035.3 | 1.17× faster |
| Array method: reshape | 1,024 elements | 166.4 | 141.0 | 1.18× faster |
| Array method: transpose | 3 elements | 192.0 | 161.5 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 150.5 | 125.0 | 1.20× faster |
| zeros | 1,024 elements | 201.6 | 165.5 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array protocol: reversed | 3 int64 elements | 279.5 | 224.5 | 1.24× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: ravel | 3 elements | 116.8 | 92.8 | 1.26× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 610.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 115.9 | 89.1 | 1.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| Array method: reshape | 3 elements | 166.0 | 122.3 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,060.0 | 9,585.0 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,442.4 | 1,054.6 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,009.9 | 9,360.0 | 1.39× faster |
| empty | 1,024 elements | 142.4 | 102.2 | 1.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,195.0 | 9,440.0 | 1.40× faster |
| random.seed | seed value | 1,401.5 | 1,001.5 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,702.9 | 1,903.4 | 1.42× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 350.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| empty | 3 elements | 126.1 | 87.0 | 1.45× faster |
| sqrt | 1,024 elements | 575.3 | 395.0 | 1.46× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| nvarray | 1,024 elements | 210.1 | 142.6 | 1.47× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 900.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 900.0 | 600.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| zeros | 3 elements | 128.2 | 84.5 | 1.52× faster |
| float64 | scalar 3 | 123.0 | 81.0 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 397.4 | 261.3 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 399.7 | 262.4 | 1.52× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 295.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.0 | 80.5 | 1.53× faster |
| multiply | 1,024 elements | 455.2 | 296.9 | 1.53× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| nvarray | 3 elements | 135.8 | 87.3 | 1.56× faster |
| sqrt out | 512 elements | 470.0 | 300.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,619.0 | 1,028.0 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 5,900.0 | 1.58× faster |
| arctan | 1,024 elements | 3,397.0 | 2,155.0 | 1.58× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,150.0 | 1.58× faster |
| Output reuse: sign | 512 × 3, float64 | 965.0 | 610.0 | 1.58× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 3,680.0 | 1.58× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 3,680.0 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 410.0 | 1.59× faster |
| iterable | 3 elements | 111.0 | 70.0 | 1.59× faster |
| iterable | 1,024 elements | 111.0 | 70.0 | 1.59× faster |
| greater equal | 1,024 elements | 416.7 | 262.6 | 1.59× faster |
| radians | 3 elements | 213.7 | 133.7 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| integer operator.greater | 1,024 elements, int64 | 425.7 | 265.5 | 1.60× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 405.0 | 1.60× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,067.5 | 3,780.0 | 1.61× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| integer subtract | 1,024 elements, int64 | 466.4 | 290.0 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 398.9 | 248.0 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,100.0 | 1.62× faster |
| integer less | 1,024 elements, int64 | 402.6 | 248.9 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 650.0 | 400.0 | 1.62× faster |
| random.rand | 1,024 elements | 4,012.5 | 2,468.0 | 1.63× faster |
| Array method: flatten | 1,024 elements | 319.7 | 196.0 | 1.63× faster |
| sign | 1,024 elements | 697.8 | 427.5 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,000.0 | 1.63× faster |
| isnan | 1,024 elements | 367.0 | 224.5 | 1.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 550.0 | 1.64× faster |
| less | 1,024 elements | 406.8 | 248.6 | 1.64× faster |
| less equal | 1,024 elements | 410.2 | 250.1 | 1.64× faster |
| floor divide | 1,024 elements | 4,945.0 | 3,013.5 | 1.64× faster |
| integer operator.less | 1,024 elements, int64 | 422.8 | 257.2 | 1.64× faster |
| greater | 1,024 elements | 432.4 | 262.9 | 1.64× faster |
| Array method: all | 1,024 elements | 798.0 | 484.6 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| integer greater | 1,024 elements, int64 | 441.3 | 266.0 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 439.3 | 264.6 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,600.0 | 1.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| Output reuse: subtract | 512 × 3, float64 | 665.0 | 400.0 | 1.66× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,648.5 | 6,999.5 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,999.5 | 3,000.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 300.0 | 1.67× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 570.0 | 1.67× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 750.0 | 1.67× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 11,705.5 | 7,020.5 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 423.1 | 253.7 | 1.67× faster |
| array | 3 elements | 228.4 | 136.9 | 1.67× faster |
| integer multiply | 1,024 elements, int64 | 611.8 | 366.2 | 1.67× faster |
| equal | 1,024 elements | 444.3 | 265.8 | 1.67× faster |
| Array method: copy | 1,024 elements | 313.5 | 187.2 | 1.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,444.7 | 1,451.0 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 425.3 | 252.2 | 1.69× faster |
| operator.xor | 1,024 elements | 482.2 | 285.7 | 1.69× faster |
| deg2rad | 3 elements | 215.1 | 127.2 | 1.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| Output reuse: radians | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 500.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,855.5 | 4,029.0 | 1.70× faster |
| not equal | 1,024 elements | 447.0 | 262.1 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 410.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 500.0 | 1.72× faster |
| isinf | 1,024 elements | 366.5 | 213.0 | 1.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 550.0 | 1.73× faster |
| sin out | 8 elements | 320.0 | 185.0 | 1.73× faster |
| remainder | 3 elements | 249.4 | 144.1 | 1.73× faster |
| logical or | 1,024 elements | 748.6 | 431.6 | 1.73× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 642.6 | 368.8 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 516.4 | 295.7 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| mod | 3 elements | 251.1 | 143.3 | 1.75× faster |
| bitwise xor | 1,024 elements | 495.4 | 281.9 | 1.76× faster |
| bitwise or | 1,024 elements | 518.8 | 295.2 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| Arguments: fromiter count | 8 Python integers | 565.0 | 320.0 | 1.77× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 730.0 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 215.0 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,535.0 | 5,960.0 | 1.77× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,200.0 | 1.77× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 650.0 | 1.77× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 390.0 | 1.77× faster |
| fabs | 3 elements | 235.5 | 133.0 | 1.77× faster |
| bitwise and | 1,024 elements | 509.6 | 287.6 | 1.77× faster |
| integer not equal | 1,024 elements, int64 | 439.2 | 247.5 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 505.5 | 284.4 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.9 | 255.2 | 1.79× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,040.0 | 1.79× faster |
| Output reuse: divmod | 8 × 3, float64 | 860.0 | 480.0 | 1.79× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 505.9 | 281.8 | 1.80× faster |
| Output reuse: clip | 512 × 3, float64 | 1,815.0 | 1,010.0 | 1.80× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,230.0 | 1.80× faster |
| Array method: copy | 3 elements | 170.8 | 94.9 | 1.80× faster |
| Array method: flatten | 3 elements | 172.6 | 95.9 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,290.0 | 1,270.0 | 1.80× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 315.0 | 1.81× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| logical and | 1,024 elements | 753.0 | 413.4 | 1.82× faster |
| trunc | 1,024 elements | 390.5 | 214.0 | 1.82× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,200.0 | 1.84× faster |
| divide | 1,024 elements | 479.4 | 260.8 | 1.84× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,505.0 | 1.84× faster |
| exp | 1,024 elements | 3,177.0 | 1,725.5 | 1.84× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 380.0 | 1.84× faster |
| Arguments: tobytes order | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,200.0 | 1.85× faster |
| floor divide | 3 elements | 251.2 | 136.0 | 1.85× faster |
| trunc | 3 elements | 248.5 | 134.5 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| true divide | 3 elements | 251.4 | 135.5 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 855.0 | 460.0 | 1.86× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 595.0 | 320.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,510.0 | 810.0 | 1.86× faster |
| divide | 3 elements | 248.4 | 133.2 | 1.86× faster |
| subtract | 1,024 elements | 440.2 | 235.7 | 1.87× faster |
| integer add | 3 elements, int64 | 255.0 | 136.4 | 1.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,550.0 | 1.87× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| integer subtract | 3 elements, int64 | 243.1 | 129.4 | 1.88× faster |
| degrees | 3 elements | 228.9 | 121.7 | 1.88× faster |
| random.uniform | 1,024 elements | 4,787.0 | 2,544.5 | 1.88× faster |
| unique: return counts | 512 elements | 7,555.0 | 4,000.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 3,880.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,800.0 | 1.89× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,528.7 | 2,390.8 | 1.89× faster |
| rad2deg | 3 elements | 216.2 | 114.1 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 315.0 | 1.90× faster |
| concatenate | 1,024 elements | 754.0 | 395.5 | 1.91× faster |
| maximum | 1,024 elements | 429.5 | 225.2 | 1.91× faster |
| sinh | 3 elements | 259.5 | 136.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,150.0 | 1.91× faster |
| arcsinh | 3 elements | 258.0 | 134.5 | 1.92× faster |
| integer minimum | 1,024 elements, int64 | 436.5 | 227.5 | 1.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,800.0 | 5,100.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| integer maximum | 1,024 elements, int64 | 458.2 | 237.4 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 310.0 | 1.94× faster |
| Output reuse: greater | 512 × 3, float64 | 609.9 | 315.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| true divide | 1,024 elements | 481.7 | 248.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 330.0 | 170.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 200.0 | 1.95× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| integer multiply | 3 elements, int64 | 247.3 | 126.8 | 1.95× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 800.0 | 410.0 | 1.95× faster |
| Output reuse: greater equal | 512 × 3, float64 | 605.0 | 310.0 | 1.95× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 220.0 | 1.95× faster |
| fromiter | 3 elements | 436.0 | 223.0 | 1.96× faster |
| fmin | 1,024 elements | 458.5 | 234.5 | 1.96× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| fmax | 1,024 elements | 456.5 | 233.0 | 1.96× faster |
| left shift | 3 elements | 243.2 | 124.0 | 1.96× faster |
| operator.divmod | 3 elements | 562.9 | 287.0 | 1.96× faster |
| right shift | 3 elements | 243.1 | 123.9 | 1.96× faster |
| Array method: astype | 3 elements | 217.7 | 110.8 | 1.96× faster |
| Output reuse: ceil | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,700.0 | 1.97× faster |
| Output reuse: fmin | 512 × 3, float64 | 850.0 | 430.0 | 1.98× faster |
| arctan2 | 3 elements | 256.8 | 129.9 | 1.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,145.0 | 1,085.0 | 1.98× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,050.0 | 6,600.0 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 480.0 | 1.98× faster |
| minimum | 1,024 elements | 449.7 | 227.2 | 1.98× faster |
| logical not | 1,024 elements | 676.3 | 341.6 | 1.98× faster |
| rint | 1,024 elements | 378.0 | 190.0 | 1.99× faster |
| floor | 1,024 elements | 360.7 | 181.1 | 1.99× faster |
| integer pow | 3 elements, int64 | 242.3 | 121.5 | 1.99× faster |
| expm1 | 1,024 elements | 3,812.0 | 1,911.5 | 1.99× faster |
| 2D vector component-wise division | pre-existing rows | 259.0 | 129.6 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 300.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 200.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: square | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| empty like | 3 elements | 219.0 | 109.5 | 2.00× faster |
| add | 1,024 elements | 432.2 | 215.9 | 2.00× faster |
| expm1 | 3 elements | 240.5 | 120.0 | 2.00× faster |
| ndim | 3 elements | 169.5 | 84.5 | 2.01× faster |
| log10 | 3 elements | 249.5 | 124.0 | 2.01× faster |
| integer divmod | 3 elements, int64 | 547.4 | 272.0 | 2.01× faster |
| log1p | 1,024 elements | 4,993.0 | 2,478.0 | 2.01× faster |
| copy | 1,024 elements | 459.5 | 228.0 | 2.02× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,300.0 | 2.02× faster |
| fmin.different | 1,024 elements | 418.5 | 206.5 | 2.03× faster |
| ndim | 1,024 elements | 171.5 | 84.5 | 2.03× faster |
| logical xor | 3 elements | 246.4 | 121.4 | 2.03× faster |
| Output reuse: fabs | 8 × 3, float64 | 325.0 | 160.0 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,885.3 | 1,912.0 | 2.03× faster |
| logical or | 3 elements | 245.7 | 120.8 | 2.03× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,700.0 | 2.04× faster |
| integer negative | 1,024 elements, int64 | 377.0 | 184.7 | 2.04× faster |
| square | 1,024 elements | 397.5 | 194.5 | 2.04× faster |
| integer operator.negative | 1,024 elements, int64 | 403.5 | 197.4 | 2.04× faster |
| log1p | 3 elements | 252.0 | 123.0 | 2.05× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| arcsin | 3 elements | 247.5 | 120.5 | 2.05× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.5 | 182.0 | 2.06× faster |
| ceil | 1,024 elements | 361.4 | 175.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 155.0 | 2.06× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 150.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 710.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 280.0 | 2.07× faster |
| integer less equal | 3 elements, int64 | 242.1 | 116.7 | 2.07× faster |
| bitwise or | 3 elements | 239.7 | 115.5 | 2.08× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 243.3 | 117.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,250.0 | 2.08× faster |
| Output reuse: power | 512 × 3, float64 | 10,110.0 | 4,860.0 | 2.08× faster |
| log2 | 3 elements | 242.5 | 116.5 | 2.08× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 3D vector component-wise division | pre-existing rows | 259.8 | 124.6 | 2.09× faster |
| log | 3 elements | 244.0 | 117.0 | 2.09× faster |
| right shift | 1,024 elements | 567.3 | 271.7 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,800.0 | 2.09× faster |
| equal | 3 elements | 247.3 | 118.3 | 2.09× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 565.0 | 270.0 | 2.09× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 2,785.0 | 2.09× faster |
| bitwise and | 3 elements | 242.6 | 115.8 | 2.09× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,100.0 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: arccos | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,250.0 | 1,070.0 | 2.10× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,095.0 | 520.0 | 2.11× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 270.0 | 2.11× faster |
| Output reuse: sinh | 8 × 3, float64 | 465.0 | 220.0 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,300.0 | 2.12× faster |
| exp | 3 elements | 244.5 | 115.5 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| isscalar | 1,024 elements | 533.0 | 250.5 | 2.13× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 310.0 | 2.13× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 230.0 | 2.13× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 405.0 | 190.0 | 2.13× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| integer add | 1,024 elements, int64 | 463.2 | 217.0 | 2.13× faster |
| negative | 1,024 elements | 368.4 | 172.3 | 2.14× faster |
| isscalar | 3 elements | 527.5 | 246.5 | 2.14× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 480.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,350.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| arctan | 3 elements | 256.5 | 119.0 | 2.16× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,250.0 | 2.16× faster |
| integer operator.subtract | 3 elements, int64 | 271.1 | 125.5 | 2.16× faster |
| concatenate | 3 elements | 436.5 | 202.0 | 2.16× faster |
| integer minimum | 3 elements, int64 | 242.2 | 112.0 | 2.16× faster |
| absolute | 1,024 elements | 371.7 | 171.8 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| integer power | 3 elements, int64 | 253.3 | 116.6 | 2.17× faster |
| not equal | 3 elements | 249.0 | 114.6 | 2.17× faster |
| Output reuse: remainder | 8 × 3, float64 | 545.0 | 250.0 | 2.18× faster |
| frombuffer.writable | 1,024 elements | 187.5 | 86.0 | 2.18× faster |
| sin | 3 elements | 222.2 | 101.9 | 2.18× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 430.0 | 2.19× faster |
| integer less | 3 elements, int64 | 241.4 | 110.4 | 2.19× faster |
| integer maximum | 3 elements, int64 | 238.8 | 109.1 | 2.19× faster |
| bitwise xor | 3 elements | 253.2 | 115.6 | 2.19× faster |
| tan | 3 elements | 218.4 | 99.6 | 2.19× faster |
| integer not equal | 3 elements, int64 | 243.5 | 111.0 | 2.19× faster |
| rint | 3 elements | 231.5 | 105.5 | 2.19× faster |
| logical and | 3 elements | 248.3 | 113.1 | 2.20× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,515.0 | 690.0 | 2.20× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 510.0 | 2.20× faster |
| less | 3 elements | 259.8 | 118.1 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| cos | 3 elements | 220.1 | 99.9 | 2.20× faster |
| Output reuse: cos | 512 × 3, float64 | 5,515.0 | 2,500.0 | 2.21× faster |
| signbit | 1,024 elements | 335.5 | 152.0 | 2.21× faster |
| column stack | 1,024 elements | 1,739.5 | 787.5 | 2.21× faster |
| integer greater | 3 elements, int64 | 257.8 | 116.7 | 2.21× faster |
| Output reuse: sin | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| isfinite | 1,024 elements | 356.0 | 161.0 | 2.21× faster |
| integer equal | 3 elements, int64 | 242.8 | 109.8 | 2.21× faster |
| less equal | 3 elements | 250.4 | 113.2 | 2.21× faster |
| Array method: astype | 1,024 elements | 462.8 | 209.0 | 2.21× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,025.0 | 4,970.0 | 2.22× faster |
| signbit | 3 elements | 235.5 | 106.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| integer operator.multiply | 3 elements, int64 | 282.2 | 126.8 | 2.23× faster |
| square | 3 elements | 240.5 | 108.0 | 2.23× faster |
| maximum | 3 elements | 248.9 | 111.7 | 2.23× faster |
| greater | 3 elements | 249.8 | 112.0 | 2.23× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| hypot | 3 elements | 255.7 | 114.6 | 2.23× faster |
| integer operator.less | 3 elements, int64 | 263.3 | 117.9 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 4,700.0 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 268.6 | 120.1 | 2.24× faster |
| integer remainder | 3 elements, int64 | 245.0 | 109.5 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,300.0 | 2.24× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| invert | 3 elements | 226.9 | 101.1 | 2.24× faster |
| integer negative | 3 elements, int64 | 227.8 | 101.3 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 400.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,200.0 | 2.25× faster |
| sqrt | 3 elements | 211.6 | 93.9 | 2.25× faster |
| greater equal | 3 elements | 254.2 | 112.7 | 2.26× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,150.0 | 9,800.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,600.0 | 2.26× faster |
| operator.left shift | 3 elements | 267.7 | 118.4 | 2.26× faster |
| arccos | 3 elements | 231.2 | 102.2 | 2.26× faster |
| integer operator.add | 3 elements, int64 | 283.5 | 125.3 | 2.26× faster |
| Array method: min | 1,024 elements | 508.5 | 224.7 | 2.26× faster |
| size | 1,024 elements | 201.5 | 89.0 | 2.26× faster |
| bitwise invert | 3 elements | 230.7 | 101.8 | 2.27× faster |
| frombuffer.writable | 3 elements | 191.5 | 84.5 | 2.27× faster |
| bitwise not | 3 elements | 229.3 | 101.1 | 2.27× faster |
| operator.floordiv | 3 elements | 262.3 | 115.6 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,300.0 | 2.27× faster |
| arcsin | 1,024 elements | 4,099.5 | 1,806.5 | 2.27× faster |
| copysign | 1,024 elements | 706.0 | 311.0 | 2.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,295.0 | 570.0 | 2.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,100.0 | 2.27× faster |
| operator.right shift | 3 elements | 267.2 | 117.4 | 2.28× faster |
| operator.right shift | 1,024 elements | 563.6 | 247.1 | 2.28× faster |
| abs | 1,024 elements | 388.8 | 170.3 | 2.28× faster |
| sign | 3 elements | 218.9 | 95.8 | 2.28× faster |
| integer greater equal | 3 elements, int64 | 257.1 | 112.5 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place mod | 3 elements | 800.0 | 350.0 | 2.29× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,675.0 | 1,170.0 | 2.29× faster |
| Array method: max | 1,024 elements | 538.5 | 235.4 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,650.0 | 4,650.0 | 2.29× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 696.0 | 303.5 | 2.29× faster |
| minimum | 3 elements | 256.7 | 111.9 | 2.29× faster |
| integer operator.power | 3 elements, int64 | 260.6 | 113.6 | 2.29× faster |
| integer absolute | 1,024 elements, int64 | 435.1 | 189.3 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: transpose axes | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer mod | 3 elements, int64 | 255.3 | 110.4 | 2.31× faster |
| isinf | 3 elements | 246.5 | 106.5 | 2.31× faster |
| copy | 3 elements | 316.0 | 136.5 | 2.32× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.1 | 95.0 | 2.32× faster |
| operator.xor | 3 elements | 278.2 | 119.5 | 2.33× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.6 | 116.1 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,700.0 | 2.33× faster |
| operator.left shift | 1,024 elements | 533.8 | 228.6 | 2.34× faster |
| integer abs | 3 elements, int64 | 213.8 | 91.3 | 2.34× faster |
| integer positive | 3 elements, int64 | 233.4 | 99.5 | 2.35× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 260.0 | 2.35× faster |
| arccos | 1,024 elements | 4,502.9 | 1,911.8 | 2.36× faster |
| isfinite | 3 elements | 250.0 | 106.0 | 2.36× faster |
| integer operator.not equal | 3 elements, int64 | 264.5 | 112.1 | 2.36× faster |
| operator.divmod | 1,024 elements | 1,892.5 | 801.4 | 2.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 1,100.0 | 2.36× faster |
| integer operator.greater equal | 3 elements, int64 | 281.1 | 118.8 | 2.37× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 2,620.0 | 2.37× faster |
| Output reuse: log10 | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| interp.periodic | 1,024 elements | 26,086.0 | 11,010.5 | 2.37× faster |
| left shift | 1,024 elements | 545.8 | 230.0 | 2.37× faster |
| empty like | 1,024 elements | 250.5 | 105.5 | 2.37× faster |
| integer operator.less equal | 3 elements, int64 | 265.0 | 111.6 | 2.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 450.0 | 2.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,900.0 | 2.38× faster |
| integer operator.equal | 3 elements, int64 | 266.3 | 111.9 | 2.38× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 2,700.0 | 2.38× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,980.0 | 1,250.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| integer absolute | 3 elements, int64 | 217.5 | 91.2 | 2.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 455.0 | 190.0 | 2.39× faster |
| divmod | 1,024 elements | 5,192.7 | 2,167.6 | 2.40× faster |
| power | 1,024 elements | 6,804.1 | 2,839.9 | 2.40× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| floor | 3 elements | 219.0 | 91.2 | 2.40× faster |
| isnan | 3 elements | 257.0 | 107.0 | 2.40× faster |
| negative | 3 elements | 219.2 | 91.2 | 2.40× faster |
| integer operator.add | 1,024 elements, int64 | 492.4 | 204.8 | 2.40× faster |
| pow | 1,024 elements | 6,815.2 | 2,834.2 | 2.40× faster |
| squeeze | 1 × 16 × 64 | 258.5 | 107.5 | 2.40× faster |
| result type | 3 elements | 164.8 | 68.5 | 2.41× faster |
| integer operator.negative | 3 elements, int64 | 238.4 | 99.0 | 2.41× faster |
| copysign | 3 elements | 261.5 | 108.5 | 2.41× faster |
| result type | 1,024 elements | 165.5 | 68.6 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 263.7 | 109.3 | 2.41× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,134.0 | 881.5 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 950.0 | 2.42× faster |
| size | 3 elements | 215.5 | 89.0 | 2.42× faster |
| integer operator.greater | 3 elements, int64 | 269.8 | 111.4 | 2.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,070.0 | 440.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,850.0 | 4,050.0 | 2.43× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 185.0 | 2.43× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 8,200.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 472.8 | 193.2 | 2.45× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: hypot | 8 × 3, float64 | 540.0 | 220.0 | 2.45× faster |
| 3D vector absolute value | pre-existing rows | 229.6 | 93.5 | 2.46× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,200.0 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,850.0 | 4,000.0 | 2.46× faster |
| 2D vector absolute value | pre-existing rows | 227.3 | 92.3 | 2.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,252.6 | 508.3 | 2.46× faster |
| integer abs | 1,024 elements, int64 | 444.1 | 180.1 | 2.47× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| atleast 1d | 1,024 elements | 234.5 | 95.0 | 2.47× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,490.0 | 3,030.0 | 2.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| integer operator.absolute | 1,024 elements, int64 | 454.4 | 183.6 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,400.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,400.0 | 2.48× faster |
| fmax | 3 elements | 266.5 | 107.5 | 2.48× faster |
| searchsorted | 1,024 elements | 9,174.5 | 3,699.5 | 2.48× faster |
| vstack | 1,024 elements | 1,640.0 | 661.0 | 2.48× faster |
| atleast 1d | 3 elements | 233.5 | 94.0 | 2.48× faster |
| logical not | 3 elements | 221.8 | 89.2 | 2.49× faster |
| fmin | 3 elements | 267.5 | 107.5 | 2.49× faster |
| reshape | 1,024 elements | 511.5 | 205.5 | 2.49× faster |
| positive | 3 elements | 231.0 | 92.7 | 2.49× faster |
| abs | 3 elements | 220.0 | 88.1 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| integer positive | 1,024 elements, int64 | 472.9 | 188.7 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,050.0 | 4,000.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,900.0 | 2.51× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 3,900.0 | 2.51× faster |
| power | 3 elements | 258.8 | 102.8 | 2.52× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,160.0 | 460.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| absolute | 3 elements | 223.0 | 88.3 | 2.53× faster |
| ceil | 3 elements | 218.9 | 86.5 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| Output reuse: divide | 8 × 3, float64 | 470.0 | 185.0 | 2.54× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,735.0 | 1,470.0 | 2.54× faster |
| atleast 2d | 1,024 elements | 413.0 | 162.5 | 2.54× faster |
| Arguments: unique equal nan | 512 elements | 6,945.0 | 2,730.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| round.decimals | 1,024 elements | 2,123.5 | 833.0 | 2.55× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,350.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| array equiv | 1,024 elements | 1,273.0 | 498.0 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 236.9 | 92.6 | 2.56× faster |
| around.decimals | 1,024 elements | 2,135.0 | 834.0 | 2.56× faster |
| pow | 3 elements | 263.5 | 102.7 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 4,400.0 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| integer operator.invert | 1,024 elements, int64 | 456.6 | 177.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 4,400.0 | 2.59× faster |
| unravel index | 3 elements | 516.0 | 199.0 | 2.59× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,150.0 | 4,300.0 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 320.0 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 4,200.0 | 2.60× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,065.0 | 410.0 | 2.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| add | 3 elements | 254.9 | 98.0 | 2.60× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,080.0 | 415.0 | 2.60× faster |
| bitwise invert | 1,024 elements | 488.6 | 187.4 | 2.61× faster |
| Array method: prod | 3 elements | 442.0 | 169.5 | 2.61× faster |
| unravel index | 1,024 elements | 1,819.5 | 697.5 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 3,600.0 | 2.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 900.0 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 900.0 | 2.61× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 2,020.0 | 2.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| atleast 2d | 3 elements | 425.0 | 162.5 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,250.0 | 4,300.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| bool | scalar 3 | 189.0 | 72.0 | 2.62× faster |
| integer operator.positive | 3 elements, int64 | 233.9 | 89.1 | 2.63× faster |
| bool | scalar 1,024 | 186.5 | 71.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,100.0 | 2.63× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,080.0 | 410.0 | 2.63× faster |
| integer divmod | 1,024 elements, int64 | 1,984.2 | 751.7 | 2.64× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 2,220.0 | 2.64× faster |
| log2 | 1,024 elements | 3,623.0 | 1,370.0 | 2.64× faster |
| integer operator.absolute | 3 elements, int64 | 234.5 | 88.6 | 2.65× faster |
| 2D vector unary plus | pre-existing rows | 233.1 | 88.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,650.0 | 1,000.0 | 2.65× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,490.0 | 2.65× faster |
| operator.floordiv | 1,024 elements | 1,268.0 | 478.1 | 2.65× faster |
| where(condition): 2d | 512 × 2 | 4,350.0 | 1,640.0 | 2.65× faster |
| invert | 1,024 elements | 476.7 | 179.7 | 2.65× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,150.0 | 4,200.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 3,800.0 | 2.66× faster |
| log | 1,024 elements | 3,660.0 | 1,376.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 450.0 | 2.67× faster |
| in-place bitwise and | 3 elements | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise xor | 3 elements | 800.0 | 300.0 | 2.67× faster |
| column stack | 3 elements | 1,153.5 | 432.5 | 2.67× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 490.0 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,150.0 | 2.67× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,555.0 | 580.0 | 2.68× faster |
| around.decimals | 3 elements | 1,583.5 | 590.5 | 2.68× faster |
| bitwise not | 1,024 elements | 472.9 | 176.3 | 2.68× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 175.0 | 2.69× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 175.0 | 2.69× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 160.0 | 2.69× faster |
| sinh | 1,024 elements | 6,449.0 | 2,399.5 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,040.0 | 6,340.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,670.0 | 620.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D vector negation | pre-existing rows | 246.8 | 91.3 | 2.70× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,145.0 | 2,640.0 | 2.71× faster |
| round.decimals | 3 elements | 1,598.5 | 590.0 | 2.71× faster |
| arange | 3 elements | 286.8 | 105.8 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,500.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,020.0 | 2.72× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,250.0 | 460.0 | 2.72× faster |
| array equal | 1,024 elements | 1,073.0 | 394.5 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,250.0 | 2.72× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,285.0 | 840.0 | 2.72× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,395.0 | 880.0 | 2.72× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 290.0 | 2.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: greater | 8 × 3, float64 | 465.0 | 170.0 | 2.74× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 2,035.0 | 2.74× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 270.0 | 2.74× faster |
| ones | 1,024 elements | 792.7 | 289.1 | 2.74× faster |
| arctan2 | 1,024 elements | 8,380.4 | 3,055.2 | 2.74× faster |
| sin out | 512 elements | 2,250.0 | 820.0 | 2.74× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,745.0 | 3,550.0 | 2.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,150.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 800.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,500.0 | 2.76× faster |
| 3D vector unary plus | pre-existing rows | 244.8 | 88.7 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,900.0 | 4,300.0 | 2.77× faster |
| Output reuse: sum | 512 × 3, float64 | 4,720.0 | 1,705.0 | 2.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 4,400.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,100.0 | 2.77× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 781.5 | 281.5 | 2.78× faster |
| multiply | 3 elements | 246.1 | 88.6 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,500.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 4,200.0 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 660.0 | 2.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 660.0 | 2.79× faster |
| nonzero | 3 elements | 429.5 | 154.0 | 2.79× faster |
| subtract | 3 elements | 248.3 | 89.0 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 770.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 300.0 | 2.80× faster |
| Array method: any | 3 elements | 720.0 | 257.0 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| outer | 1,024 elements | 6,371.5 | 2,258.0 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,150.0 | 4,300.0 | 2.83× faster |
| 3D vector negation | pre-existing rows | 249.7 | 88.3 | 2.83× faster |
| full | 1,024 elements | 751.5 | 265.5 | 2.83× faster |
| frombuffer | 1,024 elements | 228.0 | 80.5 | 2.83× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,600.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| shape | 1,024 elements | 195.5 | 69.0 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 3,700.0 | 2.84× faster |
| Array method: max | 3 elements | 429.6 | 151.3 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 292.5 | 103.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 950.0 | 2.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 5,700.0 | 2.84× faster |
| bincount | 3 elements | 270.0 | 95.0 | 2.84× faster |
| integer pow | 1,024 elements, int64 | 1,502.1 | 528.2 | 2.84× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,420.0 | 850.0 | 2.85× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,250.0 | 3,600.0 | 2.85× faster |
| diag | 32 elements | 1,004.0 | 352.5 | 2.85× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 165.0 | 2.85× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 165.0 | 2.85× faster |
| frombuffer | 3 elements | 228.0 | 80.0 | 2.85× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,550.0 | 3,700.0 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 4,100.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| shape | 3 elements | 197.5 | 69.0 | 2.86× faster |
| Output reuse: std | 512 × 3, float64 | 14,815.0 | 5,155.0 | 2.87× faster |
| logical xor | 1,024 elements | 855.3 | 297.6 | 2.87× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,250.0 | 2.88× faster |
| reshape | 3 elements | 540.5 | 187.0 | 2.89× faster |
| vstack | 3 elements | 1,385.5 | 479.0 | 2.89× faster |
| Array method: min | 3 elements | 417.4 | 144.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| Output reuse: logical not | 512 × 3, float64 | 960.0 | 330.0 | 2.91× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,125.0 | 730.0 | 2.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,150.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| count nonzero | 3 elements | 226.5 | 77.5 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| array equiv | 3 elements | 1,058.5 | 361.0 | 2.93× faster |
| 3D vector addition | pre-existing rows | 264.5 | 90.2 | 2.93× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 160.0 | 2.94× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 280.0 | 2.96× faster |
| nanmax | 1,024 elements, finite/NaN | 1,815.0 | 612.0 | 2.97× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 750.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,100.0 | 2.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,397.6 | 467.5 | 2.99× faster |
| normalize | 1,024 elements | 1,952.2 | 653.0 | 2.99× faster |
| eye | 2 × 2 | 757.0 | 253.0 | 2.99× faster |
| all | 1,024 elements | 1,369.1 | 457.5 | 2.99× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,890.0 | 4,975.0 | 2.99× faster |
| nanmin | 1,024 elements, finite/NaN | 1,833.5 | 611.5 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 800.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 900.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| full like | 1,024 elements | 885.0 | 295.0 | 3.00× faster |
| 3D vector subtraction | pre-existing rows | 280.0 | 93.3 | 3.00× faster |
| diagonal | 1 × 3 | 507.5 | 169.0 | 3.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 381.7 | 126.4 | 3.02× faster |
| eye | 32 × 32 | 1,072.0 | 354.5 | 3.02× faster |
| diagonal | 32 × 32 | 507.0 | 167.5 | 3.03× faster |
| diag | 3 elements | 789.0 | 260.5 | 3.03× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,095.0 | 4,980.0 | 3.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D vector addition | pre-existing rows | 269.9 | 88.6 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| intp | scalar 3 | 215.0 | 70.5 | 3.05× faster |
| stack | 1,024 elements | 1,821.1 | 596.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| fmin.different | 3 elements | 240.5 | 78.5 | 3.06× faster |
| intp | scalar 1,024 | 214.5 | 70.0 | 3.06× faster |
| int64 | scalar 1,024 | 213.0 | 69.5 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,700.0 | 550.0 | 3.09× faster |
| integer power | 1,024 elements, int64 | 1,479.1 | 478.4 | 3.09× faster |
| transpose | 16 × 64 | 328.5 | 106.0 | 3.10× faster |
| divmod | 3 elements | 541.1 | 174.4 | 3.10× faster |
| Arguments: interp period | 512 elements | 9,595.0 | 3,085.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,800.0 | 900.0 | 3.11× faster |
| integer operator.power | 1,024 elements, int64 | 1,505.5 | 483.8 | 3.11× faster |
| transpose | 1 × 3 | 330.5 | 106.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,900.0 | 3.12× faster |
| Array protocol: repr | 1,024 int64 elements | 17,737.0 | 5,679.9 | 3.12× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.8 | 85.1 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,800.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,250.0 | 5,200.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: clip | 8 × 3, float64 | 1,500.0 | 480.0 | 3.12× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 680.0 | 3.13× faster |
| int64 | scalar 3 | 219.5 | 70.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| take | 1,024 elements | 1,370.0 | 436.5 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 5,000.0 | 3.14× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,000.0 | 3.15× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,000.0 | 3.15× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 530.0 | 3.15× faster |
| random.randint | 1,024 elements | 9,182.5 | 2,913.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 14,915.0 | 4,710.0 | 3.17× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 300.0 | 3.17× faster |
| isneginf | 1,024 elements | 1,137.5 | 358.5 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,150.0 | 4,750.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| trace | 32 × 32 | 760.5 | 238.0 | 3.20× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.9 | 87.2 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,250.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,850.0 | 1,200.0 | 3.21× faster |
| sort | 3 elements, non-monotonic | 581.0 | 181.0 | 3.21× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,220.0 | 380.0 | 3.21× faster |
| random.rand | 3 elements | 403.0 | 125.5 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 155.0 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,300.0 | 3.23× faster |
| arange | 1,024 elements | 630.2 | 194.8 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 1,900.0 | 3.24× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,050.0 | 3.24× faster |
| Array protocol: iter | 3 int64 elements | 443.0 | 136.6 | 3.24× faster |
| flip | 3 elements | 362.0 | 111.5 | 3.25× faster |
| flip | 1,024 elements | 360.5 | 111.0 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 4,800.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| Output reuse: left shift | 8 × 3, int64 | 520.0 | 160.0 | 3.25× faster |
| count nonzero | 1,024 elements | 515.5 | 158.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 4,550.0 | 3.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 900.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,250.0 | 1,900.0 | 3.29× faster |
| positive | 1,024 elements | 600.8 | 182.4 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,000.0 | 3.30× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| array equal | 3 elements | 856.5 | 258.5 | 3.31× faster |
| Array method: sum | 1,024 elements | 582.6 | 175.7 | 3.32× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 250.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,050.0 | 3.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 360.0 | 3.33× faster |
| matmul | 3 elements | 450.3 | 135.0 | 3.34× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,205.0 | 660.0 | 3.34× faster |
| Array method: prod | 1,024 elements | 1,667.0 | 498.5 | 3.34× faster |
| 2D vector subtraction | pre-existing rows | 284.2 | 84.8 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| cumprod | 1,024 elements | 4,425.0 | 1,314.7 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 540.0 | 160.0 | 3.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 290.0 | 3.38× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 2,240.0 | 3.38× faster |
| trace | 1 × 3 | 763.5 | 225.5 | 3.39× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,095.0 | 2,095.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| integer mod | 1,024 elements, int64 | 1,620.0 | 475.9 | 3.40× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 2,040.0 | 3.41× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 560.0 | 3.41× faster |
| integer remainder | 1,024 elements, int64 | 1,618.3 | 474.2 | 3.41× faster |
| stack | 3 elements | 1,329.5 | 389.3 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 420.0 | 3.43× faster |
| linspace: dtype=float64 | 512 samples | 3,470.0 | 1,010.0 | 3.44× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,755.0 | 510.0 | 3.44× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,720.1 | 499.7 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 900.0 | 3.44× faster |
| argmax | 1,024 elements | 1,042.0 | 302.5 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| ix  | 1,024 elements | 1,659.4 | 480.9 | 3.45× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 535.0 | 155.0 | 3.45× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| Array method: any | 1,024 elements | 869.0 | 251.5 | 3.46× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 499.7 | 144.5 | 3.46× faster |
| ones like | 1,024 elements | 1,027.0 | 296.0 | 3.47× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| Output reuse: mean | 512 × 3, float64 | 5,935.0 | 1,700.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 800.0 | 3.50× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,585.0 | 1,590.0 | 3.51× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,260.0 | 640.0 | 3.53× faster |
| frombuffer.offset | 3 elements | 423.0 | 119.5 | 3.54× faster |
| mod | 1,024 elements | 4,973.5 | 1,404.0 | 3.54× faster |
| frombuffer.offset | 1,024 elements | 423.5 | 119.5 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 1,410.0 | 3.55× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,095.0 | 590.0 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 290.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 500.0 | 3.56× faster |
| log10 | 1,024 elements | 5,292.0 | 1,486.0 | 3.56× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 570.0 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 515.2 | 144.3 | 3.57× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 517.6 | 144.9 | 3.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 950.0 | 3.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,950.0 | 1,100.0 | 3.59× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 220.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,000.0 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 275.0 | 3.60× faster |
| remainder | 1,024 elements | 4,922.8 | 1,365.7 | 3.60× faster |
| integer operator.matmul | 3 elements, int64 | 453.9 | 125.8 | 3.61× faster |
| fliplr | 3 elements | 292.5 | 81.0 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,050.0 | 3.62× faster |
| 3D vector addition | indexed row, tuple as left operand | 523.5 | 144.6 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| broadcast arrays | 3 elements | 941.5 | 259.5 | 3.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,150.0 | 4,450.0 | 3.63× faster |
| fliplr | 1,024 elements | 294.0 | 81.0 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| squeeze | 1 × 3 | 251.5 | 69.0 | 3.64× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,775.0 | 1,310.0 | 3.65× faster |
| broadcast arrays | 1,024 elements | 946.0 | 259.5 | 3.65× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,060.0 | 290.0 | 3.66× faster |
| moveaxis | 16 × 64 | 2,029.0 | 554.5 | 3.66× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,670.0 | 1,275.0 | 3.66× faster |
| flatnonzero | 3 elements | 778.5 | 212.5 | 3.66× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.0 | 2,450.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| ix  | 3 elements | 1,678.5 | 456.2 | 3.68× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 526.9 | 142.9 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 509.7 | 138.2 | 3.69× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.0 | 137.6 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| diff | 1,024 elements | 1,623.5 | 437.5 | 3.71× faster |
| moveaxis | 1 × 3 | 2,054.0 | 553.5 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,750.0 | 3.71× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| vecdot | 3 elements | 413.5 | 111.0 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector addition | indexed row, tuple as right operand | 507.5 | 135.6 | 3.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 600.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| meshgrid | two 32-element vectors | 7,910.0 | 2,107.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 498.1 | 132.3 | 3.76× faster |
| fromiter | 1,024 elements | 13,496.5 | 3,582.5 | 3.77× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,550.0 | 2,000.0 | 3.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 230.0 | 3.78× faster |
| linalg.norm | 1,024 elements | 1,238.2 | 327.3 | 3.78× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,640.5 | 1,224.5 | 3.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,980.0 | 1,830.0 | 3.81× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 551.2 | 144.5 | 3.81× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.6 | 108.4 | 3.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,100.0 | 3.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 521.3 | 136.4 | 3.82× faster |
| ravel multi index | 3 elements | 623.0 | 163.0 | 3.82× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 450.0 | 3.82× faster |
| integer divide | 3 elements, int64 | 510.8 | 133.4 | 3.83× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,020.0 | 1,310.0 | 3.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 550.0 | 3.85× faster |
| where | 1,024 elements | 1,065.0 | 275.7 | 3.86× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,300.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| linspace: retstep=True | 512 samples | 3,260.0 | 840.0 | 3.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 900.0 | 3.89× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 516.8 | 132.7 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 190.0 | 3.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,100.0 | 3.91× faster |
| deg2rad | 1,024 elements | 1,199.0 | 306.5 | 3.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,200.0 | 3.92× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 160.0 | 3.94× faster |
| linspace: dtype=int64 | 512 samples | 4,220.0 | 1,070.0 | 3.94× faster |
| linspace: dtype=bool | 512 samples | 3,830.0 | 970.0 | 3.95× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.8 | 109.6 | 3.95× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 200.0 | 3.95× faster |
| identity | 32 × 32 | 1,512.0 | 381.0 | 3.97× faster |
| Array method: sum | 3 elements | 418.9 | 105.2 | 3.98× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,130.0 | 3,045.0 | 3.98× faster |
| broadcast shapes | 3 elements | 919.0 | 230.0 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 545.4 | 136.4 | 4.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 600.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,480.0 | 370.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 900.0 | 4.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 1,300.0 | 4.00× faster |
| diff | 3 elements | 1,420.5 | 355.0 | 4.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 445.8 | 111.4 | 4.00× faster |
| where | 3 elements | 503.2 | 125.5 | 4.01× faster |
| radians | 1,024 elements | 1,179.7 | 293.4 | 4.02× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 449.3 | 111.6 | 4.03× faster |
| 2D vector addition | existing row, tuple as left operand | 426.3 | 105.8 | 4.03× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,420.0 | 3,575.0 | 4.03× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 552.1 | 136.7 | 4.04× faster |
| broadcast shapes | 1,024 elements | 915.5 | 226.5 | 4.04× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 430.0 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 555.9 | 137.0 | 4.06× faster |
| 3D vector subtraction | existing row, tuple as left operand | 441.2 | 108.3 | 4.07× faster |
| matmul | 1,024 elements | 884.9 | 217.2 | 4.07× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 422.5 | 103.7 | 4.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| Output reuse: var | 512 × 3, float64 | 14,250.0 | 3,495.0 | 4.08× faster |
| squared distance | 1,024 elements | 1,335.4 | 326.9 | 4.09× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,315.0 | 1,300.0 | 4.09× faster |
| isposinf | 1,024 elements | 1,389.5 | 339.0 | 4.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 950.0 | 4.11× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 557.8 | 135.8 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,650.0 | 400.0 | 4.12× faster |
| 3D vector addition | existing row, tuple as left operand | 441.9 | 107.1 | 4.13× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,445.0 | 350.0 | 4.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,740.0 | 3,550.0 | 4.15× faster |
| integer true divide | 3 elements, int64 | 527.9 | 127.1 | 4.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,300.0 | 4.15× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 437.1 | 105.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,565.0 | 7,335.0 | 4.17× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,635.0 | 870.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,800.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,760.0 | 660.0 | 4.18× faster |
| integer operator.true divide | 3 elements, int64 | 538.5 | 128.6 | 4.19× faster |
| rollaxis | 16 × 64 | 513.0 | 122.5 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 451.4 | 107.7 | 4.19× faster |
| Array protocol: iter | 1,024 int64 elements | 21,649.0 | 5,163.5 | 4.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 500.0 | 4.20× faster |
| hstack | 1,024 elements | 1,433.8 | 341.3 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,260.0 | 6,965.0 | 4.20× faster |
| integer true divide | 1,024 elements, int64 | 1,194.3 | 284.2 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,800.0 | 4.21× faster |
| 2D vector subtraction | existing row, tuple as left operand | 446.0 | 105.8 | 4.22× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,236.6 | 292.6 | 4.23× faster |
| Output reuse: amax | 512 × 3, float64 | 8,494.9 | 2,010.0 | 4.23× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,980.0 | 940.0 | 4.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,440.0 | 340.0 | 4.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,415.0 | 570.0 | 4.24× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,365.0 | 1,030.0 | 4.24× faster |
| repeat | 1,024 elements | 1,891.5 | 446.0 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as right operand | 451.7 | 106.4 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 2,850.0 | 4.25× faster |
| Array method: all | 3 elements | 660.3 | 155.5 | 4.25× faster |
| rad2deg | 1,024 elements | 1,184.5 | 278.8 | 4.25× faster |
| rollaxis | 1 × 3 | 520.5 | 122.5 | 4.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 800.0 | 4.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,800.0 | 4.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,400.0 | 4.25× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 454.6 | 106.8 | 4.26× faster |
| degrees | 1,024 elements | 1,195.6 | 280.6 | 4.26× faster |
| 2D vector addition | existing row, tuple as right operand | 450.7 | 105.7 | 4.26× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,394.0 | 5,014.4 | 4.27× faster |
| 2D vector subtraction | existing row, tuple as right operand | 451.1 | 105.5 | 4.28× faster |
| identity | 2 × 2 | 1,191.5 | 278.5 | 4.28× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,670.0 | 390.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| take | 3 elements | 707.5 | 164.5 | 4.30× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 2,200.0 | 4.32× faster |
| Arguments: var correction | 512 × 3, float64 | 14,520.0 | 3,360.0 | 4.32× faster |
| 3D vector addition | existing row, tuple as right operand | 463.0 | 107.1 | 4.32× faster |
| indices | 32 × 32 | 2,335.0 | 540.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| unique: return index | 512 elements | 9,015.0 | 2,080.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 550.0 | 4.36× faster |
| zeros like: dtype=bool | 8 elements | 830.0 | 190.0 | 4.37× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,270.0 | 290.0 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,750.0 | 6,280.0 | 4.42× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 190.0 | 4.42× faster |
| cumsum | 1,024 elements | 4,462.5 | 1,008.5 | 4.42× faster |
| operator.matmul | 3 elements | 437.0 | 98.5 | 4.44× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,020.0 | 680.0 | 4.44× faster |
| expand dims | 3 elements | 1,192.0 | 268.0 | 4.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,800.0 | 1,300.0 | 4.46× faster |
| expand dims | 1,024 elements | 1,195.5 | 267.0 | 4.48× faster |
| 2D vector cross product | pre-existing rows | 333.1 | 73.8 | 4.51× faster |
| Output reuse: prod | 512 × 3, float64 | 4,295.0 | 950.0 | 4.52× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.0 | 535.0 | 4.52× faster |
| zeros like: dtype=float | 8 elements | 815.0 | 180.0 | 4.53× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,780.0 | 390.0 | 4.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,085.0 | 5,905.0 | 4.59× faster |
| integer divide | 1,024 elements, int64 | 1,289.6 | 280.7 | 4.59× faster |
| linspace: endpoint=False | 512 samples | 3,035.0 | 660.0 | 4.60× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,740.0 | 1,030.0 | 4.60× faster |
| clip | 1,024 elements | 1,632.7 | 354.7 | 4.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: stack | 512 × 3, float64 | 5,000.0 | 1,080.0 | 4.63× faster |
| broadcast to | 3 elements | 1,621.5 | 349.0 | 4.65× faster |
| around | 1,024 elements | 914.0 | 196.5 | 4.65× faster |
| full like | 3 elements | 626.0 | 134.5 | 4.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 1,200.0 | 4.67× faster |
| broadcast to | 1,024 elements | 1,620.5 | 347.0 | 4.67× faster |
| vecdot | 1,024 elements | 852.5 | 182.0 | 4.68× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 190.0 | 4.68× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,185.0 | 890.0 | 4.70× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 410.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 520.0 | 4.73× faster |
| Output reuse: take | 512 × 3, float64 | 2,130.0 | 450.0 | 4.73× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 800.0 | 4.75× faster |
| ptp | 1,024 elements | 1,761.0 | 370.5 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,950.0 | 2,300.0 | 4.76× faster |
| hypot | 1,024 elements | 4,368.1 | 917.5 | 4.76× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 380.0 | 4.76× faster |
| array split | 1,024 elements | 4,426.0 | 926.0 | 4.78× faster |
| operator.matmul | 1,024 elements | 865.5 | 181.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| repeat | 3 elements | 642.0 | 134.0 | 4.79× faster |
| argwhere | 1,024 elements | 3,695.0 | 770.2 | 4.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 1,500.0 | 4.80× faster |
| dot | 1,024 elements | 795.0 | 164.5 | 4.83× faster |
| interp | 1,024 elements | 3,347.0 | 689.0 | 4.86× faster |
| 2D vector dot product | pre-existing rows | 353.9 | 72.8 | 4.86× faster |
| distance | 1,024 elements | 1,724.1 | 354.5 | 4.86× faster |
| meshgrid | two 3-element vectors | 7,261.5 | 1,493.0 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 800.0 | 4.88× faster |
| full | 3 elements | 497.5 | 101.0 | 4.93× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 160.0 | 4.94× faster |
| split | 1,024 elements | 4,903.0 | 990.0 | 4.95× faster |
| prod | 1,024 elements | 2,301.5 | 464.5 | 4.95× faster |
| array split | 3 elements | 3,847.5 | 774.5 | 4.97× faster |
| interp | 3 elements | 554.5 | 111.5 | 4.97× faster |
| round | 1,024 elements | 854.0 | 171.6 | 4.98× faster |
| interp.unordered | 3 elements | 568.0 | 114.0 | 4.98× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,557.0 | 312.0 | 4.99× faster |
| dot | 3 elements | 364.8 | 73.0 | 5.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 2,000.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,560.0 | 310.0 | 5.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 2,300.0 | 5.04× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,945.0 | 980.0 | 5.05× faster |
| 3D vector dot product | pre-existing rows | 374.8 | 73.7 | 5.09× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,445.0 | 480.0 | 5.09× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 200.0 | 5.10× faster |
| inner | 3 elements | 461.0 | 90.0 | 5.12× faster |
| zeros like: dtype=int | 512 elements | 1,025.0 | 200.0 | 5.12× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,745.0 | 340.0 | 5.13× faster |
| split | 3 elements | 4,431.0 | 862.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 1,900.0 | 5.16× faster |
| array | 1,024 elements | 18,489.0 | 3,577.3 | 5.17× faster |
| inner | 1,024 elements | 923.5 | 178.5 | 5.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,485.0 | 480.0 | 5.18× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 2,450.0 | 5.18× faster |
| Array method: mean | 1,024 elements | 1,569.0 | 302.0 | 5.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 500.0 | 5.20× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 1,900.0 | 5.21× faster |
| amax | 1,024 elements | 997.1 | 190.9 | 5.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 200.0 | 5.25× faster |
| linalg.det | 32 × 32 | 6,554.8 | 1,246.9 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 1,710.0 | 5.27× faster |
| squared length | 1,024 elements | 822.3 | 155.8 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 295.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 800.0 | 5.38× faster |
| determinant | 32 × 32 | 6,640.6 | 1,235.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,030.0 | 190.0 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,770.0 | 325.0 | 5.45× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,960.0 | 540.0 | 5.48× faster |
| amin | 1,024 elements | 1,078.3 | 196.7 | 5.48× faster |
| nonzero | 1,024 elements | 2,314.5 | 421.5 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,860.0 | 700.0 | 5.51× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 190.0 | 5.53× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,270.0 | 590.0 | 5.54× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,840.0 | 330.0 | 5.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 1,700.0 | 5.59× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,050.0 | 1,260.0 | 5.60× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,905.0 | 340.0 | 5.60× faster |
| 2D vector squared length | pre-existing rows | 385.3 | 68.7 | 5.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 800.0 | 5.62× faster |
| squared length | 3 elements | 411.5 | 73.1 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 550.0 | 5.64× faster |
| flatnonzero | 1,024 elements | 2,734.5 | 484.5 | 5.64× faster |
| bincount | 1,024 elements | 1,282.0 | 225.0 | 5.70× faster |
| 3D vector squared length | pre-existing rows | 396.8 | 69.5 | 5.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 700.0 | 5.71× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,700.0 | 470.0 | 5.74× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,700.0 | 470.0 | 5.74× faster |
| Output reuse: sum | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,174.5 | 203.9 | 5.76× faster |
| Array method: mean | 3 elements | 1,377.5 | 238.5 | 5.78× faster |
| Output reuse: prod | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| argmin | 1,024 elements | 1,050.0 | 180.5 | 5.82× faster |
| ravel multi index | 1,024 elements | 3,731.0 | 635.5 | 5.87× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,680.0 | 3,010.0 | 5.87× faster |
| isclose | 1,024 elements | 10,308.5 | 1,753.5 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 180.0 | 5.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,900.0 | 1,170.0 | 5.90× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 230.0 | 5.91× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.0 | 210.0 | 5.95× faster |
| Output reuse: isneginf | 8 × 3, float64 | 895.0 | 150.0 | 5.97× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,000.0 | 6.00× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.0 | 870.0 | 6.00× faster |
| Output reuse: amax | 8 × 3, float64 | 1,440.0 | 240.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,415.0 | 6.00× faster |
| Arguments: unique options | 512 elements | 16,605.0 | 2,760.0 | 6.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,295.0 | 1,710.0 | 6.02× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,908.5 | 1,145.5 | 6.03× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,095.0 | 1,670.0 | 6.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,040.0 | 1,650.0 | 6.08× faster |
| Output reuse: amin | 8 × 3, float64 | 1,465.0 | 240.0 | 6.10× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,600.0 | 1,900.0 | 6.11× faster |
| zeros like | 1,024 elements | 911.7 | 149.1 | 6.11× faster |
| hstack | 3 elements | 949.4 | 155.2 | 6.12× faster |
| diagflat | 32 elements | 2,591.0 | 421.5 | 6.15× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,900.0 | 6.16× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,330.0 | 1,190.0 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 180.0 | 6.17× faster |
| Output reuse: all | 8 × 3, float64 | 1,360.0 | 220.0 | 6.18× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,000.0 | 6.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 460.0 | 6.22× faster |
| ones | 3 elements | 543.1 | 86.7 | 6.26× faster |
| around | 3 elements | 738.0 | 117.0 | 6.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| Output reuse: any | 8 × 3, float64 | 1,395.0 | 220.0 | 6.34× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,045.0 | 480.0 | 6.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 2,000.0 | 6.40× faster |
| argmax | 3 elements | 752.0 | 117.5 | 6.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 700.0 | 6.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 420.0 | 6.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 600.0 | 6.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 600.0 | 6.50× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,755.0 | 420.0 | 6.56× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| argmin | 3 elements | 764.0 | 116.0 | 6.59× faster |
| unique: return index | 8 elements | 2,930.0 | 440.0 | 6.66× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 600.0 | 6.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 600.0 | 6.67× faster |
| random.uniform | 3 elements | 1,102.5 | 165.0 | 6.68× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,450.1 | 2,310.0 | 6.69× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,935.0 | 1,175.0 | 6.75× faster |
| sum | 1,024 elements | 1,175.2 | 173.9 | 6.76× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,850.0 | 1,900.0 | 6.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| linspace | 1,024 elements | 3,194.3 | 467.5 | 6.83× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 1,800.0 | 6.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,850.0 | 1,000.0 | 6.85× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,790.0 | 260.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| argsort | 3 elements, non-monotonic | 884.5 | 127.0 | 6.96× faster |
| allclose | 1,024 elements | 11,501.5 | 1,639.5 | 7.02× faster |
| linspace: dtype=int64 | 8 samples | 3,450.0 | 490.0 | 7.04× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 180.0 | 7.11× faster |
| searchsorted | 3 elements | 655.5 | 92.0 | 7.12× faster |
| ones like | 3 elements | 794.5 | 111.0 | 7.16× faster |
| linspace: dtype=float64 | 8 samples | 3,020.0 | 420.0 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| outer | 3 elements | 1,089.0 | 150.5 | 7.24× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,305.0 | 180.0 | 7.25× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 155.0 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.0 | 1,000.0 | 7.35× faster |
| round | 3 elements | 685.9 | 92.8 | 7.39× faster |
| linspace: retstep=True | 8 samples | 2,810.0 | 380.0 | 7.39× faster |
| tile | 1,024 elements | 2,289.0 | 309.0 | 7.41× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,539.9 | 3,845.0 | 7.42× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 330.0 | 7.42× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,600.0 | 7.44× faster |
| linspace: dtype=bool | 8 samples | 3,280.0 | 440.0 | 7.45× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,870.0 | 250.0 | 7.48× faster |
| diagflat | 3 elements | 2,366.5 | 315.0 | 7.51× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,310.0 | 3,635.0 | 7.51× faster |
| ptp | 3 elements | 1,454.0 | 193.0 | 7.53× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,520.0 | 3,630.0 | 7.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,850.0 | 240.0 | 7.71× faster |
| zeros like | 3 elements | 710.3 | 91.8 | 7.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,490.0 | 3,420.0 | 7.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,530.0 | 3,400.0 | 7.80× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,681.5 | 215.0 | 7.82× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,120.0 | 3,460.0 | 7.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 800.0 | 7.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,680.0 | 3,640.0 | 7.88× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,730.5 | 219.0 | 7.90× faster |
| prod | 3 elements | 1,005.0 | 126.5 | 7.94× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,340.0 | 420.0 | 7.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| interp.unordered | 1,024 elements | 42,042.5 | 5,204.5 | 8.08× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,680.0 | 3,420.0 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| amax | 3 elements | 901.1 | 110.9 | 8.13× faster |
| any | 3 elements | 1,258.0 | 154.0 | 8.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 170.0 | 8.18× faster |
| Arguments: interp period | 8 elements | 5,830.0 | 700.0 | 8.33× faster |
| isneginf | 3 elements | 875.5 | 105.0 | 8.34× faster |
| sum | 3 elements | 940.5 | 112.3 | 8.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,200.0 | 500.0 | 8.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,200.0 | 1,650.0 | 8.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| cumsum | 3 elements | 1,096.0 | 126.5 | 8.66× faster |
| mean | 1,024 elements | 1,952.0 | 225.0 | 8.68× faster |
| any | 1,024 elements | 1,408.0 | 162.0 | 8.69× faster |
| amin | 3 elements | 909.7 | 104.6 | 8.70× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| 2D vector squared distance | pre-existing rows | 643.7 | 73.6 | 8.75× faster |
| squared distance | 3 elements | 671.3 | 76.1 | 8.82× faster |
| cumprod | 3 elements | 1,001.9 | 112.7 | 8.89× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,960.0 | 220.0 | 8.91× faster |
| 3D vector squared distance | pre-existing rows | 648.6 | 72.4 | 8.96× faster |
| indices | 2 × 2 | 1,721.5 | 191.5 | 8.99× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| clip | 3 elements | 1,315.1 | 144.8 | 9.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| std | 1,024 elements | 5,975.0 | 653.0 | 9.15× faster |
| var | 1,024 elements | 5,651.0 | 614.5 | 9.20× faster |
| 3D vector length (norm) | pre-existing rows | 741.4 | 79.7 | 9.30× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,975.0 | 210.0 | 9.40× faster |
| 2D vector length (norm) | pre-existing rows | 782.5 | 83.0 | 9.43× faster |
| linalg.norm | 3 elements | 782.7 | 82.9 | 9.44× faster |
| cross | 1,024 × 3 | 17,016.0 | 1,801.3 | 9.45× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 190.0 | 9.53× faster |
| interp.periodic | 3 elements | 5,598.0 | 585.5 | 9.56× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 510.0 | 9.59× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,760.0 | 180.0 | 9.78× faster |
| 2D vector distance | pre-existing rows | 1,022.7 | 103.1 | 9.92× faster |
| fabs | 1,024 elements | 2,145.0 | 215.0 | 9.98× faster |
| roll | 1,024 elements | 4,695.0 | 470.5 | 9.98× faster |
| sin | 1,024 elements | 3,926.2 | 393.4 | 9.98× faster |
| isposinf | 3 elements | 1,074.0 | 107.5 | 9.99× faster |
| 3D vector distance | pre-existing rows | 1,016.5 | 101.4 | 10.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| distance | 3 elements | 1,052.4 | 102.3 | 10.29× faster |
| all | 3 elements | 1,138.9 | 110.7 | 10.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| Output reuse: mean | 8 × 3, float64 | 2,490.0 | 240.0 | 10.38× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,250.0 | 600.0 | 10.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: all | 512 × 3, float64 | 5,030.0 | 470.0 | 10.70× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,562.0 | 1,821.5 | 10.74× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,936.5 | 537.5 | 11.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,954.9 | 810.0 | 11.06× faster |
| cos | 1,024 elements | 4,393.8 | 395.1 | 11.12× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,005.0 | 180.0 | 11.14× faster |
| tan | 1,024 elements | 4,629.2 | 410.6 | 11.27× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,779.5 | 1,665.5 | 11.28× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 270.0 | 11.41× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| mean | 3 elements | 1,808.0 | 157.0 | 11.52× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 600.0 | 11.58× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,890.0 | 1,110.0 | 11.61× faster |
| normalize | 3 elements | 1,159.2 | 96.0 | 12.07× faster |
| nansum | 1,024 elements, finite/NaN | 4,590.5 | 375.5 | 12.23× faster |
| Output reuse: std | 8 × 3, float64 | 5,890.0 | 470.0 | 12.53× faster |
| 3D vector normalization | pre-existing rows | 1,159.6 | 92.3 | 12.56× faster |
| linalg.det | 3 × 3 | 1,540.8 | 122.0 | 12.63× faster |
| Output reuse: var | 8 × 3, float64 | 5,625.0 | 445.0 | 12.64× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,920.0 | 230.0 | 12.70× faster |
| 2D vector normalization | pre-existing rows | 1,168.1 | 90.2 | 12.95× faster |
| determinant | 3 × 3 | 1,606.1 | 123.0 | 13.06× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,870.0 | 2,265.0 | 13.19× faster |
| argwhere | 3 elements | 1,527.6 | 115.4 | 13.24× faster |
| linspace | 3 elements | 2,458.3 | 181.2 | 13.57× faster |
| unique: return counts | 8 elements | 5,290.0 | 385.0 | 13.74× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,260.0 | 2,090.0 | 14.00× faster |
| Arguments: unique equal nan | 8 elements | 4,985.0 | 355.0 | 14.04× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,930.0 | 560.0 | 14.16× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,180.0 | 2,200.0 | 14.17× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,060.0 | 2,050.0 | 14.18× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,405.0 | 2,260.0 | 14.34× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,875.0 | 1,900.0 | 14.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,720.0 | 1,950.0 | 14.73× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,840.0 | 1,890.0 | 14.73× faster |
| roll | 3 elements | 4,495.0 | 303.5 | 14.81× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,660.0 | 510.0 | 15.02× faster |
| tile | 3 elements | 1,962.0 | 128.5 | 15.27× faster |
| Arguments: var correction | 8 × 3, float64 | 5,425.0 | 355.0 | 15.28× faster |
| Array protocol: contains | 3 int64 elements | 1,046.9 | 68.1 | 15.37× faster |
| random.randint | 3 elements | 3,265.5 | 211.5 | 15.44× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,280.0 | 600.0 | 15.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,725.0 | 370.0 | 15.47× faster |
| nanmax | 3 elements, finite/NaN | 1,723.5 | 107.5 | 16.03× faster |
| nanmin | 3 elements, finite/NaN | 1,738.5 | 106.0 | 16.40× faster |
| Arguments: unique options | 8 elements | 8,820.0 | 530.0 | 16.64× faster |
| Arguments: std correction | 8 × 3, float64 | 5,675.0 | 340.0 | 16.69× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,040.0 | 360.0 | 16.78× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,725.0 | 330.0 | 17.35× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,410.0 | 310.0 | 17.45× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,095.0 | 1,530.0 | 17.71× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,085.0 | 1,510.0 | 17.94× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,200.0 | 870.0 | 18.62× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,595.0 | 1,390.0 | 19.13× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,405.0 | 1,380.0 | 19.13× faster |
| unique | 1,024 elements | 8,249.6 | 426.9 | 19.32× faster |
| nansum | 3 elements, finite/NaN | 2,491.5 | 114.0 | 21.86× faster |
| unique | 3 elements | 4,800.0 | 197.2 | 24.34× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,885.0 | 620.0 | 32.07× faster |
| unique: axis=0, return counts | 512 × 2 | 143,605.0 | 4,475.0 | 32.09× faster |
| unique: axis=0, return index | 8 × 2 | 16,880.0 | 510.0 | 33.10× faster |
| std | 3 elements | 5,158.0 | 153.5 | 33.60× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,054.9 | 4,570.0 | 34.37× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,465.0 | 660.0 | 35.55× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,420.1 | 5,390.0 | 35.88× faster |
| unique: axis=0, return index | 512 × 2 | 148,809.9 | 4,050.0 | 36.74× faster |
| unique: axis=0, return counts | 8 × 2 | 19,040.0 | 510.0 | 37.33× faster |
| isclose | 3 elements | 9,533.5 | 248.5 | 38.36× faster |
| var | 3 elements | 4,800.0 | 114.0 | 42.11× faster |
| allclose | 3 elements | 9,552.0 | 143.0 | 66.80× faster |
| cross | 3 elements | 11,133.5 | 96.3 | 115.61× faster |
| 3D vector cross product | pre-existing rows | 11,009.0 | 91.6 | 120.19× faster |
| Array protocol: repr | 3 int64 elements | 12,976.5 | 107.0 | 121.28× faster |
| coplanar | 4 points | 14,232.0 | 54.0 | 263.56× faster |
| coplanar | 1,024 points | 725,986.0 | 1,033.5 | 702.45× faster |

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
