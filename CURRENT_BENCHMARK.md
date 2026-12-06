# nvarray full benchmark

**2026-12-06 12:01 MST** · **2962 benchmark measurements** · **1481 NumPy comparisons**

nvarray faster than NumPy: **1190/1481**
Median nvarray vs NumPy: **1.88× faster** · Average nvarray vs NumPy: **2.54× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D paired-integer assignment **NumPy wins** | 8 × 12, bool, reversed | 900.0 | 3,800.0 | 4.22× slower |
| 2D paired-integer assignment **NumPy wins** | 8 × 12, bool, contiguous | 900.0 | 3,700.0 | 4.11× slower |
| 2D paired-integer assignment **NumPy wins** | 8 × 12, int64, reversed | 900.0 | 3,700.0 | 4.11× slower |
| 2D paired-integer assignment **NumPy wins** | 8 × 12, float64, contiguous | 900.0 | 3,600.0 | 4.00× slower |
| 2D paired-integer assignment **NumPy wins** | 8 × 12, int64, contiguous | 900.0 | 3,600.0 | 4.00× slower |
| 2D paired-integer assignment **NumPy wins** | 8 × 12, float64, reversed | 900.0 | 3,600.0 | 4.00× slower |
| 2D negative-stride slice assignment **NumPy wins** | 8 × 12, float64, contiguous | 600.0 | 1,600.0 | 2.67× slower |
| 2D negative-stride slice assignment **NumPy wins** | 8 × 12, int64, contiguous | 600.0 | 1,600.0 | 2.67× slower |
| 2D negative-stride slice assignment **NumPy wins** | 8 × 12, bool, contiguous | 600.0 | 1,600.0 | 2.67× slower |
| 2D negative-stride slice assignment **NumPy wins** | 8 × 12, float64, reversed | 600.0 | 1,600.0 | 2.67× slower |
| 2D negative-stride slice assignment **NumPy wins** | 8 × 12, int64, reversed | 600.0 | 1,600.0 | 2.67× slower |
| 2D negative-stride slice assignment **NumPy wins** | 8 × 12, bool, reversed | 600.0 | 1,600.0 | 2.67× slower |
| 2D reflected right shift **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 6,400.0 | 2.46× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,200.0 | 24,100.0 | 2.36× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 2,500.0 | 2.27× slower |
| 2D mod with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 7,600.0 | 16,999.5 | 2.24× slower |
| 2D reflected left shift **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 6,400.0 | 2.21× slower |
| 2D mod with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, contiguous | 7,650.0 | 16,800.0 | 2.20× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 7,600.0 | 16,650.0 | 2.19× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, contiguous | 7,700.0 | 16,650.0 | 2.16× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 7,700.0 | 16,400.0 | 2.13× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 2,600.0 | 2.08× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, contiguous | 7,800.0 | 16,100.0 | 2.06× slower |
| 2D mod with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 10,500.0 | 21,100.0 | 2.01× slower |
| 2D expm1 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,300.0 | 24,700.0 | 2.01× slower |
| 2D equal with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 7,400.0 | 14,800.0 | 2.00× slower |
| 2D where with reversed rows **NumPy wins** | 8 × 12 source, int64, contiguous | 1,100.0 | 2,200.0 | 2.00× slower |
| 2D where with reversed rows **NumPy wins** | 8 × 12 source, float64, reversed | 1,100.0 | 2,200.0 | 2.00× slower |
| 2D where with reversed rows **NumPy wins** | 8 × 12 source, bool, reversed | 1,100.0 | 2,200.0 | 2.00× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 10,700.0 | 21,200.0 | 1.98× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 10,800.0 | 21,100.0 | 1.95× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 13,100.0 | 25,500.0 | 1.95× slower |
| 2D mod with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 11,000.0 | 21,300.0 | 1.94× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 11,400.0 | 22,000.0 | 1.93× slower |
| 2D divide with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 13,700.0 | 1.93× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 10,900.0 | 21,000.0 | 1.93× slower |
| 2D mod with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 11,000.0 | 21,100.0 | 1.92× slower |
| 2D true divide with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 13,600.0 | 1.92× slower |
| 2D where with reversed rows **NumPy wins** | 8 × 12 source, int64, reversed | 1,150.0 | 2,200.0 | 1.91× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 10,900.0 | 20,849.5 | 1.91× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, bool, transposed-strided | 1,100.0 | 2,100.0 | 1.91× slower |
| 2D function less-than with reversed rows **NumPy wins** | 8 × 12 source, int64, contiguous | 1,100.0 | 2,100.0 | 1.91× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 11,500.0 | 21,900.0 | 1.90× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 11,600.0 | 21,900.0 | 1.89× slower |
| 2D mod with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 11,200.0 | 21,000.0 | 1.88× slower |
| 2D sinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 20,700.0 | 38,800.0 | 1.87× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 11,900.0 | 22,000.0 | 1.85× slower |
| 2D where with reversed rows **NumPy wins** | 8 × 12 source, float64, contiguous | 1,200.0 | 2,200.0 | 1.83× slower |
| 2D operator addition with reversed rows **NumPy wins** | 8 × 12 source, int64, contiguous | 1,200.0 | 2,200.0 | 1.83× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, int64, contiguous | 1,200.0 | 2,200.0 | 1.83× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, int64, reversed | 1,200.0 | 2,200.0 | 1.83× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, bool, reversed | 1,200.0 | 2,200.0 | 1.83× slower |
| 2D where with reversed rows **NumPy wins** | 8 × 12 source, bool, transposed-strided | 1,150.0 | 2,100.0 | 1.83× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 8 × 12 source, int64, contiguous | 1,150.0 | 2,100.0 | 1.83× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, int64, transposed-strided | 1,150.0 | 2,100.0 | 1.83× slower |
| 2D function less-than with reversed rows **NumPy wins** | 8 × 12 source, float64, contiguous | 1,150.0 | 2,100.0 | 1.83× slower |
| 2D function less-than with reversed rows **NumPy wins** | 8 × 12 source, bool, reversed | 1,150.0 | 2,099.5 | 1.83× slower |
| 2D operator addition with reversed rows **NumPy wins** | 8 × 12 source, bool, contiguous | 1,100.0 | 2,000.0 | 1.82× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 8 × 12 source, bool, transposed-strided | 1,100.0 | 2,000.0 | 1.82× slower |
| 2D function less-than with reversed rows **NumPy wins** | 8 × 12 source, bool, contiguous | 1,100.0 | 2,000.0 | 1.82× slower |
| 2D function less-than with reversed rows **NumPy wins** | 8 × 12 source, float64, transposed-strided | 1,100.0 | 2,000.0 | 1.82× slower |
| 2D function less-than with reversed rows **NumPy wins** | 8 × 12 source, bool, transposed-strided | 1,100.0 | 2,000.0 | 1.82× slower |
| 2D true divide with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 7,500.0 | 13,600.0 | 1.81× slower |
| 2D true divide with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 7,700.0 | 13,800.0 | 1.79× slower |
| 2D divide with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 7,800.0 | 13,900.0 | 1.78× slower |
| 2D arcsinh finite-domain **NumPy wins** | 48 × 64, float64, reversed | 22,200.0 | 39,549.5 | 1.78× slower |
| 2D where with reversed rows **NumPy wins** | 8 × 12 source, bool, contiguous | 1,200.0 | 2,100.0 | 1.75× slower |
| 2D where with reversed rows **NumPy wins** | 8 × 12 source, float64, transposed-strided | 1,200.0 | 2,100.0 | 1.75× slower |
| 2D where with reversed rows **NumPy wins** | 8 × 12 source, int64, transposed-strided | 1,200.0 | 2,100.0 | 1.75× slower |
| 2D operator addition with reversed rows **NumPy wins** | 8 × 12 source, int64, reversed | 1,200.0 | 2,100.0 | 1.75× slower |
| 2D operator addition with reversed rows **NumPy wins** | 8 × 12 source, bool, reversed | 1,200.0 | 2,100.0 | 1.75× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, bool, contiguous | 1,200.0 | 2,100.0 | 1.75× slower |
| 2D function less-than with reversed rows **NumPy wins** | 8 × 12 source, float64, reversed | 1,200.0 | 2,100.0 | 1.75× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 8 × 12 source, bool, contiguous | 1,150.0 | 2,000.0 | 1.74× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, float64, contiguous | 1,150.0 | 2,000.0 | 1.74× slower |
| 2D power with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 8,900.0 | 15,400.0 | 1.73× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, float64, reversed | 1,100.0 | 1,900.0 | 1.73× slower |
| 2D function addition with reversed rows **NumPy wins** | 8 × 12 source, float64, transposed-strided | 1,100.0 | 1,900.0 | 1.73× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,400.0 | 2,400.0 | 1.71× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,400.0 | 2,400.0 | 1.71× slower |
| 2D operator addition with reversed rows **NumPy wins** | 8 × 12 source, int64, transposed-strided | 1,200.0 | 2,050.0 | 1.71× slower |
| 2D power with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, contiguous | 9,000.0 | 15,350.0 | 1.71× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, reversed | 16,000.0 | 26,900.0 | 1.68× slower |
| 2D power with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 13,500.0 | 22,600.0 | 1.67× slower |
| 2D power with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 13,400.0 | 22,400.0 | 1.67× slower |
| 2D operator addition with reversed rows **NumPy wins** | 8 × 12 source, float64, contiguous | 1,200.0 | 2,000.0 | 1.67× slower |
| 2D operator addition with reversed rows **NumPy wins** | 8 × 12 source, bool, transposed-strided | 1,200.0 | 2,000.0 | 1.67× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 8 × 12 source, float64, contiguous | 1,200.0 | 2,000.0 | 1.67× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 8 × 12 source, float64, reversed | 1,200.0 | 2,000.0 | 1.67× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 8 × 12 source, int64, reversed | 1,200.0 | 2,000.0 | 1.67× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 8 × 12 source, bool, reversed | 1,200.0 | 2,000.0 | 1.67× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 8 × 12 source, float64, transposed-strided | 1,200.0 | 2,000.0 | 1.67× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 8 × 12 source, int64, transposed-strided | 1,200.0 | 2,000.0 | 1.67× slower |
| 2D function less-than with reversed rows **NumPy wins** | 8 × 12 source, int64, reversed | 1,200.0 | 2,000.0 | 1.67× slower |
| 2D function less-than with reversed rows **NumPy wins** | 8 × 12 source, int64, transposed-strided | 1,200.0 | 2,000.0 | 1.67× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,400.0 | 2,300.0 | 1.64× slower |
| 2D exp finite-domain **NumPy wins** | 48 × 64, float64, reversed | 10,100.0 | 16,500.0 | 1.63× slower |
| 2D power with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 13,550.0 | 22,000.0 | 1.62× slower |
| 2D power with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 13,750.0 | 22,200.0 | 1.61× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 1,450.0 | 1.61× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 1,500.0 | 2,400.0 | 1.60× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 17,200.0 | 27,500.0 | 1.60× slower |
| 2D operator addition with reversed rows **NumPy wins** | 8 × 12 source, float64, reversed | 1,200.0 | 1,900.0 | 1.58× slower |
| 2D operator addition with reversed rows **NumPy wins** | 8 × 12 source, float64, transposed-strided | 1,200.0 | 1,900.0 | 1.58× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 1,400.0 | 1.56× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 1,400.0 | 1.56× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 1,400.0 | 1.56× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 1,400.0 | 1.56× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 1,400.0 | 1.56× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 1,400.0 | 1.56× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 1,400.0 | 1.56× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 1,400.0 | 1.56× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 1,400.0 | 1.56× slower |
| 2D log2 finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,300.0 | 17,500.0 | 1.55× slower |
| 2D less equal with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 7,400.0 | 11,300.0 | 1.53× slower |
| 2D less with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 7,400.0 | 11,200.0 | 1.51× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,900.0 | 2,850.0 | 1.50× slower |
| 2D not equal with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 7,400.0 | 11,099.5 | 1.50× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 950.0 | 1,400.0 | 1.47× slower |
| concatenate unequal 2D shapes **NumPy wins** | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 950.0 | 1,400.0 | 1.47× slower |
| 2D multiply with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 7,000.0 | 10,300.0 | 1.47× slower |
| 2D greater equal with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 7,800.0 | 11,450.0 | 1.47× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,300.0 | 16,550.0 | 1.46× slower |
| 2D divide with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,300.0 | 13,600.0 | 1.46× slower |
| 2D subtract with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 6,750.0 | 9,700.0 | 1.44× slower |
| 2D Boolean mask selection **NumPy wins** | 8 × 12 source, int64, reversed | 700.0 | 1,000.0 | 1.43× slower |
| 2D Boolean mask selection **NumPy wins** | 8 × 12 source, float64, transposed-strided | 700.0 | 1,000.0 | 1.43× slower |
| 2D Boolean mask selection **NumPy wins** | 8 × 12 source, int64, transposed-strided | 700.0 | 1,000.0 | 1.43× slower |
| 2D Boolean mask assignment **NumPy wins** | 8 × 12, float64, reversed | 700.0 | 1,000.0 | 1.43× slower |
| 2D greater with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 8,100.0 | 11,400.0 | 1.41× slower |
| 2D add with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 7,000.0 | 9,700.0 | 1.39× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 2,400.0 | 3,300.0 | 1.38× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,600.0 | 1.33× slower |
| 2D axis 1 take **NumPy wins** | 8 × 12 source, float64, contiguous | 1,200.0 | 1,600.0 | 1.33× slower |
| 2D axis 1 take **NumPy wins** | 8 × 12 source, int64, contiguous | 1,200.0 | 1,600.0 | 1.33× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,400.0 | 3,200.0 | 1.33× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,400.0 | 3,200.0 | 1.33× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,700.0 | 1.31× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 1,700.0 | 1.31× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 1,700.0 | 1.31× slower |
| 2D axis 1 take **NumPy wins** | 48 × 64 source, float64, contiguous | 1,300.0 | 1,700.0 | 1.31× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, contiguous | 3,000.0 | 3,900.0 | 1.30× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,400.0 | 3,100.0 | 1.29× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 1,800.0 | 1.29× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 1,800.0 | 1.29× slower |
| 2D Boolean mask selection **NumPy wins** | 8 × 12 source, bool, transposed-strided | 700.0 | 900.0 | 1.29× slower |
| 2D axis 1 take **NumPy wins** | 48 × 64 source, bool, contiguous | 1,250.0 | 1,600.0 | 1.28× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 2,200.0 | 2,800.0 | 1.27× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,200.0 | 2,800.0 | 1.27× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 2,200.0 | 2,800.0 | 1.27× slower |
| 2D divide with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 7,300.0 | 9,200.0 | 1.26× slower |
| 2D true divide with masked broadcast output **NumPy wins** | 512 × 3, float64/int64, contiguous | 7,300.0 | 9,200.0 | 1.26× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 2,500.0 | 3,150.0 | 1.26× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 1,500.0 | 1.25× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,500.0 | 1.25× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 1,500.0 | 1.25× slower |
| 2D mod with masked broadcast output **NumPy wins** | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,500.0 | 1.25× slower |
| 2D mod with masked broadcast output **NumPy wins** | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 1,500.0 | 1.25× slower |
| 2D power with masked broadcast output **NumPy wins** | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,500.0 | 1.25× slower |
| 2D power with masked broadcast output **NumPy wins** | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 1,500.0 | 1.25× slower |
| 2D axis 1 take **NumPy wins** | 8 × 12 source, bool, contiguous | 1,200.0 | 1,500.0 | 1.25× slower |
| 2D Boolean mask selection **NumPy wins** | 8 × 12 source, float64, contiguous | 800.0 | 1,000.0 | 1.25× slower |
| 2D Boolean mask selection **NumPy wins** | 8 × 12 source, int64, contiguous | 800.0 | 1,000.0 | 1.25× slower |
| 2D Boolean mask selection **NumPy wins** | 8 × 12 source, bool, contiguous | 800.0 | 1,000.0 | 1.25× slower |
| 2D Boolean mask selection **NumPy wins** | 8 × 12 source, float64, reversed | 800.0 | 1,000.0 | 1.25× slower |
| 2D Boolean mask selection **NumPy wins** | 8 × 12 source, bool, reversed | 800.0 | 1,000.0 | 1.25× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, float64, contiguous | 2,200.0 | 2,750.0 | 1.25× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,200.0 | 2,750.0 | 1.25× slower |
| 2D Boolean mask assignment **NumPy wins** | 8 × 12, int64, reversed | 800.0 | 1,000.0 | 1.25× slower |
| 2D Boolean mask assignment **NumPy wins** | 8 × 12, bool, reversed | 800.0 | 1,000.0 | 1.25× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,300.0 | 4,100.0 | 1.24× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 2,500.0 | 3,100.0 | 1.24× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,500.0 | 3,100.0 | 1.24× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,600.0 | 1.23× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 1,600.0 | 1.23× slower |
| 2D mod with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,600.0 | 1.23× slower |
| 2D mod with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 1,600.0 | 1.23× slower |
| 2D mod with masked broadcast output **NumPy wins** | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 1,600.0 | 1.23× slower |
| 2D power with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,600.0 | 1.23× slower |
| 2D axis 1 take **NumPy wins** | 8 × 12 source, bool, reversed | 1,300.0 | 1,600.0 | 1.23× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,300.0 | 4,050.0 | 1.23× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 2,200.0 | 2,700.0 | 1.23× slower |
| 2D divide with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, contiguous | 7,700.0 | 9,400.0 | 1.22× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 2,300.0 | 2,800.0 | 1.22× slower |
| 2D remainder with masked broadcast output **NumPy wins** | 8 × 3, int64/float64, contiguous | 1,400.0 | 1,700.0 | 1.21× slower |
| 2D sinh finite-domain **NumPy wins** | 8 × 12, float64, reversed | 1,400.0 | 1,700.0 | 1.21× slower |
| 2D arcsinh finite-domain **NumPy wins** | 8 × 12, float64, reversed | 1,400.0 | 1,700.0 | 1.21× slower |
| 2D divide with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 7,500.0 | 9,100.0 | 1.21× slower |
| 2D true divide with masked broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 7,500.0 | 9,100.0 | 1.21× slower |
| 2D true divide with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, contiguous | 7,700.0 | 9,300.0 | 1.21× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,500.0 | 3,000.0 | 1.20× slower |
| 2D arcsin finite-domain **NumPy wins** | 8 × 12, float64, reversed | 1,100.0 | 1,300.0 | 1.18× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 2,200.0 | 2,600.0 | 1.18× slower |
| operator.left shift **NumPy wins** | 3 elements | 306.6 | 362.3 | 1.18× slower |
| 2D axis 1 take **NumPy wins** | 48 × 64 source, int64, contiguous | 1,400.0 | 1,650.0 | 1.18× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 4,800.0 | 1.17× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 4,800.0 | 1.17× slower |
| 2D divide with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,400.0 | 1.17× slower |
| 2D divide with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 1,400.0 | 1.17× slower |
| 2D log1p finite-domain **NumPy wins** | 8 × 12, float64, reversed | 1,200.0 | 1,400.0 | 1.17× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, bool, reversed | 3,000.0 | 3,500.0 | 1.17× slower |
| 3D vector batch norm along axis 1 **NumPy wins** | 512 × 3, float64, reversed | 7,300.0 | 8,500.0 | 1.16× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 79.0 | 1.16× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,500.0 | 2,900.0 | 1.16× slower |
| 2D operator less-than with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,500.0 | 2,900.0 | 1.16× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 8 × 3, int64/float64, contiguous | 1,400.0 | 1,600.0 | 1.14× slower |
| 2D floor divide with masked broadcast output **NumPy wins** | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 1,600.0 | 1.14× slower |
| 2D mod with masked broadcast output **NumPy wins** | 8 × 3, int64/float64, contiguous | 1,400.0 | 1,600.0 | 1.14× slower |
| 2D power with masked broadcast output **NumPy wins** | 8 × 3, int64/float64, contiguous | 1,400.0 | 1,600.0 | 1.14× slower |
| 2D power with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 1,600.0 | 1.14× slower |
| 2D power with masked broadcast output **NumPy wins** | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 1,600.0 | 1.14× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, reversed | 1,050.0 | 1,200.0 | 1.14× slower |
| 2D axis 1 take **NumPy wins** | 8 × 12 source, int64, reversed | 1,400.0 | 1,600.0 | 1.14× slower |
| 2D axis 1 take **NumPy wins** | 8 × 12 source, bool, transposed-strided | 1,400.0 | 1,600.0 | 1.14× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, int64, transposed-strided | 2,600.0 | 2,950.0 | 1.13× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, bool, reversed | 3,100.0 | 3,500.0 | 1.13× slower |
| 2D Boolean mask assignment **NumPy wins** | 8 × 12, float64, contiguous | 800.0 | 900.0 | 1.12× slower |
| 2D Boolean mask assignment **NumPy wins** | 8 × 12, int64, contiguous | 800.0 | 900.0 | 1.12× slower |
| 2D Boolean mask assignment **NumPy wins** | 8 × 12, bool, contiguous | 800.0 | 900.0 | 1.12× slower |
| 3D vector batch norm along axis 1 **NumPy wins** | 512 × 3, int64, contiguous | 7,500.0 | 8,400.0 | 1.12× slower |
| 3D vector batch norm along axis 1 **NumPy wins** | 512 × 3, int64, reversed | 7,700.0 | 8,600.0 | 1.12× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, float64, transposed-strided | 2,600.0 | 2,900.0 | 1.12× slower |
| 2D axis 1 take **NumPy wins** | 8 × 12 source, int64, transposed-strided | 1,400.0 | 1,550.0 | 1.11× slower |
| 2D logical xor with masked broadcast output **NumPy wins** | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 7,399.5 | 1.10× slower |
| 2D expm1 finite-domain **NumPy wins** | 8 × 12, float64, reversed | 1,100.0 | 1,200.0 | 1.09× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, reversed | 3,300.0 | 3,600.0 | 1.09× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, contiguous | 3,500.0 | 3,800.0 | 1.09× slower |
| 2D Boolean mask selection **NumPy wins** | 48 × 64 source, float64, reversed | 5,000.0 | 5,400.0 | 1.08× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, float64, reversed | 3,800.0 | 4,100.0 | 1.08× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,800.0 | 4,100.0 | 1.08× slower |
| 2D divide with masked broadcast output **NumPy wins** | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 1,400.0 | 1.08× slower |
| 2D divide with masked broadcast output **NumPy wins** | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 1,400.0 | 1.08× slower |
| 2D true divide with masked broadcast output **NumPy wins** | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 1,400.0 | 1.08× slower |
| 2D true divide with masked broadcast output **NumPy wins** | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 1,400.0 | 1.08× slower |
| 2D log10 finite-domain **NumPy wins** | 8 × 12, float64, reversed | 1,300.0 | 1,400.0 | 1.08× slower |
| 2D where with reversed rows **NumPy wins** | 48 × 64 source, bool, transposed-strided | 2,600.0 | 2,800.0 | 1.08× slower |
| 2D axis 1 take **NumPy wins** | 8 × 12 source, float64, reversed | 1,400.0 | 1,500.0 | 1.07× slower |
| 2D axis 1 take **NumPy wins** | 8 × 12 source, float64, transposed-strided | 1,400.0 | 1,500.0 | 1.07× slower |
| nansum **NumPy wins** | 1,024 elements, finite/NaN | 4,602.0 | 4,891.0 | 1.06× slower |
| 2D arctan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 800.0 | 850.0 | 1.06× slower |
| 2D Boolean mask selection **NumPy wins** | 48 × 64 source, int64, reversed | 5,000.0 | 5,300.0 | 1.06× slower |
| concatenate unequal 2D shapes **NumPy wins** | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,900.0 | 1.06× slower |
| 2D operator addition with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,600.0 | 3,800.0 | 1.06× slower |
| 2D function addition with reversed rows **NumPy wins** | 48 × 64 source, int64, reversed | 3,600.0 | 3,800.0 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 74.0 | 78.0 | 1.05× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 11,700.0 | 12,200.0 | 1.04× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 14,100.0 | 14,700.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 75.0 | 78.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 75.0 | 77.5 | 1.03× slower |
| 2D function less-than with reversed rows **NumPy wins** | 48 × 64 source, bool, reversed | 3,050.0 | 3,150.0 | 1.03× slower |
| 2D arccos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 14,300.0 | 14,450.0 | 1.01× slower |
| 2D cos finite-domain **NumPy wins** | 48 × 64, float64, reversed | 12,000.0 | 12,100.0 | 1.01× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 12,300.0 | 12,399.5 | 1.01× slower |
| maximum **NumPy wins** | 1,024 elements | 484.8 | 485.2 | 1.00× slower |
| minimum **NumPy wins** | 1,024 elements | 484.0 | 484.1 | 1.00× slower |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,800.0 | same speed |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 5,600.0 | same speed |
| 2D add with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 1,100.0 | same speed |
| 2D divide with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 1,300.0 | same speed |
| 2D divide with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 1,300.0 | same speed |
| 2D true divide with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 1,300.0 | same speed |
| 2D true divide with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 1,300.0 | same speed |
| 2D true divide with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 1,400.0 | same speed |
| 2D equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 1,100.0 | same speed |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 12,700.0 | same speed |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,800.0 | same speed |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 10,000.0 | same speed |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,200.0 | same speed |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,200.0 | same speed |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 21,800.0 | same speed |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 900.0 | same speed |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 12,100.0 | same speed |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 3,400.0 | same speed |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 3,400.0 | same speed |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 1,100.0 | same speed |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 1,000.0 | same speed |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 1,100.0 | same speed |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 1,000.0 | same speed |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,200.0 | 3,200.0 | same speed |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 3,200.0 | same speed |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 3,700.0 | same speed |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 3,100.0 | same speed |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 3,600.0 | same speed |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 3,700.0 | same speed |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 3,800.0 | same speed |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,550.0 | 12,500.0 | 1.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 15,500.0 | 1.01× faster |
| logical or | 1,024 elements | 812.6 | 806.7 | 1.01× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,700.0 | 12,600.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 19,900.0 | 1.01× faster |
| Array method: tolist | 1,024 elements | 16,612.5 | 16,314.0 | 1.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,450.0 | 5,300.0 | 1.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 3,500.0 | 1.03× faster |
| Array method: tolist | 3 elements | 138.1 | 133.9 | 1.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 4,150.0 | 1.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 4,050.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,844.7 | 88,503.2 | 1.04× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,750.0 | 6,500.0 | 1.04× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 7,400.0 | 1.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 4,900.0 | 1.04× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 1,050.0 | 1.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 4,000.0 | 1.05× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,050.0 | 1,000.0 | 1.05× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 3,900.0 | 1.05× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 900.0 | 1.06× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 900.0 | 1.06× faster |
| zeros | 1,024 elements | 230.4 | 217.4 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,502.3 | 74,033.3 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,700.0 | 1,600.0 | 1.06× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,700.0 | 6,300.0 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 222.2 | 208.4 | 1.07× faster |
| 2D true divide with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 1,300.0 | 1.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 5,200.0 | 1.08× faster |
| arange | 1,024 elements | 685.0 | 635.5 | 1.08× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 5,100.0 | 1.08× faster |
| empty | 3 elements | 145.6 | 134.7 | 1.08× faster |
| Array method: tolist.rows | 3 × 3 float64 | 239.5 | 221.0 | 1.08× faster |
| empty | 1,024 elements | 177.1 | 163.1 | 1.09× faster |
| Array method: reshape | 1,024 elements | 185.0 | 170.0 | 1.09× faster |
| operator.floordiv | 1,024 elements | 1,295.1 | 1,189.0 | 1.09× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D less with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 1,100.0 | 1.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 3,300.0 | 1.09× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,200.0 | 1,100.0 | 1.09× faster |
| Array method: reshape | 3 elements | 185.5 | 169.6 | 1.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 4,750.0 | 1.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 3,100.0 | 1.10× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,904.8 | 54,931.3 | 1.11× faster |
| zeros | 3 elements | 153.3 | 138.1 | 1.11× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 153.5 | 138.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 77,282.8 | 69,421.8 | 1.11× faster |
| power | 1,024 elements | 7,209.6 | 6,416.4 | 1.12× faster |
| logical xor | 1,024 elements | 934.2 | 831.0 | 1.12× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 1,600.0 | 1.12× faster |
| less | 1,024 elements | 434.5 | 382.3 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| arange | 3 elements | 325.0 | 283.6 | 1.15× faster |
| pow | 1,024 elements | 6,924.5 | 6,035.3 | 1.15× faster |
| nvarray | 1,024 elements | 228.2 | 198.5 | 1.15× faster |
| in-place mod | 1,024 elements | 2,300.0 | 2,000.0 | 1.15× faster |
| 2D logical xor with masked broadcast output | 512 × 3, float64/int64, contiguous | 8,300.0 | 7,200.0 | 1.15× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 8,300.0 | 1.16× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 5,100.0 | 1.16× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 950.0 | 1.16× faster |
| less equal | 1,024 elements | 437.2 | 376.3 | 1.16× faster |
| floor divide | 3 elements | 290.2 | 249.1 | 1.16× faster |
| Array method: tobytes | 3 elements | 103.0 | 88.3 | 1.17× faster |
| equal | 1,024 elements | 446.6 | 382.4 | 1.17× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 6,500.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 199.5 | 170.5 | 1.17× faster |
| Array method: transpose | 3 elements | 200.5 | 171.0 | 1.17× faster |
| minimum | 3 elements | 277.7 | 236.8 | 1.17× faster |
| greater | 1,024 elements | 447.5 | 380.0 | 1.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 2,500.0 | 1.18× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 1,600.0 | 1.19× faster |
| logical and | 1,024 elements | 816.7 | 686.6 | 1.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 4,100.0 | 1.20× faster |
| 2D add with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,400.0 | 1.21× faster |
| bitwise and | 3 elements | 269.7 | 223.2 | 1.21× faster |
| transpose | 16 × 64 | 328.0 | 271.0 | 1.21× faster |
| transpose | 1 × 3 | 327.5 | 270.5 | 1.21× faster |
| 2D multiply with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,150.0 | 5,900.0 | 1.21× faster |
| greater equal | 1,024 elements | 456.9 | 376.5 | 1.21× faster |
| in-place mod | 3 elements | 849.5 | 700.0 | 1.21× faster |
| arctan | 1,024 elements | 3,637.5 | 2,996.0 | 1.21× faster |
| maximum | 3 elements | 282.2 | 232.0 | 1.22× faster |
| greater | 3 elements | 269.9 | 221.0 | 1.22× faster |
| bitwise and | 1,024 elements | 514.6 | 421.3 | 1.22× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 6,300.0 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 900.0 | 1.22× faster |
| bitwise or | 1,024 elements | 516.3 | 422.4 | 1.22× faster |
| less | 3 elements | 275.5 | 224.3 | 1.23× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/float64, contiguous | 8,400.0 | 6,800.0 | 1.24× faster |
| bitwise or | 3 elements | 274.2 | 221.4 | 1.24× faster |
| bitwise xor | 3 elements | 277.1 | 223.0 | 1.24× faster |
| 2D logical xor with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 7,300.0 | 1.25× faster |
| equal | 3 elements | 280.6 | 224.5 | 1.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 800.0 | 1.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 800.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,759.5 | 1,407.0 | 1.25× faster |
| nvarray | 3 elements | 149.2 | 119.0 | 1.25× faster |
| true divide | 1,024 elements | 509.8 | 405.5 | 1.26× faster |
| left shift | 3 elements | 280.0 | 222.7 | 1.26× faster |
| greater equal | 3 elements | 282.2 | 224.3 | 1.26× faster |
| isfinite | 1,024 elements | 377.0 | 298.5 | 1.26× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 950.0 | 1.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 10,050.0 | 1.26× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,200.0 | 9,650.0 | 1.26× faster |
| negative | 1,024 elements | 405.7 | 320.4 | 1.27× faster |
| not equal | 3 elements | 281.6 | 221.9 | 1.27× faster |
| divide | 1,024 elements | 489.2 | 385.4 | 1.27× faster |
| less equal | 3 elements | 280.6 | 221.0 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 4,400.0 | 1.27× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,150.0 | 900.0 | 1.28× faster |
| random.rand | 1,024 elements | 4,018.5 | 3,144.0 | 1.28× faster |
| 2D subtract with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 5,550.0 | 1.28× faster |
| right shift | 3 elements | 280.0 | 218.7 | 1.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,000.0 | 9,350.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place floor divide | 3 elements | 900.0 | 700.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,100.0 | 9,400.0 | 1.29× faster |
| subtract | 1,024 elements | 456.7 | 354.7 | 1.29× faster |
| bitwise xor | 1,024 elements | 549.1 | 426.0 | 1.29× faster |
| isnan | 1,024 elements | 379.0 | 294.0 | 1.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 10,000.0 | 1.29× faster |
| 2D add with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 7,100.0 | 5,500.0 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,749.5 | 9,100.0 | 1.29× faster |
| right shift | 1,024 elements | 604.0 | 466.9 | 1.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 9,800.0 | 1.30× faster |
| operator.xor | 1,024 elements | 540.7 | 416.4 | 1.30× faster |
| Array method: ravel | 1,024 elements | 117.6 | 90.1 | 1.31× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 13,450.0 | 10,300.0 | 1.31× faster |
| Array method: ravel | 3 elements | 117.7 | 90.1 | 1.31× faster |
| 2D logical and with masked broadcast output | 512 × 3, float64/int64, contiguous | 8,100.0 | 6,200.0 | 1.31× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,500.0 | 1.31× faster |
| sign | 1,024 elements | 757.0 | 579.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 4,200.0 | 1.31× faster |
| 2D add with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,600.0 | 5,800.0 | 1.31× faster |
| squeeze | 1 × 16 × 64 | 245.0 | 186.5 | 1.31× faster |
| 2D logical and with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,150.0 | 6,200.0 | 1.31× faster |
| imag | 1,024 elements | 332.5 | 252.5 | 1.32× faster |
| left shift | 1,024 elements | 559.4 | 424.4 | 1.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,200.0 | 1.32× faster |
| isinf | 1,024 elements | 379.0 | 287.5 | 1.32× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,400.0 | 5,600.0 | 1.32× faster |
| multiply | 1,024 elements | 484.6 | 365.9 | 1.32× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/float64, contiguous | 8,100.0 | 6,100.0 | 1.33× faster |
| not equal | 1,024 elements | 487.0 | 365.7 | 1.33× faster |
| 2D less with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 800.0 | 600.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 600.0 | 1.33× faster |
| sqrt | 1,024 elements | 633.0 | 474.2 | 1.33× faster |
| 2D logical or with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,150.0 | 6,100.0 | 1.34× faster |
| floor | 1,024 elements | 413.9 | 309.2 | 1.34× faster |
| 2D logical or with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,300.0 | 6,200.0 | 1.34× faster |
| operator.floordiv | 3 elements | 302.0 | 225.3 | 1.34× faster |
| 2D logical or with masked broadcast output | 512 × 3, float64/int64, contiguous | 8,200.0 | 6,100.0 | 1.34× faster |
| operator.left shift | 1,024 elements | 594.8 | 442.3 | 1.34× faster |
| hypot | 1,024 elements | 4,497.8 | 3,342.9 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,149.5 | 1.35× faster |
| 2D logical xor with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,200.0 | 6,800.0 | 1.35× faster |
| absolute | 1,024 elements | 428.0 | 314.1 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,200.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,200.0 | 1.36× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,800.0 | 1.37× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/float64, contiguous | 8,100.0 | 5,900.0 | 1.37× faster |
| add | 1,024 elements | 486.6 | 354.4 | 1.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,200.0 | 1,600.0 | 1.38× faster |
| ceil | 1,024 elements | 415.4 | 302.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,600.0 | 5,500.0 | 1.38× faster |
| abs | 1,024 elements | 431.4 | 311.8 | 1.38× faster |
| operator.xor | 3 elements | 311.8 | 224.6 | 1.39× faster |
| 2D logical and with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 8,200.0 | 5,900.0 | 1.39× faster |
| unique | 1,024 elements | 8,783.0 | 6,298.4 | 1.39× faster |
| interp | 1,024 elements | 3,435.0 | 2,448.0 | 1.40× faster |
| count nonzero | 1,024 elements | 533.5 | 380.0 | 1.40× faster |
| operator.right shift | 1,024 elements | 637.5 | 453.6 | 1.41× faster |
| 2D multiply with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,200.0 | 5,100.0 | 1.41× faster |
| fromiter | 1,024 elements | 14,174.5 | 10,030.5 | 1.41× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 3,750.0 | 1.41× faster |
| 2D multiply with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 5,300.0 | 1.42× faster |
| operator.right shift | 3 elements | 315.3 | 222.8 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,600.0 | 1.42× faster |
| 2D add with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,650.0 | 5,400.0 | 1.42× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 1,200.0 | 1.42× faster |
| random.seed | seed value | 1,447.5 | 1,018.0 | 1.42× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Array method: copy | 3 elements | 185.3 | 129.7 | 1.43× faster |
| linalg.det | 32 × 32 | 6,699.6 | 4,680.7 | 1.43× faster |
| 2D subtract with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,300.0 | 5,100.0 | 1.43× faster |
| divmod | 1,024 elements | 5,530.0 | 3,859.9 | 1.43× faster |
| 2D add with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,450.0 | 5,200.0 | 1.43× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,600.0 | 5,300.0 | 1.43× faster |
| determinant | 32 × 32 | 6,676.5 | 4,647.1 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,500.0 | 1.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,900.0 | 3,400.0 | 1.44× faster |
| logical not | 1,024 elements | 728.4 | 504.7 | 1.44× faster |
| array | 3 elements | 237.7 | 164.4 | 1.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,650.0 | 7,300.0 | 1.46× faster |
| 2D add with masked broadcast output | 512 × 3, float64/int64, contiguous | 7,300.0 | 5,000.0 | 1.46× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 5,200.0 | 1.46× faster |
| squeeze | 1 × 3 | 239.0 | 163.5 | 1.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 7,000.0 | 1.47× faster |
| arcsinh | 1,024 elements | 7,229.5 | 4,911.5 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 3,600.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| fmax | 1,024 elements | 459.5 | 311.5 | 1.48× faster |
| array split | 1,024 elements | 4,681.5 | 3,167.5 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,300.0 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 5,200.0 | 1.48× faster |
| atleast 1d | 3 elements | 214.0 | 144.5 | 1.48× faster |
| Array method: astype | 1,024 elements | 484.4 | 326.9 | 1.48× faster |
| atleast 1d | 1,024 elements | 218.5 | 147.0 | 1.49× faster |
| concatenate | 3 elements | 405.5 | 272.5 | 1.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,300.0 | 6,900.0 | 1.49× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,850.0 | 8,600.0 | 1.49× faster |
| Array method: copy | 1,024 elements | 347.3 | 232.2 | 1.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,900.0 | 7,950.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/float64, contiguous | 7,500.0 | 5,000.0 | 1.50× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 600.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 2,075.3 | 1,378.7 | 1.51× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,500.0 | 7,600.0 | 1.51× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 5,000.0 | 1.52× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,800.0 | 7,750.0 | 1.52× faster |
| deg2rad | 3 elements | 244.0 | 160.2 | 1.52× faster |
| radians | 3 elements | 244.7 | 160.5 | 1.52× faster |
| float64 | scalar 1,024 | 123.5 | 81.0 | 1.52× faster |
| 2D subtract with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,700.0 | 5,050.0 | 1.52× faster |
| concatenate | 1,024 elements | 734.5 | 481.5 | 1.53× faster |
| flip | 3 elements | 370.0 | 242.5 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,700.0 | 7,000.0 | 1.53× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,000.0 | 8,500.0 | 1.53× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 1,700.0 | 1.53× faster |
| split | 1,024 elements | 5,223.0 | 3,414.0 | 1.53× faster |
| flip | 1,024 elements | 369.5 | 241.5 | 1.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,900.0 | 3,200.0 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| bincount | 3 elements | 255.5 | 166.5 | 1.53× faster |
| unique with inverse indices | 512 elements, int64, reversed | 12,000.0 | 7,800.0 | 1.54× faster |
| indices | 32 × 32 | 2,487.0 | 1,614.0 | 1.54× faster |
| 2D less with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,600.0 | 4,900.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| rad2deg | 3 elements | 247.5 | 159.0 | 1.56× faster |
| bitwise invert | 1,024 elements | 486.6 | 312.1 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,500.0 | 1.56× faster |
| around.decimals | 1,024 elements | 2,254.0 | 1,442.0 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,900.0 | 7,600.0 | 1.57× faster |
| invert | 1,024 elements | 494.7 | 315.9 | 1.57× faster |
| floor divide | 1,024 elements | 5,111.9 | 3,262.3 | 1.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| trunc | 1,024 elements | 419.0 | 266.5 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,650.0 | 7,400.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,900.0 | 1.58× faster |
| square | 1,024 elements | 409.5 | 259.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,635.9 | 12,360.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,200.0 | 1.59× faster |
| random.uniform | 1,024 elements | 5,035.5 | 3,163.5 | 1.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,700.0 | 1.59× faster |
| 2D not equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,899.5 | 1.59× faster |
| iterable | 1,024 elements | 118.0 | 74.0 | 1.59× faster |
| degrees | 3 elements | 243.3 | 152.5 | 1.60× faster |
| iterable | 3 elements | 117.5 | 73.5 | 1.60× faster |
| 2D less with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,450.0 | 5,900.0 | 1.60× faster |
| pow | 3 elements | 280.5 | 175.1 | 1.60× faster |
| log1p | 1,024 elements | 5,327.0 | 3,324.0 | 1.60× faster |
| round.decimals | 1,024 elements | 2,293.0 | 1,429.5 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,900.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 1,900.0 | 1.61× faster |
| bitwise not | 1,024 elements | 480.1 | 299.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,050.0 | 8,100.0 | 1.61× faster |
| mod | 3 elements | 279.0 | 173.1 | 1.61× faster |
| array split | 3 elements | 4,066.5 | 2,521.0 | 1.61× faster |
| take | 1,024 elements | 1,355.5 | 839.0 | 1.62× faster |
| fmin | 1,024 elements | 495.0 | 305.5 | 1.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,850.0 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 3,450.0 | 1.62× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 3,450.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 800.0 | 1.62× faster |
| cumsum | 1,024 elements | 4,692.5 | 2,884.5 | 1.63× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/int64, contiguous | 8,500.0 | 5,200.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 7,700.0 | 1.64× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 550.0 | 1.64× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 1,950.0 | 1.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,300.0 | 8,100.0 | 1.64× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 700.0 | 1.64× faster |
| 2D greater with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| 2D greater equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| split | 3 elements | 4,613.5 | 2,801.5 | 1.65× faster |
| remainder | 3 elements | 287.7 | 174.7 | 1.65× faster |
| empty like | 1,024 elements | 245.0 | 148.5 | 1.65× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 2,600.0 | 1.65× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/int64, contiguous | 7,949.5 | 4,800.0 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 6,500.0 | 1.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,300.0 | 7,400.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 7,600.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,300.0 | 6,750.0 | 1.67× faster |
| var | 3 elements | 5,045.0 | 3,012.0 | 1.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 7,100.0 | 1.68× faster |
| 2D less equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,600.0 | 1.68× faster |
| 2D equal with masked broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 5,600.0 | 1.68× faster |
| signbit | 1,024 elements | 353.5 | 210.5 | 1.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,100.0 | 7,800.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,349.5 | 800.0 | 1.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,000.0 | 7,700.0 | 1.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 7,700.0 | 1.69× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,200.0 | 7,800.0 | 1.69× faster |
| fmin.different | 1,024 elements | 446.0 | 263.5 | 1.69× faster |
| fabs | 3 elements | 245.5 | 144.5 | 1.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| rint | 1,024 elements | 408.0 | 239.0 | 1.71× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,500.0 | 1.71× faster |
| conjugate | 3 elements | 248.5 | 145.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 3,800.0 | 1.71× faster |
| power | 3 elements | 285.7 | 166.9 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,150.0 | 1.72× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 1,100.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,200.0 | 7,050.0 | 1.73× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,050.0 | 5,799.5 | 1.73× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,400.0 | 1.73× faster |
| var | 1,024 elements | 6,197.0 | 3,569.5 | 1.74× faster |
| prod | 1,024 elements | 2,333.0 | 1,343.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D not equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,900.0 | 5,700.0 | 1.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 6,500.0 | 1.74× faster |
| mod | 1,024 elements | 5,101.0 | 2,933.9 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 6,900.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,050.0 | 6,350.0 | 1.74× faster |
| 2D not equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,400.0 | 1.74× faster |
| remainder | 1,024 elements | 5,159.9 | 2,954.5 | 1.75× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| fromiter | 3 elements | 456.0 | 260.0 | 1.75× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 5,749.5 | 1.76× faster |
| log2 | 1,024 elements | 3,862.0 | 2,193.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| copy | 1,024 elements | 492.5 | 279.5 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D greater with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 5,600.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,900.0 | 2,200.0 | 1.77× faster |
| log | 1,024 elements | 3,879.0 | 2,183.0 | 1.78× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,057.4 | 11,849.0 | 1.78× faster |
| expm1 | 1,024 elements | 4,058.0 | 2,280.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,300.0 | 1.78× faster |
| 2D greater equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 5,550.0 | 1.78× faster |
| square | 3 elements | 248.5 | 139.0 | 1.79× faster |
| arcsinh | 3 elements | 271.0 | 151.5 | 1.79× faster |
| copysign | 3 elements | 258.5 | 144.5 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 2,400.0 | 1.79× faster |
| sinh | 3 elements | 266.5 | 148.5 | 1.79× faster |
| 2D less with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,400.0 | 1.80× faster |
| Array method: all | 1,024 elements | 856.1 | 476.3 | 1.80× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| empty like | 3 elements | 225.0 | 125.0 | 1.80× faster |
| exp | 1,024 elements | 3,782.5 | 2,097.0 | 1.80× faster |
| imag | 3 elements | 212.0 | 117.5 | 1.80× faster |
| arcsin | 1,024 elements | 4,345.0 | 2,403.0 | 1.81× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 388.0 | 214.5 | 1.81× faster |
| fmin | 3 elements | 282.5 | 156.0 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D greater with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,350.0 | 1.81× faster |
| 2D greater equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 5,400.0 | 1.81× faster |
| rint | 3 elements | 236.0 | 129.5 | 1.82× faster |
| fmax | 3 elements | 268.0 | 147.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 3,400.0 | 1.82× faster |
| moveaxis | 1 × 3 | 2,194.5 | 1,202.5 | 1.82× faster |
| isfinite | 3 elements | 261.0 | 143.0 | 1.83× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,250.0 | 1.83× faster |
| logical or | 3 elements | 278.7 | 152.3 | 1.83× faster |
| arcsin | 3 elements | 254.5 | 139.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 3,600.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,900.0 | 5,400.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| column stack | 1,024 elements | 1,793.0 | 977.0 | 1.84× faster |
| log10 | 3 elements | 255.5 | 139.0 | 1.84× faster |
| frombuffer.writable | 1,024 elements | 201.5 | 109.0 | 1.85× faster |
| 2D less with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 5,400.0 | 1.85× faster |
| vecdot | 1,024 elements | 859.5 | 464.0 | 1.85× faster |
| logical xor | 3 elements | 284.7 | 153.6 | 1.85× faster |
| bincount | 1,024 elements | 1,319.5 | 711.0 | 1.86× faster |
| atleast 2d | 3 elements | 408.5 | 220.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,800.0 | 1.86× faster |
| expm1 | 3 elements | 255.0 | 137.0 | 1.86× faster |
| operator.divmod | 3 elements | 641.6 | 344.6 | 1.86× faster |
| ndim | 1,024 elements | 170.0 | 91.0 | 1.87× faster |
| frombuffer.writable | 3 elements | 205.5 | 110.0 | 1.87× faster |
| logical and | 3 elements | 279.8 | 149.6 | 1.87× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,500.0 | 2,400.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical and with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 800.0 | 1.88× faster |
| 2D equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,000.0 | 1.88× faster |
| log1p | 3 elements | 260.5 | 138.5 | 1.88× faster |
| 2D less with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 5,200.0 | 1.88× faster |
| isinf | 3 elements | 251.0 | 133.0 | 1.89× faster |
| subtract | 3 elements | 278.1 | 147.3 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| cos | 1,024 elements | 4,262.3 | 2,252.1 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,650.0 | 1,400.0 | 1.89× faster |
| atleast 2d | 1,024 elements | 400.5 | 211.5 | 1.89× faster |
| ndim | 3 elements | 169.5 | 89.5 | 1.89× faster |
| isnan | 3 elements | 255.5 | 134.5 | 1.90× faster |
| arctan | 3 elements | 255.5 | 134.5 | 1.90× faster |
| 2D less equal with masked broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,100.0 | 1.90× faster |
| 2D less equal with masked broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 5,200.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| log2 | 3 elements | 252.5 | 132.5 | 1.91× faster |
| diagonal | 1 × 3 | 500.5 | 262.0 | 1.91× faster |
| trunc | 3 elements | 260.0 | 136.0 | 1.91× faster |
| divide | 3 elements | 269.4 | 140.9 | 1.91× faster |
| signbit | 3 elements | 251.5 | 131.5 | 1.91× faster |
| moveaxis | 16 × 64 | 2,132.5 | 1,113.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.0 | 1,800.0 | 1.92× faster |
| interp.periodic | 1,024 elements | 26,256.4 | 13,698.5 | 1.92× faster |
| arctan2 | 3 elements | 296.2 | 154.5 | 1.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,600.0 | 1.92× faster |
| true divide | 3 elements | 271.7 | 141.1 | 1.93× faster |
| tan | 3 elements | 251.7 | 130.7 | 1.93× faster |
| cos | 3 elements | 242.0 | 125.6 | 1.93× faster |
| multiply | 3 elements | 283.9 | 147.0 | 1.93× faster |
| normalize | 1,024 elements | 2,006.2 | 1,036.6 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D logical xor with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 800.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,500.0 | 8,500.0 | 1.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,200.0 | 8,300.0 | 1.95× faster |
| add | 3 elements | 276.2 | 141.3 | 1.95× faster |
| diagonal | 32 × 32 | 511.5 | 260.0 | 1.97× faster |
| ceil | 3 elements | 237.0 | 120.2 | 1.97× faster |
| linalg.norm | 1,024 elements | 1,289.5 | 653.1 | 1.97× faster |
| iscomplexobj | 3 elements | 197.5 | 100.0 | 1.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 8,100.0 | 1.98× faster |
| rollaxis | 1 × 3 | 523.5 | 265.0 | 1.98× faster |
| hypot | 3 elements | 283.2 | 142.7 | 1.98× faster |
| tan | 1,024 elements | 4,468.1 | 2,248.6 | 1.99× faster |
| Array method: astype | 3 elements | 247.3 | 124.4 | 1.99× faster |
| vecdot | 3 elements | 437.5 | 219.5 | 1.99× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D add with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D subtract with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D greater equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical and with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D logical or with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D logical or with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| sin | 3 elements | 260.6 | 130.3 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| rollaxis | 16 × 64 | 530.5 | 265.0 | 2.00× faster |
| copy | 3 elements | 318.5 | 158.5 | 2.01× faster |
| bitwise not | 3 elements | 245.8 | 122.3 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,500.0 | 8,199.5 | 2.01× faster |
| positive | 3 elements | 248.7 | 123.0 | 2.02× faster |
| invert | 3 elements | 247.1 | 122.2 | 2.02× faster |
| exp | 3 elements | 267.0 | 132.0 | 2.02× faster |
| iscomplexobj | 1,024 elements | 201.5 | 99.5 | 2.03× faster |
| arccos | 3 elements | 254.4 | 125.5 | 2.03× faster |
| bitwise invert | 3 elements | 248.3 | 122.3 | 2.03× faster |
| logical not | 3 elements | 243.7 | 120.0 | 2.03× faster |
| fmin.different | 3 elements | 242.5 | 119.0 | 2.04× faster |
| 3D vector addition | pre-existing rows | 304.3 | 148.9 | 2.04× faster |
| copysign | 1,024 elements | 713.5 | 349.0 | 2.04× faster |
| 3D vector component-wise multiplication | pre-existing rows | 305.3 | 149.0 | 2.05× faster |
| 2D vector component-wise multiplication | pre-existing rows | 302.1 | 147.4 | 2.05× faster |
| vstack | 1,024 elements | 1,700.0 | 827.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 800.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| floor | 3 elements | 248.7 | 120.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,800.0 | 5,200.0 | 2.08× faster |
| 2D vector subtraction | pre-existing rows | 302.3 | 145.4 | 2.08× faster |
| sqrt | 3 elements | 242.8 | 116.7 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,100.0 | 2.09× faster |
| 3D vector subtraction | pre-existing rows | 301.2 | 142.8 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,650.0 | 2,200.0 | 2.11× faster |
| repeat | 1,024 elements | 1,975.0 | 931.0 | 2.12× faster |
| sinh | 1,024 elements | 6,933.0 | 3,267.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,900.0 | 2.12× faster |
| diag | 32 elements | 959.5 | 452.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,399.5 | 1,600.0 | 2.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,400.0 | 2.12× faster |
| 2D logical xor with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| sign | 3 elements | 265.4 | 124.7 | 2.13× faster |
| frombuffer | 3 elements | 232.0 | 109.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 2,300.0 | 2.13× faster |
| diag | 3 elements | 753.5 | 352.0 | 2.14× faster |
| negative | 3 elements | 252.6 | 118.0 | 2.14× faster |
| 2D logical and with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,800.0 | 1,300.0 | 2.15× faster |
| unravel index | 3 elements | 530.0 | 245.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D add with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D subtract with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D multiply with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with masked broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D not equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D vector addition | pre-existing rows | 306.1 | 141.1 | 2.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D vector unary plus | pre-existing rows | 268.2 | 123.2 | 2.18× faster |
| real | 3 elements | 157.0 | 72.0 | 2.18× faster |
| real | 1,024 elements | 157.0 | 72.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| column stack | 3 elements | 1,191.5 | 545.5 | 2.18× faster |
| frombuffer | 1,024 elements | 237.5 | 108.5 | 2.19× faster |
| size | 3 elements | 208.0 | 95.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,100.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,300.0 | 2.19× faster |
| 3D vector absolute value | pre-existing rows | 256.3 | 116.8 | 2.19× faster |
| isscalar | 3 elements | 528.0 | 240.5 | 2.20× faster |
| eye | 2 × 2 | 784.0 | 356.5 | 2.20× faster |
| 2D vector absolute value | pre-existing rows | 254.3 | 115.6 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| abs | 3 elements | 257.2 | 116.6 | 2.21× faster |
| absolute | 3 elements | 257.3 | 116.4 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 2,300.0 | 2.22× faster |
| 3D vector unary plus | pre-existing rows | 268.8 | 120.8 | 2.23× faster |
| size | 1,024 elements | 210.5 | 94.5 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,700.0 | 4,800.0 | 2.23× faster |
| 2D vector component-wise division | pre-existing rows | 295.4 | 132.5 | 2.23× faster |
| eye | 32 × 32 | 1,086.0 | 487.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,300.0 | 2.23× faster |
| isscalar | 1,024 elements | 534.0 | 239.0 | 2.23× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| in-place bitwise and | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise xor | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| vstack | 3 elements | 1,369.0 | 605.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 3D vector negation | pre-existing rows | 270.6 | 118.6 | 2.28× faster |
| iscomplex | 1,024 elements | 444.5 | 194.5 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| arccos | 1,024 elements | 4,366.3 | 1,904.3 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,550.0 | 5,900.0 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 295.7 | 128.7 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,650.0 | 1,150.0 | 2.30× faster |
| unravel index | 1,024 elements | 1,786.5 | 775.0 | 2.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,200.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 5,600.0 | 2.32× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,500.0 | 3,200.0 | 2.34× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,500.0 | 3,200.0 | 2.34× faster |
| full like | 1,024 elements | 884.5 | 376.0 | 2.35× faster |
| sort | 3 elements, non-monotonic | 594.0 | 252.0 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 550.0 | 2.36× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 550.0 | 2.36× faster |
| 2D vector negation | pre-existing rows | 272.8 | 115.3 | 2.37× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,300.0 | 5,600.0 | 2.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,600.0 | 3,200.0 | 2.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,600.0 | 3,200.0 | 2.38× faster |
| iscomplex | 3 elements | 403.5 | 169.5 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 2,050.0 | 2.39× faster |
| full | 1,024 elements | 721.0 | 300.5 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| array equiv | 1,024 elements | 1,405.5 | 585.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 2,700.0 | 2.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,900.0 | 2.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 7,000.0 | 2,900.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| array equal | 1,024 elements | 1,188.5 | 491.0 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,100.0 | 5,400.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D logical xor with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| nonzero | 3 elements | 433.5 | 178.5 | 2.43× faster |
| searchsorted | 1,024 elements | 9,847.0 | 4,047.5 | 2.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 3,000.0 | 2.43× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 3,000.0 | 2.43× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 3,000.0 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 899.5 | 2.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,099.5 | 2,900.0 | 2.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,100.0 | 2,900.0 | 2.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 8,000.0 | 3,249.5 | 2.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,400.0 | 3,000.0 | 2.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,900.0 | 3,200.0 | 2.47× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,700.0 | 2.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,700.0 | 2.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,700.0 | 2.48× faster |
| Array method: prod | 3 elements | 448.0 | 180.5 | 2.48× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 2,900.0 | 2.48× faster |
| stack | 3 elements | 1,395.8 | 561.7 | 2.48× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,750.0 | 2,700.0 | 2.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 6,800.0 | 2.50× faster |
| Array method: max | 1,024 elements | 514.1 | 205.4 | 2.50× faster |
| result type | 3 elements | 181.2 | 72.3 | 2.51× faster |
| conjugate | 1,024 elements | 666.5 | 265.0 | 2.52× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,150.0 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,150.0 | 2.52× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,150.0 | 2.52× faster |
| Array method: min | 1,024 elements | 517.6 | 205.1 | 2.52× faster |
| result type | 1,024 elements | 182.4 | 72.1 | 2.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 8,100.0 | 3,200.0 | 2.53× faster |
| round.decimals | 3 elements | 1,715.0 | 677.5 | 2.53× faster |
| array equiv | 3 elements | 1,099.0 | 434.0 | 2.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,400.0 | 2.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,100.0 | 2,800.0 | 2.54× faster |
| ones | 1,024 elements | 854.7 | 336.6 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| stack | 1,024 elements | 1,917.4 | 752.2 | 2.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,150.0 | 2,800.0 | 2.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,550.0 | 2,950.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 306.5 | 119.5 | 2.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,500.0 | 2,900.0 | 2.59× faster |
| around.decimals | 3 elements | 1,739.0 | 671.0 | 2.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,300.0 | 3,200.0 | 2.59× faster |
| array equal | 3 elements | 890.0 | 343.0 | 2.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 3,000.0 | 2.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,800.0 | 3,000.0 | 2.60× faster |
| 2D less with masked broadcast output | 8 × 3, float64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with masked broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| positive | 1,024 elements | 664.3 | 254.8 | 2.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,800.0 | 2.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,950.0 | 2.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,050.0 | 2,700.0 | 2.61× faster |
| bool | scalar 3 | 186.0 | 71.0 | 2.62× faster |
| diff | 1,024 elements | 1,599.5 | 610.5 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,600.0 | 2,900.0 | 2.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,349.5 | 2,800.0 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| shape | 1,024 elements | 193.0 | 73.5 | 2.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 2,700.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,700.0 | 6,350.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 4,250.0 | 2.64× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 3 elements | 192.5 | 73.0 | 2.64× faster |
| bool | scalar 1,024 | 186.0 | 70.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 6,100.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,700.0 | 1,400.0 | 2.64× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 2,900.0 | 2.66× faster |
| broadcast shapes | 3 elements | 957.0 | 359.5 | 2.66× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,350.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,550.0 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,200.0 | 2,700.0 | 2.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 8,000.0 | 3,000.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| broadcast shapes | 1,024 elements | 952.0 | 357.0 | 2.67× faster |
| random.rand | 3 elements | 467.5 | 175.0 | 2.67× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,000.0 | 2.68× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,750.0 | 1,400.0 | 2.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,150.0 | 800.0 | 2.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,300.0 | 2.69× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,800.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,900.0 | 2,900.0 | 2.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,900.0 | 2,900.0 | 2.72× faster |
| sin | 1,024 elements | 4,164.2 | 1,525.9 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,100.0 | 2,600.0 | 2.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,650.0 | 2,800.0 | 2.73× faster |
| outer | 1,024 elements | 6,815.0 | 2,490.5 | 2.74× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,500.0 | 6,000.0 | 2.75× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,850.0 | 2.75× faster |
| random.randint | 1,024 elements | 9,256.5 | 3,360.5 | 2.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,050.0 | 2.76× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,800.0 | 2,800.0 | 2.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,100.0 | 2,900.0 | 2.79× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| divmod | 3 elements | 624.1 | 222.8 | 2.80× faster |
| ones like | 1,024 elements | 1,013.5 | 359.5 | 2.82× faster |
| nonzero | 1,024 elements | 2,399.5 | 850.5 | 2.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,750.0 | 2.84× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| arctan2 | 1,024 elements | 8,881.3 | 3,098.6 | 2.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 750.0 | 2.87× faster |
| isneginf | 1,024 elements | 1,179.5 | 411.0 | 2.87× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| nanmax | 1,024 elements, finite/NaN | 1,815.0 | 629.5 | 2.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,350.0 | 1,500.0 | 2.90× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,250.0 | 2,150.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| squared distance | 1,024 elements | 1,367.8 | 464.5 | 2.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 1,000.0 | 2.95× faster |
| nanmin | 1,024 elements, finite/NaN | 1,854.0 | 627.0 | 2.96× faster |
| identity | 2 × 2 | 1,121.5 | 378.5 | 2.96× faster |
| count nonzero | 3 elements | 234.5 | 78.5 | 2.99× faster |
| flatnonzero | 1,024 elements | 2,882.0 | 961.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| meshgrid | two 32-element vectors | 8,349.5 | 2,782.0 | 3.00× faster |
| identity | 32 × 32 | 1,490.5 | 495.5 | 3.01× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 950.0 | 3.05× faster |
| log10 | 1,024 elements | 8,781.5 | 2,875.0 | 3.05× faster |
| intp | scalar 1,024 | 216.0 | 70.5 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| ravel multi index | 3 elements | 646.5 | 209.5 | 3.09× faster |
| int64 | scalar 1,024 | 214.5 | 69.5 | 3.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| trace | 32 × 32 | 752.5 | 242.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| intp | scalar 3 | 219.5 | 70.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| all | 1,024 elements | 1,430.7 | 449.4 | 3.18× faster |
| ix  | 1,024 elements | 1,795.2 | 562.7 | 3.19× faster |
| coplanar | 1,024 points | 727,454.9 | 227,981.3 | 3.19× faster |
| int64 | scalar 3 | 223.0 | 69.5 | 3.21× faster |
| fliplr | 1,024 elements | 292.0 | 91.0 | 3.21× faster |
| ix  | 3 elements | 1,814.7 | 565.2 | 3.21× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| hstack | 1,024 elements | 1,356.3 | 417.2 | 3.25× faster |
| fliplr | 3 elements | 297.0 | 91.0 | 3.26× faster |
| flatnonzero | 3 elements | 737.5 | 225.0 | 3.28× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 577.6 | 173.9 | 3.32× faster |
| reshape | 3 elements | 543.5 | 163.5 | 3.32× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Array method: sum | 1,024 elements | 573.7 | 171.7 | 3.34× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,350.0 | 1,000.0 | 3.35× faster |
| reshape | 1,024 elements | 550.0 | 163.5 | 3.36× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 569.3 | 168.7 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 585.8 | 173.1 | 3.38× faster |
| rad2deg | 1,024 elements | 1,269.7 | 372.3 | 3.41× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 593.1 | 173.9 | 3.41× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 588.1 | 172.1 | 3.42× faster |
| degrees | 1,024 elements | 1,209.5 | 353.0 | 3.43× faster |
| argmax | 1,024 elements | 1,094.5 | 317.5 | 3.45× faster |
| broadcast to | 1,024 elements | 1,710.0 | 494.5 | 3.46× faster |
| Array method: any | 3 elements | 781.5 | 225.0 | 3.47× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 488.3 | 140.3 | 3.48× faster |
| 3D vector addition | indexed row, tuple as left operand | 603.1 | 173.2 | 3.48× faster |
| meshgrid | two 3-element vectors | 7,675.0 | 2,201.5 | 3.49× faster |
| 2D vector addition | indexed row, tuple as right operand | 575.8 | 164.9 | 3.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| broadcast to | 3 elements | 1,716.0 | 488.0 | 3.52× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 564.9 | 160.1 | 3.53× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 595.4 | 168.1 | 3.54× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| take | 3 elements | 649.0 | 183.0 | 3.55× faster |
| matmul | 3 elements | 517.7 | 145.9 | 3.55× faster |
| broadcast arrays | 3 elements | 973.5 | 274.0 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 584.3 | 164.1 | 3.56× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 499.0 | 140.1 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 595.6 | 166.9 | 3.57× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 575.1 | 161.1 | 3.57× faster |
| 3D vector addition | indexed row, tuple as right operand | 576.4 | 161.3 | 3.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| deg2rad | 1,024 elements | 1,253.7 | 349.6 | 3.59× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 1,100.0 | 3.59× faster |
| trace | 1 × 3 | 751.0 | 208.5 | 3.60× faster |
| frombuffer.offset | 1,024 elements | 438.5 | 121.5 | 3.61× faster |
| diff | 3 elements | 1,501.5 | 416.0 | 3.61× faster |
| radians | 1,024 elements | 1,268.7 | 350.7 | 3.62× faster |
| broadcast arrays | 1,024 elements | 992.5 | 273.5 | 3.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 581.9 | 160.3 | 3.63× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| isposinf | 1,024 elements | 1,482.5 | 407.5 | 3.64× faster |
| 3D vector subtraction | existing row, tuple as left operand | 511.4 | 139.9 | 3.66× faster |
| 2D vector addition | existing row, tuple as left operand | 501.5 | 137.1 | 3.66× faster |
| expand dims | 3 elements | 1,240.5 | 339.0 | 3.66× faster |
| expand dims | 1,024 elements | 1,242.0 | 339.0 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,200.0 | 600.0 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 592.6 | 161.4 | 3.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 505.5 | 137.5 | 3.68× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 605.8 | 164.4 | 3.68× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| full like | 3 elements | 646.5 | 173.5 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 516.7 | 138.5 | 3.73× faster |
| frombuffer.offset | 3 elements | 454.0 | 121.5 | 3.74× faster |
| 2D vector subtraction | existing row, tuple as right operand | 499.8 | 132.7 | 3.77× faster |
| distance | 1,024 elements | 1,920.3 | 509.1 | 3.77× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 508.7 | 134.7 | 3.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,399.5 | 900.0 | 3.78× faster |
| where | 1,024 elements | 1,181.3 | 311.3 | 3.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 505.8 | 133.1 | 3.80× faster |
| 3D vector addition | existing row, tuple as left operand | 525.1 | 138.1 | 3.80× faster |
| Array method: min | 3 elements | 413.5 | 108.7 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| 2D vector addition | existing row, tuple as right operand | 502.2 | 131.5 | 3.82× faster |
| Array method: sum | 3 elements | 433.6 | 113.5 | 3.82× faster |
| linspace | 1,024 elements | 3,547.6 | 923.7 | 3.84× faster |
| 3D vector subtraction | existing row, tuple as right operand | 517.6 | 134.7 | 3.84× faster |
| around | 1,024 elements | 944.0 | 244.0 | 3.87× faster |
| Array method: max | 3 elements | 426.1 | 110.1 | 3.87× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 497.9 | 127.4 | 3.91× faster |
| where | 3 elements | 548.4 | 139.2 | 3.94× faster |
| full | 3 elements | 476.5 | 120.0 | 3.97× faster |
| round | 1,024 elements | 905.1 | 227.6 | 3.98× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 3D vector addition | existing row, tuple as right operand | 511.8 | 127.8 | 4.00× faster |
| argwhere | 1,024 elements | 3,637.6 | 900.9 | 4.04× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 517.9 | 127.5 | 4.06× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 950.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector subtraction | existing row, tuple as left operand | 582.8 | 140.5 | 4.15× faster |
| repeat | 3 elements | 662.5 | 159.0 | 4.17× faster |
| matmul | 1,024 elements | 973.4 | 232.7 | 4.18× faster |
| interp.unordered | 3 elements | 576.0 | 137.5 | 4.19× faster |
| interp | 3 elements | 566.0 | 135.0 | 4.19× faster |
| Array method: any | 1,024 elements | 925.5 | 219.5 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 900.0 | 4.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| ones like | 3 elements | 765.5 | 173.0 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 900.0 | 4.50× faster |
| array | 1,024 elements | 19,460.9 | 4,289.5 | 4.54× faster |
| ones | 3 elements | 630.5 | 138.0 | 4.57× faster |
| outer | 3 elements | 1,169.5 | 255.5 | 4.58× faster |
| ptp | 1,024 elements | 1,649.0 | 355.5 | 4.64× faster |
| operator.matmul | 3 elements | 466.5 | 100.5 | 4.64× faster |
| clip | 1,024 elements | 1,807.1 | 387.8 | 4.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| operator.matmul | 1,024 elements | 925.0 | 190.5 | 4.86× faster |
| argsort | 3 elements, non-monotonic | 919.0 | 188.5 | 4.88× faster |
| hstack | 3 elements | 988.0 | 200.6 | 4.93× faster |
| diagflat | 32 elements | 2,524.0 | 509.5 | 4.95× faster |
| inner | 3 elements | 455.0 | 90.5 | 5.03× faster |
| dot | 1,024 elements | 861.9 | 165.3 | 5.21× faster |
| 3D vector dot product | pre-existing rows | 400.2 | 76.6 | 5.22× faster |
| inner | 1,024 elements | 914.5 | 175.0 | 5.23× faster |
| 2D vector cross product | pre-existing rows | 408.9 | 77.7 | 5.26× faster |
| 2D vector dot product | pre-existing rows | 401.1 | 75.6 | 5.31× faster |
| dot | 3 elements | 415.1 | 76.7 | 5.41× faster |
| ravel multi index | 1,024 elements | 3,947.5 | 728.5 | 5.42× faster |
| squared length | 1,024 elements | 891.1 | 163.0 | 5.47× faster |
| zeros like | 1,024 elements | 1,015.4 | 185.2 | 5.48× faster |
| diagflat | 3 elements | 2,320.0 | 409.5 | 5.67× faster |
| Array method: mean | 1,024 elements | 1,690.5 | 295.0 | 5.73× faster |
| random.uniform | 3 elements | 1,207.0 | 210.0 | 5.75× faster |
| searchsorted | 3 elements | 658.0 | 114.0 | 5.77× faster |
| 3D vector squared length | pre-existing rows | 429.4 | 73.9 | 5.81× faster |
| std | 1,024 elements | 6,832.5 | 1,174.5 | 5.82× faster |
| round | 3 elements | 697.2 | 119.3 | 5.84× faster |
| indices | 2 × 2 | 1,810.5 | 309.0 | 5.86× faster |
| squared length | 3 elements | 434.1 | 73.8 | 5.88× faster |
| around | 3 elements | 779.0 | 132.0 | 5.90× faster |
| isclose | 1,024 elements | 10,959.0 | 1,853.0 | 5.91× faster |
| amax | 1,024 elements | 1,059.5 | 178.5 | 5.94× faster |
| 2D vector squared length | pre-existing rows | 433.1 | 72.9 | 5.94× faster |
| amin | 1,024 elements | 1,112.1 | 185.6 | 5.99× faster |
| Array method: all | 3 elements | 680.9 | 113.5 | 6.00× faster |
| argmin | 1,024 elements | 1,110.5 | 175.0 | 6.35× faster |
| Array method: mean | 3 elements | 1,495.5 | 233.5 | 6.40× faster |
| fabs | 1,024 elements | 2,236.5 | 340.0 | 6.58× faster |
| isneginf | 3 elements | 873.0 | 132.5 | 6.59× faster |
| zeros like | 3 elements | 757.4 | 114.4 | 6.62× faster |
| tile | 1,024 elements | 2,384.5 | 358.0 | 6.66× faster |
| cumsum | 3 elements | 1,069.5 | 154.0 | 6.94× faster |
| allclose | 1,024 elements | 12,209.0 | 1,718.5 | 7.10× faster |
| argmax | 3 elements | 802.5 | 108.0 | 7.43× faster |
| argmin | 3 elements | 797.0 | 107.0 | 7.45× faster |
| argwhere | 3 elements | 1,737.5 | 229.2 | 7.58× faster |
| ptp | 3 elements | 1,441.5 | 184.5 | 7.81× faster |
| interp.periodic | 3 elements | 5,627.5 | 717.0 | 7.85× faster |
| sum | 1,024 elements | 1,206.7 | 153.1 | 7.88× faster |
| isposinf | 3 elements | 1,082.0 | 135.0 | 8.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,800.0 | 800.0 | 8.50× faster |
| cross | 1,024 × 3 | 17,428.5 | 2,049.5 | 8.50× faster |
| any | 3 elements | 1,266.5 | 148.5 | 8.53× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,850.0 | 800.0 | 8.56× faster |
| roll | 1,024 elements | 4,750.5 | 536.0 | 8.86× faster |
| 2D vector squared distance | pre-existing rows | 690.8 | 76.5 | 9.03× faster |
| 3D vector squared distance | pre-existing rows | 694.6 | 76.3 | 9.10× faster |
| squared distance | 3 elements | 698.8 | 76.4 | 9.15× faster |
| prod | 3 elements | 990.5 | 108.0 | 9.17× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,350.0 | 800.0 | 9.19× faster |
| interp.unordered | 1,024 elements | 48,393.9 | 5,108.0 | 9.47× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,700.0 | 700.0 | 9.57× faster |
| any | 1,024 elements | 1,466.0 | 147.5 | 9.94× faster |
| mean | 1,024 elements | 2,032.0 | 201.5 | 10.08× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,600.0 | 750.0 | 10.13× faster |
| 2D vector length (norm) | pre-existing rows | 815.6 | 80.4 | 10.14× faster |
| linalg.norm | 3 elements | 816.3 | 80.2 | 10.18× faster |
| 2D vector distance | pre-existing rows | 1,115.3 | 108.7 | 10.26× faster |
| 3D vector length (norm) | pre-existing rows | 825.2 | 79.7 | 10.35× faster |
| 3D vector distance | pre-existing rows | 1,134.4 | 109.0 | 10.41× faster |
| distance | 3 elements | 1,140.3 | 107.1 | 10.65× faster |
| amax | 3 elements | 992.0 | 92.5 | 10.72× faster |
| amin | 3 elements | 990.8 | 91.1 | 10.88× faster |
| normalize | 3 elements | 1,266.6 | 116.1 | 10.91× faster |
| sum | 3 elements | 1,007.5 | 91.8 | 10.97× faster |
| clip | 3 elements | 1,457.1 | 130.8 | 11.14× faster |
| determinant | 3 × 3 | 1,633.3 | 145.2 | 11.25× faster |
| linalg.det | 3 × 3 | 1,629.7 | 144.5 | 11.28× faster |
| random.randint | 3 elements | 2,920.0 | 249.0 | 11.73× faster |
| 3D vector normalization | pre-existing rows | 1,318.4 | 110.5 | 11.93× faster |
| 2D vector normalization | pre-existing rows | 1,314.1 | 110.1 | 11.94× faster |
| all | 3 elements | 1,208.1 | 95.9 | 12.60× faster |
| mean | 3 elements | 1,792.5 | 139.0 | 12.90× faster |
| tile | 3 elements | 2,097.0 | 158.5 | 13.23× faster |
| nansum | 3 elements, finite/NaN | 2,467.0 | 182.5 | 13.52× faster |
| roll | 3 elements | 4,783.0 | 320.5 | 14.92× faster |
| linspace | 3 elements | 2,788.6 | 185.4 | 15.04× faster |
| log | 3 elements | 2,122.5 | 133.0 | 15.96× faster |
| nanmin | 3 elements, finite/NaN | 1,841.5 | 95.0 | 19.38× faster |
| unique | 3 elements | 5,300.0 | 262.7 | 20.18× faster |
| nanmax | 3 elements, finite/NaN | 2,201.5 | 98.0 | 22.46× faster |
| coplanar | 4 points | 14,502.5 | 522.5 | 27.76× faster |
| std | 3 elements | 5,454.0 | 168.0 | 32.46× faster |
| isclose | 3 elements | 8,895.5 | 267.5 | 33.25× faster |
| allclose | 3 elements | 10,083.5 | 144.0 | 70.02× faster |
| 3D vector cross product | pre-existing rows | 11,778.0 | 119.3 | 98.73× faster |
| cross | 3 elements | 11,893.5 | 119.6 | 99.44× faster |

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
and CAD-style cases use 20 single-call benchmark rounds. Assignment
destination copies are prepared outside timing; some operations include
view creation. Short operations can be sensitive to timer resolution.
`fromiter` includes iterator creation. Random streams differ between libraries.
`tolistoftuples` compares with `struct.iter_unpack` directly on NumPy's
contiguous buffer, using three float64 or int64 values per row.
`nvarray` construction is compared with NumPy `zeros`. The tested `empty` arrays
are uninitialized in both libraries. The NumPy coplanarity expression
and nvarray use an absolute tolerance of `1e-12`.
Tests use ordinary nonzero inputs; edge-case behavior can differ. Timings
include benchmark invocation overhead and vary between runs.
