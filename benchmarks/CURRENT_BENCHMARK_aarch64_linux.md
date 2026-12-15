# nvarray full benchmark (aarch64, linux)

**2026-12-15 16:54 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.25× faster** · Average nvarray vs NumPy: **3.87× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 65.0 | 69.0 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 69.5 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 55.7 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 69.5 | 1.03× slower |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 70,878.5 | 70,604.5 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 56.4 | 54.8 | 1.03× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 135.0 | 1.04× faster |
| Array method: tolist | 3 elements | 128.4 | 123.7 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,436.0 | 15,761.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 213.5 | 204.0 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,150.5 | 81,091.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 96.7 | 88.4 | 1.09× faster |
| Array method: transpose | 1,024 elements | 182.0 | 165.5 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,271.3 | 1,155.3 | 1.10× faster |
| Array method: transpose | 3 elements | 190.5 | 173.0 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 269.2 | 238.9 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.0 | 204.5 | 1.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,125.0 | 11,465.0 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,870.0 | 64,246.0 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,017.5 | 50,444.5 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,409.5 | 1,221.1 | 1.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,105.0 | 11,345.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,380.0 | 11,250.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.0 | 121.0 | 1.19× faster |
| interp | 1,024 elements | 3,280.0 | 2,753.0 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 840.0 | 705.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,500.0 | 1.20× faster |
| fromiter | 1,024 elements | 13,456.0 | 11,104.5 | 1.21× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| Array method: prod | 1,024 elements | 1,751.5 | 1,434.5 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 8,100.0 | 1.26× faster |
| Arguments: astype copy | 512 × 3, float64 | 165.0 | 130.0 | 1.27× faster |
| zeros | 1,024 elements | 203.7 | 160.4 | 1.27× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 2,600.0 | 1.29× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,656.3 | 1,284.9 | 1.29× faster |
| Output reuse: sign | 512 × 3, float64 | 1,020.0 | 790.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| maximum | 1,024 elements | 427.0 | 329.6 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,150.0 | 1.30× faster |
| squeeze | 1 × 3 | 228.5 | 175.0 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 7,600.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 176.6 | 134.2 | 1.32× faster |
| integer mod | 1,024 elements, int64 | 1,622.5 | 1,230.3 | 1.32× faster |
| integer remainder | 1,024 elements, int64 | 1,618.9 | 1,223.9 | 1.32× faster |
| arange | 1,024 elements | 621.7 | 468.7 | 1.33× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 985.0 | 740.0 | 1.33× faster |
| concatenate | 3 elements | 379.5 | 285.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,349.0 | 1,011.4 | 1.33× faster |
| multiply | 1,024 elements | 428.3 | 320.6 | 1.34× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 740.0 | 1.34× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 350.0 | 1.34× faster |
| Array method: ravel | 3 elements | 113.9 | 84.3 | 1.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| sqrt | 1,024 elements | 605.1 | 445.5 | 1.36× faster |
| unique | 1,024 elements | 8,177.7 | 6,020.1 | 1.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,200.0 | 1.36× faster |
| sign | 1,024 elements | 698.9 | 512.2 | 1.36× faster |
| Array method: ravel | 1,024 elements | 119.7 | 87.7 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,050.0 | 1.37× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 950.0 | 1.37× faster |
| flip | 1,024 elements | 342.5 | 250.0 | 1.37× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 350.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,900.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 6,800.0 | 1.38× faster |
| flip | 3 elements | 341.5 | 247.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| divide | 1,024 elements | 473.6 | 341.2 | 1.39× faster |
| hypot | 1,024 elements | 4,331.2 | 3,115.9 | 1.39× faster |
| atleast 1d | 1,024 elements | 202.0 | 145.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,415.0 | 5,255.0 | 1.41× faster |
| sqrt out | 512 elements | 480.0 | 340.0 | 1.41× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| atleast 1d | 3 elements | 207.0 | 146.0 | 1.42× faster |
| count nonzero | 1,024 elements | 541.5 | 381.0 | 1.42× faster |
| true divide | 1,024 elements | 457.7 | 321.8 | 1.42× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 4,845.0 | 1.43× faster |
| add | 1,024 elements | 440.5 | 306.8 | 1.44× faster |
| operator.floordiv | 1,024 elements | 1,223.0 | 851.4 | 1.44× faster |
| Array method: reshape | 3 elements | 168.3 | 117.1 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| subtract | 1,024 elements | 436.6 | 303.7 | 1.44× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,835.0 | 4,055.0 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,630.0 | 1.44× faster |
| concatenate | 1,024 elements | 689.0 | 478.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| power | 1,024 elements | 6,895.6 | 4,754.8 | 1.45× faster |
| random.seed | seed value | 1,380.5 | 951.5 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,189.9 | 820.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 550.0 | 1.45× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| divmod | 1,024 elements | 5,187.9 | 3,550.1 | 1.46× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,600.0 | 1.46× faster |
| arctan | 1,024 elements | 3,389.5 | 2,315.0 | 1.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| logical xor | 1,024 elements | 857.1 | 583.3 | 1.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 575.0 | 390.0 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,300.0 | 1.48× faster |
| var | 3 elements | 5,100.0 | 3,445.5 | 1.48× faster |
| Array method: astype | 1,024 elements | 436.7 | 295.0 | 1.48× faster |
| random.rand | 1,024 elements | 3,700.5 | 2,497.5 | 1.48× faster |
| nvarray | 3 elements | 129.8 | 87.5 | 1.48× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,260.0 | 1.48× faster |
| empty | 1,024 elements | 150.5 | 101.4 | 1.48× faster |
| var | 1,024 elements | 5,924.5 | 3,983.0 | 1.49× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 470.0 | 1.49× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 470.0 | 1.49× faster |
| minimum | 1,024 elements | 463.2 | 310.5 | 1.49× faster |
| isinf | 1,024 elements | 365.0 | 244.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 560.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,265.0 | 3,510.0 | 1.50× faster |
| isnan | 1,024 elements | 367.0 | 244.5 | 1.50× faster |
| float64 | scalar 3 | 129.5 | 86.0 | 1.51× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,250.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,250.0 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 425.0 | 280.0 | 1.52× faster |
| indices | 32 × 32 | 2,453.0 | 1,611.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,850.0 | 3,830.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| Arguments: fromiter count | 8 Python integers | 550.0 | 360.0 | 1.53× faster |
| operator.divmod | 1,024 elements | 1,911.0 | 1,247.8 | 1.53× faster |
| empty | 3 elements | 124.8 | 81.4 | 1.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,900.0 | 1,890.0 | 1.53× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 1,898.0 | 1,234.7 | 1.54× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,773.0 | 1,802.1 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 403.9 | 261.9 | 1.54× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 790.0 | 1.54× faster |
| nvarray | 1,024 elements | 210.8 | 136.5 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.0 | 550.0 | 1.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 510.0 | 1.55× faster |
| zeros | 3 elements | 129.5 | 83.4 | 1.55× faster |
| iterable | 3 elements | 109.5 | 70.5 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,260.0 | 810.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,720.0 | 1.56× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 250.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,260.0 | 1,445.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,300.0 | 1.57× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| frombuffer.writable | 3 elements | 187.5 | 119.0 | 1.58× faster |
| bincount | 1,024 elements | 1,333.0 | 845.0 | 1.58× faster |
| frombuffer.writable | 1,024 elements | 187.0 | 118.5 | 1.58× faster |
| where(condition): 1d | 8 elements | 300.0 | 190.0 | 1.58× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 570.0 | 1.58× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 215.0 | 1.58× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 430.0 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,440.0 | 4,700.0 | 1.58× faster |
| remainder | 1,024 elements | 4,881.9 | 3,080.4 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 423.4 | 267.0 | 1.59× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,800.0 | 1.59× faster |
| Output reuse: arctan | 8 × 3, float64 | 365.0 | 230.0 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 417.7 | 263.2 | 1.59× faster |
| round.decimals | 1,024 elements | 2,142.5 | 1,349.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 400.2 | 251.7 | 1.59× faster |
| integer less | 1,024 elements, int64 | 399.8 | 251.3 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 7,600.0 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| iterable | 1,024 elements | 111.5 | 70.0 | 1.59× faster |
| fmin | 1,024 elements | 448.5 | 281.5 | 1.59× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,840.0 | 2,410.0 | 1.59× faster |
| bincount | 3 elements | 262.5 | 164.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| around.decimals | 1,024 elements | 2,312.0 | 1,436.5 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,050.0 | 1.61× faster |
| greater equal | 1,024 elements | 400.5 | 248.7 | 1.61× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,510.0 | 4,660.0 | 1.61× faster |
| float64 | scalar 1,024 | 129.0 | 80.0 | 1.61× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,550.0 | 2,200.0 | 1.61× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,600.0 | 1.61× faster |
| less | 1,024 elements | 402.8 | 249.4 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 810.0 | 1.62× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,550.0 | 5,900.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,800.0 | 1.62× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,800.0 | 1.62× faster |
| Output reuse: isfinite | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 580.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,836.9 | 2,980.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 437.6 | 269.2 | 1.63× faster |
| vecdot | 1,024 elements | 895.0 | 550.5 | 1.63× faster |
| greater | 1,024 elements | 406.9 | 250.2 | 1.63× faster |
| integer operator.less | 1,024 elements, int64 | 437.8 | 269.0 | 1.63× faster |
| fromiter | 3 elements | 434.5 | 266.5 | 1.63× faster |
| Output reuse: arcsin | 8 × 3, float64 | 375.0 | 230.0 | 1.63× faster |
| trunc | 1,024 elements | 383.5 | 235.0 | 1.63× faster |
| atleast 2d | 3 elements | 377.0 | 231.0 | 1.63× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 580.0 | 1.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: subtract | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| equal | 1,024 elements | 428.8 | 260.4 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 540.0 | 1.65× faster |
| Array method: all | 1,024 elements | 780.2 | 473.3 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| Output reuse: log | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,245.0 | 750.0 | 1.66× faster |
| Array method: copy | 1,024 elements | 339.3 | 204.3 | 1.66× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 7,100.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 360.0 | 1.67× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,735.0 | 4,640.0 | 1.67× faster |
| power | 3 elements | 256.4 | 153.6 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 420.9 | 252.1 | 1.67× faster |
| mod | 1,024 elements | 4,903.7 | 2,936.0 | 1.67× faster |
| deg2rad | 3 elements | 213.3 | 127.7 | 1.67× faster |
| add | 3 elements | 243.5 | 145.6 | 1.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,500.0 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 439.8 | 262.9 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 2,610.4 | 1,559.6 | 1.67× faster |
| log1p | 1,024 elements | 4,971.0 | 2,967.0 | 1.68× faster |
| radians | 3 elements | 213.5 | 127.4 | 1.68× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 530.0 | 1.68× faster |
| fmin.different | 1,024 elements | 416.0 | 247.5 | 1.68× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,600.0 | 1.68× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,600.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| degrees | 3 elements | 215.0 | 127.8 | 1.68× faster |
| less equal | 1,024 elements | 426.5 | 253.3 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,400.0 | 1.69× faster |
| right shift | 1,024 elements | 538.1 | 319.3 | 1.69× faster |
| arcsinh | 1,024 elements | 7,428.0 | 4,407.0 | 1.69× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,930.0 | 4,110.0 | 1.69× faster |
| multiply | 3 elements | 242.7 | 143.9 | 1.69× faster |
| square | 3 elements | 234.5 | 139.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 290.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| fmax | 1,024 elements | 471.5 | 278.5 | 1.69× faster |
| pow | 3 elements | 279.5 | 165.0 | 1.69× faster |
| bitwise xor | 1,024 elements | 478.5 | 282.3 | 1.70× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 3,280.0 | 1.70× faster |
| Array method: copy | 3 elements | 178.0 | 105.0 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,560.0 | 920.0 | 1.70× faster |
| rad2deg | 3 elements | 216.2 | 127.5 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,580.0 | 3,280.0 | 1.70× faster |
| integer subtract | 1,024 elements, int64 | 469.3 | 275.7 | 1.70× faster |
| Array method: flatten | 3 elements | 183.2 | 107.5 | 1.70× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| prod | 1,024 elements | 2,213.5 | 1,297.5 | 1.71× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 3,100.0 | 1.71× faster |
| log2 | 1,024 elements | 3,596.5 | 2,101.0 | 1.71× faster |
| pow | 1,024 elements | 7,187.2 | 4,195.5 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,216.0 | 2,460.1 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| signbit | 1,024 elements | 333.0 | 194.0 | 1.72× faster |
| array equiv | 1,024 elements | 1,259.0 | 733.0 | 1.72× faster |
| array | 3 elements | 228.7 | 133.1 | 1.72× faster |
| subtract | 3 elements | 248.2 | 144.3 | 1.72× faster |
| array split | 1,024 elements | 4,418.5 | 2,567.5 | 1.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,450.0 | 1.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,200.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 220.0 | 1.73× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 220.0 | 1.73× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| integer not equal | 1,024 elements, int64 | 437.6 | 253.2 | 1.73× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 2,400.0 | 1.73× faster |
| logical or | 1,024 elements | 743.4 | 429.7 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,100.0 | 1.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| isfinite | 1,024 elements | 356.5 | 205.5 | 1.73× faster |
| copysign | 3 elements | 258.5 | 149.0 | 1.73× faster |
| Output reuse: trunc | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| left shift | 1,024 elements | 505.2 | 290.9 | 1.74× faster |
| Array method: flatten | 1,024 elements | 337.9 | 194.2 | 1.74× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 5,400.0 | 1.74× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| fabs | 3 elements | 236.0 | 135.5 | 1.74× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| trunc | 3 elements | 242.5 | 139.0 | 1.74× faster |
| take | 1,024 elements | 1,455.0 | 833.0 | 1.75× faster |
| bitwise or | 1,024 elements | 509.4 | 291.2 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| Output reuse: divide | 512 × 3, float64 | 735.0 | 420.0 | 1.75× faster |
| mod | 3 elements | 248.2 | 141.8 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 485.6 | 277.4 | 1.75× faster |
| 2D vector subtraction | pre-existing rows | 263.9 | 150.7 | 1.75× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 445.0 | 1.75× faster |
| 3D vector subtraction | pre-existing rows | 262.8 | 149.9 | 1.75× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,080.0 | 6,310.0 | 1.76× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 165.0 | 1.76× faster |
| square | 1,024 elements | 389.0 | 221.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| integer operator.greater equal | 1,024 elements, int64 | 444.6 | 252.0 | 1.76× faster |
| diagonal | 1 × 3 | 523.5 | 296.5 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 300.0 | 1.77× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 560.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| integer multiply | 1,024 elements, int64 | 614.2 | 346.9 | 1.77× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 270.0 | 1.78× faster |
| sqrt out | 8 elements | 285.0 | 160.0 | 1.78× faster |
| Arguments: tobytes order | 8 × 3, float64 | 285.0 | 160.0 | 1.78× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 535.0 | 300.0 | 1.78× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 625.0 | 350.0 | 1.79× faster |
| fmax | 3 elements | 273.5 | 153.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| fmin | 3 elements | 265.0 | 148.0 | 1.79× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,800.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,450.0 | 1.79× faster |
| copy | 1,024 elements | 442.0 | 246.5 | 1.79× faster |
| log | 1,024 elements | 3,787.5 | 2,111.5 | 1.79× faster |
| remainder | 3 elements | 257.1 | 143.3 | 1.79× faster |
| not equal | 1,024 elements | 478.9 | 266.9 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,080.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: log10 | 8 × 3, float64 | 415.0 | 230.0 | 1.80× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 6,700.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,300.0 | 1.81× faster |
| operator.right shift | 1,024 elements | 575.2 | 318.1 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 905.0 | 500.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| rint | 1,024 elements | 404.0 | 223.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,350.0 | 1.81× faster |
| bitwise and | 1,024 elements | 503.3 | 277.5 | 1.81× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 545.0 | 300.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 1,188.0 | 653.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,650.0 | 5,300.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| diagonal | 32 × 32 | 541.0 | 297.0 | 1.82× faster |
| atleast 2d | 1,024 elements | 383.5 | 210.5 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| integer operator.subtract | 1,024 elements, int64 | 494.8 | 271.0 | 1.83× faster |
| empty like | 3 elements | 205.5 | 112.5 | 1.83× faster |
| arcsin | 1,024 elements | 4,315.5 | 2,362.5 | 1.83× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 510.2 | 278.9 | 1.83× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.6 | 144.6 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| rint | 3 elements | 240.0 | 131.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 485.3 | 264.0 | 1.84× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,640.0 | 1.84× faster |
| split | 1,024 elements | 4,892.5 | 2,657.0 | 1.84× faster |
| sinh | 3 elements | 251.5 | 136.5 | 1.84× faster |
| exp | 1,024 elements | 3,140.5 | 1,703.0 | 1.84× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 850.0 | 460.0 | 1.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 6,600.0 | 1.85× faster |
| Output reuse: abs | 8 × 3, float64 | 305.0 | 165.0 | 1.85× faster |
| integer minimum | 1,024 elements, int64 | 429.7 | 232.1 | 1.85× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,555.0 | 15,960.0 | 1.85× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 205.0 | 1.85× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,300.0 | 1.85× faster |
| Output reuse: equal | 512 × 3, float64 | 640.0 | 345.0 | 1.86× faster |
| 3D vector addition | pre-existing rows | 265.5 | 143.1 | 1.86× faster |
| random.uniform | 1,024 elements | 4,712.0 | 2,539.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Output reuse: less | 512 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| integer maximum | 1,024 elements, int64 | 454.6 | 244.3 | 1.86× faster |
| integer operator.multiply | 1,024 elements, int64 | 666.1 | 357.9 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 2,200.0 | 1.86× faster |
| ndim | 1,024 elements | 159.5 | 85.5 | 1.87× faster |
| floor | 1,024 elements | 368.4 | 197.4 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| arcsin | 3 elements | 252.0 | 135.0 | 1.87× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 3,500.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 6,100.0 | 1.87× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,100.0 | 1.87× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,850.0 | 5,800.0 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,435.0 | 15,195.0 | 1.87× faster |
| 2D vector addition | pre-existing rows | 265.1 | 141.6 | 1.87× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.0 | 142.6 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 6,300.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 2,000.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,949.5 | 2,100.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| expm1 | 3 elements | 240.0 | 127.5 | 1.88× faster |
| ndim | 3 elements | 160.0 | 85.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 6,300.0 | 1.89× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,800.0 | 1.89× faster |
| arcsinh | 3 elements | 265.0 | 140.0 | 1.89× faster |
| operator.left shift | 1,024 elements | 549.5 | 290.3 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,840.0 | 970.0 | 1.90× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,970.0 | 4,200.0 | 1.90× faster |
| operator.xor | 1,024 elements | 532.9 | 280.8 | 1.90× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| arctan | 3 elements | 240.5 | 126.5 | 1.90× faster |
| Output reuse: take | 8 × 3, float64 | 1,160.0 | 610.0 | 1.90× faster |
| frombuffer | 1,024 elements | 221.0 | 116.0 | 1.91× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 950.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 1,600.0 | 1.91× faster |
| Output reuse: isinf | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| Output reuse: isfinite | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| unique: return counts | 512 elements | 7,255.0 | 3,805.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| frombuffer | 3 elements | 220.5 | 115.5 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| logical and | 1,024 elements | 784.1 | 409.6 | 1.91× faster |
| ceil | 1,024 elements | 378.6 | 197.7 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 6,100.0 | 1.92× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 17,270.0 | 9,000.0 | 1.92× faster |
| integer divide | 1,024 elements, int64 | 1,211.1 | 631.0 | 1.92× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.0 | 310.0 | 1.92× faster |
| array split | 3 elements | 3,858.5 | 2,008.5 | 1.92× faster |
| log1p | 3 elements | 247.0 | 128.5 | 1.92× faster |
| log10 | 3 elements | 249.0 | 129.5 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| exp | 3 elements | 235.0 | 122.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 5,600.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 5,800.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| Array method: astype | 3 elements | 215.0 | 111.2 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 460.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,450.0 | 5,400.0 | 1.94× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 6,200.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| divide | 3 elements | 236.0 | 121.8 | 1.94× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.9 | 115.5 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,650.0 | 1.94× faster |
| integer power | 1,024 elements, int64 | 1,484.2 | 764.7 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| interp.periodic | 1,024 elements | 24,696.5 | 12,696.0 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 5,700.0 | 1.95× faster |
| true divide | 3 elements | 247.9 | 127.3 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,650.0 | 2,900.0 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 1,493.1 | 766.1 | 1.95× faster |
| arctan2 | 3 elements | 256.8 | 131.7 | 1.95× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 420.0 | 1.95× faster |
| floor divide | 3 elements | 249.1 | 127.4 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 5,400.0 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 270.0 | 1.96× faster |
| Output reuse: fmin | 512 × 3, float64 | 905.0 | 460.0 | 1.97× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,450.0 | 5,300.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,100.0 | 1.98× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 435.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 234.5 | 118.5 | 1.98× faster |
| log2 | 3 elements | 244.5 | 123.5 | 1.98× faster |
| Array protocol: pickle | 3 int64 elements | 3,993.0 | 2,015.7 | 1.98× faster |
| Output reuse: left shift | 8 × 3, int64 | 535.0 | 270.0 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,600.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 575.0 | 1.98× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,285.2 | 648.1 | 1.98× faster |
| logical xor | 3 elements | 246.7 | 124.4 | 1.98× faster |
| absolute | 1,024 elements | 396.2 | 199.6 | 1.98× faster |
| abs | 1,024 elements | 371.6 | 187.2 | 1.99× faster |
| integer operator.power | 1,024 elements, int64 | 1,513.5 | 761.5 | 1.99× faster |
| operator.divmod | 3 elements | 563.9 | 283.5 | 1.99× faster |
| copy | 3 elements | 299.5 | 150.5 | 1.99× faster |
| signbit | 3 elements | 236.0 | 118.5 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.0 | 187.5 | 1.99× faster |
| logical not | 1,024 elements | 669.7 | 335.7 | 1.99× faster |
| empty like | 1,024 elements | 230.5 | 115.5 | 2.00× faster |
| log | 3 elements | 242.5 | 121.5 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,200.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 130.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 700.0 | 350.0 | 2.00× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 290.0 | 2.00× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 390.0 | 2.00× faster |
| column stack | 1,024 elements | 1,660.5 | 829.5 | 2.00× faster |
| logical or | 3 elements | 244.7 | 121.6 | 2.01× faster |
| integer divmod | 3 elements, int64 | 539.6 | 267.1 | 2.02× faster |
| fmin.different | 3 elements | 238.5 | 117.5 | 2.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,835.0 | 15,180.0 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 310.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 5,600.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 5,400.0 | 2.04× faster |
| isinf | 3 elements | 240.5 | 118.0 | 2.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,635.0 | 15,970.0 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,900.0 | 10,700.0 | 2.05× faster |
| linalg.norm | 1,024 elements | 1,212.0 | 592.1 | 2.05× faster |
| negative | 1,024 elements | 372.4 | 181.8 | 2.05× faster |
| isnan | 3 elements | 244.0 | 119.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 5,600.0 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 5,500.0 | 2.05× faster |
| integer add | 1,024 elements, int64 | 496.6 | 241.6 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| arange | 3 elements | 273.0 | 132.7 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,950.0 | 5,800.0 | 2.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| split | 3 elements | 4,374.5 | 2,120.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,550.0 | 2,200.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,250.0 | 5,900.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 380.0 | 2.08× faster |
| isfinite | 3 elements | 245.5 | 118.0 | 2.08× faster |
| ceil | 3 elements | 215.4 | 103.4 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 257.0 | 123.1 | 2.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,700.0 | 5,600.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| Output reuse: power | 512 × 3, float64 | 10,670.0 | 5,090.0 | 2.10× faster |
| tan | 1,024 elements | 4,362.7 | 2,079.7 | 2.10× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,290.0 | 1,090.0 | 2.10× faster |
| floor | 3 elements | 217.3 | 103.4 | 2.10× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 6,800.0 | 2.10× faster |
| expm1 | 1,024 elements | 4,112.0 | 1,952.5 | 2.11× faster |
| maximum | 3 elements | 244.7 | 116.1 | 2.11× faster |
| normalize | 1,024 elements | 1,880.8 | 891.7 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,650.0 | 5,500.0 | 2.12× faster |
| integer less equal | 3 elements, int64 | 243.9 | 114.8 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,550.0 | 1,200.0 | 2.12× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 425.0 | 200.0 | 2.12× faster |
| integer add | 3 elements, int64 | 244.0 | 114.7 | 2.13× faster |
| invert | 3 elements | 214.3 | 100.7 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 6,050.0 | 2.13× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| integer multiply | 3 elements, int64 | 241.8 | 113.1 | 2.14× faster |
| bitwise or | 3 elements | 242.5 | 113.4 | 2.14× faster |
| logical and | 3 elements | 256.9 | 120.1 | 2.14× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,700.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,150.0 | 2,870.0 | 2.14× faster |
| integer not equal | 3 elements, int64 | 254.3 | 118.6 | 2.14× faster |
| integer greater equal | 3 elements, int64 | 255.1 | 118.9 | 2.15× faster |
| integer pow | 3 elements, int64 | 242.1 | 112.8 | 2.15× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| 3D vector component-wise division | pre-existing rows | 265.9 | 123.7 | 2.15× faster |
| left shift | 3 elements | 255.2 | 118.7 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| integer greater | 3 elements, int64 | 242.2 | 112.6 | 2.15× faster |
| integer negative | 1,024 elements, int64 | 390.2 | 181.2 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| isscalar | 3 elements | 533.5 | 247.5 | 2.16× faster |
| Array method: max | 1,024 elements | 476.0 | 220.8 | 2.16× faster |
| isscalar | 1,024 elements | 531.5 | 246.5 | 2.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 510.0 | 2.16× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,000.0 | 2.16× faster |
| bitwise not | 3 elements | 222.1 | 102.8 | 2.16× faster |
| Array method: min | 1,024 elements | 487.1 | 225.4 | 2.16× faster |
| integer remainder | 3 elements, int64 | 239.8 | 110.9 | 2.16× faster |
| integer less | 3 elements, int64 | 244.9 | 113.2 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,400.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| bitwise xor | 3 elements | 239.7 | 110.6 | 2.17× faster |
| less equal | 3 elements | 248.5 | 114.6 | 2.17× faster |
| equal | 3 elements | 254.5 | 117.1 | 2.17× faster |
| Output reuse: stack | 512 × 3, float64 | 4,740.0 | 2,180.0 | 2.17× faster |
| integer mod | 3 elements, int64 | 240.6 | 110.6 | 2.18× faster |
| tan | 3 elements | 217.4 | 99.9 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| size | 3 elements | 196.0 | 90.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,050.0 | 1,400.0 | 2.18× faster |
| integer operator.add | 1,024 elements, int64 | 514.7 | 236.0 | 2.18× faster |
| hypot | 3 elements | 257.0 | 117.8 | 2.18× faster |
| integer operator.negative | 1,024 elements, int64 | 413.7 | 189.5 | 2.18× faster |
| Output reuse: take | 512 × 3, float64 | 2,045.0 | 935.0 | 2.19× faster |
| bitwise and | 3 elements | 259.7 | 118.7 | 2.19× faster |
| sin | 3 elements | 218.6 | 99.8 | 2.19× faster |
| integer equal | 3 elements, int64 | 256.0 | 116.8 | 2.19× faster |
| greater | 3 elements | 247.7 | 113.0 | 2.19× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 5,200.0 | 2.19× faster |
| less | 3 elements | 247.2 | 112.6 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 195.0 | 2.21× faster |
| integer power | 3 elements, int64 | 251.4 | 114.0 | 2.21× faster |
| cos | 3 elements | 218.9 | 99.2 | 2.21× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 670.0 | 2.21× faster |
| greater equal | 3 elements | 247.9 | 112.2 | 2.21× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,650.0 | 2,100.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| arccos | 3 elements | 230.5 | 104.0 | 2.22× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| integer abs | 3 elements, int64 | 213.8 | 96.3 | 2.22× faster |
| integer floor divide | 3 elements, int64 | 250.6 | 112.8 | 2.22× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| size | 1,024 elements | 199.0 | 89.5 | 2.22× faster |
| minimum | 3 elements | 256.2 | 115.0 | 2.23× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,300.0 | 2.23× faster |
| right shift | 3 elements | 252.5 | 112.9 | 2.24× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 6,300.0 | 2.24× faster |
| copysign | 1,024 elements | 704.0 | 313.5 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| integer operator.power | 3 elements, int64 | 264.0 | 117.2 | 2.25× faster |
| integer maximum | 3 elements, int64 | 244.7 | 108.5 | 2.26× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,220.0 | 540.0 | 2.26× faster |
| bitwise invert | 3 elements | 217.0 | 96.0 | 2.26× faster |
| not equal | 3 elements | 259.4 | 114.7 | 2.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| operator.floordiv | 3 elements | 264.5 | 116.7 | 2.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,800.0 | 3,000.0 | 2.27× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,790.0 | 1,230.0 | 2.27× faster |
| result type | 1,024 elements | 166.7 | 73.4 | 2.27× faster |
| sign | 3 elements | 217.7 | 95.8 | 2.27× faster |
| vstack | 1,024 elements | 1,604.5 | 705.5 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,300.0 | 5,400.0 | 2.28× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,530.0 | 670.0 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise xor | 3 elements | 800.0 | 350.0 | 2.29× faster |
| column stack | 3 elements | 1,122.0 | 490.5 | 2.29× faster |
| integer operator.less | 3 elements, int64 | 275.0 | 120.1 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,150.0 | 5,300.0 | 2.29× faster |
| Output reuse: cos | 512 × 3, float64 | 5,830.0 | 2,540.0 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,125.0 | 490.0 | 2.30× faster |
| positive | 3 elements | 216.3 | 94.2 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,450.0 | 4,550.0 | 2.30× faster |
| integer negative | 3 elements, int64 | 219.6 | 95.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,900.0 | 5,600.0 | 2.30× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,975.0 | 3,460.0 | 2.30× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,800.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 4,500.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| integer positive | 3 elements, int64 | 217.9 | 94.2 | 2.31× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 4,300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,550.0 | 4,100.0 | 2.33× faster |
| integer absolute | 3 elements, int64 | 214.7 | 92.1 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,200.0 | 2.33× faster |
| integer operator.equal | 3 elements, int64 | 280.6 | 119.8 | 2.34× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,720.0 | 5,000.0 | 2.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,080.0 | 460.0 | 2.35× faster |
| unravel index | 3 elements | 528.0 | 224.5 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| absolute | 3 elements | 220.1 | 93.5 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,200.0 | 2.36× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| integer operator.greater | 3 elements, int64 | 278.3 | 118.0 | 2.36× faster |
| log10 | 1,024 elements | 5,244.5 | 2,223.0 | 2.36× faster |
| integer operator.not equal | 3 elements, int64 | 282.2 | 119.5 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 2,860.0 | 2.37× faster |
| integer operator.less equal | 3 elements, int64 | 281.6 | 118.6 | 2.37× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 950.0 | 400.0 | 2.38× faster |
| integer abs | 1,024 elements, int64 | 444.4 | 187.0 | 2.38× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,300.0 | 9,350.0 | 2.39× faster |
| sqrt | 3 elements | 211.1 | 88.5 | 2.39× faster |
| operator.right shift | 3 elements | 267.2 | 111.7 | 2.39× faster |
| searchsorted | 1,024 elements | 9,536.5 | 3,979.5 | 2.40× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.3 | 113.1 | 2.40× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.6 | 113.2 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| transpose | 1 × 3 | 312.0 | 130.0 | 2.40× faster |
| integer absolute | 1,024 elements, int64 | 430.8 | 179.4 | 2.40× faster |
| result type | 3 elements | 174.6 | 72.7 | 2.40× faster |
| logical not | 3 elements | 226.6 | 94.3 | 2.40× faster |
| operator.left shift | 3 elements | 271.3 | 112.9 | 2.40× faster |
| integer subtract | 3 elements, int64 | 258.1 | 107.4 | 2.40× faster |
| integer operator.remainder | 3 elements, int64 | 273.5 | 113.6 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,300.0 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| diag | 32 elements | 931.0 | 383.5 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| operator.xor | 3 elements | 284.5 | 117.1 | 2.43× faster |
| integer operator.greater equal | 3 elements, int64 | 278.7 | 114.6 | 2.43× faster |
| negative | 3 elements | 217.5 | 89.4 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer positive | 1,024 elements, int64 | 450.8 | 184.9 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| integer minimum | 3 elements, int64 | 251.9 | 103.0 | 2.45× faster |
| flatnonzero | 1,024 elements | 2,634.0 | 1,077.0 | 2.45× faster |
| bitwise not | 1,024 elements | 445.5 | 181.8 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 6,600.0 | 2.45× faster |
| bitwise invert | 1,024 elements | 454.4 | 185.1 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,300.0 | 2.46× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,705.0 | 3,130.0 | 2.46× faster |
| nonzero | 3 elements | 409.0 | 166.0 | 2.46× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,035.0 | 420.0 | 2.46× faster |
| integer operator.invert | 3 elements, int64 | 231.0 | 93.7 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,950.0 | 1,600.0 | 2.47× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,410.0 | 975.0 | 2.47× faster |
| 2D vector absolute value | pre-existing rows | 227.9 | 92.1 | 2.47× faster |
| abs | 3 elements | 221.5 | 88.9 | 2.49× faster |
| Output reuse: round | 8 × 3, float64 | 785.0 | 315.0 | 2.49× faster |
| repeat | 1,024 elements | 1,889.5 | 758.0 | 2.49× faster |
| integer operator.multiply | 3 elements, int64 | 280.3 | 112.3 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,075.0 | 830.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 456.2 | 182.3 | 2.50× faster |
| around.decimals | 3 elements | 1,576.5 | 628.0 | 2.51× faster |
| integer operator.add | 3 elements, int64 | 265.5 | 105.6 | 2.51× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,350.0 | 2.52× faster |
| 2D vector unary plus | pre-existing rows | 232.4 | 91.9 | 2.53× faster |
| 3D vector unary plus | pre-existing rows | 233.4 | 92.1 | 2.53× faster |
| bool | scalar 3 | 182.5 | 72.0 | 2.53× faster |
| integer operator.invert | 1,024 elements, int64 | 455.7 | 179.6 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,200.0 | 5,200.0 | 2.54× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,580.0 | 1,410.0 | 2.54× faster |
| Array method: prod | 3 elements | 471.5 | 185.5 | 2.54× faster |
| integer operator.subtract | 3 elements, int64 | 269.6 | 106.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| full | 1,024 elements | 709.5 | 278.0 | 2.55× faster |
| arccos | 1,024 elements | 4,624.6 | 1,811.9 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| vstack | 3 elements | 1,250.5 | 488.5 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,750.0 | 2.56× faster |
| invert | 1,024 elements | 467.8 | 182.4 | 2.56× faster |
| integer operator.absolute | 1,024 elements, int64 | 475.8 | 185.4 | 2.57× faster |
| bool | scalar 1,024 | 183.5 | 71.5 | 2.57× faster |
| reshape | 1,024 elements | 506.5 | 197.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,600.0 | 4,900.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 3D vector absolute value | pre-existing rows | 228.9 | 88.9 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 249.2 | 96.7 | 2.58× faster |
| round.decimals | 3 elements | 1,583.0 | 614.0 | 2.58× faster |
| diag | 3 elements | 748.5 | 290.0 | 2.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| arctan2 | 1,024 elements | 8,375.6 | 3,242.8 | 2.58× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| Array method: min | 3 elements | 379.4 | 146.7 | 2.59× faster |
| integer operator.positive | 3 elements, int64 | 238.8 | 92.2 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| integer operator.absolute | 3 elements, int64 | 233.4 | 89.9 | 2.60× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,590.0 | 1,380.0 | 2.60× faster |
| array equal | 1,024 elements | 1,074.0 | 412.5 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,050.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| shape | 1,024 elements | 182.5 | 69.5 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,800.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,650.0 | 4,800.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,530.0 | 580.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,920.0 | 1,480.0 | 2.65× faster |
| cos | 1,024 elements | 4,225.7 | 1,593.3 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,600.0 | 2.65× faster |
| where(condition): 2d | 512 × 2 | 4,165.0 | 1,570.0 | 2.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 480.0 | 180.0 | 2.67× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 280.0 | 2.68× faster |
| shape | 3 elements | 183.5 | 68.5 | 2.68× faster |
| sinh | 1,024 elements | 6,497.0 | 2,419.5 | 2.69× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 303.0 | 112.5 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,030.0 | 6,320.0 | 2.69× faster |
| Arguments: unique equal nan | 512 elements | 6,920.0 | 2,565.0 | 2.70× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 715.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 3D vector negation | pre-existing rows | 235.4 | 87.1 | 2.70× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| unravel index | 1,024 elements | 1,916.0 | 707.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| sin out | 512 elements | 2,250.0 | 825.0 | 2.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 670.0 | 2.73× faster |
| 2D vector negation | pre-existing rows | 237.9 | 87.1 | 2.73× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| sin | 1,024 elements | 3,930.8 | 1,435.7 | 2.74× faster |
| Array method: max | 3 elements | 386.8 | 141.2 | 2.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,140.0 | 780.0 | 2.74× faster |
| Output reuse: sin | 512 × 3, float64 | 6,180.0 | 2,250.0 | 2.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 790.0 | 2.75× faster |
| eye | 2 × 2 | 739.5 | 269.0 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| eye | 32 × 32 | 1,008.5 | 366.0 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 655.0 | 2.78× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,140.0 | 410.0 | 2.78× faster |
| Output reuse: sum | 512 × 3, float64 | 4,730.0 | 1,700.0 | 2.78× faster |
| array equiv | 3 elements | 1,027.5 | 369.0 | 2.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,400.0 | 2.79× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| Arguments: reshape copy | 8 × 3, float64 | 780.0 | 280.0 | 2.79× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 570.0 | 2.79× faster |
| full like | 1,024 elements | 858.5 | 307.0 | 2.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,000.0 | 2,500.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,260.0 | 450.0 | 2.80× faster |
| outer | 1,024 elements | 6,400.0 | 2,280.5 | 2.81× faster |
| Output reuse: positive | 512 × 3, float64 | 870.0 | 310.0 | 2.81× faster |
| all | 1,024 elements | 1,295.8 | 460.7 | 2.81× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,160.0 | 410.0 | 2.83× faster |
| count nonzero | 3 elements | 232.0 | 82.0 | 2.83× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,265.0 | 800.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,950.0 | 2,100.0 | 2.83× faster |
| Array method: any | 3 elements | 766.5 | 270.5 | 2.83× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 550.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,400.0 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 950.0 | 2.84× faster |
| diff | 1,024 elements | 1,601.5 | 562.5 | 2.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| transpose | 16 × 64 | 320.0 | 112.0 | 2.86× faster |
| nonzero | 1,024 elements | 2,281.5 | 797.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,050.0 | 4,200.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,260.0 | 3,560.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,400.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,770.5 | 612.5 | 2.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,700.0 | 2.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,864.5 | 643.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Array method: sum | 1,024 elements | 519.5 | 177.0 | 2.94× faster |
| ones | 1,024 elements | 820.9 | 279.0 | 2.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,300.0 | 5,200.0 | 2.94× faster |
| int64 | scalar 1,024 | 218.5 | 74.0 | 2.95× faster |
| moveaxis | 16 × 64 | 2,033.0 | 685.5 | 2.97× faster |
| Output reuse: std | 512 × 3, float64 | 14,720.0 | 4,960.0 | 2.97× faster |
| Arguments: interp period | 512 elements | 9,590.0 | 3,230.0 | 2.97× faster |
| sort | 3 elements, non-monotonic | 568.0 | 191.0 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,400.0 | 2.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,650.0 | 5,550.0 | 3.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.0 | 740.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| reshape | 3 elements | 523.5 | 174.0 | 3.01× faster |
| Output reuse: stack | 8 × 3, float64 | 1,750.0 | 580.0 | 3.02× faster |
| array equal | 3 elements | 843.5 | 279.0 | 3.02× faster |
| intp | scalar 3 | 222.5 | 73.5 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,050.0 | 5,300.0 | 3.03× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,300.0 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,200.0 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,900.0 | 3.04× faster |
| int64 | scalar 3 | 215.5 | 70.5 | 3.06× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| trace | 32 × 32 | 814.0 | 265.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,829.5 | 7,091.5 | 3.08× faster |
| random.randint | 1,024 elements | 8,711.0 | 2,826.0 | 3.08× faster |
| isneginf | 1,024 elements | 1,093.0 | 354.5 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| fliplr | 1,024 elements | 271.5 | 88.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 690.0 | 3.10× faster |
| intp | scalar 1,024 | 228.5 | 73.5 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| trace | 1 × 3 | 796.0 | 254.0 | 3.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 200.0 | 3.15× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,400.0 | 5,200.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| Array protocol: iter | 1,024 int64 elements | 22,217.5 | 7,013.9 | 3.17× faster |
| positive | 1,024 elements | 606.4 | 191.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| fliplr | 3 elements | 278.0 | 87.5 | 3.18× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,920.0 | 4,690.0 | 3.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,350.0 | 2,300.0 | 3.20× faster |
| squared distance | 1,024 elements | 1,336.2 | 418.0 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,880.0 | 4,965.0 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,000.0 | 3.20× faster |
| Array protocol: iter | 3 int64 elements | 448.6 | 140.1 | 3.20× faster |
| stack | 1,024 elements | 1,819.6 | 567.2 | 3.21× faster |
| Output reuse: clip | 8 × 3, float64 | 1,540.0 | 480.0 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,150.0 | 3.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 408.5 | 126.9 | 3.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 570.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 650.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.0 | 630.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 4,900.0 | 3.24× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| frombuffer.offset | 3 elements | 420.0 | 128.0 | 3.28× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 390.0 | 3.28× faster |
| frombuffer.offset | 1,024 elements | 418.5 | 127.5 | 3.28× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 640.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,850.0 | 4,800.0 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| random.rand | 3 elements | 429.5 | 129.5 | 3.32× faster |
| divmod | 3 elements | 576.3 | 173.2 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,950.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 913.0 | 273.5 | 3.34× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| flatnonzero | 3 elements | 777.5 | 230.5 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,750.0 | 2,000.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 2,000.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| broadcast arrays | 3 elements | 924.0 | 273.5 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,800.0 | 2,300.0 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,300.0 | 3.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,350.0 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,750.0 | 1,100.0 | 3.41× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 560.0 | 3.41× faster |
| Array protocol: repr | 1,024 int64 elements | 18,498.0 | 5,419.4 | 3.41× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| cumprod | 1,024 elements | 4,463.5 | 1,306.3 | 3.42× faster |
| argmax | 1,024 elements | 1,104.5 | 323.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,450.0 | 1,300.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,000.0 | 3.43× faster |
| Array method: sum | 3 elements | 369.8 | 107.7 | 3.43× faster |
| linspace: dtype=float64 | 512 samples | 3,315.0 | 965.0 | 3.44× faster |
| moveaxis | 1 × 3 | 2,007.5 | 584.0 | 3.44× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 520.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,850.0 | 3.46× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 300.0 | 3.47× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 300.0 | 3.47× faster |
| diff | 3 elements | 1,352.5 | 390.0 | 3.47× faster |
| matmul | 3 elements | 489.7 | 140.9 | 3.48× faster |
| Arguments: index range | 8 × 3, float64 | 1,460.0 | 420.0 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,150.0 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,450.0 | 1,850.0 | 3.49× faster |
| Output reuse: mean | 512 × 3, float64 | 5,935.0 | 1,700.0 | 3.49× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,165.0 | 620.0 | 3.49× faster |
| identity | 32 × 32 | 1,397.5 | 400.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| Array method: any | 1,024 elements | 949.5 | 270.0 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,100.0 | 3.52× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 510.0 | 3.53× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,580.0 | 3.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 580.0 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 225.0 | 3.56× faster |
| ravel multi index | 3 elements | 608.5 | 170.5 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| 3D vector addition | indexed row, tuple as left operand | 522.8 | 145.7 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 488.9 | 135.9 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: std correction | 512 × 3, float64 | 16,890.0 | 4,685.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,390.0 | 3.62× faster |
| meshgrid | two 32-element vectors | 8,384.0 | 2,315.5 | 3.62× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,050.0 | 1,390.0 | 3.63× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,650.0 | 2,100.0 | 3.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,550.0 | 700.0 | 3.64× faster |
| stack | 3 elements | 1,305.2 | 358.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,800.0 | 3.67× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 240.0 | 3.67× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,690.0 | 460.0 | 3.67× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 504.2 | 137.1 | 3.68× faster |
| ones like | 1,024 elements | 1,039.0 | 282.5 | 3.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| vecdot | 3 elements | 435.0 | 118.0 | 3.69× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,140.0 | 580.0 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 505.8 | 136.9 | 3.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,000.0 | 3.70× faster |
| linspace: dtype=int64 | 512 samples | 3,965.0 | 1,070.0 | 3.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.6 | 138.6 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 504.5 | 135.9 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 565.0 | 3.73× faster |
| 2D vector addition | indexed row, tuple as right operand | 506.6 | 135.5 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 533.8 | 142.4 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,000.0 | 3.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: argmax | 8 × 3, float64 | 825.0 | 220.0 | 3.75× faster |
| broadcast shapes | 3 elements | 887.0 | 236.0 | 3.76× faster |
| ix  | 1,024 elements | 1,677.0 | 444.4 | 3.77× faster |
| ix  | 3 elements | 1,676.8 | 443.7 | 3.78× faster |
| broadcast shapes | 1,024 elements | 892.0 | 236.0 | 3.78× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 524.1 | 138.6 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 553.7 | 146.4 | 3.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,899.5 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| identity | 2 × 2 | 1,139.5 | 299.5 | 3.80× faster |
| take | 3 elements | 696.5 | 183.0 | 3.81× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,720.0 | 1,240.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| integer operator.matmul | 3 elements, int64 | 455.6 | 119.4 | 3.82× faster |
| Output reuse: argmin | 8 × 3, float64 | 840.0 | 220.0 | 3.82× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.0 | 143.5 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 527.5 | 137.8 | 3.83× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,840.0 | 480.0 | 3.83× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 800.0 | 3.85× faster |
| isposinf | 1,024 elements | 1,365.5 | 354.0 | 3.86× faster |
| where | 3 elements | 487.7 | 126.3 | 3.86× faster |
| 2D vector addition | existing row, tuple as left operand | 433.9 | 112.2 | 3.87× faster |
| where | 1,024 elements | 1,057.0 | 273.2 | 3.87× faster |
| rollaxis | 1 × 3 | 505.0 | 130.5 | 3.87× faster |
| rollaxis | 16 × 64 | 505.0 | 130.5 | 3.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 550.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,200.0 | 3.88× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,770.0 | 1,230.0 | 3.88× faster |
| Arguments: searchsorted right | 512 elements | 815.0 | 210.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as left operand | 427.2 | 109.8 | 3.89× faster |
| linspace: dtype=bool | 512 samples | 3,620.0 | 930.0 | 3.89× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 512.3 | 131.6 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 190.0 | 3.89× faster |
| 2D vector addition | indexed row, tuple as left operand | 535.8 | 137.5 | 3.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,925.0 | 750.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,500.0 | 3,200.0 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,500.0 | 3,200.0 | 3.91× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,995.0 | 2,300.0 | 3.91× faster |
| hstack | 1,024 elements | 1,347.5 | 344.1 | 3.92× faster |
| Output reuse: var | 512 × 3, float64 | 14,160.0 | 3,610.0 | 3.92× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 428.6 | 108.8 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 522.8 | 132.1 | 3.96× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 440.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 950.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 445.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,900.0 | 3,200.0 | 4.03× faster |
| integer divide | 3 elements, int64 | 511.8 | 126.7 | 4.04× faster |
| 3D vector addition | existing row, tuple as left operand | 448.5 | 111.0 | 4.04× faster |
| 2D vector addition | existing row, tuple as right operand | 432.4 | 106.8 | 4.05× faster |
| 3D vector addition | indexed row, tuple as right operand | 551.1 | 136.1 | 4.05× faster |
| deg2rad | 1,024 elements | 1,181.9 | 291.3 | 4.06× faster |
| integer true divide | 3 elements, int64 | 515.5 | 126.9 | 4.06× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,460.0 | 3,545.0 | 4.08× faster |
| distance | 1,024 elements | 1,759.2 | 431.1 | 4.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 428.6 | 104.4 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 453.7 | 110.3 | 4.11× faster |
| 2D vector subtraction | existing row, tuple as right operand | 429.7 | 104.3 | 4.12× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 438.0 | 106.1 | 4.13× faster |
| expand dims | 3 elements | 1,181.0 | 286.0 | 4.13× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,530.0 | 370.0 | 4.14× faster |
| expand dims | 1,024 elements | 1,191.0 | 288.0 | 4.14× faster |
| 3D vector subtraction | existing row, tuple as left operand | 443.0 | 106.9 | 4.14× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 420.7 | 101.5 | 4.14× faster |
| matmul | 1,024 elements | 903.8 | 218.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| full like | 3 elements | 606.0 | 144.0 | 4.21× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,455.0 | 345.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| Array method: all | 3 elements | 645.2 | 152.8 | 4.22× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,440.0 | 340.0 | 4.24× faster |
| broadcast to | 1,024 elements | 1,600.0 | 377.5 | 4.24× faster |
| broadcast to | 3 elements | 1,610.0 | 379.5 | 4.24× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,550.0 | 600.0 | 4.25× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,000.0 | 4.25× faster |
| 3D vector subtraction | existing row, tuple as right operand | 446.0 | 104.8 | 4.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 447.0 | 104.7 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 435.8 | 102.0 | 4.27× faster |
| 3D vector addition | existing row, tuple as right operand | 446.7 | 104.5 | 4.27× faster |
| ptp | 1,024 elements | 1,575.5 | 368.5 | 4.28× faster |
| radians | 1,024 elements | 1,250.7 | 291.8 | 4.29× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,330.0 | 310.0 | 4.29× faster |
| zeros like: dtype=bool | 8 elements | 820.0 | 190.0 | 4.32× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,950.0 | 1,610.0 | 4.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 465.9 | 107.9 | 4.32× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 560.0 | 4.32× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,395.0 | 3,325.0 | 4.33× faster |
| Arguments: var correction | 512 × 3, float64 | 14,470.0 | 3,335.0 | 4.34× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,860.0 | 7,090.0 | 4.35× faster |
| full | 3 elements | 492.0 | 113.0 | 4.35× faster |
| cumsum | 1,024 elements | 4,420.0 | 1,011.0 | 4.37× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,980.0 | 910.0 | 4.37× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,320.0 | 6,005.0 | 4.38× faster |
| operator.matmul | 3 elements | 452.5 | 103.0 | 4.39× faster |
| around | 1,024 elements | 897.5 | 204.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 750.0 | 4.40× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,755.0 | 6,745.0 | 4.41× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,670.0 | 1,055.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| unique: return index | 512 elements | 9,085.0 | 2,045.0 | 4.44× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,000.0 | 900.0 | 4.44× faster |
| integer operator.true divide | 3 elements, int64 | 562.2 | 126.4 | 4.45× faster |
| argwhere | 1,024 elements | 3,440.9 | 770.5 | 4.47× faster |
| Output reuse: prod | 512 × 3, float64 | 4,270.0 | 950.0 | 4.49× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,105.0 | 5,995.0 | 4.52× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,770.0 | 390.0 | 4.54× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,730.0 | 380.0 | 4.55× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,380.0 | 960.0 | 4.56× faster |
| clip | 1,024 elements | 1,627.1 | 354.7 | 4.59× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,505.0 | 760.0 | 4.61× faster |
| linspace: endpoint=False | 512 samples | 2,860.0 | 620.0 | 4.61× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 500.0 | 4.62× faster |
| interp.unordered | 3 elements | 550.0 | 119.0 | 4.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,020.0 | 4.63× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,880.0 | 620.0 | 4.65× faster |
| round | 1,024 elements | 843.5 | 181.4 | 4.65× faster |
| 2D vector cross product | pre-existing rows | 356.4 | 75.9 | 4.70× faster |
| repeat | 3 elements | 640.0 | 136.0 | 4.71× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 380.0 | 4.74× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 310.0 | 4.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 170.0 | 4.76× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 180.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,020.0 | 210.0 | 4.86× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,250.0 | 2,300.0 | 4.89× faster |
| 2D vector dot product | pre-existing rows | 357.0 | 72.6 | 4.92× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 360.0 | 4.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 800.0 | 5.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,050.0 | 210.0 | 5.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 380.0 | 5.00× faster |
| Array method: mean | 1,024 elements | 1,652.0 | 330.0 | 5.01× faster |
| dot | 1,024 elements | 790.8 | 157.2 | 5.03× faster |
| array | 1,024 elements | 18,540.0 | 3,680.1 | 5.04× faster |
| rad2deg | 1,024 elements | 1,182.6 | 234.2 | 5.05× faster |
| inner | 1,024 elements | 936.0 | 185.0 | 5.06× faster |
| 3D vector dot product | pre-existing rows | 372.6 | 73.6 | 5.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 750.0 | 5.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 750.0 | 5.07× faster |
| degrees | 1,024 elements | 1,180.9 | 231.9 | 5.09× faster |
| dot | 3 elements | 374.5 | 73.5 | 5.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,450.0 | 480.0 | 5.10× faster |
| meshgrid | two 3-element vectors | 8,034.5 | 1,569.5 | 5.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 205.0 | 5.17× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,815.0 | 930.0 | 5.18× faster |
| 3D vector squared length | pre-existing rows | 381.0 | 73.5 | 5.18× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 450.0 | 5.22× faster |
| inner | 3 elements | 499.0 | 95.5 | 5.23× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 170.0 | 5.24× faster |
| squared length | 1,024 elements | 816.6 | 155.6 | 5.25× faster |
| zeros like: dtype=int | 512 elements | 1,000.0 | 190.0 | 5.26× faster |
| zeros like: dtype=float | 512 elements | 1,000.0 | 190.0 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,995.0 | 1,700.0 | 5.29× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 435.0 | 5.31× faster |
| interp | 3 elements | 606.0 | 114.0 | 5.32× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,055.0 | 195.0 | 5.41× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,735.0 | 320.0 | 5.42× faster |
| std | 1,024 elements | 6,283.0 | 1,158.5 | 5.42× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,750.0 | 320.0 | 5.47× faster |
| 2D vector squared length | pre-existing rows | 382.1 | 69.8 | 5.47× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,960.0 | 540.0 | 5.48× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,880.0 | 1,250.0 | 5.50× faster |
| linalg.det | 32 × 32 | 6,535.5 | 1,186.7 | 5.51× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,420.0 | 620.0 | 5.52× faster |
| squared length | 3 elements | 385.9 | 69.9 | 5.52× faster |
| Array method: mean | 3 elements | 1,462.5 | 264.5 | 5.53× faster |
| determinant | 32 × 32 | 6,558.9 | 1,180.7 | 5.56× faster |
| amin | 1,024 elements | 1,034.1 | 185.4 | 5.58× faster |
| amax | 1,024 elements | 1,031.6 | 184.9 | 5.58× faster |
| diagflat | 32 elements | 2,672.0 | 478.0 | 5.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,700.0 | 480.0 | 5.62× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,295.0 | 1,290.0 | 5.66× faster |
| argmin | 1,024 elements | 1,099.0 | 194.0 | 5.66× faster |
| Array protocol: contains | 1,024 int64 elements | 1,198.1 | 209.4 | 5.72× faster |
| Output reuse: sum | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.0 | 220.0 | 5.77× faster |
| ravel multi index | 1,024 elements | 3,744.0 | 644.5 | 5.81× faster |
| isclose | 1,024 elements | 10,291.0 | 1,762.5 | 5.84× faster |
| Arguments: unique options | 512 elements | 16,575.0 | 2,830.0 | 5.86× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,065.0 | 180.0 | 5.92× faster |
| Output reuse: amax | 8 × 3, float64 | 1,480.0 | 250.0 | 5.92× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,795.0 | 3,000.0 | 5.93× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,370.0 | 1,730.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,320.0 | 220.0 | 6.00× faster |
| Output reuse: amin | 512 × 3, float64 | 8,465.0 | 1,410.0 | 6.00× faster |
| hstack | 3 elements | 893.1 | 148.5 | 6.01× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,140.0 | 1,680.0 | 6.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,140.0 | 1,670.0 | 6.07× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,620.0 | 430.0 | 6.09× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 280.0 | 6.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,825.0 | 460.0 | 6.14× faster |
| argmax | 3 elements | 802.5 | 129.0 | 6.22× faster |
| around | 3 elements | 729.0 | 117.0 | 6.23× faster |
| Output reuse: any | 8 × 3, float64 | 1,385.0 | 220.0 | 6.30× faster |
| ones | 3 elements | 567.1 | 89.7 | 6.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,360.0 | 2,110.0 | 6.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| Output reuse: all | 8 × 3, float64 | 1,350.0 | 210.0 | 6.43× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,830.0 | 440.0 | 6.43× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,930.0 | 300.0 | 6.43× faster |
| argmin | 3 elements | 820.5 | 127.5 | 6.44× faster |
| zeros like | 1,024 elements | 964.8 | 149.3 | 6.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,170.0 | 800.0 | 6.46× faster |
| allclose | 1,024 elements | 11,523.5 | 1,782.0 | 6.47× faster |
| random.uniform | 3 elements | 1,108.5 | 170.5 | 6.50× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 170.0 | 6.53× faster |
| ones like | 3 elements | 771.0 | 118.0 | 6.53× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,310.0 | 200.0 | 6.55× faster |
| argsort | 3 elements, non-monotonic | 875.5 | 132.0 | 6.63× faster |
| tile | 1,024 elements | 2,239.5 | 331.5 | 6.76× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,885.0 | 425.0 | 6.79× faster |
| sum | 1,024 elements | 1,167.4 | 171.3 | 6.81× faster |
| unique: return index | 8 elements | 2,800.0 | 410.0 | 6.83× faster |
| isneginf | 3 elements | 814.5 | 117.5 | 6.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,950.0 | 1,000.0 | 6.95× faster |
| ptp | 3 elements | 1,371.5 | 197.0 | 6.96× faster |
| linspace: dtype=int64 | 8 samples | 3,325.0 | 470.0 | 7.07× faster |
| linspace | 1,024 elements | 3,342.6 | 471.4 | 7.09× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| round | 3 elements | 668.3 | 93.0 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: dtype=float64 | 8 samples | 2,890.0 | 400.0 | 7.22× faster |
| outer | 3 elements | 1,217.5 | 168.0 | 7.25× faster |
| diagflat | 3 elements | 2,649.0 | 365.5 | 7.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,250.0 | 1,000.0 | 7.25× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,395.0 | 3,600.0 | 7.33× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,470.0 | 200.0 | 7.35× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,255.0 | 1,660.0 | 7.38× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,850.0 | 250.0 | 7.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,060.0 | 3,630.0 | 7.45× faster |
| any | 3 elements | 1,241.0 | 166.0 | 7.48× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 140.0 | 7.50× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,085.0 | 3,610.0 | 7.50× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 410.0 | 7.51× faster |
| prod | 3 elements | 959.5 | 127.0 | 7.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,375.0 | 180.0 | 7.64× faster |
| linspace: retstep=True | 8 samples | 2,680.0 | 350.0 | 7.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,845.0 | 240.0 | 7.69× faster |
| cumsum | 3 elements | 1,031.0 | 134.0 | 7.69× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,800.0 | 1,000.0 | 7.80× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,470.0 | 3,390.0 | 7.81× faster |
| nansum | 1,024 elements, finite/NaN | 4,403.0 | 563.5 | 7.81× faster |
| zeros like | 3 elements | 718.7 | 91.8 | 7.83× faster |
| operator.matmul | 1,024 elements | 1,472.5 | 188.0 | 7.83× faster |
| interp.unordered | 1,024 elements | 44,300.5 | 5,653.5 | 7.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,240.0 | 3,440.0 | 7.92× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 310.0 | 7.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,620.0 | 3,440.0 | 8.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 900.0 | 8.11× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,315.0 | 3,470.0 | 8.16× faster |
| indices | 2 × 2 | 1,784.0 | 218.5 | 8.16× faster |
| Arguments: interp period | 8 elements | 5,820.0 | 710.0 | 8.20× faster |
| mean | 1,024 elements | 1,857.0 | 225.0 | 8.25× faster |
| any | 1,024 elements | 1,365.5 | 165.0 | 8.28× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,295.0 | 3,410.0 | 8.30× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 899.5 | 8.34× faster |
| 3D vector squared distance | pre-existing rows | 612.0 | 73.3 | 8.35× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 220.0 | 8.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 750.0 | 8.40× faster |
| squared distance | 3 elements | 644.5 | 76.5 | 8.42× faster |
| amax | 3 elements | 919.9 | 106.8 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D vector squared distance | pre-existing rows | 635.6 | 73.6 | 8.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,350.0 | 850.0 | 8.65× faster |
| isposinf | 3 elements | 1,028.0 | 118.0 | 8.71× faster |
| interp.periodic | 3 elements | 5,660.5 | 646.0 | 8.76× faster |
| amin | 3 elements | 918.6 | 104.7 | 8.77× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,599.5 | 750.0 | 8.80× faster |
| sum | 3 elements | 993.3 | 112.7 | 8.81× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,360.0 | 265.0 | 8.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| cumprod | 3 elements | 1,005.4 | 111.5 | 9.02× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,990.0 | 220.0 | 9.05× faster |
| cross | 1,024 × 3 | 16,252.0 | 1,787.8 | 9.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 800.0 | 9.38× faster |
| clip | 3 elements | 1,308.5 | 139.0 | 9.41× faster |
| roll | 1,024 elements | 4,510.5 | 479.0 | 9.42× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,365.0 | 250.0 | 9.46× faster |
| fabs | 1,024 elements | 2,134.5 | 225.0 | 9.49× faster |
| searchsorted | 3 elements | 963.5 | 101.5 | 9.49× faster |
| linalg.norm | 3 elements | 757.1 | 79.2 | 9.56× faster |
| Output reuse: any | 512 × 3, float64 | 4,870.0 | 505.0 | 9.64× faster |
| all | 3 elements | 1,106.6 | 113.7 | 9.73× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,665.0 | 170.0 | 9.79× faster |
| 2D vector length (norm) | pre-existing rows | 793.6 | 79.5 | 9.98× faster |
| 3D vector length (norm) | pre-existing rows | 796.9 | 79.2 | 10.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,150.0 | 600.0 | 10.25× faster |
| 2D vector distance | pre-existing rows | 1,049.7 | 102.4 | 10.25× faster |
| mean | 3 elements | 1,625.0 | 158.0 | 10.28× faster |
| Output reuse: mean | 8 × 3, float64 | 2,490.0 | 240.0 | 10.38× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,934.5 | 1,917.0 | 10.40× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 650.0 | 10.46× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| distance | 3 elements | 1,100.2 | 103.3 | 10.65× faster |
| nansum | 3 elements, finite/NaN | 2,343.5 | 220.0 | 10.65× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,410.0 | 780.0 | 10.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| Output reuse: all | 512 × 3, float64 | 5,000.0 | 460.0 | 10.87× faster |
| 3D vector distance | pre-existing rows | 1,134.5 | 102.0 | 11.12× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 290.0 | 11.17× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,030.0 | 180.0 | 11.28× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 600.0 | 11.42× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,909.5 | 1,635.0 | 11.57× faster |
| random.randint | 3 elements | 2,705.0 | 223.5 | 12.10× faster |
| determinant | 3 × 3 | 1,505.6 | 122.1 | 12.33× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,905.0 | 230.0 | 12.63× faster |
| normalize | 3 elements | 1,156.7 | 90.9 | 12.72× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,355.0 | 2,130.0 | 12.84× faster |
| linalg.det | 3 × 3 | 1,509.1 | 116.5 | 12.95× faster |
| Output reuse: std | 8 × 3, float64 | 5,900.0 | 450.0 | 13.11× faster |
| Output reuse: var | 8 × 3, float64 | 5,540.0 | 420.0 | 13.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,315.0 | 2,070.0 | 13.20× faster |
| linspace | 3 elements | 2,449.1 | 184.3 | 13.29× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,284.9 | 2,150.0 | 13.62× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,935.0 | 2,050.0 | 13.63× faster |
| 3D vector normalization | pre-existing rows | 1,235.7 | 89.7 | 13.78× faster |
| roll | 3 elements | 4,291.5 | 311.5 | 13.78× faster |
| tile | 3 elements | 1,955.5 | 140.0 | 13.97× faster |
| unique: return counts | 8 elements | 5,040.0 | 360.0 | 14.00× faster |
| 2D vector normalization | pre-existing rows | 1,232.8 | 87.8 | 14.04× faster |
| Arguments: unique equal nan | 8 elements | 4,970.0 | 350.0 | 14.20× faster |
| argwhere | 3 elements | 1,613.8 | 108.6 | 14.86× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,910.0 | 530.0 | 14.92× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,760.0 | 585.0 | 14.97× faster |
| nanmax | 3 elements, finite/NaN | 1,757.5 | 113.5 | 15.48× faster |
| Array protocol: contains | 3 int64 elements | 1,020.5 | 64.6 | 15.80× faster |
| nanmin | 3 elements, finite/NaN | 1,728.5 | 108.5 | 15.93× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,445.0 | 340.0 | 16.01× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,910.0 | 1,660.0 | 16.21× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,755.0 | 1,580.0 | 16.30× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,710.0 | 350.0 | 16.31× faster |
| Arguments: unique options | 8 elements | 8,990.0 | 540.0 | 16.65× faster |
| Arguments: var correction | 8 × 3, float64 | 5,700.0 | 340.0 | 16.76× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,345.0 | 1,550.0 | 17.00× faster |
| Arguments: std correction | 8 × 3, float64 | 5,975.0 | 350.0 | 17.07× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,710.0 | 1,555.0 | 17.18× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,035.0 | 340.0 | 17.75× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,745.0 | 300.0 | 19.15× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,200.0 | 800.0 | 20.25× faster |
| unique | 3 elements | 4,800.0 | 198.2 | 24.22× faster |
| std | 3 elements | 5,510.0 | 224.5 | 24.54× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,405.0 | 610.0 | 31.81× faster |
| unique: axis=0, return counts | 512 × 2 | 137,625.0 | 4,260.0 | 32.31× faster |
| isclose | 3 elements | 8,504.5 | 261.5 | 32.52× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,754.9 | 4,510.0 | 33.43× faster |
| unique: axis=0, return index | 8 × 2 | 17,055.0 | 500.0 | 34.11× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,065.0 | 625.0 | 35.30× faster |
| unique: axis=0, return index | 512 × 2 | 144,935.0 | 3,870.0 | 37.45× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 197,310.0 | 4,990.0 | 39.54× faster |
| unique: axis=0, return counts | 8 × 2 | 19,220.0 | 485.0 | 39.63× faster |
| allclose | 3 elements | 9,468.5 | 148.5 | 63.76× faster |
| cross | 3 elements | 11,331.0 | 95.6 | 118.53× faster |
| 3D vector cross product | pre-existing rows | 11,458.5 | 95.5 | 119.98× faster |
| Array protocol: repr | 3 int64 elements | 13,558.5 | 109.3 | 124.05× faster |
| coplanar | 4 points | 13,493.5 | 62.0 | 217.64× faster |
| coplanar | 1,024 points | 697,750.0 | 1,029.0 | 678.09× faster |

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
