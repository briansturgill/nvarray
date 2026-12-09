# nvarray full benchmark (aarch64, linux)

**2026-12-08 23:50 MST** · **4006 benchmark measurements** · **2003 NumPy comparisons**

nvarray faster than NumPy: **1811/2003**
Median nvarray vs NumPy: **1.85× faster** · Average nvarray vs NumPy: **2.56× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Arguments: unique equal nan **NumPy wins** | 512 elements | 7,010.0 | 330,515.2 | 47.15× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 860.0 | 30,380.0 | 35.33× slower |
| Output reuse: copysign **NumPy wins** | 512 × 3, float64 | 1,050.0 | 31,985.0 | 30.46× slower |
| Output reuse: abs **NumPy wins** | 512 × 3, float64 | 480.0 | 9,000.0 | 18.75× slower |
| Output reuse: positive **NumPy wins** | 512 × 3, float64 | 825.0 | 9,025.0 | 10.94× slower |
| Output reuse: right shift **NumPy wins** | 512 × 3, int64 | 825.0 | 8,520.0 | 10.33× slower |
| Output reuse: left shift **NumPy wins** | 512 × 3, int64 | 830.0 | 8,490.0 | 10.23× slower |
| Output reuse: vecdot **NumPy wins** | 8 × 3, float64 | 550.0 | 3,750.0 | 6.82× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 8 × 3, float64 | 740.0 | 4,670.0 | 6.31× slower |
| Output reuse: fmax **NumPy wins** | 8 × 3, float64 | 440.0 | 2,160.0 | 4.91× slower |
| Output reuse: copysign **NumPy wins** | 8 × 3, float64 | 430.0 | 2,110.0 | 4.91× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 840.0 | 3,695.0 | 4.40× slower |
| Output reuse: fmin **NumPy wins** | 8 × 3, float64 | 430.0 | 1,730.0 | 4.02× slower |
| Arguments: index tuple **NumPy wins** | 512 × 3, float64 | 1,050.0 | 4,165.0 | 3.97× slower |
| Arguments: index tuple **NumPy wins** | 8 × 3, float64 | 1,050.0 | 4,100.0 | 3.90× slower |
| Array protocol: contains **NumPy wins** | 1,024 int64 elements | 1,178.7 | 4,590.2 | 3.89× slower |
| Output reuse: subtract **NumPy wins** | 8 × 3, float64 | 420.0 | 1,600.0 | 3.81× slower |
| Output reuse: floor divide **NumPy wins** | 8 × 3, float64 | 520.0 | 1,980.0 | 3.81× slower |
| Output reuse: multiply **NumPy wins** | 8 × 3, float64 | 420.0 | 1,580.0 | 3.76× slower |
| unique with inverse indices **NumPy wins** | 512 elements, float64, reversed | 12,000.0 | 43,900.0 | 3.66× slower |
| Output reuse: add **NumPy wins** | 8 × 3, float64 | 440.0 | 1,600.0 | 3.64× slower |
| Arguments: sort descending **NumPy wins** | 512 × 3, float64 | 7,350.0 | 26,535.0 | 3.61× slower |
| Output reuse: hypot **NumPy wins** | 8 × 3, float64 | 505.0 | 1,770.0 | 3.50× slower |
| Arguments: unique nan rows **NumPy wins** | 512 × 2, NaN-containing rows | 195,510.1 | 680,580.3 | 3.48× slower |
| Array protocol: pickle **NumPy wins** | 1,024 int64 elements | 4,381.6 | 14,989.0 | 3.42× slower |
| Output reuse: left shift **NumPy wins** | 8 × 3, int64 | 500.0 | 1,690.0 | 3.38× slower |
| Output reuse: right shift **NumPy wins** | 8 × 3, int64 | 500.0 | 1,650.0 | 3.30× slower |
| Output reuse: remainder **NumPy wins** | 8 × 3, float64 | 505.0 | 1,660.0 | 3.29× slower |
| Arguments: vecdot axes keepdims **NumPy wins** | 512 × 3, float64 | 2,935.0 | 9,630.0 | 3.28× slower |
| Output reuse: vecdot **NumPy wins** | 512 × 3, float64 | 2,820.0 | 9,150.0 | 3.24× slower |
| Arguments: add output broadcast **NumPy wins** | 512 × 3, float64 | 1,550.0 | 5,010.0 | 3.23× slower |
| Output reuse: arctan2 **NumPy wins** | 8 × 3, float64 | 595.0 | 1,890.0 | 3.18× slower |
| Arguments: add output broadcast **NumPy wins** | 8 × 3, float64 | 750.0 | 2,250.0 | 3.00× slower |
| Arguments: argsort descending **NumPy wins** | 512 × 3, float64 | 8,345.0 | 24,580.1 | 2.95× slower |
| Output reuse: power **NumPy wins** | 8 × 3, float64 | 590.0 | 1,720.0 | 2.92× slower |
| Arguments: diff boundaries **NumPy wins** | 512 × 3, float64 | 15,660.0 | 45,435.0 | 2.90× slower |
| Output reuse: subtract **NumPy wins** | 512 × 3, float64 | 635.0 | 1,830.0 | 2.88× slower |
| Output reuse: add **NumPy wins** | 512 × 3, float64 | 640.0 | 1,830.0 | 2.86× slower |
| Output reuse: multiply **NumPy wins** | 512 × 3, float64 | 640.0 | 1,830.0 | 2.86× slower |
| Output reuse: bitwise and **NumPy wins** | 8 × 3, int64 | 500.0 | 1,410.0 | 2.82× slower |
| Output reuse: bitwise or **NumPy wins** | 8 × 3, int64 | 500.0 | 1,390.0 | 2.78× slower |
| Output reuse: bitwise xor **NumPy wins** | 8 × 3, int64 | 510.0 | 1,390.0 | 2.73× slower |
| Arguments: bincount weights **NumPy wins** | 512 elements | 940.0 | 2,540.0 | 2.70× slower |
| Output reuse: stack **NumPy wins** | 512 × 3, float64 | 4,990.0 | 13,080.0 | 2.62× slower |
| Arguments: add casting unsafe **NumPy wins** | 8 × 3, float64 | 815.0 | 2,115.0 | 2.60× slower |
| Output reuse: divmod **NumPy wins** | 8 × 3, float64 | 800.0 | 2,065.0 | 2.58× slower |
| Output reuse: logical xor **NumPy wins** | 512 × 3, float64 | 1,210.0 | 3,110.0 | 2.57× slower |
| Output reuse: argmax **NumPy wins** | 512 × 3, float64 | 2,120.0 | 5,170.0 | 2.44× slower |
| Arguments: stack axis **NumPy wins** | 8 × 3, float64 | 1,715.0 | 4,030.0 | 2.35× slower |
| Arguments: add casting unsafe **NumPy wins** | 512 × 3, float64 | 1,355.0 | 2,890.0 | 2.13× slower |
| Array protocol: repr **NumPy wins** | 1,024 int64 elements | 17,827.0 | 36,466.0 | 2.05× slower |
| Output reuse: argmin **NumPy wins** | 512 × 3, float64 | 2,550.0 | 5,150.0 | 2.02× slower |
| Output reuse: bitwise xor **NumPy wins** | 512 × 3, int64 | 820.0 | 1,650.0 | 2.01× slower |
| Output reuse: bitwise and **NumPy wins** | 512 × 3, int64 | 830.0 | 1,655.0 | 1.99× slower |
| Output reuse: sum **NumPy wins** | 512 × 3, float64 | 5,120.0 | 10,165.0 | 1.99× slower |
| Output reuse: floor divide **NumPy wins** | 512 × 3, float64 | 7,140.0 | 14,085.0 | 1.97× slower |
| Output reuse: bitwise or **NumPy wins** | 512 × 3, int64 | 830.0 | 1,630.0 | 1.96× slower |
| Arguments: take clip **NumPy wins** | 8 × 3, float64 | 790.0 | 1,480.0 | 1.87× slower |
| Arguments: nansum dtype **NumPy wins** | 512 × 3, float64 | 7,440.0 | 13,870.0 | 1.86× slower |
| Arguments: ascontiguousarray dtype **NumPy wins** | 512 × 3, float64 | 900.0 | 1,660.0 | 1.84× slower |
| Arguments: stack axis **NumPy wins** | 512 × 3, float64 | 3,580.1 | 6,425.0 | 1.79× slower |
| Output reuse: mean **NumPy wins** | 512 × 3, float64 | 6,460.0 | 11,570.0 | 1.79× slower |
| Output reuse: nanmax **NumPy wins** | 512 × 3, float64 | 9,020.1 | 15,900.0 | 1.76× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 470.0 | 820.0 | 1.74× slower |
| Output reuse: rint **NumPy wins** | 512 × 3, float64 | 470.0 | 820.0 | 1.74× slower |
| Output reuse: square **NumPy wins** | 512 × 3, float64 | 470.0 | 820.0 | 1.74× slower |
| Output reuse: trunc **NumPy wins** | 8 × 3, float64 | 290.0 | 500.0 | 1.72× slower |
| Output reuse: square **NumPy wins** | 8 × 3, float64 | 290.0 | 500.0 | 1.72× slower |
| Output reuse: isinf **NumPy wins** | 512 × 3, float64 | 460.0 | 790.0 | 1.72× slower |
| Output reuse: radians **NumPy wins** | 8 × 3, float64 | 310.0 | 530.0 | 1.71× slower |
| Output reuse: ceil **NumPy wins** | 512 × 3, float64 | 480.0 | 820.0 | 1.71× slower |
| Output reuse: isfinite **NumPy wins** | 512 × 3, float64 | 440.0 | 750.0 | 1.70× slower |
| Output reuse: nanmin **NumPy wins** | 512 × 3, float64 | 9,050.0 | 15,425.1 | 1.70× slower |
| Output reuse: ceil **NumPy wins** | 8 × 3, float64 | 300.0 | 510.0 | 1.70× slower |
| Output reuse: rint **NumPy wins** | 8 × 3, float64 | 290.0 | 490.0 | 1.69× slower |
| Output reuse: floor **NumPy wins** | 512 × 3, float64 | 480.0 | 810.0 | 1.69× slower |
| Output reuse: logical xor **NumPy wins** | 8 × 3, float64 | 980.0 | 1,640.0 | 1.67× slower |
| Output reuse: isnan **NumPy wins** | 512 × 3, float64 | 450.0 | 750.0 | 1.67× slower |
| Output reuse: degrees **NumPy wins** | 8 × 3, float64 | 320.0 | 530.0 | 1.66× slower |
| Output reuse: signbit **NumPy wins** | 8 × 3, float64 | 290.0 | 480.0 | 1.66× slower |
| Output reuse: logical or **NumPy wins** | 8 × 3, float64 | 1,000.0 | 1,650.0 | 1.65× slower |
| Arguments: divmod partial out **NumPy wins** | 8 × 3, float64 | 910.0 | 1,500.0 | 1.65× slower |
| Output reuse: logical and **NumPy wins** | 8 × 3, float64 | 1,000.0 | 1,640.0 | 1.64× slower |
| Output reuse: isnan **NumPy wins** | 8 × 3, float64 | 300.0 | 490.0 | 1.63× slower |
| Output reuse: conjugate **NumPy wins** | 8 × 3, float64 | 300.0 | 490.0 | 1.63× slower |
| Output reuse: fabs **NumPy wins** | 8 × 3, float64 | 310.0 | 500.0 | 1.61× slower |
| Output reuse: sign **NumPy wins** | 8 × 3, float64 | 305.0 | 490.0 | 1.61× slower |
| Output reuse: floor **NumPy wins** | 8 × 3, float64 | 315.0 | 500.0 | 1.59× slower |
| Output reuse: isinf **NumPy wins** | 8 × 3, float64 | 300.0 | 475.0 | 1.58× slower |
| Output reuse: isfinite **NumPy wins** | 8 × 3, float64 | 300.0 | 470.0 | 1.57× slower |
| Output reuse: signbit **NumPy wins** | 512 × 3, float64 | 410.0 | 640.0 | 1.56× slower |
| Arguments: var dtype **NumPy wins** | 512 × 3, float64 | 15,555.0 | 24,170.0 | 1.55× slower |
| Arguments: tobytes order **NumPy wins** | 8 × 3, float64 | 290.0 | 450.0 | 1.55× slower |
| Arguments: transpose axes **NumPy wins** | 512 × 3, float64 | 430.0 | 660.0 | 1.53× slower |
| Arguments: std dtype **NumPy wins** | 512 × 3, float64 | 16,060.0 | 24,570.1 | 1.53× slower |
| Arguments: transpose axes **NumPy wins** | 8 × 3, float64 | 430.0 | 650.0 | 1.51× slower |
| 2D power with broadcast output **NumPy wins** | 8 × 3, int64/int64, contiguous | 900.0 | 1,300.0 | 1.44× slower |
| 2D power with broadcast output **NumPy wins** | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 1,300.0 | 1.44× slower |
| Output reuse: arctan **NumPy wins** | 8 × 3, float64 | 380.0 | 540.0 | 1.42× slower |
| Arguments: take wrap **NumPy wins** | 8 × 3, float64 | 820.0 | 1,135.0 | 1.38× slower |
| Output reuse: logical and **NumPy wins** | 512 × 3, float64 | 1,840.0 | 2,530.0 | 1.38× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 380.0 | 520.0 | 1.37× slower |
| Output reuse: logical or **NumPy wins** | 512 × 3, float64 | 1,830.0 | 2,500.0 | 1.37× slower |
| Output reuse: tan **NumPy wins** | 8 × 3, float64 | 410.0 | 560.0 | 1.37× slower |
| Arguments: concatenate dtype **NumPy wins** | 8 × 3, float64 | 580.0 | 790.0 | 1.36× slower |
| Output reuse: log2 **NumPy wins** | 8 × 3, float64 | 390.0 | 530.0 | 1.36× slower |
| Output reuse: arcsin **NumPy wins** | 8 × 3, float64 | 390.0 | 530.0 | 1.36× slower |
| Arguments: unique equal nan **NumPy wins** | 8 elements | 4,985.0 | 6,700.0 | 1.34× slower |
| Output reuse: log **NumPy wins** | 8 × 3, float64 | 395.0 | 530.0 | 1.34× slower |
| Output reuse: log1p **NumPy wins** | 8 × 3, float64 | 410.0 | 550.0 | 1.34× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 970.0 | 1,300.0 | 1.34× slower |
| 2D floor divide with broadcast output **NumPy wins** | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 1,200.0 | 1.33× slower |
| 2D remainder with broadcast output **NumPy wins** | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 1,200.0 | 1.33× slower |
| 2D mod with broadcast output **NumPy wins** | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 1,200.0 | 1.33× slower |
| Arguments: concatenate dtype **NumPy wins** | 512 × 3, float64 | 1,260.0 | 1,670.0 | 1.33× slower |
| Output reuse: cos **NumPy wins** | 8 × 3, float64 | 400.0 | 530.0 | 1.32× slower |
| Arguments: cumprod dtype **NumPy wins** | 512 × 3, float64 | 5,300.0 | 7,000.0 | 1.32× slower |
| Output reuse: hypot **NumPy wins** | 512 × 3, float64 | 4,990.0 | 6,585.0 | 1.32× slower |
| Arguments: cumsum dtype **NumPy wins** | 512 × 3, float64 | 5,330.0 | 7,000.0 | 1.31× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 11,020.0 | 14,460.0 | 1.31× slower |
| Output reuse: expm1 **NumPy wins** | 8 × 3, float64 | 410.0 | 535.0 | 1.30× slower |
| Arguments: index memoryview **NumPy wins** | 8 × 3, float64 | 1,050.0 | 1,345.0 | 1.28× slower |
| Output reuse: log10 **NumPy wins** | 8 × 3, float64 | 430.0 | 550.0 | 1.28× slower |
| Output reuse: arccos **NumPy wins** | 8 × 3, float64 | 420.0 | 530.0 | 1.26× slower |
| Output reuse: concatenate **NumPy wins** | 8 × 3, float64 | 570.0 | 700.0 | 1.23× slower |
| 2D remainder with broadcast output **NumPy wins** | 8 × 3, int64/int64, contiguous | 900.0 | 1,100.0 | 1.22× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 850.0 | 1,030.0 | 1.21× slower |
| Arguments: take clip **NumPy wins** | 512 × 3, float64 | 1,880.0 | 2,260.0 | 1.20× slower |
| Output reuse: arcsinh **NumPy wins** | 8 × 3, float64 | 495.0 | 595.0 | 1.20× slower |
| 2D floor divide with broadcast output **NumPy wins** | 8 × 3, int64/int64, contiguous | 1,000.0 | 1,200.0 | 1.20× slower |
| 2D mod with broadcast output **NumPy wins** | 8 × 3, int64/int64, contiguous | 1,000.0 | 1,200.0 | 1.20× slower |
| Output reuse: sinh **NumPy wins** | 8 × 3, float64 | 460.0 | 550.0 | 1.20× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 860.0 | 1,020.0 | 1.19× slower |
| Arguments: method reshape copy **NumPy wins** | 8 × 3, float64 | 410.0 | 480.0 | 1.17× slower |
| Output reuse: maximum **NumPy wins** | 8 × 3, float64 | 440.0 | 510.0 | 1.16× slower |
| Output reuse: cumprod **NumPy wins** | 512 × 3, float64 | 4,990.0 | 5,650.0 | 1.13× slower |
| Output reuse: abs **NumPy wins** | 8 × 3, float64 | 310.0 | 350.0 | 1.13× slower |
| Output reuse: dot **NumPy wins** | 8 × 3, float64 and 3 × 1 | 410.0 | 460.0 | 1.12× slower |
| Arguments: tobytes order **NumPy wins** | 512 × 3, float64 | 850.0 | 950.0 | 1.12× slower |
| Output reuse: matmul **NumPy wins** | 8 × 3, float64 and 3 × 1 | 600.0 | 670.0 | 1.12× slower |
| Output reuse: minimum **NumPy wins** | 8 × 3, float64 | 440.0 | 490.0 | 1.11× slower |
| Output reuse: positive **NumPy wins** | 8 × 3, float64 | 320.0 | 355.0 | 1.11× slower |
| Arguments: cumsum axis **NumPy wins** | 512 × 3, float64 | 4,740.0 | 5,210.0 | 1.10× slower |
| Output reuse: cumsum **NumPy wins** | 512 × 3, float64 | 5,005.0 | 5,500.1 | 1.10× slower |
| Output reuse: dot **NumPy wins** | 512 × 3, float64 and 3 × 1 | 1,775.0 | 1,940.0 | 1.09× slower |
| 2D floor divide with broadcast output **NumPy wins** | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 1,200.0 | 1.09× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 72.5 | 1.09× slower |
| Output reuse: matmul **NumPy wins** | 512 × 3, float64 and 3 × 1 | 2,000.0 | 2,145.0 | 1.07× slower |
| Array protocol: reversed **NumPy wins** | 3 int64 elements | 265.9 | 282.2 | 1.06× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 56.7 | 1.06× slower |
| Output reuse: greater equal **NumPy wins** | 512 × 3, float64 | 600.0 | 630.0 | 1.05× slower |
| Arguments: diff order axis **NumPy wins** | 512 × 3, float64 | 5,620.0 | 5,900.0 | 1.05× slower |
| Arguments: var ddof **NumPy wins** | 512 × 3, float64 | 15,395.0 | 16,140.0 | 1.05× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 10,120.0 | 10,595.0 | 1.05× slower |
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 86,897.0 | 90,823.0 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 1,200.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 74.5 | 77.5 | 1.04× slower |
| Arguments: array copy **NumPy wins** | 8 × 3, float64 | 150.0 | 155.0 | 1.03× slower |
| Output reuse: equal **NumPy wins** | 512 × 3, float64 | 600.0 | 620.0 | 1.03× slower |
| Output reuse: greater **NumPy wins** | 512 × 3, float64 | 600.0 | 620.0 | 1.03× slower |
| Output reuse: less **NumPy wins** | 512 × 3, float64 | 610.0 | 630.0 | 1.03× slower |
| empty **NumPy wins** | 1,024 elements | 145.1 | 148.9 | 1.03× slower |
| empty **NumPy wins** | 3 elements | 131.5 | 134.8 | 1.03× slower |
| Output reuse: less equal **NumPy wins** | 512 × 3, float64 | 600.0 | 615.0 | 1.02× slower |
| Output reuse: divide **NumPy wins** | 8 × 3, float64 | 420.0 | 430.0 | 1.02× slower |
| Output reuse: not equal **NumPy wins** | 8 × 3, float64 | 440.0 | 450.0 | 1.02× slower |
| Output reuse: less equal **NumPy wins** | 8 × 3, float64 | 440.0 | 450.0 | 1.02× slower |
| zeros **NumPy wins** | 3 elements | 128.7 | 131.6 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.2 | 57.1 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 73.0 | 74.0 | 1.01× slower |
| zeros **NumPy wins** | 1,024 elements | 216.3 | 218.9 | 1.01× slower |
| Array method: reshape **NumPy wins** | 3 elements | 164.9 | 166.4 | 1.01× slower |
| Output reuse: conjugate **NumPy wins** | 512 × 3, float64 | 810.0 | 815.0 | 1.01× slower |
| Array method: reshape **NumPy wins** | 1,024 elements | 165.1 | 165.6 | 1.00× slower |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,100.0 | same speed |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,100.0 | same speed |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 1,200.0 | same speed |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 1,100.0 | same speed |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 1,100.0 | same speed |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 1,100.0 | same speed |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 1,200.0 | same speed |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 1,200.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 150.0 | same speed |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 450.0 | same speed |
| Output reuse: less | 8 × 3, float64 | 450.0 | 450.0 | same speed |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 450.0 | same speed |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 450.0 | same speed |
| Array method: tolist | 3 elements | 127.8 | 127.5 | 1.00× faster |
| asarray | 1,024 elements | 72.5 | 71.5 | 1.01× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 480.0 | 1.02× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 635.0 | 620.0 | 1.02× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 680.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 213.1 | 206.6 | 1.03× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,270.0 | 1,230.0 | 1.03× faster |
| Output reuse: var | 512 × 3, float64 | 15,540.0 | 14,990.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,640.0 | 71,672.5 | 1.04× faster |
| Arguments: var correction | 512 × 3, float64 | 15,465.0 | 14,840.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,044.0 | 15,306.5 | 1.05× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,085.0 | 15,310.0 | 1.05× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,860.0 | 7,470.0 | 1.05× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 940.0 | 1.05× faster |
| Arguments: std correction | 512 × 3, float64 | 16,030.0 | 15,200.0 | 1.05× faster |
| Output reuse: sqrt | 512 × 3, float64 | 785.0 | 740.0 | 1.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 620.0 | 1.06× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 150.0 | 1.07× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 150.0 | 1.07× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,220.7 | 1,142.2 | 1.07× faster |
| Array method: flatten | 3 elements | 171.0 | 159.2 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: std | 512 × 3, float64 | 16,620.0 | 15,370.0 | 1.08× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,715.0 | 7,130.0 | 1.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,330.0 | 2,145.0 | 1.09× faster |
| Array method: tobytes | 3 elements | 96.1 | 88.3 | 1.09× faster |
| nvarray | 1,024 elements | 207.9 | 191.0 | 1.09× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,824.0 | 69,245.5 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,445.3 | 1,319.8 | 1.10× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.0 | 130.5 | 1.10× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 900.0 | 1.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 900.0 | 1.11× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 899.9 | 1.11× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 800.0 | 1.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 800.0 | 1.12× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 800.0 | 1.12× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 800.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,591.0 | 52,797.5 | 1.13× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 310.0 | 1.13× faster |
| nvarray | 3 elements | 135.7 | 119.5 | 1.14× faster |
| power | 1,024 elements | 6,839.1 | 5,995.0 | 1.14× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,090.0 | 6,195.0 | 1.14× faster |
| pow | 1,024 elements | 6,908.1 | 6,015.4 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 185.0 | 159.5 | 1.16× faster |
| integer negative | 1,024 elements, int64 | 374.4 | 322.6 | 1.16× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 310.0 | 1.16× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,825.0 | 6,720.0 | 1.16× faster |
| Array method: transpose | 3 elements | 190.5 | 163.5 | 1.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 900.0 | 1.17× faster |
| Array method: flatten | 1,024 elements | 322.2 | 276.1 | 1.17× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 945.0 | 1.17× faster |
| divide | 1,024 elements | 458.1 | 390.0 | 1.17× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 890.0 | 1.18× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,630.0 | 3,915.0 | 1.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 800.0 | 1.19× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 800.0 | 1.19× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 210.0 | 1.19× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,100.0 | 11,000.0 | 1.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 9,800.0 | 1.19× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,090.0 | 10,930.0 | 1.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 650.0 | 1.20× faster |
| subtract | 1,024 elements | 433.5 | 361.2 | 1.20× faster |
| true divide | 1,024 elements | 458.2 | 381.7 | 1.20× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 4,120.0 | 1.20× faster |
| unique: return index | 512 elements | 8,560.0 | 7,110.0 | 1.20× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,275.0 | 10,970.0 | 1.21× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 5,725.0 | 1.21× faster |
| multiply | 1,024 elements | 442.8 | 364.9 | 1.21× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 280.0 | 1.21× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 650.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,800.0 | 1.22× faster |
| integer floor divide | 1,024 elements, int64 | 1,235.0 | 1,007.8 | 1.23× faster |
| absolute | 1,024 elements | 376.9 | 307.5 | 1.23× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,420.0 | 6,035.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,700.5 | 1,380.5 | 1.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 9,700.0 | 1.24× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 2,100.0 | 1.24× faster |
| add | 1,024 elements | 439.4 | 354.2 | 1.24× faster |
| sqrt | 1,024 elements | 581.0 | 467.7 | 1.24× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 450.0 | 1.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 9,800.0 | 1.24× faster |
| transpose | 1 × 3 | 311.0 | 249.5 | 1.25× faster |
| operator.floordiv | 1,024 elements | 1,211.2 | 971.1 | 1.25× faster |
| transpose | 16 × 64 | 309.5 | 248.0 | 1.25× faster |
| sin out | 512 elements | 2,360.0 | 1,890.0 | 1.25× faster |
| abs | 1,024 elements | 382.8 | 306.3 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 480.0 | 1.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 799.9 | 1.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 799.9 | 1.25× faster |
| unique: return counts | 512 elements | 7,225.0 | 5,770.0 | 1.25× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 980.0 | 1.26× faster |
| negative | 1,024 elements | 378.4 | 301.3 | 1.26× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 8,100.0 | 1.26× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 230.0 | 1.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,900.0 | 1.26× faster |
| random.rand | 1,024 elements | 3,929.0 | 3,100.5 | 1.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 550.0 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,200.0 | 1.27× faster |
| unique | 1,024 elements | 8,214.5 | 6,444.9 | 1.27× faster |
| integer multiply | 1,024 elements, int64 | 616.1 | 483.0 | 1.28× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,800.0 | 1.28× faster |
| integer power | 1,024 elements, int64 | 1,489.5 | 1,163.7 | 1.28× faster |
| integer pow | 1,024 elements, int64 | 1,491.4 | 1,162.7 | 1.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,100.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,350.0 | 9,600.0 | 1.29× faster |
| integer operator.power | 1,024 elements, int64 | 1,508.1 | 1,169.6 | 1.29× faster |
| Array method: copy | 1,024 elements | 310.1 | 240.3 | 1.29× faster |
| where(condition): 1d | 8 elements | 310.0 | 240.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| sign | 1,024 elements | 720.2 | 555.7 | 1.30× faster |
| sqrt out | 512 elements | 480.0 | 370.0 | 1.30× faster |
| Array method: ravel | 1,024 elements | 111.3 | 85.7 | 1.30× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 1,190.0 | 1.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 230.0 | 1.30× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 1,280.0 | 1.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 7,200.0 | 1.31× faster |
| minimum | 1,024 elements | 432.8 | 331.3 | 1.31× faster |
| interp | 1,024 elements | 3,352.0 | 2,560.0 | 1.31× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 800.0 | 1.31× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 7,600.0 | 1.32× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 685.0 | 520.0 | 1.32× faster |
| logical xor | 1,024 elements | 862.1 | 654.1 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 810.0 | 1.32× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 280.0 | 1.32× faster |
| integer operator.negative | 1,024 elements, int64 | 394.1 | 297.9 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,342.5 | 1,013.8 | 1.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,450.0 | 1,850.0 | 1.32× faster |
| Arguments: bincount weights | 8 elements | 405.0 | 305.0 | 1.33× faster |
| Array method: copy | 3 elements | 175.1 | 131.8 | 1.33× faster |
| maximum | 1,024 elements | 458.9 | 344.7 | 1.33× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,540.0 | 21,435.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| integer greater equal | 1,024 elements, int64 | 401.6 | 300.8 | 1.34× faster |
| arange | 1,024 elements | 654.3 | 489.8 | 1.34× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 7,100.0 | 1.34× faster |
| integer operator.multiply | 1,024 elements, int64 | 628.0 | 469.3 | 1.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 2,300.0 | 1.35× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,430.0 | 4,020.0 | 1.35× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,230.0 | 1,650.0 | 1.35× faster |
| Array method: astype | 1,024 elements | 487.0 | 359.8 | 1.35× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,775.0 | 20,520.0 | 1.35× faster |
| Array method: ravel | 3 elements | 116.8 | 86.1 | 1.36× faster |
| integer minimum | 1,024 elements, int64 | 429.9 | 316.8 | 1.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| array | 3 elements | 215.7 | 158.7 | 1.36× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,090.0 | 800.0 | 1.36× faster |
| integer greater | 1,024 elements, int64 | 412.5 | 302.3 | 1.36× faster |
| hypot | 1,024 elements | 4,421.0 | 3,231.6 | 1.37× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 170.5 | 1.37× faster |
| Output reuse: negative | 8 × 3, float64 | 315.0 | 230.0 | 1.37× faster |
| greater equal | 1,024 elements | 415.0 | 302.9 | 1.37× faster |
| integer operator.equal | 1,024 elements, int64 | 413.1 | 301.4 | 1.37× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,829.9 | 20,290.0 | 1.37× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| integer maximum | 1,024 elements, int64 | 457.9 | 332.8 | 1.38× faster |
| integer less | 1,024 elements, int64 | 401.0 | 290.6 | 1.38× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 420.0 | 1.38× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 29,545.0 | 21,340.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| divmod | 1,024 elements | 5,192.7 | 3,749.4 | 1.38× faster |
| integer less equal | 1,024 elements, int64 | 400.7 | 289.3 | 1.39× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 3,810.0 | 1.39× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,700.0 | 21,430.0 | 1.39× faster |
| integer equal | 1,024 elements, int64 | 417.9 | 301.5 | 1.39× faster |
| Output reuse: sqrt | 8 × 3, float64 | 305.0 | 220.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,450.0 | 1.39× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| bitwise invert | 1,024 elements | 452.1 | 325.1 | 1.39× faster |
| sin out | 8 elements | 320.0 | 230.0 | 1.39× faster |
| radians | 3 elements | 216.5 | 155.5 | 1.39× faster |
| degrees | 3 elements | 217.5 | 155.4 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,290.0 | 920.0 | 1.40× faster |
| Output reuse: round | 512 × 3, float64 | 1,010.0 | 720.0 | 1.40× faster |
| less equal | 1,024 elements | 423.1 | 301.6 | 1.40× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 3,760.0 | 1.40× faster |
| count nonzero | 1,024 elements | 512.0 | 364.0 | 1.41× faster |
| isnan | 1,024 elements | 408.5 | 290.0 | 1.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,700.0 | 1.41× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,700.0 | 1.41× faster |
| less | 1,024 elements | 409.8 | 290.0 | 1.41× faster |
| mod | 3 elements | 252.7 | 178.4 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 600.0 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,900.0 | 1.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,900.0 | 1.42× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 7,800.0 | 1.42× faster |
| isfinite | 1,024 elements | 396.5 | 278.5 | 1.42× faster |
| concatenate | 3 elements | 426.5 | 299.0 | 1.43× faster |
| operator.divmod | 1,024 elements | 1,907.1 | 1,336.9 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 999.9 | 700.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,500.0 | 1.43× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,050.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 699.9 | 1.43× faster |
| pow | 3 elements | 274.5 | 192.1 | 1.43× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 1,230.0 | 1.43× faster |
| concatenate | 1,024 elements | 783.5 | 547.5 | 1.43× faster |
| remainder | 3 elements | 257.1 | 179.5 | 1.43× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,340.0 | 5,120.1 | 1.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,950.0 | 1.44× faster |
| fromiter | 1,024 elements | 14,247.0 | 9,922.0 | 1.44× faster |
| deg2rad | 3 elements | 224.8 | 156.5 | 1.44× faster |
| atleast 1d | 3 elements | 212.0 | 147.5 | 1.44× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 6,400.0 | 1.44× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 800.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 799.9 | 1.44× faster |
| array split | 1,024 elements | 4,482.0 | 3,114.5 | 1.44× faster |
| invert | 1,024 elements | 448.9 | 311.8 | 1.44× faster |
| equal | 1,024 elements | 423.9 | 294.2 | 1.44× faster |
| bitwise not | 1,024 elements | 450.9 | 312.3 | 1.44× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 900.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 900.0 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,600.0 | 1,800.0 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,600.0 | 1.44× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,345.0 | 20,315.0 | 1.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 899.9 | 1.44× faster |
| random.seed | seed value | 1,448.0 | 1,002.0 | 1.45× faster |
| power | 3 elements | 263.6 | 182.4 | 1.45× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,325.0 | 20,290.0 | 1.45× faster |
| linalg.det | 32 × 32 | 6,289.7 | 4,348.0 | 1.45× faster |
| Array method: tolist.rows | 3 × 3 float64 | 307.5 | 212.5 | 1.45× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 2,000.0 | 1.45× faster |
| sqrt out | 8 elements | 290.0 | 200.0 | 1.45× faster |
| integer operator.greater | 1,024 elements, int64 | 416.8 | 287.1 | 1.45× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 840.0 | 1.45× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 330.0 | 1.45× faster |
| integer operator.less equal | 1,024 elements, int64 | 439.3 | 301.9 | 1.46× faster |
| integer operator.greater equal | 1,024 elements, int64 | 419.8 | 288.1 | 1.46× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,950.0 | 7,500.0 | 1.46× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.1 | 150.0 | 1.46× faster |
| integer abs | 1,024 elements, int64 | 445.7 | 304.9 | 1.46× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,900.0 | 1.46× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 8,200.0 | 1.46× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| integer remainder | 1,024 elements, int64 | 1,615.6 | 1,101.2 | 1.47× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,725.0 | 20,250.0 | 1.47× faster |
| imag | 1,024 elements | 297.5 | 202.5 | 1.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 3,400.0 | 1.47× faster |
| isinf | 1,024 elements | 411.0 | 279.0 | 1.47× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,900.0 | 1.47× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,125.0 | 1.48× faster |
| integer mod | 1,024 elements, int64 | 1,618.8 | 1,096.7 | 1.48× faster |
| rad2deg | 3 elements | 228.3 | 154.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| integer divide | 1,024 elements, int64 | 1,223.1 | 827.2 | 1.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 2,700.0 | 1.48× faster |
| determinant | 32 × 32 | 6,602.3 | 4,441.6 | 1.49× faster |
| greater | 1,024 elements | 429.4 | 288.7 | 1.49× faster |
| right shift | 1,024 elements | 541.8 | 364.1 | 1.49× faster |
| arctan | 1,024 elements | 3,490.5 | 2,344.5 | 1.49× faster |
| integer absolute | 1,024 elements, int64 | 442.6 | 297.2 | 1.49× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,805.0 | 1,210.0 | 1.49× faster |
| integer operator.invert | 1,024 elements, int64 | 453.3 | 303.7 | 1.49× faster |
| squeeze | 1 × 3 | 228.5 | 153.0 | 1.49× faster |
| multiply | 3 elements | 245.5 | 164.1 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,990.9 | 1,328.6 | 1.50× faster |
| flip | 3 elements | 350.0 | 233.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,400.0 | 1.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| split | 1,024 elements | 5,033.5 | 3,351.0 | 1.50× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,652.8 | 1,100.3 | 1.50× faster |
| integer operator.less | 1,024 elements, int64 | 452.8 | 301.2 | 1.50× faster |
| floor | 1,024 elements | 378.2 | 251.5 | 1.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,370.0 | 910.0 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,750.0 | 3,150.0 | 1.51× faster |
| bitwise and | 1,024 elements | 519.9 | 344.7 | 1.51× faster |
| add | 3 elements | 244.9 | 162.1 | 1.51× faster |
| subtract | 3 elements | 246.5 | 163.1 | 1.51× faster |
| integer subtract | 1,024 elements, int64 | 485.4 | 320.8 | 1.51× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 501.6 | 331.4 | 1.51× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,300.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 3,300.0 | 1.52× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,100.0 | 1.52× faster |
| integer not equal | 1,024 elements, int64 | 438.9 | 289.4 | 1.52× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.0 | 3,310.0 | 1.52× faster |
| atleast 1d | 1,024 elements | 214.0 | 141.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,850.0 | 3,850.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,300.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,300.0 | 1.52× faster |
| integer operator.subtract | 1,024 elements, int64 | 482.7 | 317.0 | 1.52× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,935.0 | 1,270.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 3,830.0 | 1.52× faster |
| left shift | 1,024 elements | 516.2 | 338.5 | 1.52× faster |
| indices | 32 × 32 | 2,424.5 | 1,589.0 | 1.53× faster |
| flip | 1,024 elements | 349.5 | 229.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,900.0 | 1.53× faster |
| float64 | scalar 3 | 123.0 | 80.5 | 1.53× faster |
| float64 | scalar 1,024 | 123.0 | 80.5 | 1.53× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 6,100.0 | 1.53× faster |
| bitwise xor | 1,024 elements | 501.2 | 326.4 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 2,800.0 | 1.54× faster |
| fabs | 3 elements | 232.0 | 151.0 | 1.54× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 3,780.0 | 1.54× faster |
| integer operator.absolute | 1,024 elements, int64 | 460.1 | 299.2 | 1.54× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 6,100.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,050.0 | 1.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,750.0 | 1.54× faster |
| 3D vector subtraction | pre-existing rows | 266.0 | 172.4 | 1.54× faster |
| not equal | 1,024 elements | 469.3 | 304.0 | 1.54× faster |
| integer operator.not equal | 1,024 elements, int64 | 446.2 | 288.9 | 1.54× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 6,815.0 | 1.55× faster |
| floor divide | 3 elements | 255.1 | 164.6 | 1.55× faster |
| bitwise or | 1,024 elements | 512.0 | 330.1 | 1.55× faster |
| 2D vector subtraction | pre-existing rows | 265.0 | 170.8 | 1.55× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 4,000.0 | 1.55× faster |
| operator.left shift | 1,024 elements | 523.1 | 336.9 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 2,770.0 | 1.56× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 820.0 | 1.56× faster |
| ceil | 1,024 elements | 374.4 | 239.4 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 600.0 | 1.57× faster |
| integer divmod | 3 elements, int64 | 555.8 | 354.3 | 1.57× faster |
| empty like | 1,024 elements | 249.5 | 159.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 542.1 | 344.4 | 1.57× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,650.0 | 1.58× faster |
| integer true divide | 1,024 elements, int64 | 1,217.1 | 771.9 | 1.58× faster |
| vecdot | 3 elements | 404.5 | 256.5 | 1.58× faster |
| bincount | 3 elements | 255.5 | 162.0 | 1.58× faster |
| operator.right shift | 1,024 elements | 558.4 | 354.0 | 1.58× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,770.0 | 2,390.0 | 1.58× faster |
| log | 1,024 elements | 3,678.5 | 2,330.5 | 1.58× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,900.0 | 1.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 950.0 | 600.0 | 1.58× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,800.0 | 1.58× faster |
| array split | 3 elements | 3,906.5 | 2,465.5 | 1.58× faster |
| operator.xor | 1,024 elements | 512.3 | 323.2 | 1.59× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 6,300.0 | 1.59× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 8,000.0 | 1.59× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| iterable | 3 elements | 110.5 | 69.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,200.0 | 1.59× faster |
| iterable | 1,024 elements | 111.5 | 70.0 | 1.59× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,773.0 | 11,774.0 | 1.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,700.0 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,200.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 799.9 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| floor divide | 1,024 elements | 4,855.9 | 3,030.0 | 1.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 6,100.0 | 1.61× faster |
| arctan2 | 3 elements | 258.1 | 160.6 | 1.61× faster |
| Output reuse: take | 512 × 3, float64 | 2,155.0 | 1,340.0 | 1.61× faster |
| var | 3 elements | 4,811.5 | 2,991.5 | 1.61× faster |
| fmin | 1,024 elements | 502.0 | 312.0 | 1.61× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,800.0 | 1.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| Arguments: reshape copy | 8 × 3, float64 | 790.0 | 490.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,000.0 | 6,200.0 | 1.61× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,700.0 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 6,000.0 | 1.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,700.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.5 | 164.6 | 1.62× faster |
| true divide | 3 elements | 237.4 | 146.4 | 1.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,850.0 | 1.62× faster |
| divide | 3 elements | 238.3 | 146.9 | 1.62× faster |
| fmax | 1,024 elements | 508.0 | 313.0 | 1.62× faster |
| split | 3 elements | 4,381.0 | 2,698.5 | 1.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 2,000.0 | 1.62× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 240.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 799.9 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,250.0 | 6,300.0 | 1.63× faster |
| 2D vector component-wise multiplication | pre-existing rows | 268.3 | 164.9 | 1.63× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 890.0 | 1.63× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,900.0 | 1.63× faster |
| var | 1,024 elements | 5,724.5 | 3,507.5 | 1.63× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,990.0 | 3,050.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| arange | 3 elements | 266.8 | 162.8 | 1.64× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Array method: astype | 3 elements | 217.2 | 132.3 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 3D vector addition | pre-existing rows | 269.0 | 163.6 | 1.64× faster |
| trunc | 1,024 elements | 444.0 | 270.0 | 1.64× faster |
| Array method: all | 1,024 elements | 782.2 | 475.5 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,100.0 | 1.65× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 395.0 | 240.0 | 1.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| operator.divmod | 3 elements | 571.1 | 346.3 | 1.65× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 2,000.0 | 1.65× faster |
| logical xor | 3 elements | 245.1 | 148.4 | 1.65× faster |
| square | 1,024 elements | 432.0 | 261.5 | 1.65× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 7,500.0 | 1.65× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 6,350.0 | 1.65× faster |
| take | 1,024 elements | 1,409.0 | 851.0 | 1.66× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 3,520.0 | 1.66× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,700.0 | 1.66× faster |
| vecdot | 1,024 elements | 847.0 | 511.0 | 1.66× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,495.0 | 900.0 | 1.66× faster |
| logical or | 3 elements | 258.0 | 155.1 | 1.66× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,065.0 | 640.0 | 1.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| round.decimals | 1,024 elements | 2,278.0 | 1,365.0 | 1.67× faster |
| random.uniform | 1,024 elements | 5,003.5 | 2,993.0 | 1.67× faster |
| logical and | 1,024 elements | 777.4 | 465.0 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,555.0 | 930.0 | 1.67× faster |
| log1p | 1,024 elements | 5,038.0 | 3,012.5 | 1.67× faster |
| 2D vector addition | pre-existing rows | 272.8 | 163.0 | 1.67× faster |
| trunc | 3 elements | 242.0 | 144.5 | 1.67× faster |
| conjugate | 3 elements | 237.0 | 141.5 | 1.67× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,700.0 | 1.68× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 1,270.0 | 1.68× faster |
| square | 3 elements | 236.5 | 141.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,500.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 6,600.0 | 1.68× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,900.0 | 1.68× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 1,270.0 | 1.69× faster |
| log2 | 1,024 elements | 3,704.0 | 2,197.0 | 1.69× faster |
| empty like | 3 elements | 217.5 | 129.0 | 1.69× faster |
| not equal | 3 elements | 248.6 | 147.4 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,800.0 | 1.69× faster |
| around.decimals | 1,024 elements | 2,302.5 | 1,361.5 | 1.69× faster |
| integer add | 1,024 elements, int64 | 473.4 | 279.9 | 1.69× faster |
| copysign | 3 elements | 258.0 | 152.5 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,600.0 | 1.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,650.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,050.0 | 6,500.0 | 1.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,700.0 | 1.70× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,690.0 | 1,580.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,979.0 | 4,098.5 | 1.70× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,525.0 | 895.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 2,200.0 | 1.70× faster |
| floor | 3 elements | 219.2 | 128.5 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| arcsinh | 3 elements | 252.0 | 147.5 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,050.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,450.0 | 1.71× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,750.0 | 1.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,600.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| sinh | 3 elements | 250.5 | 146.0 | 1.72× faster |
| integer equal | 3 elements, int64 | 249.3 | 145.3 | 1.72× faster |
| fmin.different | 1,024 elements | 473.0 | 275.5 | 1.72× faster |
| ceil | 3 elements | 219.7 | 127.6 | 1.72× faster |
| ndim | 3 elements | 159.5 | 92.5 | 1.72× faster |
| integer negative | 3 elements, int64 | 216.2 | 125.2 | 1.73× faster |
| logical or | 1,024 elements | 784.0 | 453.9 | 1.73× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 2,840.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 6,300.0 | 1.73× faster |
| 3D vector component-wise division | pre-existing rows | 260.6 | 150.6 | 1.73× faster |
| 2D vector component-wise division | pre-existing rows | 259.1 | 149.7 | 1.73× faster |
| frombuffer.writable | 1,024 elements | 183.5 | 106.0 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,700.0 | 1.73× faster |
| bitwise and | 3 elements | 252.1 | 145.6 | 1.73× faster |
| remainder | 1,024 elements | 4,890.5 | 2,824.1 | 1.73× faster |
| fmax | 3 elements | 268.5 | 155.0 | 1.73× faster |
| integer less equal | 3 elements, int64 | 244.2 | 140.9 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 3,000.0 | 1.73× faster |
| right shift | 3 elements | 242.7 | 139.8 | 1.74× faster |
| left shift | 3 elements | 245.8 | 141.4 | 1.74× faster |
| rint | 3 elements | 233.0 | 134.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 6,900.0 | 1.74× faster |
| hypot | 3 elements | 259.6 | 149.1 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 3,100.0 | 1.74× faster |
| bitwise xor | 3 elements | 240.6 | 138.1 | 1.74× faster |
| fromiter | 3 elements | 468.0 | 268.5 | 1.74× faster |
| integer less | 3 elements, int64 | 246.0 | 141.1 | 1.74× faster |
| mod | 1,024 elements | 4,931.8 | 2,826.4 | 1.74× faster |
| ndim | 1,024 elements | 160.0 | 91.5 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,950.0 | 6,250.0 | 1.75× faster |
| logical and | 3 elements | 248.1 | 141.6 | 1.75× faster |
| equal | 3 elements | 260.0 | 148.3 | 1.75× faster |
| frombuffer.writable | 3 elements | 185.0 | 105.5 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,850.0 | 6,750.0 | 1.76× faster |
| arccos | 3 elements | 222.0 | 126.4 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,950.0 | 6,800.0 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,950.0 | 6,800.0 | 1.76× faster |
| integer greater | 3 elements, int64 | 247.1 | 140.6 | 1.76× faster |
| prod | 1,024 elements | 2,370.0 | 1,348.5 | 1.76× faster |
| logical not | 1,024 elements | 673.8 | 383.3 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 6,200.0 | 1.76× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,905.0 | 16,435.0 | 1.76× faster |
| less equal | 3 elements | 260.0 | 147.8 | 1.76× faster |
| less | 3 elements | 250.1 | 142.1 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| fmin | 3 elements | 272.5 | 154.5 | 1.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,700.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,700.0 | 1.76× faster |
| integer pow | 3 elements, int64 | 240.4 | 136.2 | 1.77× faster |
| Output reuse: clip | 512 × 3, float64 | 1,910.0 | 1,080.0 | 1.77× faster |
| sin | 3 elements | 223.4 | 126.2 | 1.77× faster |
| integer power | 3 elements, int64 | 240.6 | 135.9 | 1.77× faster |
| tan | 3 elements | 224.9 | 127.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 2,000.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 945.0 | 1.78× faster |
| greater equal | 3 elements | 250.1 | 140.5 | 1.78× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,952.0 | 11,207.0 | 1.78× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 640.0 | 1.78× faster |
| integer not equal | 3 elements, int64 | 248.9 | 139.6 | 1.78× faster |
| greater | 3 elements | 250.4 | 140.4 | 1.78× faster |
| rint | 1,024 elements | 437.0 | 245.0 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 6,500.0 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| bitwise or | 3 elements | 257.1 | 143.9 | 1.79× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 940.0 | 1.79× faster |
| log10 | 3 elements | 244.0 | 136.5 | 1.79× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: isneginf | 8 × 3, float64 | 870.0 | 485.0 | 1.79× faster |
| integer floor divide | 3 elements, int64 | 251.2 | 139.8 | 1.80× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,480.0 | 16,400.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| arctan | 3 elements | 240.5 | 133.5 | 1.80× faster |
| minimum | 3 elements | 259.3 | 143.9 | 1.80× faster |
| operator.xor | 3 elements | 264.7 | 146.7 | 1.80× faster |
| log1p | 3 elements | 244.5 | 135.5 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,300.0 | 1.81× faster |
| logical not | 3 elements | 222.8 | 123.1 | 1.81× faster |
| integer operator.add | 1,024 elements, int64 | 504.0 | 278.1 | 1.81× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,600.0 | 6,400.0 | 1.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| signbit | 3 elements | 237.5 | 131.0 | 1.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,900.0 | 1.81× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,670.0 | 920.0 | 1.82× faster |
| arcsin | 3 elements | 244.5 | 134.5 | 1.82× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 3,030.0 | 1.82× faster |
| cos | 3 elements | 230.8 | 126.6 | 1.82× faster |
| arcsin | 1,024 elements | 4,144.5 | 2,272.5 | 1.82× faster |
| integer subtract | 3 elements, int64 | 255.8 | 140.2 | 1.82× faster |
| maximum | 3 elements | 252.9 | 138.6 | 1.82× faster |
| integer remainder | 3 elements, int64 | 253.1 | 138.4 | 1.83× faster |
| exp | 1,024 elements | 3,222.0 | 1,761.0 | 1.83× faster |
| signbit | 1,024 elements | 385.5 | 210.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| iscomplexobj | 3 elements | 195.5 | 106.5 | 1.84× faster |
| integer add | 3 elements, int64 | 241.9 | 131.7 | 1.84× faster |
| integer multiply | 3 elements, int64 | 240.7 | 131.0 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,200.0 | 1.84× faster |
| isnan | 3 elements | 242.0 | 131.5 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 6,300.0 | 1.84× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,900.0 | 1.84× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 368.5 | 200.0 | 1.84× faster |
| integer mod | 3 elements, int64 | 243.6 | 132.0 | 1.85× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 6,500.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| log2 | 3 elements | 241.5 | 130.5 | 1.85× faster |
| exp | 3 elements | 241.0 | 130.0 | 1.85× faster |
| integer greater equal | 3 elements, int64 | 259.4 | 139.7 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,234.6 | 664.8 | 1.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| normalize | 1,024 elements | 1,856.3 | 998.1 | 1.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| bitwise not | 3 elements | 225.5 | 120.7 | 1.87× faster |
| imag | 3 elements | 213.0 | 114.0 | 1.87× faster |
| bitwise invert | 3 elements | 225.4 | 120.4 | 1.87× faster |
| log | 3 elements | 243.5 | 130.0 | 1.87× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,050.0 | 560.0 | 1.88× faster |
| integer operator.equal | 3 elements, int64 | 265.6 | 141.4 | 1.88× faster |
| integer operator.power | 3 elements, int64 | 261.7 | 139.3 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,650.0 | 1.88× faster |
| operator.floordiv | 3 elements | 264.2 | 140.4 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| sign | 3 elements | 220.5 | 117.1 | 1.88× faster |
| operator.right shift | 3 elements | 264.7 | 140.5 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,450.0 | 1,300.0 | 1.88× faster |
| copy | 1,024 elements | 504.5 | 267.5 | 1.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,800.0 | 1.89× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,190.0 | 630.0 | 1.89× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 900.0 | 1.89× faster |
| isfinite | 3 elements | 241.0 | 127.5 | 1.89× faster |
| sqrt | 3 elements | 213.2 | 112.7 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,900.0 | 1.89× faster |
| operator.left shift | 3 elements | 267.8 | 141.3 | 1.90× faster |
| expm1 | 3 elements | 255.0 | 134.5 | 1.90× faster |
| integer absolute | 3 elements, int64 | 217.3 | 114.6 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| isinf | 3 elements | 243.5 | 128.0 | 1.90× faster |
| invert | 3 elements | 226.9 | 119.2 | 1.90× faster |
| bincount | 1,024 elements | 1,305.0 | 685.5 | 1.90× faster |
| integer maximum | 3 elements, int64 | 243.7 | 127.9 | 1.91× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,680.0 | 15,050.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 1,600.0 | 1.91× faster |
| integer abs | 3 elements, int64 | 219.9 | 115.3 | 1.91× faster |
| positive | 3 elements | 222.2 | 116.5 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,090.0 | 15,770.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| atleast 2d | 3 elements | 397.5 | 208.0 | 1.91× faster |
| integer operator.greater | 3 elements, int64 | 268.0 | 139.9 | 1.92× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 3,950.0 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,800.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| integer operator.greater equal | 3 elements, int64 | 269.9 | 140.6 | 1.92× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 3,345.0 | 1.92× faster |
| integer positive | 3 elements, int64 | 225.5 | 117.3 | 1.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 650.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 390.0 | 1.92× faster |
| integer operator.less equal | 3 elements, int64 | 270.1 | 140.4 | 1.92× faster |
| fmin.different | 3 elements | 240.0 | 124.5 | 1.93× faster |
| diagonal | 1 × 3 | 508.0 | 263.5 | 1.93× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 700.0 | 1.93× faster |
| iscomplexobj | 1,024 elements | 197.0 | 102.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 6,000.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 6,100.0 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 7,800.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| interp.periodic | 1,024 elements | 25,507.0 | 13,163.5 | 1.94× faster |
| Arguments: unique options | 512 elements | 16,485.0 | 8,505.1 | 1.94× faster |
| linalg.norm | 1,024 elements | 1,243.5 | 641.5 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 6,500.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 6,550.0 | 1.94× faster |
| atleast 2d | 1,024 elements | 397.5 | 205.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 6,600.0 | 1.94× faster |
| integer operator.remainder | 3 elements, int64 | 261.9 | 135.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| diagonal | 32 × 32 | 513.5 | 264.5 | 1.94× faster |
| moveaxis | 1 × 3 | 2,084.5 | 1,073.0 | 1.94× faster |
| integer positive | 1,024 elements, int64 | 450.5 | 231.7 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,450.0 | 6,400.0 | 1.95× faster |
| integer operator.multiply | 3 elements, int64 | 269.4 | 138.4 | 1.95× faster |
| integer minimum | 3 elements, int64 | 249.2 | 127.8 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 6,100.0 | 1.95× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 1,100.0 | 1.95× faster |
| integer operator.invert | 3 elements, int64 | 238.4 | 121.9 | 1.96× faster |
| column stack | 1,024 elements | 1,835.5 | 938.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,750.0 | 6,500.0 | 1.96× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,910.0 | 8,620.0 | 1.96× faster |
| integer operator.bitwise or | 3 elements, int64 | 274.6 | 139.6 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 6,600.0 | 1.97× faster |
| integer operator.bitwise and | 3 elements, int64 | 275.9 | 139.8 | 1.97× faster |
| integer operator.positive | 3 elements, int64 | 231.4 | 117.1 | 1.98× faster |
| integer operator.add | 3 elements, int64 | 266.6 | 134.9 | 1.98× faster |
| integer operator.positive | 1,024 elements, int64 | 449.7 | 227.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,950.0 | 2,500.0 | 1.98× faster |
| integer operator.subtract | 3 elements, int64 | 265.7 | 134.1 | 1.98× faster |
| integer operator.not equal | 3 elements, int64 | 276.6 | 139.6 | 1.98× faster |
| integer operator.less | 3 elements, int64 | 278.4 | 140.5 | 1.98× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,900.0 | 1.98× faster |
| abs | 3 elements | 222.2 | 111.2 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,150.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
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
| Arguments: full like shape | 512 × 3, float64 | 1,100.0 | 550.0 | 2.00× faster |
| rollaxis | 1 × 3 | 501.5 | 250.0 | 2.01× faster |
| 3D vector absolute value | pre-existing rows | 222.7 | 111.0 | 2.01× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,245.0 | 620.0 | 2.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,850.0 | 4,900.0 | 2.01× faster |
| rollaxis | 16 × 64 | 500.5 | 248.0 | 2.02× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 550.0 | 2.02× faster |
| 2D vector unary plus | pre-existing rows | 235.8 | 116.4 | 2.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 10,750.0 | 2.03× faster |
| negative | 3 elements | 230.7 | 113.7 | 2.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,540.0 | 15,010.0 | 2.03× faster |
| absolute | 3 elements | 231.8 | 113.9 | 2.04× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,850.0 | 1,400.0 | 2.04× faster |
| integer operator.negative | 3 elements, int64 | 239.4 | 117.6 | 2.04× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 540.0 | 2.04× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,390.0 | 9,490.0 | 2.04× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,950.0 | 950.0 | 2.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,800.0 | 2.06× faster |
| Array method: min | 1,024 elements | 476.7 | 231.7 | 2.06× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 5,000.0 | 2.06× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,040.0 | 990.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,650.0 | 2.06× faster |
| tan | 1,024 elements | 4,425.5 | 2,138.1 | 2.07× faster |
| size | 3 elements | 199.0 | 96.0 | 2.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,080.0 | 14,980.0 | 2.07× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 5,000.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 4,075.2 | 1,959.2 | 2.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,800.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| copy | 3 elements | 312.5 | 150.0 | 2.08× faster |
| integer operator.absolute | 3 elements, int64 | 238.1 | 114.1 | 2.09× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 6,800.0 | 2.09× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,800.0 | 2.09× faster |
| size | 1,024 elements | 198.5 | 95.0 | 2.09× faster |
| expm1 | 1,024 elements | 3,894.5 | 1,863.0 | 2.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,550.0 | 6,000.0 | 2.09× faster |
| 2D vector absolute value | pre-existing rows | 230.3 | 110.1 | 2.09× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,885.0 | 900.0 | 2.09× faster |
| frombuffer | 3 elements | 221.0 | 105.5 | 2.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 6,100.0 | 2.10× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 5,000.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| frombuffer | 1,024 elements | 220.5 | 105.0 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| 3D vector unary plus | pre-existing rows | 249.0 | 118.0 | 2.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 4,500.0 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 4,010.0 | 2.11× faster |
| Array method: max | 1,024 elements | 465.1 | 219.8 | 2.12× faster |
| 3D vector negation | pre-existing rows | 238.4 | 112.6 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,550.0 | 4,500.0 | 2.12× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,550.0 | 4,500.0 | 2.12× faster |
| 2D vector negation | pre-existing rows | 236.4 | 111.3 | 2.12× faster |
| isscalar | 3 elements | 530.5 | 248.0 | 2.14× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 5,000.0 | 2.14× faster |
| Array method: prod | 3 elements | 431.5 | 201.5 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| unravel index | 3 elements | 536.0 | 249.5 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,220.0 | 7,530.0 | 2.15× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 1,600.0 | 2.16× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,550.0 | 3,500.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| arccos | 1,024 elements | 4,463.3 | 2,053.7 | 2.17× faster |
| copysign | 1,024 elements | 756.0 | 347.0 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| isscalar | 1,024 elements | 531.5 | 243.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,050.0 | 2.20× faster |
| moveaxis | 16 × 64 | 2,327.0 | 1,058.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| iscomplex | 1,024 elements | 435.0 | 197.5 | 2.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 485.0 | 2.21× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 6,300.0 | 2.22× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 825.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 820.0 | 2.23× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 5,500.0 | 2.24× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,155.0 | 960.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,845.0 | 820.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,140.0 | 950.0 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 9,850.0 | 2.25× faster |
| divmod | 3 elements | 549.9 | 243.9 | 2.25× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,590.0 | 1,590.0 | 2.26× faster |
| real | 1,024 elements | 156.0 | 69.0 | 2.26× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,815.0 | 800.0 | 2.27× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,205.0 | 530.0 | 2.27× faster |
| real | 3 elements | 157.0 | 69.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,200.0 | 5,800.0 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 900.0 | 2.28× faster |
| Arguments: index range | 512 × 3, float64 | 18,090.0 | 7,940.0 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| in-place right shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| vstack | 1,024 elements | 1,775.5 | 774.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,450.0 | 5,400.0 | 2.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 8,800.0 | 2.31× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,770.0 | 4,235.0 | 2.31× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 570.0 | 2.32× faster |
| eye | 32 × 32 | 1,010.5 | 434.5 | 2.33× faster |
| ones | 1,024 elements | 770.2 | 330.7 | 2.33× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 970.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,800.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,800.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 5,100.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 5,100.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 900.0 | 2.33× faster |
| Output reuse: amin | 512 × 3, float64 | 8,470.0 | 3,620.0 | 2.34× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,900.0 | 5,500.0 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,150.0 | 2.35× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,915.0 | 815.0 | 2.35× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 380.7 | 161.8 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| sort | 3 elements, non-monotonic | 575.0 | 243.5 | 2.36× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,000.0 | 5,500.0 | 2.36× faster |
| full | 1,024 elements | 767.5 | 324.5 | 2.37× faster |
| log10 | 1,024 elements | 5,261.0 | 2,224.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 5,000.0 | 2.38× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,100.0 | 5,500.0 | 2.38× faster |
| unravel index | 1,024 elements | 1,835.5 | 770.0 | 2.38× faster |
| diag | 32 elements | 1,000.5 | 419.5 | 2.38× faster |
| diff | 1,024 elements | 1,693.0 | 709.0 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| column stack | 3 elements | 1,214.5 | 506.5 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,400.0 | 1,000.0 | 2.40× faster |
| result type | 3 elements | 165.6 | 69.0 | 2.40× faster |
| result type | 1,024 elements | 165.0 | 68.7 | 2.40× faster |
| where(condition): 2d | 512 × 2 | 4,160.0 | 1,730.0 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,700.0 | 3,200.0 | 2.41× faster |
| diag | 3 elements | 777.0 | 322.5 | 2.41× faster |
| repeat | 1,024 elements | 1,883.5 | 780.5 | 2.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 8,300.0 | 2.42× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 800.0 | 2.44× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,025.0 | 830.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,178.0 | 3,760.5 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| nonzero | 3 elements | 414.5 | 169.5 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| vstack | 3 elements | 1,318.5 | 537.0 | 2.46× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 920.0 | 2.46× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,600.0 | 2.47× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 6,600.0 | 2.47× faster |
| iscomplex | 3 elements | 406.5 | 164.5 | 2.47× faster |
| reshape | 3 elements | 514.0 | 208.0 | 2.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: std | 8 × 3, float64 | 5,610.1 | 2,230.0 | 2.52× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,200.0 | 2.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,200.0 | 2.52× faster |
| stack | 1,024 elements | 1,763.8 | 696.3 | 2.53× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 560.0 | 2.54× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 725.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| random.rand | 3 elements | 449.5 | 177.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| eye | 2 × 2 | 759.0 | 298.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 4,000.0 | 2.55× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 297.5 | 116.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,700.0 | 2,230.0 | 2.56× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 2,500.0 | 2.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| shape | 1,024 elements | 182.5 | 71.0 | 2.57× faster |
| full like | 1,024 elements | 938.5 | 365.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,450.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 699.9 | 2.57× faster |
| Array protocol: iter | 3 int64 elements | 443.9 | 172.0 | 2.58× faster |
| Output reuse: var | 8 × 3, float64 | 5,330.0 | 2,065.0 | 2.58× faster |
| conjugate | 1,024 elements | 672.5 | 260.5 | 2.58× faster |
| bool | scalar 3 | 186.5 | 72.0 | 2.59× faster |
| bool | scalar 1,024 | 186.0 | 71.5 | 2.60× faster |
| round.decimals | 3 elements | 1,630.5 | 626.0 | 2.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 2,800.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,650.0 | 6,000.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| shape | 3 elements | 183.0 | 70.0 | 2.61× faster |
| Output reuse: all | 8 × 3, float64 | 1,310.0 | 500.0 | 2.62× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,390.0 | 2,055.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 2,400.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.0 | 775.0 | 2.63× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,205.0 | 1,975.0 | 2.64× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 475.0 | 2.65× faster |
| sinh | 1,024 elements | 6,478.0 | 2,442.0 | 2.65× faster |
| Arguments: ones like shape | 8 × 3, float64 | 850.0 | 320.0 | 2.66× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 320.0 | 2.66× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,650.0 | 4,000.0 | 2.66× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,785.0 | 670.0 | 2.66× faster |
| stack | 3 elements | 1,302.8 | 488.8 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| broadcast shapes | 3 elements | 907.0 | 339.0 | 2.68× faster |
| cos | 1,024 elements | 4,427.8 | 1,653.1 | 2.68× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 2,800.0 | 2.68× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,500.0 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 670.0 | 2.69× faster |
| broadcast shapes | 1,024 elements | 907.0 | 337.5 | 2.69× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 2,500.0 | 2.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.0 | 2,700.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 5,500.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 1,550.0 | 2.71× faster |
| Array method: max | 3 elements | 359.4 | 132.6 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 699.9 | 2.71× faster |
| Array method: min | 3 elements | 354.6 | 130.5 | 2.72× faster |
| array equiv | 1,024 elements | 1,355.5 | 498.5 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 790.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,350.0 | 2,700.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 5,500.0 | 2.73× faster |
| diff | 3 elements | 1,393.5 | 510.0 | 2.73× faster |
| positive | 1,024 elements | 644.0 | 235.3 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,150.0 | 5,900.0 | 2.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,850.0 | 2,500.0 | 2.74× faster |
| Arguments: interp period | 512 elements | 9,590.0 | 3,500.0 | 2.74× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,440.0 | 890.0 | 2.74× faster |
| around.decimals | 3 elements | 1,748.0 | 637.5 | 2.74× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 740.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,050.0 | 5,850.0 | 2.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 2,350.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 5,500.0 | 2.75× faster |
| arctan2 | 1,024 elements | 8,416.5 | 3,061.9 | 2.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 880.0 | 320.0 | 2.75× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 480.0 | 2.75× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,650.0 | 2.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| sin | 1,024 elements | 4,056.7 | 1,465.5 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,600.0 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 2,600.0 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,600.0 | 2.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,200.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 5,800.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 2,700.0 | 2.78× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 500.0 | 2.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,300.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,800.0 | 2,800.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,450.0 | 5,900.0 | 2.79× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,400.0 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,400.0 | 2,650.0 | 2.79× faster |
| outer | 1,024 elements | 6,437.5 | 2,300.0 | 2.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 2,300.0 | 2.80× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,375.0 | 490.0 | 2.81× faster |
| array equal | 1,024 elements | 1,138.5 | 405.5 | 2.81× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 530.0 | 2.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,450.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,050.0 | 2,500.0 | 2.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,900.0 | 2,800.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| nonzero | 1,024 elements | 2,347.0 | 828.5 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,650.0 | 2,700.0 | 2.83× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 480.0 | 2.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 2,150.0 | 2.84× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,850.0 | 650.0 | 2.85× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,875.0 | 1,010.0 | 2.85× faster |
| Arguments: std correction | 8 × 3, float64 | 5,725.0 | 2,010.0 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 2,700.0 | 2.85× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,700.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| Output reuse: amin | 8 × 3, float64 | 1,380.0 | 480.0 | 2.88× faster |
| squared distance | 1,024 elements | 1,324.5 | 459.7 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| random.randint | 1,024 elements | 8,809.0 | 3,041.0 | 2.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,100.0 | 2.90× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,470.0 | 850.0 | 2.91× faster |
| 2D vector addition | indexed row, tuple as right operand | 502.4 | 172.8 | 2.91× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| Arguments: var correction | 8 × 3, float64 | 5,440.0 | 1,870.0 | 2.91× faster |
| count nonzero | 3 elements | 224.0 | 77.0 | 2.91× faster |
| reshape | 1,024 elements | 604.0 | 207.5 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,050.0 | 2,070.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,600.0 | 2.92× faster |
| array equiv | 3 elements | 1,041.0 | 355.5 | 2.93× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,700.0 | 5,700.0 | 2.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,050.0 | 2,400.0 | 2.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,050.0 | 2,400.0 | 2.94× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,880.0 | 980.0 | 2.94× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,110.0 | 715.0 | 2.95× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 491.8 | 166.6 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 2,300.0 | 2.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,115.0 | 710.0 | 2.98× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 505.6 | 168.9 | 2.99× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 531.1 | 177.4 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Array method: sum | 1,024 elements | 511.8 | 170.6 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 899.9 | 3.00× faster |
| flatnonzero | 1,024 elements | 2,669.0 | 886.5 | 3.01× faster |
| ix  | 3 elements | 1,660.9 | 550.7 | 3.02× faster |
| Array method: any | 3 elements | 718.0 | 238.0 | 3.02× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,775.0 | 1,910.0 | 3.02× faster |
| intp | scalar 1,024 | 213.5 | 70.5 | 3.03× faster |
| 3D vector addition | indexed row, tuple as right operand | 526.4 | 173.6 | 3.03× faster |
| ix  | 1,024 elements | 1,656.5 | 544.9 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,150.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,758.0 | 7,147.2 | 3.04× faster |
| meshgrid | two 32-element vectors | 7,833.5 | 2,571.0 | 3.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,820.0 | 597.0 | 3.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.7 | 167.3 | 3.05× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 504.1 | 165.1 | 3.05× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.5 | 165.1 | 3.06× faster |
| all | 1,024 elements | 1,321.2 | 431.5 | 3.06× faster |
| int64 | scalar 1,024 | 214.5 | 70.0 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.7 | 133.7 | 3.09× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 580.0 | 3.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 250.0 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,400.0 | 3.12× faster |
| linspace: dtype=float64 | 512 samples | 3,350.0 | 1,070.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| Array protocol: iter | 1,024 int64 elements | 21,977.0 | 7,001.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| intp | scalar 3 | 217.0 | 69.0 | 3.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 1,000.0 | 3.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 529.0 | 167.8 | 3.15× faster |
| 2D vector addition | indexed row, tuple as left operand | 527.1 | 167.0 | 3.16× faster |
| nanmin | 1,024 elements, finite/NaN | 1,886.0 | 596.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,850.0 | 900.0 | 3.17× faster |
| trace | 32 × 32 | 752.5 | 237.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| int64 | scalar 3 | 222.5 | 70.0 | 3.18× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,525.0 | 9,280.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| isneginf | 1,024 elements | 1,248.5 | 391.0 | 3.19× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 538.5 | 168.6 | 3.19× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 552.4 | 172.9 | 3.19× faster |
| 2D vector subtraction | existing row, tuple as left operand | 425.9 | 133.2 | 3.20× faster |
| where | 1,024 elements | 1,058.7 | 331.1 | 3.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,595.0 | 9,205.0 | 3.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 427.6 | 132.9 | 3.22× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,870.0 | 580.0 | 3.22× faster |
| array equal | 3 elements | 844.5 | 261.5 | 3.23× faster |
| ravel multi index | 3 elements | 677.0 | 209.5 | 3.23× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 431.2 | 133.2 | 3.24× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 527.2 | 162.5 | 3.24× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,850.0 | 570.0 | 3.25× faster |
| degrees | 1,024 elements | 1,182.7 | 363.2 | 3.26× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.3 | 168.4 | 3.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 438.5 | 133.9 | 3.27× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 533.0 | 162.7 | 3.28× faster |
| 3D vector addition | existing row, tuple as left operand | 460.3 | 140.5 | 3.28× faster |
| matmul | 3 elements | 486.5 | 148.1 | 3.28× faster |
| 2D vector subtraction | existing row, tuple as right operand | 426.2 | 129.7 | 3.29× faster |
| Array method: sum | 3 elements | 351.2 | 106.8 | 3.29× faster |
| linspace: dtype=int64 | 512 samples | 4,235.0 | 1,285.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 417.6 | 126.4 | 3.30× faster |
| 3D vector subtraction | existing row, tuple as left operand | 441.8 | 133.7 | 3.30× faster |
| hstack | 1,024 elements | 1,323.8 | 400.3 | 3.31× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 442.6 | 133.6 | 3.31× faster |
| 2D vector addition | existing row, tuple as left operand | 442.0 | 133.2 | 3.32× faster |
| integer divide | 3 elements, int64 | 515.6 | 155.3 | 3.32× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,020.1 | 1,210.0 | 3.32× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,480.0 | 4,050.0 | 3.33× faster |
| ones like | 1,024 elements | 1,127.0 | 338.5 | 3.33× faster |
| integer true divide | 3 elements, int64 | 518.5 | 155.6 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 920.0 | 3.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,730.0 | 815.0 | 3.35× faster |
| deg2rad | 1,024 elements | 1,186.4 | 354.1 | 3.35× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 554.4 | 165.3 | 3.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,820.0 | 540.0 | 3.37× faster |
| where | 3 elements | 522.1 | 154.9 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,025.0 | 895.0 | 3.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 444.6 | 131.5 | 3.38× faster |
| cumprod | 1,024 elements | 4,614.9 | 1,362.2 | 3.39× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 31,370.0 | 9,250.0 | 3.39× faster |
| fliplr | 1,024 elements | 275.0 | 81.0 | 3.40× faster |
| 2D vector addition | existing row, tuple as right operand | 439.9 | 129.5 | 3.40× faster |
| mean function: out | 512 × 4 × 3, float64 | 31,200.0 | 9,180.0 | 3.40× faster |
| rad2deg | 1,024 elements | 1,185.6 | 348.2 | 3.40× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,350.0 | 690.0 | 3.41× faster |
| 3D vector addition | existing row, tuple as right operand | 446.3 | 130.0 | 3.43× faster |
| trace | 1 × 3 | 750.5 | 218.5 | 3.43× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.8 | 130.8 | 3.44× faster |
| linspace | 1,024 elements | 3,387.7 | 984.0 | 3.44× faster |
| flatnonzero | 3 elements | 756.0 | 219.5 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,730.0 | 500.0 | 3.46× faster |
| radians | 1,024 elements | 1,187.9 | 342.2 | 3.47× faster |
| fliplr | 3 elements | 280.0 | 80.5 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| integer operator.true divide | 3 elements, int64 | 538.4 | 153.4 | 3.51× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,305.0 | 940.0 | 3.52× faster |
| full like | 3 elements | 645.0 | 183.0 | 3.52× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,765.0 | 500.0 | 3.53× faster |
| broadcast to | 3 elements | 1,639.0 | 464.0 | 3.53× faster |
| 3D vector subtraction | existing row, tuple as right operand | 460.0 | 130.0 | 3.54× faster |
| linspace: retstep=True | 512 samples | 3,260.0 | 920.0 | 3.54× faster |
| argmax | 1,024 elements | 1,077.5 | 303.5 | 3.55× faster |
| distance | 1,024 elements | 1,777.6 | 500.3 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| broadcast to | 1,024 elements | 1,641.0 | 461.5 | 3.56× faster |
| broadcast arrays | 3 elements | 921.5 | 259.0 | 3.56× faster |
| frombuffer.offset | 1,024 elements | 414.5 | 116.5 | 3.56× faster |
| broadcast arrays | 1,024 elements | 921.0 | 258.5 | 3.56× faster |
| frombuffer.offset | 3 elements | 414.5 | 116.0 | 3.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,450.0 | 965.0 | 3.58× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 240.0 | 3.58× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,850.0 | 795.0 | 3.58× faster |
| linspace: dtype=bool | 512 samples | 3,630.0 | 1,010.0 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 999.9 | 3.60× faster |
| identity | 2 × 2 | 1,183.5 | 328.5 | 3.60× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,325.0 | 3,390.0 | 3.64× faster |
| Arguments: searchsorted right | 8 elements | 800.0 | 220.0 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 1,100.0 | 3.68× faster |
| zeros like: dtype=bool | 8 elements | 810.0 | 220.0 | 3.68× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,235.0 | 1,150.0 | 3.68× faster |
| expand dims | 1,024 elements | 1,172.5 | 317.5 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 466.9 | 126.3 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| meshgrid | two 3-element vectors | 7,228.0 | 1,929.5 | 3.75× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 800.0 | 3.75× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 210.0 | 3.76× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,390.0 | 630.0 | 3.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| Array method: any | 1,024 elements | 898.5 | 236.0 | 3.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,100.0 | 3.82× faster |
| around | 1,024 elements | 928.0 | 243.0 | 3.82× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,340.0 | 350.0 | 3.83× faster |
| ones | 3 elements | 539.5 | 140.5 | 3.84× faster |
| expand dims | 3 elements | 1,215.5 | 315.5 | 3.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: mean | 8 × 3, float64 | 2,400.0 | 620.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| take | 3 elements | 694.0 | 178.0 | 3.90× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 205.0 | 3.90× faster |
| full | 3 elements | 502.0 | 128.5 | 3.91× faster |
| identity | 32 × 32 | 1,892.5 | 483.0 | 3.92× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,295.0 | 6,655.0 | 3.95× faster |
| matmul | 1,024 elements | 910.5 | 229.1 | 3.97× faster |
| round | 1,024 elements | 890.3 | 223.1 | 3.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| clip | 1,024 elements | 1,629.2 | 404.0 | 4.03× faster |
| coplanar | 1,024 points | 724,288.9 | 179,575.0 | 4.03× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 240.0 | 4.04× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 240.0 | 4.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,725.0 | 660.0 | 4.13× faster |
| linspace: endpoint=False | 512 samples | 3,030.0 | 730.0 | 4.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,750.0 | 1,600.0 | 4.22× faster |
| repeat | 3 elements | 641.5 | 152.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| isposinf | 1,024 elements | 1,647.5 | 389.5 | 4.23× faster |
| interp.unordered | 3 elements | 571.5 | 134.5 | 4.25× faster |
| cumsum | 1,024 elements | 4,475.0 | 1,051.0 | 4.26× faster |
| argwhere | 1,024 elements | 3,449.1 | 804.8 | 4.29× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,800.0 | 650.0 | 4.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,885.0 | 6,195.0 | 4.34× faster |
| interp | 3 elements | 574.5 | 131.5 | 4.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,750.0 | 850.0 | 4.41× faster |
| Array method: all | 3 elements | 612.1 | 136.2 | 4.49× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 900.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 800.0 | 4.50× faster |
| 2D vector cross product | pre-existing rows | 329.8 | 72.8 | 4.53× faster |
| operator.matmul | 3 elements | 440.0 | 97.0 | 4.54× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,760.0 | 590.0 | 4.68× faster |
| hstack | 3 elements | 915.6 | 193.8 | 4.72× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| array | 1,024 elements | 18,469.0 | 3,887.0 | 4.75× faster |
| 3D vector dot product | pre-existing rows | 351.1 | 73.6 | 4.77× faster |
| dot | 3 elements | 355.1 | 73.4 | 4.84× faster |
| zeros like | 1,024 elements | 929.2 | 191.6 | 4.85× faster |
| operator.matmul | 1,024 elements | 874.5 | 180.0 | 4.86× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 210.0 | 4.95× faster |
| ptp | 1,024 elements | 1,690.5 | 341.0 | 4.96× faster |
| dot | 1,024 elements | 822.7 | 164.8 | 4.99× faster |
| 2D vector dot product | pre-existing rows | 364.7 | 72.7 | 5.02× faster |
| inner | 3 elements | 473.0 | 93.5 | 5.06× faster |
| inner | 1,024 elements | 916.5 | 177.5 | 5.16× faster |
| argsort | 3 elements, non-monotonic | 916.0 | 177.0 | 5.18× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,320.0 | 1,985.0 | 5.20× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.0 | 1,930.0 | 5.24× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,090.0 | 1,920.0 | 5.26× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 320.0 | 5.31× faster |
| squared length | 1,024 elements | 867.0 | 162.3 | 5.34× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 29,015.0 | 5,430.0 | 5.34× faster |
| Array protocol: contains | 3 int64 elements | 1,017.2 | 189.5 | 5.37× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 28,245.0 | 5,190.0 | 5.44× faster |
| random.uniform | 3 elements | 1,207.0 | 221.5 | 5.45× faster |
| Array method: mean | 1,024 elements | 1,602.0 | 293.5 | 5.46× faster |
| 2D vector squared length | pre-existing rows | 383.0 | 70.1 | 5.46× faster |
| unique: return index | 8 elements | 2,800.0 | 510.0 | 5.49× faster |
| ravel multi index | 1,024 elements | 3,781.0 | 687.0 | 5.50× faster |
| 3D vector squared length | pre-existing rows | 405.2 | 73.6 | 5.51× faster |
| sum method: out | 512 × 4 × 3, float64 | 28,430.0 | 5,130.0 | 5.54× faster |
| linspace: dtype=int64 | 8 samples | 3,480.0 | 625.0 | 5.57× faster |
| diagflat | 32 elements | 2,667.0 | 476.0 | 5.60× faster |
| sum function: out | 512 × 4 × 3, float64 | 30,094.9 | 5,340.0 | 5.64× faster |
| squared length | 3 elements | 395.9 | 69.9 | 5.66× faster |
| amin | 1,024 elements | 1,023.1 | 180.4 | 5.67× faster |
| outer | 3 elements | 1,105.5 | 192.5 | 5.74× faster |
| indices | 2 × 2 | 1,692.0 | 292.0 | 5.79× faster |
| around | 3 elements | 729.5 | 125.5 | 5.81× faster |
| amax | 1,024 elements | 1,039.0 | 178.0 | 5.84× faster |
| Array method: mean | 3 elements | 1,388.0 | 233.5 | 5.94× faster |
| zeros like | 3 elements | 693.7 | 116.4 | 5.96× faster |
| round | 3 elements | 685.3 | 114.7 | 5.97× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| std | 1,024 elements | 6,828.5 | 1,131.0 | 6.04× faster |
| searchsorted | 3 elements | 673.0 | 111.0 | 6.06× faster |
| isclose | 1,024 elements | 10,764.0 | 1,766.5 | 6.09× faster |
| ones like | 3 elements | 819.0 | 133.5 | 6.13× faster |
| linspace: dtype=float64 | 8 samples | 3,030.0 | 480.0 | 6.31× faster |
| linspace: dtype=bool | 8 samples | 3,100.0 | 490.0 | 6.33× faster |
| diagflat | 3 elements | 2,336.5 | 368.5 | 6.34× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| fabs | 1,024 elements | 2,180.0 | 340.5 | 6.40× faster |
| argmin | 1,024 elements | 1,080.5 | 168.0 | 6.43× faster |
| Arguments: interp period | 8 elements | 6,050.0 | 940.0 | 6.44× faster |
| tile | 1,024 elements | 2,302.5 | 353.5 | 6.51× faster |
| linspace: retstep=True | 8 samples | 2,790.0 | 420.0 | 6.64× faster |
| isneginf | 3 elements | 853.5 | 128.0 | 6.67× faster |
| cumsum | 3 elements | 989.5 | 147.0 | 6.73× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| linspace: endpoint=False | 8 samples | 2,620.0 | 380.0 | 6.89× faster |
| cumprod | 3 elements | 942.5 | 136.2 | 6.92× faster |
| allclose | 1,024 elements | 12,016.5 | 1,641.5 | 7.32× faster |
| sum | 1,024 elements | 1,168.1 | 156.2 | 7.48× faster |
| argmax | 3 elements | 789.0 | 104.5 | 7.55× faster |
| argmin | 3 elements | 812.0 | 103.0 | 7.88× faster |
| nansum | 1,024 elements, finite/NaN | 4,433.5 | 557.0 | 7.96× faster |
| clip | 3 elements | 1,321.7 | 164.1 | 8.05× faster |
| isposinf | 3 elements | 1,033.5 | 128.0 | 8.07× faster |
| interp.periodic | 3 elements | 5,692.0 | 695.5 | 8.18× faster |
| ptp | 3 elements | 1,365.5 | 166.5 | 8.20× faster |
| squared distance | 3 elements | 632.2 | 76.0 | 8.32× faster |
| 2D vector squared distance | pre-existing rows | 609.3 | 73.1 | 8.34× faster |
| any | 3 elements | 1,258.5 | 148.5 | 8.47× faster |
| cross | 1,024 × 3 | 16,250.0 | 1,873.4 | 8.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,000.0 | 800.0 | 8.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,490.0 | 970.0 | 8.75× faster |
| roll | 1,024 elements | 4,618.5 | 527.5 | 8.76× faster |
| 3D vector squared distance | pre-existing rows | 639.5 | 72.6 | 8.81× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,050.0 | 800.0 | 8.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| prod | 3 elements | 994.0 | 110.5 | 9.00× faster |
| 3D vector length (norm) | pre-existing rows | 743.3 | 82.4 | 9.02× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,350.0 | 700.0 | 9.07× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,360.0 | 260.0 | 9.08× faster |
| interp.unordered | 1,024 elements | 49,631.5 | 5,350.0 | 9.28× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| mean | 1,024 elements | 1,981.5 | 210.0 | 9.44× faster |
| unique: axis=0, return counts | 512 × 2 | 134,875.0 | 14,240.0 | 9.47× faster |
| linalg.norm | 3 elements | 746.8 | 78.6 | 9.50× faster |
| 2D vector length (norm) | pre-existing rows | 786.2 | 82.6 | 9.52× faster |
| any | 1,024 elements | 1,464.0 | 153.5 | 9.54× faster |
| unique: axis=0, return index | 512 × 2 | 138,755.0 | 14,230.0 | 9.75× faster |
| distance | 3 elements | 1,033.3 | 105.6 | 9.79× faster |
| argwhere | 3 elements | 1,532.3 | 156.5 | 9.79× faster |
| amax | 3 elements | 906.6 | 91.0 | 9.96× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 152,125.0 | 15,260.0 | 9.97× faster |
| amin | 3 elements | 912.5 | 89.3 | 10.22× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,745.0 | 170.0 | 10.26× faster |
| normalize | 3 elements | 1,137.6 | 110.3 | 10.31× faster |
| sum | 3 elements | 954.6 | 92.3 | 10.34× faster |
| 3D vector distance | pre-existing rows | 1,066.7 | 103.0 | 10.36× faster |
| 2D vector distance | pre-existing rows | 1,073.1 | 103.4 | 10.38× faster |
| 3D vector normalization | pre-existing rows | 1,209.8 | 116.4 | 10.39× faster |
| 2D vector normalization | pre-existing rows | 1,218.2 | 115.6 | 10.54× faster |
| determinant | 3 × 3 | 1,493.9 | 136.8 | 10.92× faster |
| unique: return counts | 8 elements | 5,135.0 | 470.0 | 10.93× faster |
| linalg.det | 3 × 3 | 1,498.2 | 135.7 | 11.04× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| random.randint | 3 elements | 2,738.5 | 240.5 | 11.39× faster |
| nansum | 3 elements, finite/NaN | 2,276.5 | 199.0 | 11.44× faster |
| linspace | 3 elements | 2,538.0 | 220.4 | 11.52× faster |
| Arguments: unique options | 8 elements | 9,160.0 | 780.0 | 11.74× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,705.0 | 730.0 | 11.92× faster |
| all | 3 elements | 1,141.0 | 95.1 | 12.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,890.0 | 655.0 | 12.05× faster |
| mean | 3 elements | 1,768.5 | 141.0 | 12.54× faster |
| tile | 3 elements | 1,959.5 | 151.0 | 12.98× faster |
| roll | 3 elements | 4,310.0 | 308.0 | 13.99× faster |
| unique | 3 elements | 4,800.0 | 291.3 | 16.48× faster |
| nanmax | 3 elements, finite/NaN | 1,647.0 | 94.0 | 17.52× faster |
| nanmin | 3 elements, finite/NaN | 1,652.0 | 93.0 | 17.76× faster |
| unique: axis=0, return index | 8 × 2 | 15,965.0 | 690.0 | 23.14× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,900.0 | 900.0 | 24.33× faster |
| unique: axis=0, return counts | 8 × 2 | 18,055.0 | 690.0 | 26.17× faster |
| coplanar | 4 points | 14,413.0 | 525.0 | 27.45× faster |
| std | 3 elements | 5,201.5 | 186.0 | 27.97× faster |
| Array protocol: repr | 3 int64 elements | 13,683.0 | 421.7 | 32.45× faster |
| isclose | 3 elements | 8,467.0 | 257.0 | 32.95× faster |
| allclose | 3 elements | 9,525.5 | 147.5 | 64.58× faster |
| cross | 3 elements | 10,987.0 | 113.7 | 96.63× faster |
| 3D vector cross product | pre-existing rows | 10,985.0 | 112.3 | 97.82× faster |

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
