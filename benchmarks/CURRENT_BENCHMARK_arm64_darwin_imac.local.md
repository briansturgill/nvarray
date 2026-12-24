# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-23 20:32 MST on **imac.local**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4907/5042**
Output reuse at or above 2.0× NumPy: **966/1372**
Median nvarray vs NumPy: **2.70× faster** · Average nvarray vs NumPy: **4.40× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,868.3 | 171,451.7 | 19.33× slower |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,835.0 | 170,356.7 | 19.28× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,833.3 | 170,218.3 | 19.27× slower |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,869.2 | 170,215.8 | 19.19× slower |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,879.2 | 170,299.2 | 19.18× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,880.0 | 170,240.8 | 19.17× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 8,811.7 | 156,715.0 | 17.78× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 8,840.0 | 156,140.0 | 17.66× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 8,854.2 | 156,157.5 | 17.64× slower |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 9,749.2 | 168,359.2 | 17.27× slower |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 9,690.0 | 166,030.0 | 17.13× slower |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,874.2 | 168,223.3 | 17.04× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 9,807.5 | 165,655.0 | 16.89× slower |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 9,834.2 | 165,723.3 | 16.85× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 9,913.3 | 165,312.5 | 16.68× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 9,984.2 | 165,755.0 | 16.60× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,280.8 | 168,091.7 | 16.35× slower |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 10,242.5 | 167,383.3 | 16.34× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 8,829.2 | 138,670.0 | 15.71× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 8,866.7 | 138,780.0 | 15.65× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 8,864.2 | 138,693.3 | 15.65× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 8,844.2 | 138,295.0 | 15.64× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 8,874.2 | 138,569.2 | 15.61× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 8,883.3 | 138,535.8 | 15.60× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 8,854.2 | 135,372.5 | 15.29× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 8,863.3 | 135,315.0 | 15.27× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 8,828.3 | 133,793.3 | 15.16× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 371.7 | 3,613.3 | 9.72× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 372.5 | 3,611.7 | 9.70× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, bool | 346.7 | 3,269.2 | 9.43× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 443.3 | 3,812.5 | 8.60× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 370.0 | 3,110.8 | 8.41× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 370.8 | 3,105.0 | 8.37× slower |
| Contour: same column **NumPy wins** | 10,000 × 2, float64 | 158.3 | 1,304.1 | 8.24× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, bool | 420.8 | 3,427.5 | 8.14× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, bool | 348.3 | 2,788.3 | 8.01× slower |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 443.3 | 3,484.2 | 7.86× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,033.3 | 8,218.8 | 2.71× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 270.3 | 483.0 | 1.79× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 283.3 | 491.7 | 1.74× slower |
| arange: integer step **NumPy wins** | 10,000 elements | 1,752.7 | 2,961.5 | 1.69× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,375.0 | 29,291.6 | 1.69× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,500.0 | 29,291.7 | 1.67× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,514.0 | 29,305.7 | 1.67× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,639.0 | 29,277.7 | 1.66× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,430.7 | 28,722.0 | 1.65× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,500.0 | 28,722.3 | 1.64× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,583.3 | 28,708.3 | 1.63× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,666.7 | 28,666.7 | 1.62× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,366.8 | 29,700.0 | 1.62× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,375.0 | 29,675.0 | 1.61× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,350.0 | 24,616.6 | 1.60× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,391.8 | 24,600.0 | 1.60× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 1,275.8 | 1,995.8 | 1.56× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 1,282.5 | 1,996.7 | 1.56× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 2,625.0 | 4,033.3 | 1.54× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,700.0 | 26,958.4 | 1.52× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,675.0 | 26,916.8 | 1.52× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,525.0 | 21,283.4 | 1.47× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 78,827.5 | 115,347.5 | 1.46× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,525.0 | 21,233.4 | 1.46× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 80,050.8 | 114,913.3 | 1.44× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 80,592.5 | 115,112.5 | 1.43× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 80,709.2 | 115,110.0 | 1.43× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,262.5 | 1,770.8 | 1.40× slower |
| Contour: same column **NumPy wins** | 1,000 × 2, float64 | 148.3 | 206.7 | 1.39× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,700.0 | 27,350.0 | 1.39× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 19,708.4 | 27,358.4 | 1.39× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 78,720.8 | 109,119.2 | 1.39× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,450.0 | 29,708.4 | 1.39× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,650.0 | 29,716.6 | 1.37× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 84,148.3 | 114,726.7 | 1.36× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 84,489.2 | 115,158.3 | 1.36× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 84,277.5 | 114,715.8 | 1.36× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,191.6 | 24,608.2 | 1.35× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,200.0 | 24,616.8 | 1.35× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 3,861.0 | 5,222.0 | 1.35× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,258.4 | 24,675.0 | 1.35× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 18,275.0 | 24,641.8 | 1.35× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 44.2 | 59.5 | 1.35× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 38,650.0 | 51,822.9 | 1.34× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 44.2 | 59.2 | 1.34× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,608.4 | 21,683.4 | 1.31× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,633.2 | 21,700.0 | 1.30× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,900.0 | 24,591.6 | 1.30× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,975.0 | 24,600.0 | 1.30× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 84,811.7 | 109,124.2 | 1.29× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,950.0 | 26,866.8 | 1.28× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,958.4 | 26,875.0 | 1.28× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 327.9 | 389.2 | 1.19× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 327.9 | 388.5 | 1.18× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,250.0 | 27,433.4 | 1.18× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 330.0 | 389.2 | 1.18× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 329.0 | 387.9 | 1.18× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,250.0 | 27,400.0 | 1.18× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,125.0 | 21,233.2 | 1.17× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,125.0 | 21,200.0 | 1.17× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,741.8 | 24,625.0 | 1.13× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,800.0 | 24,608.4 | 1.13× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,850.0 | 24,616.6 | 1.13× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,800.0 | 24,550.0 | 1.13× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 458.3 | 514.8 | 1.12× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 2,383.3 | 2,647.9 | 1.11× slower |
| stack: rank 1, int64, column, axis=0 **NumPy wins** | 4,097 elements | 2,366.3 | 2,609.4 | 1.10× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 479.2 | 525.0 | 1.10× slower |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 78,365.0 | 84,648.3 | 1.08× slower |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 77,597.5 | 83,814.2 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,164.2 | 9,898.3 | 1.08× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 10,064.4 | 10,867.5 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 687.2 | 740.4 | 1.08× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 10,068.2 | 10,825.7 | 1.08× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,183.4 | 21,633.2 | 1.07× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,225.0 | 21,633.4 | 1.07× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 10,018.9 | 10,583.4 | 1.06× slower |
| stack: rank 3, int64, contiguous, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 16,500.0 | 17,291.7 | 1.05× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,984.8 | 10,435.6 | 1.05× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 41,222.3 | 42,889.0 | 1.04× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,950.7 | 10,303.0 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 698.4 | 717.3 | 1.03× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 10,056.8 | 10,291.6 | 1.02× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 413.3 | 422.9 | 1.02× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,465.3 | 18,826.3 | 1.02× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,479.2 | 18,833.3 | 1.02× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 17,319.3 | 17,569.7 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,695.0 | 7,787.5 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.4 | 60.0 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,706.9 | 7,786.5 | 1.01× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 17,125.0 | 17,277.7 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.5 | 60.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.4 | 59.7 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 59.4 | 59.6 | 1.00× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 9,992.5 | 10,003.8 | 1.00× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 76,825.8 | 76,885.0 | 1.00× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 15,432.4 | 15,437.1 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 38.0 | 1.00× slower |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,229.5 | 13,229.4 | 1.00× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 76,794.2 | 76,792.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | 1.00× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,069.3 | 41,041.6 | 1.00× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,965.9 | 9,954.5 | 1.00× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 50,516.6 | 50,341.6 | 1.00× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 27,333.4 | 27,233.4 | 1.00× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 76,841.7 | 76,554.2 | 1.00× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,116.6 | 49,916.6 | 1.00× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 77,157.5 | 76,796.7 | 1.00× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,266.8 | 49,991.6 | 1.01× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,975.0 | 29,800.0 | 1.01× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 76,972.5 | 76,477.5 | 1.01× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 50,708.2 | 50,375.0 | 1.01× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 77,397.5 | 76,865.8 | 1.01× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 29,991.6 | 29,775.0 | 1.01× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,965.1 | 9,884.8 | 1.01× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 27,475.0 | 27,250.0 | 1.01× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 76,911.7 | 76,223.3 | 1.01× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 77,218.3 | 76,488.3 | 1.01× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 52,141.6 | 51,608.2 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 21,854.1 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 13,187.5 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,702.1 | 6,628.6 | 1.01× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 30,175.0 | 29,816.6 | 1.01× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 16,514.0 | 16,305.7 | 1.01× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 30,175.0 | 29,791.6 | 1.01× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 30,150.0 | 29,766.6 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,613.5 | 10,469.5 | 1.01× faster |
| arctan2 | 1,024 elements | 6,853.2 | 6,759.8 | 1.01× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 30,183.4 | 29,766.8 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,874.9 | 11,708.0 | 1.01× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 52,166.8 | 51,408.4 | 1.01× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,451.3 | 18,180.7 | 1.01× faster |
| Array method: reshape | 1,024 elements | 140.8 | 138.7 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 12,104.5 | 1.02× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 77,423.3 | 76,202.5 | 1.02× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 77,500.8 | 76,269.2 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 52,458.2 | 51,608.4 | 1.02× faster |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 9,855.0 | 9,688.3 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 27,100.0 | 26,641.6 | 1.02× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 308,466.6 | 303,233.4 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 50,458.4 | 49,591.6 | 1.02× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 78,347.5 | 76,991.7 | 1.02× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 30,341.6 | 29,800.0 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,525.0 | 49,616.8 | 1.02× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 52,216.8 | 51,275.0 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,525.0 | 18,183.4 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,104.0 | 9,917.0 | 1.02× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 9, float64 | 30,308.4 | 29,741.6 | 1.02× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 52,433.4 | 51,450.0 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 33,200.0 | 32,575.0 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 33,116.8 | 32,491.8 | 1.02× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 9,880.0 | 9,693.3 | 1.02× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 28,014.8 | 27,477.5 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 8, float64 | 50,558.4 | 49,583.4 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,125.0 | 26,600.0 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 27,116.6 | 26,591.6 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 52,400.0 | 51,375.0 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,283.4 | 20,866.8 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 32,966.6 | 32,308.4 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,608.7 | 6,476.6 | 1.02× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,913.7 | 9,712.1 | 1.02× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,291.6 | 20,858.4 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,533.2 | 15,216.6 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,666.6 | 12,408.4 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,048.1 | 11,802.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 21,834.0 | 1.02× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 18,541.6 | 18,158.4 | 1.02× faster |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 9,866.7 | 9,662.5 | 1.02× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 27,158.4 | 26,591.6 | 1.02× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,675.0 | 12,408.4 | 1.02× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 33,183.4 | 32,483.4 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 15,516.6 | 15,175.0 | 1.02× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 27,216.6 | 26,591.6 | 1.02× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 52,616.6 | 51,400.0 | 1.02× faster |
| arcsin | 1,024 elements | 4,515.3 | 4,410.5 | 1.02× faster |
| arcsinh | 1,024 elements | 7,276.4 | 7,104.5 | 1.02× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,275.0 | 26,616.6 | 1.02× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 78,653.3 | 76,659.2 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 50,883.4 | 49,591.8 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 213.4 | 208.0 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,678.9 | 9,432.1 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,168.1 | 6,004.8 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,141.8 | 32,258.2 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 9, float64 | 52,783.4 | 51,375.0 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 27,300.0 | 26,566.8 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,166.6 | 32,266.6 | 1.03× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 27,333.4 | 26,591.6 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 27,308.4 | 26,566.6 | 1.03× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,437.5 | 17,930.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 13,083.0 | 1.03× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,683.4 | 18,158.4 | 1.03× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,750.0 | 12,391.6 | 1.03× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 12,741.6 | 12,383.4 | 1.03× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 18,666.6 | 18,141.8 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 27,508.2 | 26,733.4 | 1.03× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 8, float64 | 27,366.6 | 26,591.6 | 1.03× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,391.6 | 26,608.4 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,466.8 | 20,850.0 | 1.03× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,500.0 | 20,875.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,562.5 | 13,167.0 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 11,729.5 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 4, float64 | 27,566.8 | 26,758.2 | 1.03× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,516.6 | 20,883.2 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.5 | 12,332.9 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,233.2 | 32,250.0 | 1.03× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 5, float64 | 33,325.0 | 32,333.4 | 1.03× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,550.0 | 15,075.0 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,861.5 | 7,621.0 | 1.03× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,708.4 | 12,316.6 | 1.03× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 27,441.6 | 26,591.8 | 1.03× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 15,683.4 | 15,191.6 | 1.03× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,516.6 | 20,841.8 | 1.03× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 15,666.6 | 15,175.0 | 1.03× faster |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 15,575.0 | 15,083.4 | 1.03× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 9,987.5 | 9,664.2 | 1.03× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,413.5 | 5,237.1 | 1.03× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,411.7 | 5,234.8 | 1.03× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 15,566.6 | 15,050.0 | 1.03× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, bool | 9,991.7 | 9,649.2 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,421.6 | 5,235.2 | 1.04× faster |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 12,725.0 | 12,283.4 | 1.04× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 15,583.4 | 15,041.8 | 1.04× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, bool | 9,993.3 | 9,645.8 | 1.04× faster |
| logical xor: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,030.0 | 9,679.2 | 1.04× faster |
| logical xor: rank 1, same shape, allocate | 300,000, bool | 9,975.8 | 9,625.0 | 1.04× faster |
| log1p | 1,024 elements | 4,588.9 | 4,426.9 | 1.04× faster |
| logical xor: rank 2, same shape, allocate | 100,000 × 3, bool | 10,037.5 | 9,678.3 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 10,000.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,334.1 | 9,958.1 | 1.04× faster |
| fmin: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,633.4 | 20,833.4 | 1.04× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 313,983.4 | 302,341.8 | 1.04× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,700.0 | 15,116.6 | 1.04× faster |
| fmax: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 12,850.0 | 12,366.6 | 1.04× faster |
| fmax: paired column views, independent, allocate | 35,937 rows, parent width 3, float64 | 21,666.6 | 20,850.0 | 1.04× faster |
| subtract: rank 2, same shape, in-place | 100,000 × 3, float64 | 81,350.8 | 78,226.7 | 1.04× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 17,416.7 | 16,736.0 | 1.04× faster |
| add: rank 2, same shape, in-place | 100,000 × 3, float64 | 81,481.7 | 78,255.8 | 1.04× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 15,691.6 | 15,066.6 | 1.04× faster |
| fmin: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 12,875.0 | 12,358.2 | 1.04× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,908.2 | 12,383.2 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 9,208.0 | 1.04× faster |
| fmax: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,858.4 | 12,300.0 | 1.05× faster |
| multiply: rank 2, same shape, in-place | 100,000 × 3, float64 | 81,877.5 | 78,248.3 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,958.0 | 1.05× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 15,733.2 | 15,033.4 | 1.05× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 12,900.0 | 12,325.0 | 1.05× faster |
| Arguments: sort axis | 512 × 3, float64 | 54,235.5 | 51,770.8 | 1.05× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 15,741.6 | 15,016.8 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,780.2 | 5,512.9 | 1.05× faster |
| arccos | 1,024 elements | 4,179.0 | 3,980.4 | 1.05× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,725.6 | 9,262.7 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 201.5 | 191.8 | 1.05× faster |
| fmin: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 12,891.6 | 12,266.8 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,567.3 | 6,236.7 | 1.05× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,375.0 | 8,890.6 | 1.05× faster |
| tan | 1,024 elements | 3,566.3 | 3,376.1 | 1.06× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 19,191.8 | 18,150.0 | 1.06× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 8,065.8 | 7,625.0 | 1.06× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 19,216.6 | 18,133.4 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,645.5 | 7,209.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,583.0 | 1.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 8,833.0 | 1.07× faster |
| sinh | 1,024 elements | 3,506.3 | 3,285.7 | 1.07× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,375.0 | 18,133.4 | 1.07× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 5, float64 | 19,408.4 | 18,141.8 | 1.07× faster |
| arctan | 1,024 elements | 3,990.1 | 3,724.8 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,917.2 | 3,656.1 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,146.5 | 4,785.8 | 1.08× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,783.3 | 6,300.8 | 1.08× faster |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 10,427.5 | 9,682.5 | 1.08× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 10,431.7 | 9,679.2 | 1.08× faster |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 10,439.2 | 9,676.7 | 1.08× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 10,441.7 | 9,668.3 | 1.08× faster |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,433.3 | 9,655.0 | 1.08× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 317,291.6 | 293,500.0 | 1.08× faster |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 10,454.2 | 9,648.3 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,699.1 | 4,334.3 | 1.08× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,141.6 | 10,275.0 | 1.08× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,141.6 | 10,266.8 | 1.09× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,657.2 | 4,291.5 | 1.09× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,401.1 | 8,656.3 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,651.8 | 4,270.1 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.1 | 8,833.0 | 1.09× faster |
| logical or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,559.2 | 9,689.2 | 1.09× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,030.4 | 6,450.7 | 1.09× faster |
| logical and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,547.5 | 9,666.7 | 1.09× faster |
| logical or: rank 2, same shape, allocate | 100,000 × 3, bool | 10,559.2 | 9,671.7 | 1.09× faster |
| logical and: rank 2, same shape, allocate | 100,000 × 3, bool | 10,550.0 | 9,661.7 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 6,792.0 | 1.09× faster |
| log10 | 1,024 elements | 3,581.5 | 3,278.5 | 1.09× faster |
| exp | 1,024 elements | 2,757.5 | 2,523.2 | 1.09× faster |
| logical and: rank 1, same shape, allocate | 300,000, bool | 10,560.0 | 9,659.2 | 1.09× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,580.0 | 9,670.8 | 1.09× faster |
| logical or: rank 1, same shape, allocate | 300,000, bool | 10,530.0 | 9,617.5 | 1.09× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, bool | 10,585.0 | 9,647.5 | 1.10× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, bool | 10,595.0 | 9,655.0 | 1.10× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,093.5 | 996.3 | 1.10× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, bool | 10,637.5 | 9,685.8 | 1.10× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 648,266.6 | 589,758.2 | 1.10× faster |
| log2 | 1,024 elements | 3,308.2 | 3,009.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 834.0 | 1.10× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, bool | 10,649.2 | 9,683.3 | 1.10× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,380.2 | 1,254.6 | 1.10× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, bool | 10,635.8 | 9,666.7 | 1.10× faster |
| log | 1,024 elements | 3,253.7 | 2,952.2 | 1.10× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 662,916.6 | 600,950.0 | 1.10× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,503.5 | 8,611.1 | 1.10× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 403.1 | 365.2 | 1.10× faster |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 402.9 | 365.0 | 1.10× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 403.3 | 365.2 | 1.10× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,496.6 | 8,590.2 | 1.11× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 401.5 | 363.1 | 1.11× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,507.0 | 8,597.2 | 1.11× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,089.1 | 984.8 | 1.11× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,476.0 | 4,047.1 | 1.11× faster |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 403.7 | 365.0 | 1.11× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 401.3 | 362.7 | 1.11× faster |
| fmin: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 11,358.4 | 10,266.6 | 1.11× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,097.0 | 991.0 | 1.11× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,068.2 | 6,382.5 | 1.11× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 948.4 | 856.2 | 1.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,972.2 | 1,780.3 | 1.11× faster |
| fmax: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 11,350.0 | 10,241.8 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,374.9 | 8,459.0 | 1.11× faster |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 401.7 | 362.3 | 1.11× faster |
| Array method: tolist | 3 elements | 110.3 | 99.5 | 1.11× faster |
| expm1 | 1,024 elements | 3,242.1 | 2,920.8 | 1.11× faster |
| Array method: tolist | 1,024 elements | 11,927.1 | 10,742.9 | 1.11× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,670.8 | 2,405.4 | 1.11× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,736.2 | 8,763.9 | 1.11× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 404.2 | 363.5 | 1.11× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,527.8 | 8,566.0 | 1.11× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,111.3 | 36,958.3 | 1.11× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,093.5 | 981.5 | 1.11× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,227.5 | 1,101.7 | 1.11× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 671,575.0 | 602,700.0 | 1.11× faster |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 403.3 | 361.9 | 1.11× faster |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 405.8 | 363.8 | 1.12× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,078.8 | 966.6 | 1.12× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 404.8 | 362.5 | 1.12× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,082.5 | 969.4 | 1.12× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,194.3 | 16,284.7 | 1.12× faster |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 404.6 | 362.1 | 1.12× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,750.0 | 5,145.6 | 1.12× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,552.8 | 3,172.3 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,632.3 | 59,479.2 | 1.12× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 675,858.2 | 602,583.2 | 1.12× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,230.0 | 1,095.0 | 1.12× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 41,416.7 | 36,861.0 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,717.1 | 3,306.9 | 1.12× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 1,228.3 | 1,092.5 | 1.12× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 134,460.0 | 119,554.2 | 1.12× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,273.7 | 9,128.5 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,982.1 | 1,760.6 | 1.13× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,318.7 | 9,159.0 | 1.13× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 680,458.2 | 603,400.0 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,597.5 | 46,595.2 | 1.13× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,368.0 | 16,263.8 | 1.13× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,375.0 | 16,257.0 | 1.13× faster |
| Array method: transpose | 1,024 elements | 147.1 | 130.1 | 1.13× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,375.0 | 16,250.0 | 1.13× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 18,354.2 | 16,229.2 | 1.13× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,500.0 | 36,694.7 | 1.13× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 18,347.3 | 16,222.2 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 81,389.0 | 71,958.3 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 81,347.0 | 71,861.3 | 1.13× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 81,319.7 | 71,819.3 | 1.13× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,496.6 | 8,378.5 | 1.13× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 18,381.8 | 16,215.3 | 1.13× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 81,486.3 | 71,819.6 | 1.13× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,932.3 | 12,270.7 | 1.14× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 18,381.8 | 16,187.5 | 1.14× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,527.8 | 8,385.4 | 1.14× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,927.1 | 12,255.1 | 1.14× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,947.9 | 12,270.8 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 60,181.0 | 52,913.0 | 1.14× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,979.2 | 8,770.8 | 1.14× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,517.3 | 8,364.6 | 1.14× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 27,541.7 | 24,180.7 | 1.14× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,430.7 | 36,347.0 | 1.14× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 80,875.0 | 70,889.0 | 1.14× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,527.8 | 8,350.7 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 80,916.7 | 70,902.7 | 1.14× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,927.1 | 12,203.1 | 1.14× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,323.2 | 5,538.1 | 1.14× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,942.6 | 12,208.3 | 1.14× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,927.0 | 12,192.8 | 1.14× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,947.9 | 12,208.2 | 1.14× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 81,027.7 | 70,916.6 | 1.14× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,973.9 | 12,224.0 | 1.14× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 27,625.0 | 24,139.0 | 1.14× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 81,208.3 | 70,916.7 | 1.15× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 81,125.0 | 70,764.0 | 1.15× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,828.1 | 2,466.2 | 1.15× faster |
| sin | 1,024 elements | 2,775.8 | 2,418.4 | 1.15× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 27,694.7 | 24,111.3 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 27,680.7 | 24,097.0 | 1.15× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 81,319.3 | 70,777.6 | 1.15× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 81,250.0 | 70,708.3 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,520.5 | 6,541.5 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 27,722.0 | 24,083.3 | 1.15× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 1,280.0 | 1,111.7 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 27,694.4 | 24,041.7 | 1.15× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 81,444.7 | 70,694.7 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 27,805.3 | 24,111.0 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 27,791.7 | 24,083.3 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 27,777.7 | 24,055.7 | 1.15× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 27,819.7 | 24,041.7 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 81,041.6 | 69,903.0 | 1.16× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 27,889.0 | 24,055.7 | 1.16× faster |
| cos | 1,024 elements | 2,856.4 | 2,460.0 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,278.0 | 69,930.6 | 1.16× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 1,792.0 | 1.16× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 27,930.7 | 24,027.7 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,097.0 | 69,750.0 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,775.0 | 1,525.0 | 1.16× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 81,541.7 | 70,041.7 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 80,930.7 | 69,513.7 | 1.16× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 81,486.3 | 69,972.0 | 1.16× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 81,472.3 | 69,958.3 | 1.16× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 81,319.7 | 69,805.7 | 1.16× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 80,930.7 | 69,444.3 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,222.3 | 69,694.3 | 1.17× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 126,346.7 | 108,395.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,741.8 | 38,376.2 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 27,597.3 | 23,666.7 | 1.17× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,993.1 | 8,566.0 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 27,708.3 | 23,750.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 10,940.6 | 9,375.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 81,125.0 | 69,500.0 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 81,278.0 | 69,569.3 | 1.17× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,975.7 | 8,538.2 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 27,680.7 | 23,680.3 | 1.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,375.0 | 69,597.3 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 27,555.7 | 23,555.7 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 81,319.3 | 69,430.7 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 27,722.4 | 23,666.7 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 10,892.8 | 9,297.6 | 1.17× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 27,750.0 | 23,680.3 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 10,886.9 | 9,285.7 | 1.17× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,319.7 | 50,569.7 | 1.17× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,319.3 | 50,569.3 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 27,666.6 | 23,569.3 | 1.17× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 27,722.0 | 23,611.3 | 1.17× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,750.0 | 15,116.6 | 1.17× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 113,660.8 | 96,733.3 | 1.17× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,808.4 | 15,150.0 | 1.18× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 59,500.0 | 50,611.4 | 1.18× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 11,000.0 | 9,351.3 | 1.18× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 11,047.6 | 9,387.0 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 27,736.0 | 23,541.7 | 1.18× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 59,472.3 | 50,472.3 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 27,805.7 | 23,597.3 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 27,833.4 | 23,611.0 | 1.18× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 17,791.6 | 15,083.4 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 27,791.6 | 23,555.7 | 1.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 81,597.0 | 69,152.6 | 1.18× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 17,850.0 | 15,125.0 | 1.18× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 81,486.0 | 69,028.0 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 27,694.4 | 23,458.3 | 1.18× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,101.1 | 16,171.9 | 1.18× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 10,976.1 | 9,291.6 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 81,458.3 | 68,930.3 | 1.18× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 81,472.3 | 68,875.0 | 1.18× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 10,976.1 | 9,273.8 | 1.18× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 4,859.4 | 4,104.1 | 1.18× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,795.2 | 5,736.0 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 27,847.3 | 23,500.0 | 1.18× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,125.0 | 1,792.0 | 1.19× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 27,916.7 | 23,541.7 | 1.19× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 11,041.6 | 9,309.4 | 1.19× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 11,029.9 | 9,297.7 | 1.19× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,158.4 | 9,400.0 | 1.19× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 10,827.4 | 9,107.2 | 1.19× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 10,821.4 | 9,089.3 | 1.19× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,108.2 | 15,208.4 | 1.19× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 17,983.4 | 15,100.0 | 1.19× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 10,827.3 | 9,089.3 | 1.19× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,116.6 | 15,208.4 | 1.19× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,958.4 | 15,075.0 | 1.19× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 11,216.6 | 9,408.2 | 1.19× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 4, float64 | 17,958.4 | 15,058.4 | 1.19× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 3, float64 | 18,008.4 | 15,083.2 | 1.19× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 10,922.6 | 9,131.0 | 1.20× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 11,160.7 | 9,327.4 | 1.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 27,778.0 | 23,194.3 | 1.20× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 11,101.3 | 9,267.9 | 1.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 27,680.3 | 23,097.0 | 1.20× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 11,000.0 | 9,166.7 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,458.0 | 1.20× faster |
| Array method: transpose | 3 elements | 157.9 | 131.6 | 1.20× faster |
| minimum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 18,283.4 | 15,216.6 | 1.20× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 11,148.8 | 9,262.0 | 1.20× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 27,791.7 | 23,055.7 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 99.6 | 82.5 | 1.21× faster |
| maximum: paired column views, independent, allocate | 35,937 rows, parent width 2, float64 | 18,300.0 | 15,150.0 | 1.21× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 18,889.0 | 15,625.0 | 1.21× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 11,071.4 | 9,154.7 | 1.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,101.8 | 89,386.1 | 1.21× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,720.2 | 3,072.0 | 1.21× faster |
| Array method: reshape | 3 elements | 140.8 | 116.2 | 1.21× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 10,952.4 | 9,035.7 | 1.21× faster |
| fmax: paired column views, reversed, allocate | 35,937 rows, parent width 2, float64 | 11,416.6 | 9,416.6 | 1.21× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 10,916.7 | 8,994.0 | 1.21× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 10,988.0 | 9,047.6 | 1.21× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,453.1 | 7,781.3 | 1.21× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 10,916.7 | 8,982.1 | 1.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 4,033.7 | 3,317.5 | 1.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,256.4 | 88,991.3 | 1.22× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,416.7 | 7,739.5 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,259.6 | 1,034.5 | 1.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 4,041.7 | 3,319.4 | 1.22× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 4,037.7 | 3,315.5 | 1.22× faster |
| fmin: paired column views, reversed, allocate | 35,937 rows, parent width 2, float64 | 11,416.6 | 9,366.8 | 1.22× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 11,160.7 | 9,154.7 | 1.22× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,607.1 | 4,597.2 | 1.22× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 11,029.7 | 9,029.7 | 1.22× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 11,041.6 | 9,035.7 | 1.22× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,499.9 | 4,500.0 | 1.22× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,631.0 | 4,607.1 | 1.22× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,625.0 | 4,597.2 | 1.22× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 4,142.9 | 3,384.9 | 1.22× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,644.9 | 4,611.1 | 1.22× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,474.0 | 7,723.9 | 1.23× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,611.1 | 4,573.4 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 4,150.8 | 3,383.0 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 101.2 | 82.5 | 1.23× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 10,815.4 | 8,809.6 | 1.23× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,625.0 | 4,581.3 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 542.0 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 4,154.8 | 3,378.9 | 1.23× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,029.1 | 12,217.7 | 1.23× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,646.9 | 4,585.3 | 1.23× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 11,136.9 | 9,041.7 | 1.23× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,636.9 | 4,575.4 | 1.23× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 10,821.4 | 8,779.9 | 1.23× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 10,827.3 | 8,779.8 | 1.23× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,993.0 | 4,043.4 | 1.23× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,989.6 | 4,036.5 | 1.24× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,875.0 | 2,325.0 | 1.24× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,000.0 | 4,040.0 | 1.24× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,003.5 | 4,041.7 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 1,402.5 | 1,132.5 | 1.24× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,057.3 | 4,083.3 | 1.24× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,066.0 | 4,090.3 | 1.24× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,437.5 | 7,619.7 | 1.24× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,000.0 | 4,036.5 | 1.24× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,012.2 | 4,045.2 | 1.24× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,718.2 | 4,611.1 | 1.24× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,055.5 | 4,076.4 | 1.24× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,008.7 | 4,038.2 | 1.24× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,007.0 | 4,034.7 | 1.24× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 11,148.9 | 8,970.3 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,862.0 | 11,139.1 | 1.24× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,720.2 | 4,595.2 | 1.24× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,742.0 | 4,611.1 | 1.25× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,218.3 | 3,386.9 | 1.25× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,726.2 | 4,597.2 | 1.25× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,078.1 | 4,076.4 | 1.25× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,224.2 | 3,383.0 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 624.9 | 500.0 | 1.25× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,224.2 | 3,379.0 | 1.25× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,116.7 | 5,676.0 | 1.25× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,014.0 | 3,194.7 | 1.26× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,125.0 | 5,666.0 | 1.26× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,221.2 | 5,721.0 | 1.26× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,248.0 | 3,365.1 | 1.26× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,007.4 | 11,091.4 | 1.26× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 92,861.3 | 73,527.7 | 1.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 4,029.8 | 3,190.5 | 1.26× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 9,647.7 | 7,636.4 | 1.26× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,444.3 | 36,750.0 | 1.26× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,235.2 | 5,724.2 | 1.26× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 4,031.8 | 3,188.5 | 1.26× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 4,136.9 | 3,269.9 | 1.27× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 449.8 | 355.4 | 1.27× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 4,033.8 | 3,186.5 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,250.0 | 3,351.2 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 4,107.1 | 3,236.1 | 1.27× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 452.3 | 355.8 | 1.27× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,260.0 | 3,351.2 | 1.27× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,617.5 | 7,564.5 | 1.27× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 9,632.6 | 7,575.7 | 1.27× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 448.5 | 352.1 | 1.27× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 46,889.0 | 36,791.7 | 1.27× faster |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 450.8 | 353.7 | 1.27× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 201.0 | 157.7 | 1.27× faster |
| Contour: isfinite all | 16,384 elements | 2,784.8 | 2,184.0 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 4,115.1 | 3,226.2 | 1.28× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,550.1 | 2,782.3 | 1.28× faster |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 448.8 | 351.7 | 1.28× faster |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 453.1 | 355.0 | 1.28× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,143.9 | 5,594.6 | 1.28× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 450.6 | 352.7 | 1.28× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,563.4 | 2,788.3 | 1.28× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,992.5 | 8,594.6 | 1.28× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 451.5 | 352.9 | 1.28× faster |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 450.6 | 352.1 | 1.28× faster |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 451.0 | 352.3 | 1.28× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,598.5 | 7,496.2 | 1.28× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 5,455.7 | 4,249.9 | 1.28× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 94,583.3 | 73,639.0 | 1.28× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 453.3 | 352.9 | 1.28× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 11,003.3 | 8,564.6 | 1.28× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 375.0 | 291.7 | 1.29× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,136.4 | 5,549.3 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 174.2 | 135.4 | 1.29× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 47,097.0 | 36,611.0 | 1.29× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 94,555.7 | 73,486.4 | 1.29× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,378.5 | 9,618.3 | 1.29× faster |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 454.0 | 352.5 | 1.29× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,090.9 | 5,500.0 | 1.29× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 94,014.0 | 72,847.0 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 4,174.6 | 3,234.1 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,337.3 | 3,357.1 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,337.3 | 3,355.2 | 1.29× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 47,472.3 | 36,722.3 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 711.5 | 550.2 | 1.29× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,381.0 | 9,572.3 | 1.29× faster |
| subtract: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,045.8 | 808.3 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,333.3 | 3,349.2 | 1.29× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,212.3 | 3,254.0 | 1.29× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,047.5 | 808.3 | 1.30× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,102.3 | 5,477.3 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 4,190.5 | 3,228.2 | 1.30× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 402,658.4 | 309,966.6 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.9 | 417.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.8 | 101.4 | 1.30× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,051.7 | 808.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,216.3 | 3,240.1 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 542.0 | 416.5 | 1.30× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 403,350.0 | 309,833.2 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,252.0 | 3,263.9 | 1.30× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,930.5 | 18,340.2 | 1.30× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,979.2 | 18,340.3 | 1.31× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,467.9 | 4,936.4 | 1.31× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 4,027.7 | 3,069.7 | 1.31× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,716.9 | 114,867.3 | 1.31× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,242.1 | 3,232.1 | 1.31× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 365.1 | 278.1 | 1.31× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,398.4 | 114,865.1 | 1.32× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,300.0 | 12,366.6 | 1.32× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,275.0 | 12,341.8 | 1.32× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,458.3 | 4,888.2 | 1.32× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,227.9 | 114,377.5 | 1.32× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,341.6 | 12,358.2 | 1.32× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 16,341.8 | 12,358.2 | 1.32× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,439.3 | 114,385.1 | 1.32× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,521.7 | 4,167.7 | 1.32× faster |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,366.6 | 12,350.0 | 1.33× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,291.7 | 4,739.6 | 1.33× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,590.2 | 1,197.8 | 1.33× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 47,472.3 | 35,736.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 108.1 | 81.2 | 1.33× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 391.7 | 294.3 | 1.33× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 733,766.6 | 551,000.0 | 1.33× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,370.8 | 4,031.7 | 1.33× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 5,553.2 | 4,165.2 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Array method: ravel | 3 elements | 96.0 | 71.8 | 1.34× faster |
| Array method: ravel | 1,024 elements | 96.0 | 71.8 | 1.34× faster |
| maximum: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 16,433.2 | 12,291.6 | 1.34× faster |
| Contour: column slice add | 1,000 × 2, float64 | 771.3 | 576.5 | 1.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 6,354.3 | 4,739.5 | 1.34× faster |
| minimum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 16,558.2 | 12,350.0 | 1.34× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,337.3 | 3,234.1 | 1.34× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 16,500.0 | 12,300.0 | 1.34× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,291.7 | 3,196.4 | 1.34× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 3, float64 | 16,500.0 | 12,283.4 | 1.34× faster |
| minimum: paired column views, reversed, allocate | 35,937 rows, parent width 3, float64 | 16,475.0 | 12,258.2 | 1.34× faster |
| maximum: paired column views, mixed, allocate | 35,937 rows, parent width 2, float64 | 16,558.4 | 12,308.4 | 1.35× faster |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 16,591.6 | 12,308.2 | 1.35× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 94,500.0 | 70,055.6 | 1.35× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 94,055.7 | 69,722.0 | 1.35× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,309.5 | 3,194.4 | 1.35× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 94,541.7 | 70,069.3 | 1.35× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 6,385.4 | 4,729.1 | 1.35× faster |
| arange: integer step | 576 elements | 410.1 | 303.6 | 1.35× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,067.7 | 3,010.4 | 1.35× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 94,069.3 | 69,597.3 | 1.35× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 47,486.0 | 35,097.3 | 1.35× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,625.0 | 12,276.0 | 1.35× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,222.0 | 34,861.0 | 1.35× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 397.5 | 293.4 | 1.35× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,619.7 | 12,265.6 | 1.35× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,685.5 | 4,195.3 | 1.36× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,076.4 | 3,003.5 | 1.36× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,630.2 | 12,250.0 | 1.36× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,222.4 | 34,750.0 | 1.36× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 773,180.3 | 568,722.3 | 1.36× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,671.9 | 12,260.5 | 1.36× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,795.6 | 2,055.5 | 1.36× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,052.1 | 2,977.5 | 1.36× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 380,847.3 | 279,736.0 | 1.36× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 380,916.6 | 279,444.7 | 1.36× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,923.7 | 17,548.7 | 1.36× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,062.5 | 2,979.2 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 458.0 | 1.36× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,902.8 | 17,513.8 | 1.36× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 775,291.7 | 567,819.3 | 1.37× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,929.7 | 2,140.6 | 1.37× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,928.8 | 2,138.9 | 1.37× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 6,255.1 | 4,567.7 | 1.37× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 190,819.7 | 139,319.3 | 1.37× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,934.0 | 2,140.6 | 1.37× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,935.8 | 2,139.7 | 1.37× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 190,889.0 | 139,069.4 | 1.37× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 383,819.3 | 279,319.4 | 1.37× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,941.8 | 2,140.6 | 1.37× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,941.0 | 2,139.7 | 1.37× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,803.6 | 2,039.7 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.1 | 1.38× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,943.6 | 2,140.6 | 1.38× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,943.6 | 2,139.7 | 1.38× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 6,463.6 | 4,697.9 | 1.38× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,946.2 | 2,140.6 | 1.38× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 381,264.0 | 276,972.3 | 1.38× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 381,125.0 | 276,778.0 | 1.38× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 6,125.0 | 4,447.9 | 1.38× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 380,916.7 | 276,541.6 | 1.38× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 773,791.7 | 561,694.3 | 1.38× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 190,875.0 | 138,527.7 | 1.38× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,948.8 | 2,139.8 | 1.38× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,958.3 | 138,555.7 | 1.38× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 772,944.3 | 560,805.7 | 1.38× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,916.7 | 138,444.4 | 1.38× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 191,083.3 | 138,555.7 | 1.38× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,951.4 | 2,139.7 | 1.38× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,954.9 | 2,139.7 | 1.38× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,544.6 | 2,564.0 | 1.38× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 386,055.4 | 279,041.7 | 1.38× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 110,389.0 | 79,722.0 | 1.38× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 110,319.3 | 79,653.0 | 1.38× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 386,291.7 | 278,847.0 | 1.39× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 191,000.0 | 137,833.3 | 1.39× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 191,097.3 | 137,791.7 | 1.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,375.0 | 4,593.7 | 1.39× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 382.8 | 275.7 | 1.39× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 17,264.0 | 12,416.7 | 1.39× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 6,135.4 | 4,411.5 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 110,361.0 | 79,250.0 | 1.39× faster |
| float64 | scalar 3 | 86.5 | 62.1 | 1.39× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 110,375.0 | 79,180.7 | 1.39× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,354.3 | 4,557.2 | 1.39× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,133.3 | 14,433.3 | 1.39× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 17,305.3 | 12,402.7 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,482.9 | 1,061.8 | 1.40× faster |
| zeros | 1,024 elements | 244.5 | 174.8 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.9 | 833.5 | 1.40× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,290.2 | 5,921.3 | 1.40× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,305.6 | 5,931.7 | 1.40× faster |
| float64 | scalar 1,024 | 86.7 | 61.9 | 1.40× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 6,904.4 | 4,924.4 | 1.40× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,916.7 | 33,458.3 | 1.40× faster |
| Arguments: ravel multi index modes | 512 elements | 2,147.9 | 1,531.3 | 1.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,380.8 | 984.0 | 1.40× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 111,625.0 | 79,458.3 | 1.40× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,368.0 | 973.7 | 1.40× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 10,954.0 | 7,791.2 | 1.41× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 441,975.0 | 314,116.8 | 1.41× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 111,777.7 | 79,430.7 | 1.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,382.0 | 982.0 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,906.8 | 2,063.5 | 1.41× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,377.4 | 5,941.4 | 1.41× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,383.6 | 5,945.7 | 1.41× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 111,819.3 | 79,208.3 | 1.41× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 111,694.3 | 79,041.7 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,928.6 | 2,071.4 | 1.41× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 300.4 | 212.3 | 1.42× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 309,508.2 | 218,700.0 | 1.42× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 441,533.4 | 311,966.6 | 1.42× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,809.2 | 7,636.6 | 1.42× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,342.0 | 5,893.3 | 1.42× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,425.9 | 5,947.3 | 1.42× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,983.3 | 7,744.8 | 1.42× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,379.8 | 5,904.6 | 1.42× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,368.0 | 962.8 | 1.42× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 441,691.8 | 310,875.0 | 1.42× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 20,553.0 | 14,458.4 | 1.42× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 140,527.7 | 98,847.3 | 1.42× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 140,583.3 | 98,861.0 | 1.42× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,831.7 | 7,614.5 | 1.42× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 140,791.6 | 98,902.7 | 1.42× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 444,608.4 | 312,100.0 | 1.42× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,473.9 | 4,541.6 | 1.43× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 141,069.6 | 98,916.7 | 1.43× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,944.3 | 4,165.5 | 1.43× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,430.2 | 5,903.3 | 1.43× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,776.5 | 14,537.9 | 1.43× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,939.2 | 4,149.2 | 1.43× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 20,693.2 | 14,454.5 | 1.43× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,934.4 | 4,143.6 | 1.43× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,856.1 | 14,553.0 | 1.43× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,258.3 | 875.0 | 1.44× faster |
| Arguments: ravel multi index modes | 8 elements | 627.8 | 435.7 | 1.44× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,935.6 | 4,119.5 | 1.44× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,945.4 | 4,124.9 | 1.44× faster |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,946.7 | 4,124.3 | 1.44× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 298,500.0 | 207,000.0 | 1.44× faster |
| Contour: minimum identical | 16,384 elements | 3,378.4 | 2,340.2 | 1.44× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,585.5 | 5,940.5 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,994.0 | 2,071.4 | 1.45× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 47,430.7 | 32,778.0 | 1.45× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 47,458.3 | 32,736.3 | 1.45× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,944.2 | 4,097.0 | 1.45× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,094.3 | 4,200.0 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,980.2 | 2,053.6 | 1.45× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 375.0 | 258.3 | 1.45× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,527.7 | 32,736.0 | 1.45× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 318,233.4 | 218,983.2 | 1.45× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,439.4 | 5,119.0 | 1.45× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,981.1 | 6,867.5 | 1.45× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,610.3 | 5,921.9 | 1.45× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,586.8 | 5,905.3 | 1.45× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,445.0 | 5,119.8 | 1.45× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 299.2 | 205.7 | 1.45× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,572.2 | 5,894.2 | 1.45× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,606.7 | 5,905.8 | 1.46× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 846,875.0 | 581,111.3 | 1.46× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 454,175.0 | 311,516.6 | 1.46× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 772,133.4 | 529,333.4 | 1.46× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,703.4 | 103,893.1 | 1.46× faster |
| Column-major output: square | 99 × 331, float64, transposed | 6,066.7 | 4,153.4 | 1.46× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,045.7 | 4,138.7 | 1.46× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,417.3 | 1,654.5 | 1.46× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 781,466.6 | 534,750.0 | 1.46× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 6,008.3 | 4,108.6 | 1.46× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,418.6 | 1,653.2 | 1.46× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 455,616.8 | 311,325.0 | 1.46× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,614.1 | 5,883.0 | 1.46× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 4,864.5 | 3,317.7 | 1.47× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,423.1 | 1,652.6 | 1.47× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 276.9 | 188.6 | 1.47× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 49,027.7 | 33,402.7 | 1.47× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,426.9 | 1,653.2 | 1.47× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 328.6 | 223.9 | 1.47× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,427.6 | 1,653.2 | 1.47× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 4,864.6 | 3,312.5 | 1.47× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 456,158.4 | 310,583.4 | 1.47× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 6,082.4 | 4,137.6 | 1.47× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,786.4 | 3,255.1 | 1.47× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,433.3 | 1,654.5 | 1.47× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,434.6 | 1,654.5 | 1.47× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,729.1 | 3,213.6 | 1.47× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,433.3 | 1,653.2 | 1.47× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,434.6 | 1,653.2 | 1.47× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 6,071.8 | 4,121.9 | 1.47× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,437.8 | 1,654.5 | 1.47× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 859,694.7 | 583,291.7 | 1.47× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,694.1 | 5,897.8 | 1.47× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 4,906.3 | 3,328.1 | 1.47× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,437.2 | 1,653.2 | 1.47× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,736.9 | 5,926.3 | 1.47× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 457,950.0 | 310,450.0 | 1.48× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 10,000.0 | 6,776.5 | 1.48× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,015.9 | 2,043.7 | 1.48× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,689.0 | 5,881.6 | 1.48× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,448.7 | 1,657.1 | 1.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,445.5 | 977.6 | 1.48× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,811.1 | 5,956.6 | 1.48× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,670.3 | 5,861.4 | 1.48× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,096.9 | 4,121.4 | 1.48× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 77,299.2 | 52,214.2 | 1.48× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 48,277.7 | 32,597.0 | 1.48× faster |
| Contour: minimum identical | 10,000 elements | 2,018.8 | 1,362.5 | 1.48× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,707.8 | 5,875.9 | 1.48× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 785,991.6 | 530,291.6 | 1.48× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,710.2 | 5,875.9 | 1.48× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,015.9 | 2,033.7 | 1.48× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,164.4 | 4,154.7 | 1.48× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,708.0 | 5,867.3 | 1.48× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 6,132.5 | 4,127.0 | 1.49× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,666.7 | 5,832.2 | 1.49× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,834.9 | 5,942.5 | 1.49× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 784,908.4 | 527,800.0 | 1.49× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,795.7 | 5,905.6 | 1.49× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,520.4 | 1,689.8 | 1.49× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,803.1 | 5,893.8 | 1.49× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,787.8 | 101,610.4 | 1.49× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,801.7 | 5,884.5 | 1.50× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 47,416.7 | 31,680.6 | 1.50× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,499.9 | 1,667.0 | 1.50× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,871.6 | 5,915.5 | 1.50× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,697.3 | 5,131.3 | 1.50× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,696.9 | 5,128.7 | 1.50× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 444,166.6 | 295,941.6 | 1.50× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,857.7 | 5,901.4 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,446.8 | 963.5 | 1.50× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,840.2 | 5,879.8 | 1.50× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,848.2 | 5,881.7 | 1.50× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,860.3 | 5,878.2 | 1.51× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,894.2 | 5,898.1 | 1.51× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,333.3 | 16,132.0 | 1.51× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 96,027.7 | 63,583.3 | 1.51× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 285.6 | 189.1 | 1.51× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 95,916.6 | 63,486.0 | 1.51× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 95,916.7 | 63,486.0 | 1.51× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 96,083.3 | 63,583.3 | 1.51× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 325.5 | 215.2 | 1.51× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,565.8 | 1,693.0 | 1.52× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 146,500.8 | 96,661.7 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,642.4 | 1,082.4 | 1.52× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 48,375.0 | 31,819.6 | 1.52× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 48,291.7 | 31,750.0 | 1.52× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 48,361.0 | 31,791.7 | 1.52× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,906.3 | 7,166.6 | 1.52× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 48,277.7 | 31,722.4 | 1.52× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 48,319.3 | 31,736.0 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,103.2 | 2,037.7 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,107.1 | 2,039.7 | 1.52× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 48,347.0 | 31,736.0 | 1.52× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 48,347.3 | 31,736.0 | 1.52× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,817.7 | 7,093.7 | 1.52× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,863.3 | 5,150.4 | 1.53× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,471.8 | 963.5 | 1.53× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 48,833.4 | 31,944.6 | 1.53× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,874.2 | 5,149.8 | 1.53× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 10,921.9 | 7,140.6 | 1.53× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 48,777.7 | 31,875.0 | 1.53× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,807.3 | 7,057.4 | 1.53× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 335.0 | 218.8 | 1.53× faster |
| sqrt | 1,024 elements | 601.4 | 392.6 | 1.53× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 48,791.6 | 31,847.3 | 1.53× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 48,819.3 | 31,833.3 | 1.53× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,605.6 | 1,697.5 | 1.53× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 782,425.0 | 508,666.6 | 1.54× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,840.3 | 16,139.0 | 1.54× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 55,166.7 | 35,833.3 | 1.54× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,868.2 | 16,145.8 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,633.5 | 1,060.4 | 1.54× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 55,152.7 | 35,791.7 | 1.54× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,882.0 | 16,145.8 | 1.54× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 55,111.0 | 35,750.0 | 1.54× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 10,003.8 | 6,488.6 | 1.54× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,458.1 | 6,134.0 | 1.54× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 55,166.7 | 35,764.0 | 1.54× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 55,277.7 | 35,819.3 | 1.54× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 55,194.7 | 35,763.7 | 1.54× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 55,222.3 | 35,763.6 | 1.54× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,977.3 | 6,458.4 | 1.54× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 439,650.0 | 284,583.4 | 1.54× faster |
| Contour: isfinite all | 10,000 elements | 1,558.3 | 1,008.3 | 1.55× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 55,264.0 | 35,750.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 17,305.7 | 11,194.3 | 1.55× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,810.6 | 9,572.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 17,305.7 | 11,180.7 | 1.55× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 65,028.0 | 42,000.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,472.4 | 950.6 | 1.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,822.0 | 9,568.2 | 1.55× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,555.1 | 4,228.9 | 1.55× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,133.3 | 730.9 | 1.55× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 575,441.8 | 370,683.4 | 1.55× faster |
| nvarray | 1,024 elements | 245.3 | 157.9 | 1.55× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,536.5 | 1,633.1 | 1.55× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 64,708.3 | 41,611.0 | 1.56× faster |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 373.3 | 240.0 | 1.56× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 64,833.3 | 41,666.7 | 1.56× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 789,158.2 | 506,991.6 | 1.56× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,944.8 | 5,100.8 | 1.56× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 281.9 | 180.9 | 1.56× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,566.3 | 4,212.8 | 1.56× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 268.4 | 172.1 | 1.56× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 53,958.4 | 34,566.6 | 1.56× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,772.7 | 9,462.2 | 1.56× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 276.0 | 176.8 | 1.56× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 1,333.0 | 1.56× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,896.1 | 1,212.2 | 1.56× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 54,041.6 | 34,550.0 | 1.56× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,803.0 | 9,462.1 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 17,430.7 | 11,139.0 | 1.56× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 50,139.0 | 32,028.0 | 1.57× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 330.0 | 210.4 | 1.57× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,515.6 | 966.3 | 1.57× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,904.6 | 1,213.1 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 292.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 17,458.3 | 11,111.0 | 1.57× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,907.2 | 1,213.1 | 1.57× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 256.7 | 163.2 | 1.57× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 50,305.4 | 31,986.3 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 50,263.7 | 31,958.3 | 1.57× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,908.9 | 1,213.5 | 1.57× faster |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,816.6 | 9,416.6 | 1.57× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,908.1 | 1,212.6 | 1.57× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 65,333.3 | 41,514.0 | 1.57× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,911.5 | 1,212.6 | 1.58× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 854.5 | 542.0 | 1.58× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 50,472.3 | 32,013.7 | 1.58× faster |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,825.0 | 9,366.6 | 1.58× faster |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,841.8 | 9,366.8 | 1.58× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 289.0 | 182.3 | 1.59× faster |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 14,841.6 | 9,341.6 | 1.59× faster |
| Arguments: empty dtype | 8 × 3, int64 | 197.3 | 124.2 | 1.59× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 8,200.8 | 5,155.3 | 1.59× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,094.7 | 5,087.2 | 1.59× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 53,472.4 | 33,583.3 | 1.59× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 8,200.7 | 5,147.7 | 1.59× faster |
| sqrt out **Below 2.0×** | 512 elements | 425.0 | 266.7 | 1.59× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,840.4 | 3,665.0 | 1.59× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,109.9 | 5,079.5 | 1.60× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 220.7 | 138.2 | 1.60× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 53,541.7 | 33,472.4 | 1.60× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 233.3 | 145.8 | 1.60× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,889.6 | 1,179.1 | 1.60× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,883.3 | 3,665.8 | 1.60× faster |
| minimum: paired column views, reversed, allocate | 35,937 rows, parent width 2, float64 | 15,050.0 | 9,375.0 | 1.61× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 319.9 | 199.3 | 1.61× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 202.7 | 126.3 | 1.61× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 269.4 | 167.7 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 50,264.0 | 31,291.7 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 50,222.3 | 31,236.4 | 1.61× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,640.1 | 6,617.5 | 1.61× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 269.2 | 167.3 | 1.61× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,484.8 | 6,511.4 | 1.61× faster |
| maximum: paired column views, reversed, allocate | 35,937 rows, parent width 2, float64 | 15,050.0 | 9,341.8 | 1.61× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 50,305.7 | 31,222.3 | 1.61× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,678.3 | 7,868.4 | 1.61× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,279.2 | 3,275.0 | 1.61× faster |
| minimum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 15,050.0 | 9,333.4 | 1.61× faster |
| Contour: minimum identical | 4,096 elements | 975.7 | 605.0 | 1.61× faster |
| Contour: same column | 40 × 2, float64 | 148.5 | 92.1 | 1.61× faster |
| maximum: paired column views, shared, allocate | 35,937 rows, parent width 2, float64 | 15,058.4 | 9,333.2 | 1.61× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 50,430.7 | 31,250.0 | 1.61× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,636.4 | 6,590.9 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,526.5 | 6,519.0 | 1.61× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,430.2 | 5,839.8 | 1.61× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 3,946.9 | 2,443.2 | 1.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 17,222.3 | 10,652.7 | 1.62× faster |
| iterable | 3 elements | 93.3 | 57.7 | 1.62× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,907.2 | 1,179.1 | 1.62× faster |
| iterable | 1,024 elements | 93.5 | 57.8 | 1.62× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,910.2 | 1,180.0 | 1.62× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,413.3 | 5,813.7 | 1.62× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 317.0 | 195.5 | 1.62× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,914.1 | 1,179.6 | 1.62× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,632.3 | 13,934.8 | 1.62× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 934,430.7 | 574,986.0 | 1.63× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 3,981.1 | 2,447.0 | 1.63× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,919.7 | 1,179.6 | 1.63× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 19,016.6 | 11,683.2 | 1.63× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 19,041.6 | 11,675.0 | 1.63× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 299,150.0 | 183,391.8 | 1.63× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 17,333.3 | 10,625.0 | 1.63× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,551.3 | 950.6 | 1.63× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,927.0 | 1,179.6 | 1.63× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 17,375.0 | 10,625.0 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.1 | 458.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.1 | 458.0 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,557.1 | 950.6 | 1.64× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 944,347.4 | 575,541.7 | 1.64× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,042.0 | 1.64× faster |
| maximum | 1,024 elements | 504.0 | 306.3 | 1.65× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 17,486.0 | 10,625.0 | 1.65× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,817.8 | 1,104.2 | 1.65× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 208,116.6 | 126,375.0 | 1.65× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 208,558.4 | 126,375.0 | 1.65× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,513.8 | 11,187.5 | 1.65× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 532,841.6 | 321,808.2 | 1.66× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,520.8 | 11,173.7 | 1.66× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 628,969.5 | 378,919.5 | 1.66× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 534,783.4 | 321,666.6 | 1.66× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 630,423.1 | 379,185.5 | 1.66× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 458,766.6 | 275,583.4 | 1.66× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,374,725.0 | 824,841.6 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.5 | 500.0 | 1.67× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 632,607.3 | 379,420.3 | 1.67× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,609.4 | 1,563.9 | 1.67× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,027.6 | 37,708.3 | 1.67× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,920.5 | 2,344.7 | 1.67× faster |
| minimum | 1,024 elements | 503.6 | 301.0 | 1.67× faster |
| Arguments: repeat counts | 8 × 3, float64 | 569.9 | 340.6 | 1.67× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,288.2 | 6,741.5 | 1.67× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,799.3 | 2,268.9 | 1.67× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 53,930.7 | 32,180.7 | 1.68× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 629,429.1 | 375,580.2 | 1.68× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,620.7 | 1,563.7 | 1.68× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,325.4 | 1,982.2 | 1.68× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,787.8 | 2,257.5 | 1.68× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 62,944.3 | 37,514.0 | 1.68× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 54,152.7 | 32,222.3 | 1.68× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,397.4 | 830.6 | 1.68× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 729,091.8 | 433,216.8 | 1.68× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 272,266.8 | 161,766.6 | 1.68× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 272,366.8 | 161,775.0 | 1.68× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 272,400.0 | 161,750.0 | 1.68× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 729,641.6 | 433,033.4 | 1.68× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 63,236.0 | 37,527.6 | 1.69× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 272,650.0 | 161,750.0 | 1.69× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,893.9 | 2,306.8 | 1.69× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 63,180.7 | 37,375.0 | 1.69× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,692.6 | 16,375.0 | 1.69× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,692.7 | 16,375.0 | 1.69× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,326.8 | 1,966.4 | 1.69× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 544,233.4 | 321,258.2 | 1.69× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 27,635.4 | 16,307.4 | 1.69× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 243,791.8 | 143,758.4 | 1.70× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 27,661.5 | 16,302.0 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 417.0 | 1.70× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 162,157.5 | 95,163.3 | 1.70× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 294.0 | 172.3 | 1.71× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 275,416.6 | 161,333.4 | 1.71× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 282.3 | 165.3 | 1.71× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,509.8 | 4,396.9 | 1.71× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,532.3 | 4,408.3 | 1.71× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 276,016.6 | 161,300.0 | 1.71× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 404.4 | 236.0 | 1.71× faster |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 375.8 | 219.2 | 1.71× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.1 | 169.7 | 1.72× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,488,325.0 | 867,433.4 | 1.72× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,737.5 | 1,012.5 | 1.72× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,789.2 | 7,451.7 | 1.72× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 1,796.9 | 1,046.9 | 1.72× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 405.2 | 236.0 | 1.72× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,791.7 | 5,117.5 | 1.72× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,442.3 | 3,167.7 | 1.72× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,239.2 | 5,956.9 | 1.72× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,491,825.0 | 867,658.2 | 1.72× faster |
| empty | 1,024 elements | 149.9 | 87.2 | 1.72× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,473.5 | 4,922.7 | 1.72× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,731.0 | 5,060.5 | 1.73× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,478.3 | 4,912.9 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 458.0 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,347.3 | 780.0 | 1.73× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,802.5 | 7,410.6 | 1.73× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 296.9 | 171.8 | 1.73× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 546,741.6 | 315,966.8 | 1.73× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 12,244.7 | 7,073.0 | 1.73× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,104.1 | 6,984.4 | 1.73× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 279,708.2 | 161,333.4 | 1.73× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,189.4 | 5,875.0 | 1.73× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,567.4 | 5,514.3 | 1.74× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,474.8 | 1,425.8 | 1.74× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,175.0 | 2,404.2 | 1.74× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 268,775.0 | 154,750.0 | 1.74× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,587.4 | 5,519.0 | 1.74× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 280,266.8 | 161,316.6 | 1.74× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,135.4 | 6,979.3 | 1.74× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,026.0 | 4,035.2 | 1.74× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 12,234.4 | 7,026.0 | 1.74× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,031.7 | 4,034.2 | 1.74× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,574.5 | 5,491.8 | 1.74× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 10,363.6 | 5,939.5 | 1.74× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 10,325.8 | 5,916.6 | 1.75× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 997.3 | 570.8 | 1.75× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,622.1 | 5,507.4 | 1.75× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,234.8 | 5,852.3 | 1.75× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.2 | 166.9 | 1.75× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,548.7 | 10,590.3 | 1.75× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,500.0 | 10,562.5 | 1.75× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 390.0 | 222.5 | 1.75× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 406.5 | 231.9 | 1.75× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 407.7 | 232.5 | 1.75× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,851.5 | 15,879.4 | 1.75× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,739.4 | 112,704.0 | 1.75× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,743.3 | 112,671.1 | 1.76× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 407.1 | 231.7 | 1.76× faster |
| frombuffer.writable | 3 elements | 146.4 | 83.2 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,906.8 | 112,502.2 | 1.76× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 407.3 | 231.5 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,973.2 | 112,459.4 | 1.76× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 407.3 | 231.2 | 1.76× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 293.4 | 166.6 | 1.76× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 63,389.0 | 35,888.7 | 1.77× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,489.8 | 3,103.3 | 1.77× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 409.8 | 231.5 | 1.77× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 410.0 | 231.2 | 1.77× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 63,652.7 | 35,847.3 | 1.78× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 410.6 | 231.2 | 1.78× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 879,216.6 | 494,733.2 | 1.78× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 439,308.4 | 247,158.4 | 1.78× faster |
| sin out **Below 2.0×** | 8 elements | 266.7 | 150.0 | 1.78× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 528.1 | 296.7 | 1.78× faster |
| frombuffer.writable | 1,024 elements | 148.5 | 83.4 | 1.78× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,747.6 | 4,911.5 | 1.78× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 63,903.0 | 35,833.3 | 1.78× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,723.5 | 965.9 | 1.78× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 418.3 | 234.2 | 1.79× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 64,000.0 | 35,819.7 | 1.79× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,141.1 | 2,877.2 | 1.79× faster |
| Array method: copy | 1,024 elements | 341.2 | 190.9 | 1.79× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,147.7 | 2,880.1 | 1.79× faster |
| Array method: flatten | 1,024 elements | 350.0 | 195.4 | 1.79× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 419.2 | 234.0 | 1.79× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 7,226.3 | 4,011.9 | 1.80× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 390.2 | 216.5 | 1.80× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 426.0 | 236.0 | 1.80× faster |
| empty | 3 elements | 123.7 | 68.5 | 1.81× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,732.8 | 7,051.1 | 1.81× faster |
| Arguments: empty dtype | 512 × 3, int64 | 233.3 | 129.2 | 1.81× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,045.5 | 5,003.8 | 1.81× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 25,449.0 | 14,077.7 | 1.81× faster |
| concatenate | 1,024 elements | 691.7 | 382.6 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,325.9 | 1,837.4 | 1.81× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 25,432.9 | 14,045.2 | 1.81× faster |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 427.9 | 236.2 | 1.81× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 9,178.0 | 5,060.6 | 1.81× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 390.1 | 215.0 | 1.81× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,064.4 | 4,988.6 | 1.82× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 9,174.3 | 5,045.5 | 1.82× faster |
| Contour: bound column add | 1,000 × 2, float64 | 540.2 | 296.7 | 1.82× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 1,662.9 | 912.9 | 1.82× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 132,470.8 | 72,705.8 | 1.82× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 7,256.0 | 3,976.3 | 1.82× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 | 5,127.9 | 2,806.3 | 1.83× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 | 5,136.0 | 2,809.9 | 1.83× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 7,303.6 | 3,994.0 | 1.83× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,486.0 | 22,666.6 | 1.83× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,500.0 | 22,652.7 | 1.83× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 41,569.3 | 22,666.6 | 1.83× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,520.7 | 1,371.5 | 1.84× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 41,597.0 | 22,625.0 | 1.84× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,525.0 | 1,372.5 | 1.84× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 293.3 | 159.3 | 1.84× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 7,214.3 | 3,916.6 | 1.84× faster |
| bitwise or | 1,024 elements | 456.0 | 247.3 | 1.84× faster |
| bitwise and | 1,024 elements | 455.4 | 246.9 | 1.84× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,204.2 | 3,904.2 | 1.85× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,331.4 | 1,804.9 | 1.85× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,370,491.6 | 742,475.0 | 1.85× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,479.4 | 2,964.4 | 1.85× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,787.9 | 3,130.8 | 1.85× faster |
| arange: integer step float dtype | 576 elements | 484.3 | 261.5 | 1.85× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 462.8 | 249.8 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.0 | 584.0 | 1.85× faster |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 446.7 | 240.8 | 1.85× faster |
| bitwise xor | 1,024 elements | 458.0 | 246.9 | 1.86× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 293.4 | 158.1 | 1.86× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 140,908.2 | 75,916.8 | 1.86× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,645.5 | 1,424.7 | 1.86× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 141,225.0 | 75,991.8 | 1.86× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 393.2 | 211.4 | 1.86× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,515.6 | 2,958.1 | 1.86× faster |
| Contour: minimum identical | 2,048 elements | 646.5 | 346.7 | 1.86× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,647.7 | 1,419.6 | 1.87× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 384.5 | 206.0 | 1.87× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 293.4 | 157.1 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 7,273.9 | 3,892.9 | 1.87× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 7,404.7 | 3,958.4 | 1.87× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 483.4 | 258.3 | 1.87× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,018.6 | 4,818.4 | 1.87× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,020.2 | 4,819.2 | 1.87× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,321.2 | 1,240.0 | 1.87× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 296.6 | 158.1 | 1.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 749.4 | 399.4 | 1.88× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.7 | 155.4 | 1.88× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 393.2 | 209.5 | 1.88× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.9 | 155.9 | 1.88× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 148,476.7 | 78,970.0 | 1.88× faster |
| arange: bool | 1 elements | 192.5 | 102.2 | 1.88× faster |
| logical or: rank 2, same shape, allocate | 2,048 × 3, bool | 404.2 | 214.2 | 1.89× faster |
| arcsinh | 3 elements | 256.5 | 135.8 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,207.9 | 1,167.1 | 1.89× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 7,357.1 | 3,887.0 | 1.89× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,947.8 | 32,162.6 | 1.89× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,809.2 | 5,173.1 | 1.90× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,489.0 | 7,113.5 | 1.90× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 379.0 | 199.5 | 1.90× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 831.3 | 437.5 | 1.90× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,523.1 | 7,117.1 | 1.90× faster |
| zeros | 3 elements | 131.0 | 68.8 | 1.90× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 833.3 | 437.5 | 1.90× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 143,288.3 | 75,205.8 | 1.91× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 391.6 | 205.3 | 1.91× faster |
| nvarray | 3 elements | 130.7 | 68.4 | 1.91× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,386.9 | 3,863.1 | 1.91× faster |
| Arguments: full array fill | 8 × 3, float64 | 485.3 | 253.6 | 1.91× faster |
| add | 1,024 elements | 460.5 | 239.9 | 1.92× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,964.9 | 51,373.8 | 1.93× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,490.2 | 2,849.3 | 1.93× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 631.1 | 327.4 | 1.93× faster |
| Contour: add row in-place | 31 × 3, float64 | 638.1 | 330.8 | 1.93× faster |
| arcsin | 3 elements | 245.9 | 127.4 | 1.93× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,014.2 | 5,184.2 | 1.93× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 402.5 | 208.3 | 1.93× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 595.9 | 308.4 | 1.93× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 575,125.0 | 297,508.4 | 1.93× faster |
| sqrt out **Below 2.0×** | 8 elements | 241.7 | 125.0 | 1.93× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,092.2 | 1,081.8 | 1.93× faster |
| arange: bool | 2 elements | 198.1 | 102.3 | 1.94× faster |
| Contour: add row in-place | 32 × 3, float64 | 642.7 | 331.7 | 1.94× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 1,859.4 | 958.4 | 1.94× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 46,027.7 | 23,680.4 | 1.94× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 402,708.4 | 207,025.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,270.5 | 1,166.9 | 1.95× faster |
| divide | 1,024 elements | 490.7 | 252.0 | 1.95× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 403,275.0 | 206,991.6 | 1.95× faster |
| true divide | 1,024 elements | 491.3 | 252.1 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 408.5 | 209.4 | 1.95× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,722.5 | 1,393.4 | 1.95× faster |
| operator.xor | 1,024 elements | 473.3 | 242.2 | 1.95× faster |
| size | 3 elements | 144.1 | 73.6 | 1.96× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 473.3 | 241.9 | 1.96× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 840.6 | 429.4 | 1.96× faster |
| right shift | 1,024 elements | 499.4 | 254.8 | 1.96× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,098.3 | 5,151.9 | 1.96× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 767.8 | 391.7 | 1.96× faster |
| size | 1,024 elements | 144.4 | 73.6 | 1.96× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 32,227.0 | 16,427.1 | 1.96× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 769.4 | 392.0 | 1.96× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 406.0 | 206.7 | 1.96× faster |
| logical xor: rank 2, same shape, allocate | 2,048 × 3, bool | 473.3 | 240.8 | 1.97× faster |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 462.3 | 235.2 | 1.97× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 155,288.3 | 78,915.0 | 1.97× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 155,285.0 | 78,901.7 | 1.97× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 476.0 | 241.7 | 1.97× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 405.0 | 205.6 | 1.97× faster |
| subtract | 1,024 elements | 461.7 | 234.3 | 1.97× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,615.5 | 1,327.5 | 1.97× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 155,777.5 | 78,931.7 | 1.97× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 | 2,617.0 | 1,325.3 | 1.97× faster |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 466.2 | 235.8 | 1.98× faster |
| integer operator.matmul | 1,024 elements, int64 | 851.5 | 430.1 | 1.98× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 404.4 | 204.2 | 1.98× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 405.2 | 204.6 | 1.98× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,361.0 | 27,430.7 | 1.98× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 156,405.0 | 78,899.2 | 1.98× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,347.3 | 27,389.0 | 1.98× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 403.5 | 203.3 | 1.98× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 404.0 | 203.5 | 1.98× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 403.3 | 203.1 | 1.99× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,772.0 | 1,394.6 | 1.99× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 429.2 | 215.8 | 1.99× faster |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 404.8 | 203.5 | 1.99× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 2,928.6 | 1,472.2 | 1.99× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,403.0 | 27,347.0 | 1.99× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 404.2 | 203.1 | 1.99× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 732.4 | 367.8 | 1.99× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 858.7 | 431.3 | 1.99× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 404.4 | 202.9 | 1.99× faster |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 406.0 | 203.8 | 1.99× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 405.4 | 203.3 | 1.99× faster |
| left shift | 1,024 elements | 468.7 | 234.9 | 2.00× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,299.6 | 2,154.0 | 2.00× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 432.1 | 216.5 | 2.00× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,301.7 | 2,154.0 | 2.00× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 861.0 | 431.0 | 2.00× faster |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 405.8 | 203.1 | 2.00× faster |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 407.1 | 203.8 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,084.1 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.5 | 1,104.5 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 749.9 | 375.0 | 2.00× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,770.9 | 4,885.4 | 2.00× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,253.3 | 8,124.4 | 2.00× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 5, float64 | 457.1 | 228.3 | 2.00× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,645.8 | 4,817.6 | 2.00× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,776.0 | 4,880.2 | 2.00× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,651.1 | 4,817.6 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,719.2 | 1,357.3 | 2.00× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,666.7 | 27,278.0 | 2.00× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 24,107.5 | 12,027.9 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,721.8 | 1,357.4 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,720.4 | 1,356.4 | 2.01× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,721.0 | 1,356.8 | 2.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,721.4 | 1,356.0 | 2.01× faster |
| Output reuse: cos | 8 × 3, float64 | 264.7 | 131.9 | 2.01× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 4, float64 | 457.3 | 227.5 | 2.01× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 3, float64 | 457.3 | 227.3 | 2.01× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 762.4 | 378.9 | 2.01× faster |
| operator.right shift | 1,024 elements | 508.8 | 252.7 | 2.01× faster |
| Output reuse: sign | 512 × 3, float64 | 986.5 | 489.8 | 2.01× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 2, float64 | 457.9 | 227.3 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 731.3 | 362.8 | 2.02× faster |
| Output reuse: tan | 8 × 3, float64 | 275.7 | 136.7 | 2.02× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 577.1 | 285.5 | 2.02× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 313,825.0 | 155,200.0 | 2.02× faster |
| Output reuse: divide | 15 × 9, float64, column-major input and output | 322.7 | 159.6 | 2.02× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 2,948.4 | 1,456.4 | 2.02× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 576.7 | 284.8 | 2.02× faster |
| Output reuse: fmin: paired column views, mixed, separate | 512 rows, parent width 2, float64 | 404.6 | 199.8 | 2.03× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,488.4 | 2,709.4 | 2.03× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 872.5 | 430.0 | 2.03× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 279,875.0 | 137,900.0 | 2.03× faster |
| Output reuse: minimum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 468.7 | 230.8 | 2.03× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,500.1 | 2,708.3 | 2.03× faster |
| frombuffer | 1,024 elements | 165.3 | 81.4 | 2.03× faster |
| Output reuse: fmin: paired column views, mixed, separate | 512 rows, parent width 3, float64 | 404.4 | 199.0 | 2.03× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,901.5 | 4,378.8 | 2.03× faster |
| Contour: isfinite all | 4,096 elements | 1,020.0 | 501.7 | 2.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,590.0 | 782.1 | 2.03× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 2,829.4 | 1,390.9 | 2.03× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 319.6 | 157.1 | 2.03× faster |
| Output reuse: fmax: paired column views, mixed, separate | 512 rows, parent width 3, float64 | 404.6 | 198.8 | 2.04× faster |
| ndim | 1,024 elements | 122.6 | 60.2 | 2.04× faster |
| Output reuse: fmax: paired column views, mixed, separate | 512 rows, parent width 2, float64 | 405.2 | 199.0 | 2.04× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 2,841.3 | 1,394.9 | 2.04× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 845.1 | 414.7 | 2.04× faster |
| divmod | 1,024 elements | 5,251.0 | 2,575.1 | 2.04× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 885.8 | 434.4 | 2.04× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 312,991.6 | 153,475.0 | 2.04× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,324.8 | 1,139.1 | 2.04× faster |
| where(condition): 2d | 512 × 2 | 4,439.6 | 2,175.0 | 2.04× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 431.7 | 211.5 | 2.04× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 9,018.9 | 4,416.6 | 2.04× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,814.5 | 4,314.4 | 2.04× faster |
| arctan | 3 elements | 245.2 | 120.0 | 2.04× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 432.3 | 211.5 | 2.04× faster |
| Output reuse: degrees | 8 × 3, float64 | 224.3 | 109.7 | 2.04× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 9,041.7 | 4,420.4 | 2.05× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 130,041.7 | 63,569.3 | 2.05× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,047.2 | 1,489.3 | 2.05× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 129,958.3 | 63,500.0 | 2.05× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,541.6 | 9,541.7 | 2.05× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 432.5 | 211.0 | 2.05× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 364.1 | 177.6 | 2.05× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 433.5 | 211.0 | 2.05× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 313,483.4 | 152,600.0 | 2.05× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 4, float64 | 454.8 | 221.3 | 2.06× faster |
| arange | 1,024 elements | 435.5 | 211.8 | 2.06× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 433.1 | 210.6 | 2.06× faster |
| ndim | 3 elements | 123.2 | 59.9 | 2.06× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 887.9 | 431.5 | 2.06× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 334.0 | 2.06× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 2, float64 | 455.0 | 221.0 | 2.06× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,581.2 | 767.9 | 2.06× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 324.5 | 157.5 | 2.06× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 901.3 | 437.4 | 2.06× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 728.5 | 353.5 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,577.1 | 765.0 | 2.06× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 3, float64 | 455.4 | 220.8 | 2.06× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 434.8 | 210.8 | 2.06× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 435.0 | 210.8 | 2.06× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,522.7 | 9,462.2 | 2.06× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 314,766.8 | 152,483.4 | 2.06× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 435.4 | 210.8 | 2.07× faster |
| integer negative | 1,024 elements, int64 | 411.2 | 199.1 | 2.07× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,831.1 | 886.4 | 2.07× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,250.0 | 2,541.0 | 2.07× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,831.5 | 886.4 | 2.07× faster |
| log1p | 3 elements | 248.4 | 120.2 | 2.07× faster |
| Arguments: empty like shape | 8 × 3, float64 | 271.9 | 131.5 | 2.07× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 5, float64 | 456.9 | 220.8 | 2.07× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 163,227.5 | 78,893.3 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 875.9 | 423.1 | 2.07× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,412.9 | 1,165.4 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 869.2 | 419.8 | 2.07× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,587.9 | 24,894.8 | 2.07× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,473.3 | 1,192.6 | 2.07× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 3,017.9 | 1,454.4 | 2.08× faster |
| Contour: add row in-place | 36 × 2, float64 | 644.2 | 310.2 | 2.08× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 365.2 | 175.8 | 2.08× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 146,590.0 | 70,541.7 | 2.08× faster |
| expm1 | 3 elements | 245.9 | 118.3 | 2.08× faster |
| Output reuse: multiply | 512 × 3, float64 | 551.7 | 265.4 | 2.08× faster |
| Output reuse: maximum: paired column views, independent, separate | 512 rows, parent width 9, float64 | 466.0 | 224.2 | 2.08× faster |
| Output reuse: subtract | 512 × 3, float64 | 549.3 | 264.1 | 2.08× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 433.3 | 208.3 | 2.08× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 164,232.5 | 78,904.2 | 2.08× faster |
| operator.left shift | 1,024 elements | 484.0 | 232.5 | 2.08× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 3,045.6 | 1,462.3 | 2.08× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 3,023.8 | 1,450.4 | 2.08× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 2,520.5 | 1,208.0 | 2.09× faster |
| log2 | 3 elements | 243.6 | 116.8 | 2.09× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,375.6 | 1,137.9 | 2.09× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 191,841.6 | 91,825.0 | 2.09× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 458.5 | 2.09× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 242.9 | 116.3 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 298.0 | 142.6 | 2.09× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 323.6 | 154.8 | 2.09× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 489.8 | 234.1 | 2.09× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 451.7 | 215.8 | 2.09× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 324.8 | 155.1 | 2.09× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 119,142.5 | 56,894.2 | 2.09× faster |
| invert | 1,024 elements | 407.3 | 194.5 | 2.09× faster |
| frombuffer | 3 elements | 167.4 | 79.9 | 2.10× faster |
| nanmax | 1,024 elements, finite/NaN | 1,659.7 | 792.1 | 2.10× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 92,777.7 | 44,277.7 | 2.10× faster |
| log10 | 3 elements | 244.4 | 116.6 | 2.10× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 324.8 | 154.9 | 2.10× faster |
| integer absolute | 1,024 elements, int64 | 412.5 | 196.7 | 2.10× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 325.5 | 155.2 | 2.10× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,949.4 | 24,759.0 | 2.10× faster |
| fmax | 1,024 elements | 513.9 | 244.9 | 2.10× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 875.1 | 417.0 | 2.10× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 451.9 | 215.2 | 2.10× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 286.5 | 136.4 | 2.10× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 291.4 | 138.5 | 2.10× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 416.0 | 2.10× faster |
| nanmin | 1,024 elements, finite/NaN | 1,658.1 | 787.8 | 2.10× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 1,753.8 | 833.3 | 2.10× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 191,725.0 | 91,066.6 | 2.11× faster |
| sinh | 3 elements | 247.9 | 117.7 | 2.11× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 166,267.5 | 78,910.8 | 2.11× faster |
| Contour: add row in-place | 40 × 2, float64 | 659.0 | 312.7 | 2.11× faster |
| exp | 3 elements | 242.4 | 114.9 | 2.11× faster |
| square | 1,024 elements | 413.0 | 195.6 | 2.11× faster |
| log | 3 elements | 243.8 | 115.4 | 2.11× faster |
| Array method: flatten | 3 elements | 182.7 | 86.5 | 2.11× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 327.2 | 154.8 | 2.11× faster |
| fmin | 1,024 elements | 515.7 | 244.0 | 2.11× faster |
| integer minimum | 1,024 elements, int64 | 513.7 | 242.8 | 2.12× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 453.8 | 214.4 | 2.12× faster |
| integer maximum | 1,024 elements, int64 | 513.6 | 242.6 | 2.12× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 113,777.7 | 53,722.3 | 2.12× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 454.8 | 214.6 | 2.12× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 321.4 | 151.5 | 2.12× faster |
| reshape | 1,024 elements | 419.0 | 197.4 | 2.12× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 94,125.0 | 44,347.3 | 2.12× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,391.2 | 1,126.4 | 2.12× faster |
| multiply | 1,024 elements | 460.6 | 216.9 | 2.12× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 322.1 | 151.7 | 2.12× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,208.3 | 22,208.4 | 2.13× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 47,194.3 | 22,194.3 | 2.13× faster |
| integer add | 1,024 elements, int64 | 454.3 | 213.6 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 709.0 | 332.9 | 2.13× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 327.0 | 153.5 | 2.13× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 321.8 | 151.0 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 551.0 | 258.5 | 2.13× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 46,833.3 | 21,972.0 | 2.13× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 3,037.7 | 1,424.6 | 2.13× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 192,958.4 | 90,475.0 | 2.13× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 114,069.3 | 53,472.3 | 2.13× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 335.1 | 157.1 | 2.13× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 783.7 | 367.2 | 2.13× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,875.0 | 45,375.0 | 2.13× faster |
| negative | 1,024 elements | 418.2 | 195.9 | 2.14× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 193,291.8 | 90,475.0 | 2.14× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 46,833.3 | 21,916.7 | 2.14× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,581.1 | 70,452.9 | 2.14× faster |
| Output reuse: radians | 8 × 3, float64 | 223.5 | 104.6 | 2.14× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 50,722.0 | 23,722.3 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 316.4 | 147.9 | 2.14× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 46,847.3 | 21,902.7 | 2.14× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,145.4 | 1,937.7 | 2.14× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,113.5 | 6,129.0 | 2.14× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,478.1 | 1,157.2 | 2.14× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 46,861.0 | 21,875.0 | 2.14× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 46,903.0 | 21,889.0 | 2.14× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 282.2 | 131.7 | 2.14× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 8,087.2 | 3,772.7 | 2.14× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 17,153.0 | 8,000.0 | 2.14× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 9,131.2 | 4,258.1 | 2.14× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,653.0 | 21,750.0 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 922.4 | 429.9 | 2.15× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,510.5 | 1,169.5 | 2.15× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 96,847.3 | 45,111.4 | 2.15× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 15,223.5 | 7,087.1 | 2.15× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,722.0 | 21,750.0 | 2.15× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,833.3 | 45,027.7 | 2.15× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 358.2 | 166.6 | 2.15× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 331.4 | 154.0 | 2.15× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,666.6 | 21,680.6 | 2.15× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,129.3 | 1,917.8 | 2.15× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 47,027.6 | 21,833.3 | 2.15× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 17,236.0 | 8,000.0 | 2.15× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,732.2 | 11,011.3 | 2.16× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,227.3 | 7,060.6 | 2.16× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 50,847.3 | 23,569.7 | 2.16× faster |
| Output reuse: floor divide | 8 × 3, float64 | 475.8 | 220.5 | 2.16× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,902.6 | 21,736.0 | 2.16× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,507.1 | 69,747.2 | 2.16× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 9,178.7 | 4,253.1 | 2.16× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,587.9 | 1,662.0 | 2.16× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 50,736.0 | 23,500.0 | 2.16× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 97,083.4 | 44,958.4 | 2.16× faster |
| concatenate | 3 elements | 383.5 | 177.6 | 2.16× faster |
| integer abs | 1,024 elements, int64 | 421.3 | 195.0 | 2.16× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,893.1 | 1,338.3 | 2.16× faster |
| bitwise not | 1,024 elements | 409.2 | 189.1 | 2.16× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,375.4 | 1,097.4 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 152.1 | 2.16× faster |
| Array method: copy | 3 elements | 177.2 | 81.8 | 2.16× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 3,136.9 | 1,448.4 | 2.17× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,083.4 | 6,954.5 | 2.17× faster |
| trunc | 1,024 elements | 417.3 | 192.4 | 2.17× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,446.4 | 45,369.5 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.7 | 145.9 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 690.3 | 317.7 | 2.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 708.7 | 326.2 | 2.17× faster |
| Arguments: bincount minlength | 8 elements | 315.5 | 145.2 | 2.17× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,892.9 | 1,331.2 | 2.17× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,832.1 | 1,763.2 | 2.17× faster |
| bitwise invert | 1,024 elements | 410.0 | 188.6 | 2.17× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,269.1 | 1,043.4 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 959.3 | 440.8 | 2.18× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 15,109.8 | 6,939.4 | 2.18× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 380,986.0 | 174,889.0 | 2.18× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,352.4 | 1,079.8 | 2.18× faster |
| integer subtract | 1,024 elements, int64 | 454.1 | 208.4 | 2.18× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 381,083.3 | 174,833.3 | 2.18× faster |
| arctan2 | 3 elements | 271.6 | 124.6 | 2.18× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,378.5 | 2,467.3 | 2.18× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,190.2 | 1,921.4 | 2.18× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,499.6 | 7,106.2 | 2.18× faster |
| absolute | 1,024 elements | 415.5 | 190.5 | 2.18× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 769,194.6 | 352,527.6 | 2.18× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,265.6 | 1,038.2 | 2.18× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 329.9 | 151.1 | 2.18× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,475.0 | 1,133.2 | 2.18× faster |
| Output reuse: isfinite | 512 × 3, float64 | 350.4 | 160.4 | 2.18× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 359.0 | 164.3 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 676.6 | 309.6 | 2.19× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 191,000.0 | 87,388.6 | 2.19× faster |
| Arguments: interp boundaries | 512 elements | 1,877.1 | 858.4 | 2.19× faster |
| Output reuse: sum | 512 × 3, float64 | 4,168.0 | 1,905.4 | 2.19× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,366.3 | 1,081.6 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.6 | 1,333.1 | 2.19× faster |
| integer positive | 1,024 elements, int64 | 413.0 | 188.7 | 2.19× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 191,083.3 | 87,305.7 | 2.19× faster |
| Contour: add row in-place | 47 × 2, float64 | 690.0 | 315.2 | 2.19× faster |
| abs | 1,024 elements | 422.2 | 192.7 | 2.19× faster |
| integer multiply | 1,024 elements, int64 | 729.5 | 333.0 | 2.19× faster |
| isnan | 1,024 elements | 394.3 | 179.8 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 794.9 | 362.3 | 2.19× faster |
| Output reuse: multiply | 15 × 9, float64, column-major input and output | 328.9 | 149.7 | 2.20× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,255.2 | 1,026.0 | 2.20× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,263.9 | 1,029.5 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 598.0 | 271.8 | 2.20× faster |
| fmin.different | 1,024 elements | 495.1 | 225.0 | 2.20× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 3,127.0 | 1,420.7 | 2.20× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 916.0 | 416.1 | 2.20× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 249,575.9 | 113,347.5 | 2.20× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 249,251.5 | 113,158.9 | 2.20× faster |
| Column-major output: add | 15 × 9, int64, transposed | 357.5 | 162.3 | 2.20× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,993.4 | 68,530.5 | 2.20× faster |
| Output reuse: sin | 8 × 3, float64 | 264.7 | 120.1 | 2.20× faster |
| Contour: add row in-place | 48 × 2, float64 | 693.3 | 314.6 | 2.20× faster |
| Output reuse: subtract | 15 × 9, float64, column-major input and output | 328.9 | 149.2 | 2.20× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 773,986.3 | 351,027.7 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 204.4 | 92.6 | 2.21× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 326.5 | 147.9 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 514.2 | 232.9 | 2.21× faster |
| integer operator.power | 3 elements, int64 | 274.0 | 124.1 | 2.21× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,505.2 | 4,755.2 | 2.21× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 321,421.7 | 145,449.3 | 2.21× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 645.5 | 292.0 | 2.21× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,614.6 | 1,182.6 | 2.21× faster |
| empty like | 3 elements | 186.8 | 84.5 | 2.21× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 10,515.6 | 4,755.2 | 2.21× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 357.4 | 161.6 | 2.21× faster |
| Arguments: tile reps | 512 × 3, float64 | 13,883.4 | 6,275.0 | 2.21× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 359.5 | 162.4 | 2.21× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 329.1 | 148.6 | 2.21× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 113,875.0 | 51,402.7 | 2.22× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,084.2 | 6,352.3 | 2.22× faster |
| Arguments: unravel index order | 8 coordinates, F order | 647.2 | 291.7 | 2.22× faster |
| isinf | 1,024 elements | 394.7 | 177.8 | 2.22× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 114,291.7 | 51,486.3 | 2.22× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,478.4 | 1,116.4 | 2.22× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 348.8 | 157.1 | 2.22× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 97,805.3 | 44,041.7 | 2.22× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,371.5 | 1,067.7 | 2.22× faster |
| rint | 1,024 elements | 406.4 | 182.9 | 2.22× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,667.0 | 750.1 | 2.22× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,120.8 | 954.1 | 2.22× faster |
| Column-major output: add | 15 × 9, float64, transposed | 362.9 | 163.2 | 2.22× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 10,520.9 | 4,729.3 | 2.22× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 97,944.7 | 44,000.0 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,291.0 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 589.0 | 264.3 | 2.23× faster |
| random.rand | 1,024 elements | 3,768.3 | 1,690.3 | 2.23× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 334.0 | 149.8 | 2.23× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 97,805.7 | 43,861.3 | 2.23× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 740.9 | 332.2 | 2.23× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,137.5 | 958.3 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,082.0 | 1,381.5 | 2.23× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 360.6 | 161.5 | 2.23× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,586.0 | 6,974.4 | 2.23× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,851.2 | 1,722.9 | 2.24× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 150,904.2 | 67,475.0 | 2.24× faster |
| Array method: astype | 3 elements | 220.8 | 98.7 | 2.24× faster |
| arange: float stop | 576 elements | 481.7 | 215.3 | 2.24× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 97,958.3 | 43,750.0 | 2.24× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 360.4 | 160.9 | 2.24× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,211.6 | 1,879.7 | 2.24× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 487.9 | 217.7 | 2.24× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 364.7 | 162.7 | 2.24× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,194.3 | 21,041.7 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,992.5 | 888.0 | 2.24× faster |
| Column-major output: add | 16 × 8, int64, transposed | 358.6 | 159.8 | 2.24× faster |
| ceil | 1,024 elements | 409.3 | 182.3 | 2.25× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,762.5 | 1,675.0 | 2.25× faster |
| maximum | 3 elements | 268.0 | 119.3 | 2.25× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 94,152.7 | 41,902.7 | 2.25× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 108,680.3 | 48,361.0 | 2.25× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 365.0 | 162.4 | 2.25× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 47,236.0 | 21,014.0 | 2.25× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 378.9 | 168.5 | 2.25× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,173.0 | 67,195.4 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,333.1 | 2.25× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 94,180.7 | 41,847.0 | 2.25× faster |
| minimum | 3 elements | 268.0 | 119.0 | 2.25× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,035.4 | 1,791.7 | 2.25× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,262.6 | 1,892.3 | 2.25× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,020.2 | 67,009.3 | 2.25× faster |
| Column-major output: add | 16 × 8, float64, transposed | 365.5 | 162.1 | 2.26× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 358.9 | 159.1 | 2.26× faster |
| unravel index | 3 elements | 470.7 | 208.5 | 2.26× faster |
| shape | 3 elements | 133.6 | 59.2 | 2.26× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,708.4 | 4,739.6 | 2.26× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 491.9 | 217.7 | 2.26× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,156.8 | 66,872.3 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,709.0 | 2,083.0 | 2.26× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,949.1 | 109,572.1 | 2.26× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,488.1 | 4,189.4 | 2.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.0 | 2,041.5 | 2.27× faster |
| integer operator.multiply | 1,024 elements, int64 | 744.4 | 328.6 | 2.27× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 283.4 | 125.0 | 2.27× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 346.0 | 152.6 | 2.27× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,446.8 | 109,105.2 | 2.27× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,759.9 | 1,657.5 | 2.27× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 360.9 | 159.1 | 2.27× faster |
| integer equal | 1,024 elements, int64 | 436.1 | 192.1 | 2.27× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 427.5 | 188.3 | 2.27× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 367.5 | 161.9 | 2.27× faster |
| integer less equal | 1,024 elements, int64 | 436.0 | 192.1 | 2.27× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,087.4 | 1,799.3 | 2.27× faster |
| Arguments: empty like shape | 512 × 3, float64 | 312.5 | 137.5 | 2.27× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 106,916.6 | 47,041.6 | 2.27× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 166,007.5 | 73,022.5 | 2.27× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 366.4 | 161.1 | 2.27× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,762.2 | 1,654.8 | 2.27× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 376.1 | 165.4 | 2.27× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,458.4 | 4,598.9 | 2.27× faster |
| Column-major output: square | 15 × 9, float64, transposed | 330.3 | 145.2 | 2.27× faster |
| Output reuse: remainder | 8 × 3, float64 | 476.2 | 209.3 | 2.28× faster |
| integer operator.subtract | 1,024 elements, int64 | 465.5 | 204.5 | 2.28× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 368.0 | 161.7 | 2.28× faster |
| integer less | 1,024 elements, int64 | 437.0 | 191.9 | 2.28× faster |
| floor | 1,024 elements | 428.3 | 188.1 | 2.28× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 369.6 | 162.3 | 2.28× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 326.7 | 143.4 | 2.28× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,473.9 | 4,599.0 | 2.28× faster |
| integer operator.add | 1,024 elements, int64 | 471.4 | 207.0 | 2.28× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 362.1 | 159.0 | 2.28× faster |
| integer operator.absolute | 1,024 elements, int64 | 427.2 | 187.5 | 2.28× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 714.0 | 312.9 | 2.28× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 106,986.3 | 46,889.0 | 2.28× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 365.1 | 160.0 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 690.8 | 302.6 | 2.28× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 363.0 | 159.0 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 697.3 | 305.2 | 2.28× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,497.6 | 124,079.2 | 2.28× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 765,889.0 | 335,153.0 | 2.29× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 400.6 | 175.2 | 2.29× faster |
| integer operator.negative | 1,024 elements, int64 | 421.0 | 184.1 | 2.29× faster |
| shape | 1,024 elements | 134.4 | 58.8 | 2.29× faster |
| where(condition): 1d | 8 elements | 266.7 | 116.6 | 2.29× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,547.3 | 123,953.0 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 695.5 | 303.7 | 2.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,103.2 | 1,790.8 | 2.29× faster |
| integer operator.positive | 1,024 elements, int64 | 420.6 | 183.5 | 2.29× faster |
| Arguments: full dtype | 512 × 3, int64 | 850.0 | 370.8 | 2.29× faster |
| integer greater | 1,024 elements, int64 | 440.3 | 191.9 | 2.29× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 11,640.6 | 5,073.0 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 730.3 | 318.2 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 679.4 | 295.9 | 2.30× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,086.8 | 1,779.5 | 2.30× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 369.5 | 160.8 | 2.30× faster |
| integer greater equal | 1,024 elements, int64 | 442.4 | 192.5 | 2.30× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 380,958.3 | 165,791.7 | 2.30× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 368.9 | 160.5 | 2.30× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 380,916.7 | 165,736.3 | 2.30× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 8,560.5 | 3,723.5 | 2.30× faster |
| Array protocol: unpickle | 3 int64 elements | 1,935.5 | 841.8 | 2.30× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 362.5 | 157.6 | 2.30× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 3, float64 | 453.3 | 197.1 | 2.30× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 330.4 | 143.6 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 680.7 | 295.9 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 937.7 | 407.6 | 2.30× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 270,097.5 | 117,370.0 | 2.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 150,712.4 | 65,486.5 | 2.30× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 11,651.0 | 5,062.5 | 2.30× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,666.6 | 3,765.1 | 2.30× faster |
| arccos | 3 elements | 242.1 | 105.2 | 2.30× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,549.3 | 3,712.1 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,003.6 | 869.8 | 2.30× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,182.7 | 2,683.5 | 2.30× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,128.5 | 1,791.9 | 2.30× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 367.5 | 159.5 | 2.30× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,612.6 | 2,869.2 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 974.3 | 422.7 | 2.30× faster |
| Contour: readonly view | 12 × 2, float64 | 163.7 | 71.0 | 2.31× faster |
| Contour: readonly view | 100 × 2, float64 | 163.7 | 71.0 | 2.31× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 396.4 | 171.9 | 2.31× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 108,736.3 | 47,125.0 | 2.31× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,220.5 | 1,829.0 | 2.31× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 11,505.3 | 4,984.4 | 2.31× faster |
| Contour: readonly view | 1,000 × 2, float64 | 163.5 | 70.8 | 2.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,704.6 | 104,255.5 | 2.31× faster |
| Contour: readonly view | 36 × 2, float64 | 163.5 | 70.8 | 2.31× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 191,069.4 | 82,750.0 | 2.31× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 771,111.0 | 333,875.0 | 2.31× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,034.4 | 65,393.9 | 2.31× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 11,489.5 | 4,974.0 | 2.31× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,730.8 | 1,181.8 | 2.31× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,276.5 | 6,609.8 | 2.31× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 2, float64 | 451.7 | 195.4 | 2.31× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,924.7 | 104,210.3 | 2.31× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,122.4 | 40,700.9 | 2.31× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 557.0 | 240.8 | 2.31× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 365.0 | 157.8 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 779.3 | 336.9 | 2.31× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 372.9 | 161.1 | 2.31× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 370.3 | 160.0 | 2.31× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 331.3 | 143.1 | 2.31× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,284.6 | 554.8 | 2.32× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 429.0 | 185.2 | 2.32× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 372.5 | 160.8 | 2.32× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,090.3 | 1,765.6 | 2.32× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 191,097.0 | 82,486.0 | 2.32× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 365.9 | 157.9 | 2.32× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 365.9 | 157.9 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 736.8 | 317.9 | 2.32× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 15,340.9 | 6,617.4 | 2.32× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 429.0 | 185.0 | 2.32× faster |
| Column-major output: less | 15 × 9, float64, transposed | 371.8 | 160.3 | 2.32× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 270,265.0 | 116,530.0 | 2.32× faster |
| Arguments: reshape copy | 512 × 3, float64 | 908.3 | 391.6 | 2.32× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 366.9 | 158.1 | 2.32× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,024.2 | 2,165.1 | 2.32× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 231,439.4 | 99,735.0 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 422.0 | 181.9 | 2.32× faster |
| Output reuse: isnan | 512 × 3, float64 | 369.2 | 159.1 | 2.32× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 363.1 | 156.5 | 2.32× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,869.8 | 1,667.3 | 2.32× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,749.0 | 1,615.1 | 2.32× faster |
| Arguments: array dtype | 512 × 3, int64 | 80,891.7 | 34,848.0 | 2.32× faster |
| integer floor divide | 1,024 elements, int64 | 1,607.8 | 692.6 | 2.32× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 108,764.0 | 46,847.0 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 614.1 | 264.5 | 2.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 242,076.7 | 104,259.2 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 615.2 | 265.0 | 2.32× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,454.2 | 2,779.6 | 2.32× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 11,574.0 | 4,984.5 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 736.3 | 317.1 | 2.32× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,066.8 | 40,504.1 | 2.32× faster |
| atleast 1d | 1,024 elements | 162.7 | 70.0 | 2.32× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,197.0 | 6,537.9 | 2.32× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,041.5 | 40,446.5 | 2.33× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,089.8 | 40,465.0 | 2.33× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 242,586.6 | 104,315.3 | 2.33× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,690.4 | 2,016.9 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,791.5 | 4,208.1 | 2.33× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 2, float64 | 455.2 | 195.6 | 2.33× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 367.5 | 157.9 | 2.33× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,593.4 | 104,225.8 | 2.33× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 15,166.6 | 6,515.2 | 2.33× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 232,232.5 | 99,734.5 | 2.33× faster |
| integer not equal | 1,024 elements, int64 | 447.0 | 192.0 | 2.33× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 328.2 | 140.9 | 2.33× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 243,000.6 | 104,337.2 | 2.33× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,557.2 | 4,531.2 | 2.33× faster |
| Array method: max | 1,024 elements | 473.0 | 203.0 | 2.33× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,475.8 | 2,779.2 | 2.33× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 968,700.0 | 415,633.4 | 2.33× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,140.6 | 16,364.6 | 2.33× faster |
| Output reuse: isinf | 512 × 3, float64 | 369.1 | 158.3 | 2.33× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,456.9 | 625.0 | 2.33× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 392.4 | 168.3 | 2.33× faster |
| Output reuse: minimum: paired column views, mixed, separate | 512 rows, parent width 2, float64 | 454.6 | 195.0 | 2.33× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 375.0 | 160.8 | 2.33× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 593.9 | 254.7 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,812.5 | 4,208.0 | 2.33× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 8, float64 | 451.9 | 193.8 | 2.33× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,689.3 | 2,010.4 | 2.33× faster |
| in-place power | 3 elements | 291.5 | 125.0 | 2.33× faster |
| atleast 1d | 3 elements | 164.3 | 70.4 | 2.33× faster |
| Output reuse: minimum: paired column views, mixed, separate | 512 rows, parent width 3, float64 | 454.0 | 194.6 | 2.33× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 429.2 | 184.0 | 2.33× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 187.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 540.9 | 231.7 | 2.34× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 782.2 | 335.0 | 2.34× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 4, float64 | 451.0 | 193.1 | 2.34× faster |
| Output reuse: maximum: paired column views, reversed, separate | 512 rows, parent width 3, float64 | 450.6 | 192.9 | 2.34× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,109.4 | 16,312.5 | 2.34× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 109,305.7 | 46,777.7 | 2.34× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 785.0 | 335.9 | 2.34× faster |
| Output reuse: signbit | 512 × 3, float64 | 325.7 | 139.4 | 2.34× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,947,100.0 | 833,083.2 | 2.34× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 5, float64 | 453.3 | 194.0 | 2.34× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 11,612.4 | 4,968.2 | 2.34× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 431.5 | 184.6 | 2.34× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,382.3 | 103,638.3 | 2.34× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,827.9 | 103,801.7 | 2.34× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 479.6 | 205.0 | 2.34× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 4, float64 | 483.1 | 206.5 | 2.34× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,593.3 | 4,953.7 | 2.34× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,581.8 | 4,948.5 | 2.34× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 431.0 | 184.2 | 2.34× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 11,639.9 | 4,970.5 | 2.34× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 370.1 | 158.0 | 2.34× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,577.5 | 2,807.0 | 2.34× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 9, float64 | 452.3 | 192.9 | 2.34× faster |
| Output reuse: maximum: paired column views, reversed, separate | 512 rows, parent width 2, float64 | 452.3 | 192.9 | 2.34× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 375.4 | 160.1 | 2.34× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 8, float64 | 454.4 | 193.8 | 2.35× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,624.5 | 4,956.7 | 2.35× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 516,728.1 | 220,325.2 | 2.35× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,912.1 | 1,667.7 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,479.5 | 4,041.0 | 2.35× faster |
| Output reuse: maximum: paired column views, shared, separate | 512 rows, parent width 3, float64 | 452.7 | 192.9 | 2.35× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 426.5 | 181.7 | 2.35× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,691.0 | 1,998.3 | 2.35× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 11,595.0 | 4,939.0 | 2.35× faster |
| Column-major output: less | 16 × 8, float64, transposed | 370.5 | 157.8 | 2.35× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 516,348.3 | 219,923.9 | 2.35× faster |
| Output reuse: divmod | 8 × 3, float64 | 767.7 | 327.0 | 2.35× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 479.4 | 204.2 | 2.35× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 432.9 | 184.4 | 2.35× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 329.3 | 140.2 | 2.35× faster |
| tan | 3 elements | 242.5 | 103.2 | 2.35× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 430.6 | 183.3 | 2.35× faster |
| Output reuse: minimum: paired column views, reversed, separate | 512 rows, parent width 3, float64 | 453.8 | 193.1 | 2.35× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 431.3 | 183.5 | 2.35× faster |
| sin | 3 elements | 242.5 | 103.2 | 2.35× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 482.7 | 205.4 | 2.35× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 429.4 | 182.7 | 2.35× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,587.8 | 4,930.7 | 2.35× faster |
| cos | 3 elements | 242.6 | 103.2 | 2.35× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 482.1 | 205.0 | 2.35× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 7,125.0 | 3,029.7 | 2.35× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 483.1 | 205.4 | 2.35× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 953.4 | 405.3 | 2.35× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,519.0 | 2,770.4 | 2.35× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 4, float64 | 454.0 | 192.9 | 2.35× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 371.1 | 157.7 | 2.35× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 741.9 | 315.1 | 2.35× faster |
| fromiter | 3 elements | 360.3 | 153.0 | 2.35× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 9, float64 | 454.8 | 193.1 | 2.35× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 2, float64 | 480.8 | 204.2 | 2.36× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,041.0 | 2,139.9 | 2.36× faster |
| fmin: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 429.0 | 182.1 | 2.36× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,572.9 | 1,941.0 | 2.36× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,577.6 | 4,913.3 | 2.36× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,708.1 | 4,968.7 | 2.36× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 374.0 | 158.6 | 2.36× faster |
| Output reuse: minimum: paired column views, reversed, separate | 512 rows, parent width 2, float64 | 454.8 | 192.9 | 2.36× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 481.9 | 204.4 | 2.36× faster |
| fmin: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 425.0 | 180.2 | 2.36× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 638.0 | 270.5 | 2.36× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 431.5 | 182.9 | 2.36× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,345.6 | 1,842.0 | 2.36× faster |
| Output reuse: minimum: paired column views, shared, separate | 512 rows, parent width 5, float64 | 455.2 | 192.9 | 2.36× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 7,107.2 | 3,011.8 | 2.36× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 11,627.3 | 4,927.3 | 2.36× faster |
| fmax: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 430.2 | 182.3 | 2.36× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 50,083.3 | 21,222.0 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 630.0 | 266.9 | 2.36× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 426.5 | 180.6 | 2.36× faster |
| Array method: min | 1,024 elements | 473.7 | 200.6 | 2.36× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.4 | 167.4 | 2.36× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 50,111.3 | 21,208.3 | 2.36× faster |
| copysign | 3 elements | 266.9 | 112.9 | 2.36× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,623.6 | 4,917.5 | 2.36× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,647.8 | 6,615.7 | 2.37× faster |
| Arguments: eye dtype | 512 × 3, int64 | 902.0 | 381.2 | 2.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,250.1 | 2.37× faster |
| fmax: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 426.0 | 180.0 | 2.37× faster |
| isnan | 3 elements | 244.4 | 103.2 | 2.37× faster |
| fmin: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 432.3 | 182.5 | 2.37× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 497.5 | 210.0 | 2.37× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,695.4 | 4,936.4 | 2.37× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,693.1 | 4,935.3 | 2.37× faster |
| Column-major output: square | 16 × 8, float64, transposed | 335.2 | 141.5 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 723.3 | 305.2 | 2.37× faster |
| Array method: readonly_view | 3 elements | 160.7 | 67.8 | 2.37× faster |
| count nonzero | 16,384 values, packed bool | 756.0 | 318.9 | 2.37× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,708.4 | 4,515.6 | 2.37× faster |
| operator.divmod | 1,024 elements | 2,260.4 | 953.0 | 2.37× faster |
| operator.floordiv | 1,024 elements | 1,620.5 | 683.1 | 2.37× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 11,583.3 | 4,880.2 | 2.37× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,755.9 | 4,951.7 | 2.37× faster |
| integer maximum | 3 elements, int64 | 261.7 | 110.2 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,500.0 | 4,000.0 | 2.37× faster |
| Column-major output: less | 99 × 331, float64, transposed | 11,770.3 | 4,954.8 | 2.38× faster |
| isfinite | 1,024 elements | 380.1 | 160.0 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,989.0 | 9,252.2 | 2.38× faster |
| fmax: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 433.8 | 182.5 | 2.38× faster |
| integer divmod | 1,024 elements, int64 | 2,242.0 | 943.2 | 2.38× faster |
| arange: descending float | 576 elements | 526.0 | 220.8 | 2.38× faster |
| arange: fractional step | 576 elements | 528.9 | 222.0 | 2.38× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,723.0 | 4,920.2 | 2.38× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 11,789.2 | 4,947.8 | 2.38× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,604.0 | 2,771.5 | 2.38× faster |
| squared length | 16,384 values, packed bool | 759.4 | 318.6 | 2.38× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 336.9 | 141.4 | 2.38× faster |
| Output reuse: maximum: paired column views, mixed, separate | 512 rows, parent width 2, float64 | 452.1 | 189.6 | 2.38× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,439.9 | 216,548.3 | 2.38× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 11,776.1 | 4,935.1 | 2.39× faster |
| Array method: readonly_view | 1,024 elements | 161.4 | 67.6 | 2.39× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,305.6 | 1,384.4 | 2.39× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,602.4 | 1,927.1 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 571.1 | 239.1 | 2.39× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 515,859.0 | 215,787.0 | 2.39× faster |
| integer operator.less equal | 1,024 elements, int64 | 455.5 | 190.5 | 2.39× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 11,799.6 | 4,934.8 | 2.39× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 11,748.5 | 4,912.2 | 2.39× faster |
| Output reuse: maximum: paired column views, mixed, separate | 512 rows, parent width 3, float64 | 451.5 | 188.7 | 2.39× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,022.2 | 2,099.7 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 726.9 | 303.9 | 2.39× faster |
| integer operator.equal | 1,024 elements, int64 | 456.0 | 190.6 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 627.4 | 262.2 | 2.39× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 337.5 | 140.9 | 2.39× faster |
| integer operator.less | 1,024 elements, int64 | 456.1 | 190.4 | 2.40× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,320.0 | 1,386.0 | 2.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 327.1 | 136.5 | 2.40× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,710.1 | 4,883.2 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 572.4 | 238.6 | 2.40× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,443.2 | 3,102.3 | 2.40× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 408.2 | 170.1 | 2.40× faster |
| integer operator.greater equal | 1,024 elements, int64 | 459.0 | 191.0 | 2.40× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 790.2 | 328.8 | 2.40× faster |
| integer minimum | 3 elements, int64 | 262.5 | 109.1 | 2.41× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 15,743.3 | 6,540.2 | 2.41× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 136,515.8 | 56,673.3 | 2.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,484.0 | 1,446.2 | 2.41× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,098.0 | 62,714.5 | 2.41× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 11,778.5 | 4,888.6 | 2.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,440.1 | 3,917.3 | 2.41× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,260.2 | 62,754.8 | 2.41× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 334.0 | 138.5 | 2.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 3,478.2 | 1,442.3 | 2.41× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,613.1 | 5,229.1 | 2.41× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 599.9 | 248.7 | 2.41× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,584.1 | 1,900.0 | 2.41× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,687.9 | 1,942.6 | 2.41× faster |
| integer mod | 3 elements, int64 | 261.5 | 108.3 | 2.41× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,956.6 | 810.2 | 2.41× faster |
| signbit | 1,024 elements | 362.5 | 150.1 | 2.42× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 920.8 | 381.2 | 2.42× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,076.4 | 2,101.7 | 2.42× faster |
| integer operator.greater | 1,024 elements, int64 | 459.9 | 190.4 | 2.42× faster |
| maximum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 502.3 | 207.9 | 2.42× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,352.3 | 3,041.6 | 2.42× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,897.0 | 1,612.0 | 2.42× faster |
| integer remainder | 3 elements, int64 | 261.3 | 108.1 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 488.1 | 201.9 | 2.42× faster |
| signbit | 3 elements | 236.6 | 97.7 | 2.42× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,855.2 | 21,410.8 | 2.42× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 21,901.4 | 9,036.7 | 2.42× faster |
| Arguments: interp period | 512 elements | 9,529.2 | 3,931.2 | 2.42× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,170.6 | 2,957.0 | 2.42× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,477.3 | 3,083.4 | 2.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 3,462.2 | 1,427.6 | 2.43× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,488.5 | 1,437.8 | 2.43× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,480.8 | 1,434.6 | 2.43× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 3,462.2 | 1,426.3 | 2.43× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,481.4 | 1,434.0 | 2.43× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 15,904.4 | 6,548.4 | 2.43× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 903.3 | 371.9 | 2.43× faster |
| Arguments: fromiter count | 8 Python integers | 432.9 | 178.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 732.6 | 301.1 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 731.6 | 300.6 | 2.43× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,728.2 | 1,530.8 | 2.44× faster |
| reshape | 3 elements | 428.5 | 175.9 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 793.0 | 325.5 | 2.44× faster |
| isinf | 3 elements | 245.7 | 100.8 | 2.44× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 3,476.9 | 1,426.3 | 2.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 793.6 | 325.5 | 2.44× faster |
| transpose | 1 × 3 | 243.9 | 100.0 | 2.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,710.9 | 1,521.6 | 2.44× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,332.3 | 1,775.7 | 2.44× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,716.7 | 1,523.0 | 2.44× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,340.9 | 3,007.6 | 2.44× faster |
| isfinite | 3 elements | 244.4 | 100.1 | 2.44× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 109,719.2 | 44,880.0 | 2.44× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 3,463.5 | 1,416.7 | 2.44× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,756.5 | 2,763.5 | 2.44× faster |
| normalize | 1,024 elements | 1,478.8 | 604.8 | 2.45× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 917.0 | 375.0 | 2.45× faster |
| integer operator.not equal | 1,024 elements, int64 | 465.7 | 190.4 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,233.3 | 913.1 | 2.45× faster |
| Arguments: full like array fill | 8 × 3, float64 | 564.2 | 230.6 | 2.45× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 306,027.5 | 125,095.6 | 2.45× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 305,975.8 | 125,066.4 | 2.45× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 3,466.0 | 1,416.7 | 2.45× faster |
| array | 3 elements | 227.4 | 92.9 | 2.45× faster |
| Arguments: bincount weights | 8 elements | 346.5 | 141.6 | 2.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,728.0 | 1,523.2 | 2.45× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,588.8 | 1,874.0 | 2.45× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,777.1 | 725.0 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,175.3 | 9,044.0 | 2.45× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.3 | 272.5 | 2.45× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,782.5 | 726.7 | 2.45× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 3,480.1 | 1,418.6 | 2.45× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 915.0 | 372.9 | 2.45× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,140.6 | 2,093.8 | 2.46× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,785.6 | 2,763.3 | 2.46× faster |
| minimum: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 507.1 | 206.5 | 2.46× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 924.8 | 376.5 | 2.46× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,562.3 | 95,037.1 | 2.46× faster |
| allclose | 128 × 128, strided float64, broadcast column | 53,024.4 | 21,567.3 | 2.46× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,383.7 | 1,783.0 | 2.46× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 401.4 | 163.2 | 2.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,559.6 | 1,447.4 | 2.46× faster |
| copy | 1,024 elements | 454.5 | 184.8 | 2.46× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 927.1 | 376.9 | 2.46× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 111,012.5 | 45,118.3 | 2.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,559.0 | 1,446.2 | 2.46× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.6 | 272.0 | 2.46× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,784.6 | 2,755.6 | 2.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,564.7 | 1,446.8 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 697.9 | 283.2 | 2.46× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 402.2 | 163.0 | 2.47× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,065.4 | 6,511.3 | 2.47× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,246.7 | 94,913.0 | 2.47× faster |
| integer floor divide | 3 elements, int64 | 261.0 | 105.8 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 738.0 | 299.0 | 2.47× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,105.9 | 1,663.2 | 2.47× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 9, float64 | 162,014.2 | 65,610.0 | 2.47× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,382.0 | 1,774.3 | 2.47× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 308,943.4 | 125,065.9 | 2.47× faster |
| fmax | 3 elements | 275.6 | 111.6 | 2.47× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 309,084.2 | 125,072.3 | 2.47× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,124.2 | 6,523.5 | 2.47× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 364,590.8 | 147,366.5 | 2.47× faster |
| fmin | 3 elements | 276.0 | 111.6 | 2.47× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 362,942.0 | 146,662.8 | 2.47× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 364,332.1 | 147,040.7 | 2.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,553.8 | 1,434.0 | 2.48× faster |
| arange: integer step float dtype | 10,000 elements | 3,546.8 | 1,430.2 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 586.9 | 236.7 | 2.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,562.8 | 1,436.5 | 2.48× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 363,822.1 | 146,634.0 | 2.48× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,088.5 | 1,647.6 | 2.48× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,431.3 | 576.8 | 2.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,562.2 | 1,435.3 | 2.48× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,673.3 | 13,554.0 | 2.48× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,589.7 | 1,444.9 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 504.8 | 203.1 | 2.49× faster |
| power | 3 elements | 279.5 | 112.4 | 2.49× faster |
| pow | 3 elements | 279.5 | 112.4 | 2.49× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,585.3 | 1,441.0 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 735.8 | 295.7 | 2.49× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 613.0 | 246.3 | 2.49× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,099.5 | 842.7 | 2.49× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,152.8 | 2,067.7 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 695.5 | 279.0 | 2.49× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,045.9 | 1,221.4 | 2.49× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,008.3 | 404.2 | 2.49× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,874.2 | 2,755.2 | 2.49× faster |
| around.decimals | 1,024 elements | 1,970.7 | 789.2 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 517.9 | 207.3 | 2.50× faster |
| Contour: assign row | 40 × 2, float64 | 170.8 | 68.3 | 2.50× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 132,602.5 | 52,999.2 | 2.50× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,413.9 | 565.0 | 2.50× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 95,502.5 | 38,139.2 | 2.50× faster |
| where(condition): 1d | 512 elements | 1,095.8 | 437.5 | 2.50× faster |
| round.decimals | 1,024 elements | 1,969.4 | 786.2 | 2.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 705.4 | 281.6 | 2.51× faster |
| transpose | 16 × 64 | 244.6 | 97.6 | 2.51× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 594.7 | 237.3 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 365.6 | 145.8 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 686.5 | 273.8 | 2.51× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,607.8 | 1,837.1 | 2.51× faster |
| degrees | 3 elements | 235.6 | 93.9 | 2.51× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,401.7 | 6,134.2 | 2.51× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 94,318,201.5 | 37,534,930.5 | 2.51× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,610.8 | 1,834.8 | 2.51× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,821.8 | 724.9 | 2.51× faster |
| empty like | 1,024 elements | 214.2 | 85.2 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 687.8 | 273.6 | 2.51× faster |
| copysign | 1,024 elements | 710.4 | 282.5 | 2.51× faster |
| rad2deg | 3 elements | 236.3 | 93.9 | 2.52× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 6,041.5 | 2,399.2 | 2.52× faster |
| Arguments: tobytes order | 8 × 3, float64 | 250.0 | 99.3 | 2.52× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 6,055.8 | 2,404.6 | 2.52× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 947.9 | 376.0 | 2.52× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,418.2 | 562.0 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 593.3 | 235.0 | 2.52× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,812.5 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.8 | 228.8 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 582.8 | 230.8 | 2.53× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,839.6 | 6,667.8 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 533.9 | 211.4 | 2.53× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,589.7 | 1,421.2 | 2.53× faster |
| Array protocol: pickle | 3 int64 elements | 2,791.5 | 1,105.1 | 2.53× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 895.5 | 354.5 | 2.53× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,958.5 | 2.53× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 106,889.0 | 42,277.7 | 2.53× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 106,944.3 | 42,278.0 | 2.53× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,048.2 | 6,738.0 | 2.53× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,593.6 | 1,418.6 | 2.53× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,050.4 | 6,726.4 | 2.53× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,834.4 | 723.6 | 2.53× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,836.2 | 724.3 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 711.1 | 280.4 | 2.54× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,595.5 | 1,417.3 | 2.54× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 593.4 | 233.9 | 2.54× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 254.8 | 100.4 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 628.1 | 247.5 | 2.54× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,791.5 | 2.54× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 946.0 | 372.5 | 2.54× faster |
| operator.divmod | 3 elements | 634.2 | 249.6 | 2.54× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,811.4 | 712.7 | 2.54× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,099.5 | 825.9 | 2.54× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,812.5 | 712.5 | 2.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 594.2 | 233.6 | 2.54× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 676.4 | 265.6 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 363.9 | 142.9 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 676.8 | 265.6 | 2.55× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 754.2 | 295.9 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 371.8 | 145.8 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.6 | 226.6 | 2.55× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 399.1 | 156.4 | 2.55× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,916.5 | 2.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 23,468.7 | 9,182.2 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 540.6 | 211.5 | 2.56× faster |
| radians | 3 elements | 236.2 | 92.4 | 2.56× faster |
| square | 3 elements | 241.5 | 94.4 | 2.56× faster |
| unravel index | 1,024 elements | 1,880.6 | 734.9 | 2.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 674.0 | 263.3 | 2.56× faster |
| deg2rad | 3 elements | 236.5 | 92.4 | 2.56× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 674.2 | 263.3 | 2.56× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,696.1 | 6,131.0 | 2.56× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 9,702.6 | 3,787.9 | 2.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 23,427.0 | 9,145.9 | 2.56× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,766.7 | 689.6 | 2.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 9,709.6 | 3,789.1 | 2.56× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 579.8 | 226.2 | 2.56× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 8,056.0 | 3,142.9 | 2.56× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 398,488.3 | 155,460.7 | 2.56× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 702.8 | 274.1 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 720.1 | 280.8 | 2.56× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 586.9 | 228.8 | 2.56× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 227,417.7 | 88,644.7 | 2.57× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 531.0 | 206.8 | 2.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 593.6 | 231.1 | 2.57× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,507.8 | 88,553.3 | 2.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 23,333.4 | 9,067.6 | 2.57× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 226,147.0 | 87,862.1 | 2.57× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,775.4 | 689.6 | 2.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 23,427.0 | 9,093.8 | 2.58× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,289.4 | 88,602.3 | 2.58× faster |
| count nonzero | 3 elements | 169.4 | 65.7 | 2.58× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 8,026.6 | 3,113.6 | 2.58× faster |
| bitwise not | 3 elements | 236.7 | 91.8 | 2.58× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 8,056.5 | 3,124.4 | 2.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,597.1 | 88,249.1 | 2.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,664.1 | 1,420.5 | 2.58× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 26,543,673.5 | 10,288,090.3 | 2.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 23,442.6 | 9,083.4 | 2.58× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 9,259.9 | 3,585.3 | 2.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 68,277.7 | 26,430.7 | 2.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,669.9 | 1,420.5 | 2.58× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 303,387.7 | 117,417.8 | 2.58× faster |
| arange: descending float | 10,000 elements | 3,599.8 | 1,393.0 | 2.58× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 576.4 | 223.0 | 2.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,084.1 | 1,193.4 | 2.58× faster |
| arange: fractional step | 10,000 elements | 3,600.3 | 1,392.9 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 701.3 | 271.3 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,416.4 | 4,416.4 | 2.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,662.8 | 1,416.7 | 2.59× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 303,346.8 | 117,321.4 | 2.59× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,184.2 | 88,221.0 | 2.59× faster |
| hypot | 3 elements | 265.4 | 102.6 | 2.59× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,487.5 | 575.0 | 2.59× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,353.0 | 117,251.6 | 2.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 68,166.7 | 26,347.3 | 2.59× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 68,139.0 | 26,333.3 | 2.59× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,139.0 | 26,333.3 | 2.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,657.1 | 1,412.8 | 2.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,659.0 | 1,413.5 | 2.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,291.7 | 26,375.0 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 703.1 | 271.5 | 2.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,166.6 | 26,319.3 | 2.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,673.1 | 1,417.9 | 2.59× faster |
| atleast 2d | 1,024 elements | 311.7 | 120.3 | 2.59× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,059.0 | 408.7 | 2.59× faster |
| atleast 2d | 3 elements | 312.3 | 120.5 | 2.59× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 68,361.0 | 26,375.0 | 2.59× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,374.7 | 117,033.4 | 2.59× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,836.3 | 708.3 | 2.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,347.3 | 26,361.3 | 2.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 68,319.7 | 26,347.3 | 2.59× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 787.2 | 303.5 | 2.59× faster |
| 2D vector component-wise division | pre-existing rows | 271.6 | 104.7 | 2.59× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 23,343.7 | 9,000.0 | 2.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 68,347.3 | 26,347.3 | 2.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 23,552.1 | 9,078.1 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 581.1 | 224.0 | 2.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 23,609.4 | 9,099.0 | 2.59× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,657.5 | 87,690.8 | 2.60× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,986.6 | 87,782.5 | 2.60× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 3, float64 | 952.1 | 366.5 | 2.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 23,421.9 | 9,010.4 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 582.2 | 224.0 | 2.60× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 68,389.0 | 26,305.7 | 2.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 23,385.5 | 8,994.7 | 2.60× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 8,007.5 | 3,079.5 | 2.60× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 580.8 | 223.3 | 2.60× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 9,129.0 | 3,509.9 | 2.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,389.0 | 26,291.7 | 2.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 9,383.0 | 3,605.1 | 2.60× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 23,343.8 | 8,968.8 | 2.60× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 9,232.1 | 3,545.7 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 575.5 | 221.0 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 684.1 | 262.7 | 2.60× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 9,335.3 | 3,583.3 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 683.8 | 262.4 | 2.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 68,277.7 | 26,194.7 | 2.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 68,319.3 | 26,208.3 | 2.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 348.1 | 133.5 | 2.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 23,312.5 | 8,942.7 | 2.61× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.9 | 487.5 | 2.61× faster |
| invert | 3 elements | 237.7 | 91.1 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 581.8 | 223.1 | 2.61× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 9,142.9 | 3,506.0 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 706.4 | 270.8 | 2.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 9,254.0 | 3,547.6 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 699.7 | 268.2 | 2.61× faster |
| Contour: isfinite all | 2,048 elements | 850.5 | 326.0 | 2.61× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 68,305.3 | 26,180.7 | 2.61× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 9,142.9 | 3,504.0 | 2.61× faster |
| bitwise invert | 3 elements | 236.9 | 90.8 | 2.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,486.0 | 26,236.3 | 2.61× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 23,406.2 | 8,963.5 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 579.8 | 222.0 | 2.61× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 68,305.7 | 26,153.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 531.1 | 203.3 | 2.61× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.9 | 220.1 | 2.61× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,305.7 | 26,139.0 | 2.61× faster |
| squared distance | 1,024 elements | 1,002.1 | 383.4 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,438.0 | 4,375.0 | 2.61× faster |
| integer divmod | 3 elements, int64 | 622.9 | 238.2 | 2.61× faster |
| Output reuse: sqrt | 8 × 3, float64 | 202.9 | 77.6 | 2.61× faster |
| rint | 3 elements | 239.0 | 91.4 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,351.2 | 3,573.4 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 708.0 | 270.5 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 23,406.2 | 8,942.6 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 68,541.7 | 26,180.3 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,000.0 | 3,437.5 | 2.62× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 583.5 | 222.8 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 68,486.0 | 26,152.7 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,337.3 | 3,565.5 | 2.62× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,615.5 | 998.5 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 581.5 | 222.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 581.8 | 222.1 | 2.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,250.0 | 26,041.6 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 744.8 | 284.2 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 532.9 | 203.3 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 9,329.4 | 3,559.5 | 2.62× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,492.8 | 7,435.3 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 23,500.0 | 8,963.5 | 2.62× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 68,347.3 | 26,069.3 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 9,307.6 | 3,549.6 | 2.62× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,647.0 | 628.0 | 2.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 68,527.7 | 26,125.0 | 2.62× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 10,355.1 | 3,947.5 | 2.62× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 23,390.6 | 8,916.6 | 2.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 23,432.4 | 8,932.3 | 2.62× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 702.1 | 267.6 | 2.62× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,605.3 | 992.7 | 2.62× faster |
| integer abs | 3 elements, int64 | 237.3 | 90.4 | 2.62× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 9,248.0 | 3,523.8 | 2.62× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 9,347.2 | 3,561.5 | 2.62× faster |
| integer absolute | 3 elements, int64 | 237.4 | 90.4 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.6 | 220.0 | 2.63× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.4 | 218.7 | 2.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 68,250.0 | 25,972.0 | 2.63× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,516.1 | 1,338.0 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,979.5 | 3,417.0 | 2.63× faster |
| squared length | 128 values, packed bool | 156.0 | 59.4 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.7 | 219.4 | 2.63× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,392,891.6 | 529,875.0 | 2.63× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,393,000.0 | 529,858.2 | 2.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,140.9 | 3,476.2 | 2.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 23,448.0 | 8,916.6 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 792.0 | 2.63× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.5 | 218.7 | 2.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,142.9 | 3,474.2 | 2.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 68,277.7 | 25,944.3 | 2.63× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 667,561.9 | 253,633.1 | 2.63× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 8,026.6 | 3,049.3 | 2.63× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,134.9 | 3,470.2 | 2.63× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 477.5 | 181.3 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,096.8 | 1,175.1 | 2.64× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 9,291.7 | 3,525.8 | 2.64× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,277.7 | 25,902.6 | 2.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,373.0 | 3,555.5 | 2.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 23,500.0 | 8,911.5 | 2.64× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 9,255.9 | 3,510.0 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 916.5 | 2.64× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 9,373.0 | 3,553.6 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 580.6 | 220.1 | 2.64× faster |
| linalg.norm | 1,024 elements | 818.3 | 310.2 | 2.64× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 8,056.8 | 3,053.0 | 2.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 23,531.2 | 8,916.6 | 2.64× faster |
| sign | 1,024 elements | 984.0 | 372.8 | 2.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,658.4 | 5,929.2 | 2.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,679.2 | 5,935.4 | 2.64× faster |
| Arguments: diag offset | 512 × 3, float64 | 583.4 | 220.8 | 2.64× faster |
| logical and | 3 elements | 270.0 | 102.2 | 2.64× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,227.8 | 1,978.2 | 2.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 23,526.1 | 8,901.0 | 2.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,101.1 | 794.9 | 2.64× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,231.5 | 6,896.7 | 2.64× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 68,333.3 | 25,847.3 | 2.64× faster |
| Arguments: full like dtype | 512 × 3, int64 | 991.7 | 375.0 | 2.64× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 23,354.1 | 8,822.9 | 2.65× faster |
| isscalar | 1,024 elements | 470.7 | 177.8 | 2.65× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,319.3 | 25,805.3 | 2.65× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 23,208.4 | 8,765.6 | 2.65× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 8,026.5 | 3,030.3 | 2.65× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,377.0 | 3,537.7 | 2.65× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 709.0 | 267.4 | 2.65× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 282,302.6 | 106,443.8 | 2.65× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 23,213.5 | 8,744.7 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,396.0 | 4,292.0 | 2.66× faster |
| result type | 1,024 elements | 134.3 | 50.5 | 2.66× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,200,908.4 | 828,100.0 | 2.66× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,864.9 | 1,077.9 | 2.66× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,366.0 | 2,395.2 | 2.66× faster |
| bincount | 3 elements | 243.6 | 91.7 | 2.66× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,202,683.2 | 828,716.8 | 2.66× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 807.8 | 303.9 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,083.5 | 1,159.8 | 2.66× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,927.1 | 5,989.6 | 2.66× faster |
| result type | 3 elements | 134.4 | 50.5 | 2.66× faster |
| integer operator.power | 1,024 elements, int64 | 1,832.9 | 688.6 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.4 | 233.4 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 727.2 | 273.1 | 2.66× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 23,208.4 | 8,713.6 | 2.66× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 283,587.5 | 106,470.6 | 2.66× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 23,182.4 | 8,703.1 | 2.66× faster |
| isscalar | 3 elements | 472.6 | 177.4 | 2.66× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 23,229.1 | 8,718.8 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.9 | 233.7 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,437.5 | 4,291.0 | 2.67× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,456.3 | 3,547.6 | 2.67× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,927.8 | 106,451.4 | 2.67× faster |
| integer negative | 3 elements, int64 | 236.3 | 88.5 | 2.67× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 3, float64 | 978.3 | 366.5 | 2.67× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 9,472.2 | 3,547.6 | 2.67× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,407.4 | 106,488.6 | 2.67× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,853.3 | 693.7 | 2.67× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 255.2 | 95.5 | 2.67× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 479.0 | 179.2 | 2.67× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,838.3 | 1,061.7 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 597.2 | 223.3 | 2.67× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,475.7 | 1,673.6 | 2.67× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,456.4 | 3,535.7 | 2.67× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,462.3 | 3,537.7 | 2.67× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,047.9 | 391.7 | 2.68× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 252.9 | 94.5 | 2.68× faster |
| searchsorted | 1,024 elements | 8,122.2 | 3,033.2 | 2.68× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 23,208.3 | 8,666.8 | 2.68× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 400.4 | 149.5 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,729.5 | 4,375.0 | 2.68× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,450.2 | 6,134.3 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.8 | 236.7 | 2.68× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 9, float64 | 476.2 | 177.5 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 792.0 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 750.8 | 279.8 | 2.68× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 471.9 | 175.8 | 2.68× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 629.1 | 234.4 | 2.68× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 481.0 | 179.2 | 2.68× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,918.5 | 4,438.3 | 2.69× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 995,508.4 | 370,283.2 | 2.69× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,918.6 | 4,432.7 | 2.69× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,472.2 | 1,663.2 | 2.69× faster |
| Arguments: diag offset | 8 × 3, float64 | 574.8 | 213.6 | 2.69× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 2, float64 | 478.8 | 177.9 | 2.69× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,865.0 | 1,064.2 | 2.69× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 9,428.6 | 3,500.0 | 2.69× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 478.3 | 177.5 | 2.69× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 9,440.5 | 3,502.0 | 2.70× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 543.4 | 201.6 | 2.70× faster |
| maximum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 474.4 | 175.8 | 2.70× faster |
| ix | 1,024 elements | 1,277.7 | 473.6 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 631.5 | 234.0 | 2.70× faster |
| sign | 3 elements | 241.9 | 89.6 | 2.70× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 8,037.9 | 2,977.3 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 737.0 | 272.9 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,709.0 | 4,334.0 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 752.1 | 278.3 | 2.70× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 3, float64 | 475.2 | 175.8 | 2.70× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,874.4 | 693.5 | 2.70× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 245.0 | 90.6 | 2.70× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,660.1 | 983.9 | 2.70× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,115.8 | 412.7 | 2.70× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 476.0 | 176.0 | 2.70× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 475.6 | 175.8 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,729.4 | 4,333.4 | 2.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 599.6 | 221.5 | 2.71× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,258.7 | 1,942.7 | 2.71× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 479.0 | 176.9 | 2.71× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,253.0 | 34,805.8 | 2.71× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,246.5 | 1,935.8 | 2.71× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 3, float64 | 478.3 | 176.5 | 2.71× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 142,963.3 | 52,738.3 | 2.71× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 3, float64 | 479.0 | 176.7 | 2.71× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 664.8 | 245.2 | 2.71× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 8, float64 | 476.2 | 175.6 | 2.71× faster |
| maximum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 476.9 | 175.8 | 2.71× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,162.2 | 34,718.6 | 2.71× faster |
| Output reuse: square | 8 × 3, float64 | 208.3 | 76.8 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,709.0 | 3,209.0 | 2.71× faster |
| minimum: paired column views, shared, allocate | 512 rows, parent width 4, float64 | 480.2 | 176.9 | 2.71× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,669.6 | 983.2 | 2.72× faster |
| minimum: paired column views, reversed, allocate | 512 rows, parent width 2, float64 | 479.8 | 176.7 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 632.7 | 232.9 | 2.72× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 715.0 | 263.1 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 631.2 | 232.3 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 634.1 | 233.2 | 2.72× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,765.2 | 2,856.1 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,666.5 | 3,187.5 | 2.72× faster |
| maximum: paired column views, shared, allocate | 512 rows, parent width 5, float64 | 477.1 | 175.4 | 2.72× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 632.2 | 232.4 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.7 | 214.2 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,841.9 | 676.7 | 2.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,642.7 | 603.5 | 2.72× faster |
| minimum: paired column views, mixed, allocate | 512 rows, parent width 2, float64 | 477.5 | 175.4 | 2.72× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,793.1 | 658.6 | 2.72× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,885.2 | 8,405.8 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 591.8 | 217.1 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,837.0 | 673.7 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,105.6 | 1,138.7 | 2.73× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,794.6 | 657.9 | 2.73× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,750.0 | 2,840.9 | 2.73× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 269,619.2 | 98,813.3 | 2.73× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.1 | 210.3 | 2.73× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,700.0 | 2,087.5 | 2.73× faster |
| diag | 32 elements | 913.2 | 334.3 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,625.2 | 594.7 | 2.73× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 598.3 | 218.7 | 2.74× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 595.7 | 217.8 | 2.74× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,875.6 | 8,359.6 | 2.74× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.4 | 232.1 | 2.74× faster |
| Output reuse: mean | 512 × 3, float64 | 5,219.2 | 1,906.0 | 2.74× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 638.3 | 233.1 | 2.74× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,928.1 | 2,893.9 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.2 | 231.9 | 2.74× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 5,582.5 | 2,034.2 | 2.74× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 270,040.8 | 98,369.2 | 2.75× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,067.1 | 1,116.6 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,791.0 | 4,292.0 | 2.75× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,131.7 | 411.9 | 2.75× faster |
| fabs | 3 elements | 240.2 | 87.4 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.2 | 231.4 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 603.7 | 219.4 | 2.75× faster |
| flip | 1,024 elements | 266.6 | 96.9 | 2.75× faster |
| trunc | 3 elements | 241.9 | 87.8 | 2.75× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 2,927.5 | 1,062.5 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.1 | 230.5 | 2.76× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 725.8 | 263.4 | 2.76× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,579.7 | 934.9 | 2.76× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 401.7 | 145.5 | 2.76× faster |
| vstack | 1,024 elements | 1,498.1 | 542.7 | 2.76× faster |
| arange | 3 elements | 266.7 | 96.6 | 2.76× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,727.4 | 987.6 | 2.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 605.3 | 219.1 | 2.76× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 37,182.3 | 13,455.4 | 2.76× faster |
| Output reuse: floor | 8 × 3, float64 | 208.4 | 75.4 | 2.76× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 37,191.5 | 13,456.5 | 2.76× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,988.6 | 2,890.1 | 2.76× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.9 | 207.5 | 2.77× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,716.3 | 1,342.6 | 2.77× faster |
| Output reuse: fmin: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,015.2 | 366.5 | 2.77× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,730.3 | 985.4 | 2.77× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 238.9 | 86.2 | 2.77× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,591.4 | 934.9 | 2.77× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 463,950.0 | 167,325.0 | 2.77× faster |
| Output reuse: fmax: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,016.0 | 366.2 | 2.77× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,856.6 | 3,192.4 | 2.77× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,904.5 | 1,405.2 | 2.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,855.2 | 667.0 | 2.78× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.1 | 208.7 | 2.78× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.1 | 208.7 | 2.78× faster |
| flip | 3 elements | 271.7 | 97.5 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 643.4 | 230.8 | 2.79× faster |
| fmin.different | 3 elements | 257.2 | 92.2 | 2.79× faster |
| column stack | 3 elements | 1,090.9 | 390.9 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,018.6 | 723.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.0 | 4,834.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,500.0 | 4,834.0 | 2.79× faster |
| diagonal | 32 × 32 | 400.3 | 143.3 | 2.79× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.4 | 207.7 | 2.79× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 464,166.8 | 165,966.6 | 2.80× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,550.0 | 554.2 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,961.9 | 701.0 | 2.80× faster |
| diagonal | 1 × 3 | 400.6 | 143.1 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.4 | 208.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.0 | 208.2 | 2.80× faster |
| nonzero | 3 elements | 344.9 | 123.1 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 584.1 | 208.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,493.8 | 887.9 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.0 | 887.7 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,493.5 | 886.7 | 2.81× faster |
| Arguments: reshape copy | 8 × 3, float64 | 687.3 | 244.4 | 2.81× faster |
| sqrt | 3 elements | 234.0 | 83.2 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 730.5 | 259.6 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,494.8 | 886.2 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.4 | 886.4 | 2.82× faster |
| ix | 3 elements | 1,281.0 | 454.3 | 2.82× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 607.2 | 215.1 | 2.82× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 669.8 | 237.0 | 2.83× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,150.9 | 81,044.8 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 743.2 | 262.7 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 714.8 | 252.6 | 2.83× faster |
| in-place power | 1,024 elements | 708.0 | 250.1 | 2.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 3,708.1 | 2.83× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,152.4 | 80,904.9 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.9 | 222.3 | 2.83× faster |
| integer power | 1,024 elements, int64 | 1,821.2 | 642.8 | 2.83× faster |
| integer operator.remainder | 3 elements, int64 | 273.0 | 96.4 | 2.83× faster |
| Contour: multiply row | 31 × 3, float64 | 702.7 | 247.9 | 2.83× faster |
| Output reuse: abs | 8 × 3, float64 | 210.5 | 74.3 | 2.83× faster |
| in-place multiply | 1,024 elements | 709.0 | 250.1 | 2.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 702.8 | 247.7 | 2.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,520.6 | 3,708.0 | 2.84× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 5, float64 | 118,165.0 | 41,640.8 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,125.0 | 4,625.1 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 720.7 | 253.9 | 2.84× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 594.8 | 209.5 | 2.84× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,090.8 | 384.2 | 2.84× faster |
| Output reuse: rint | 8 × 3, float64 | 202.6 | 71.4 | 2.84× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 703.9 | 247.9 | 2.84× faster |
| Arguments: tobytes order | 512 × 3, float64 | 887.5 | 312.5 | 2.84× faster |
| round.decimals | 3 elements | 1,449.0 | 510.0 | 2.84× faster |
| 3D vector absolute value | pre-existing rows | 243.5 | 85.7 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,146.0 | 4,625.0 | 2.84× faster |
| Output reuse: ceil | 8 × 3, float64 | 209.4 | 73.6 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,080.6 | 731.7 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 235.8 | 82.9 | 2.84× faster |
| Arguments: sort axis | 8 × 3, float64 | 791.4 | 278.1 | 2.85× faster |
| integer pow | 1,024 elements, int64 | 1,821.1 | 639.9 | 2.85× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 591.5 | 207.7 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.2 | 220.9 | 2.85× faster |
| absolute | 3 elements | 243.9 | 85.6 | 2.85× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,756.9 | 1,318.5 | 2.85× faster |
| Contour: column slice add | 40 × 2, float64 | 572.5 | 200.8 | 2.85× faster |
| abs | 3 elements | 244.6 | 85.7 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 757.6 | 265.6 | 2.85× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 594.6 | 208.2 | 2.86× faster |
| Output reuse: negative | 8 × 3, float64 | 211.3 | 74.0 | 2.86× faster |
| Output reuse: right shift | 512 × 3, int64 | 591.9 | 207.2 | 2.86× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,746.0 | 1,310.0 | 2.86× faster |
| squeeze | 1 × 3 | 197.9 | 69.2 | 2.86× faster |
| Output reuse: left shift | 512 × 3, int64 | 593.8 | 207.4 | 2.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.6 | 85.7 | 2.87× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 877.1 | 305.8 | 2.87× faster |
| around.decimals | 3 elements | 1,434.7 | 500.2 | 2.87× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,745.9 | 3,744.9 | 2.87× faster |
| Output reuse: concatenate | 8 × 3, float64 | 535.2 | 186.5 | 2.87× faster |
| 2D vector absolute value | pre-existing rows | 245.4 | 85.5 | 2.87× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 74,555.0 | 25,955.0 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 721.4 | 251.0 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 435.1 | 151.4 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 718.8 | 250.0 | 2.87× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,614.4 | 6,816.9 | 2.88× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,617.1 | 6,815.6 | 2.88× faster |
| operator.floordiv | 3 elements | 279.6 | 97.1 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,770.8 | 962.2 | 2.88× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,102.6 | 3,507.7 | 2.88× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,109.0 | 385.0 | 2.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,728.8 | 947.3 | 2.88× faster |
| Contour: multiply row | 32 × 3, float64 | 710.2 | 246.5 | 2.88× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,105.9 | 3,506.1 | 2.88× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 743.3 | 257.2 | 2.89× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 604.5 | 209.0 | 2.89× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,034.4 | 357.5 | 2.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 690.9 | 238.8 | 2.89× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,176.9 | 406.7 | 2.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,975.6 | 682.6 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.3 | 235.4 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.8 | 235.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,291.5 | 791.0 | 2.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,145.5 | 3,499.9 | 2.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,208.5 | 3,520.5 | 2.90× faster |
| bool | scalar 1,024 | 162.8 | 56.1 | 2.90× faster |
| Arguments: eye dtype | 8 × 3, int64 | 728.6 | 251.0 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 692.4 | 238.4 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 725.3 | 249.7 | 2.90× faster |
| negative | 3 elements | 241.6 | 83.2 | 2.91× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,041.4 | 358.3 | 2.91× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,131.0 | 388.5 | 2.91× faster |
| bool | scalar 3 | 163.2 | 56.0 | 2.91× faster |
| 3D vector component-wise division | pre-existing rows | 273.3 | 93.7 | 2.92× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 361,066.6 | 123,716.8 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,449.4 | 1,181.0 | 2.92× faster |
| Array method: astype | 1,024 elements | 661.1 | 226.1 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 762.4 | 260.4 | 2.93× faster |
| Array method: sum | 1,024 elements | 576.7 | 196.9 | 2.93× faster |
| column stack | 1,024 elements | 1,887.0 | 643.8 | 2.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,042.0 | 3,083.0 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,296.4 | 782.9 | 2.93× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,598.3 | 885.1 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.6 | 885.4 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.0 | 885.1 | 2.94× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,579.4 | 2,918.8 | 2.94× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,914.1 | 1,331.6 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,601.1 | 884.4 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,602.2 | 884.8 | 2.94× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,635.9 | 2,933.3 | 2.94× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,782.2 | 605.3 | 2.94× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,634.3 | 2,931.9 | 2.94× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 742.5 | 252.1 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| random.uniform | 1,024 elements | 5,084.5 | 1,725.3 | 2.95× faster |
| logical not | 3 elements | 240.7 | 81.6 | 2.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 961.3 | 2.95× faster |
| Output reuse: maximum | 512 × 3, float64 | 918.1 | 311.4 | 2.95× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,625.7 | 2,924.8 | 2.95× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,020.0 | 684.2 | 2.95× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,051.3 | 2,725.8 | 2.95× faster |
| Output reuse: minimum | 512 × 3, float64 | 918.3 | 310.8 | 2.95× faster |
| fliplr | 1,024 elements | 234.3 | 79.3 | 2.96× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.3 | 230.1 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 731.6 | 247.4 | 2.96× faster |
| Output reuse: positive | 8 × 3, float64 | 214.5 | 72.5 | 2.96× faster |
| Output reuse: clip | 512 × 3, float64 | 2,167.5 | 732.5 | 2.96× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,000.0 | 3,041.0 | 2.96× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,629.4 | 888.2 | 2.96× faster |
| logical and: int64 / float scalar | 576 elements | 1,024.2 | 345.8 | 2.96× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,122.1 | 715.1 | 2.97× faster |
| Arguments: interp boundaries | 8 elements | 940.8 | 317.0 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 690.1 | 232.4 | 2.97× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.9 | 230.0 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 688.6 | 231.8 | 2.97× faster |
| logical and: int64 / float scalar first | 576 elements | 1,027.8 | 345.8 | 2.97× faster |
| fliplr | 3 elements | 235.0 | 79.1 | 2.97× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,149.4 | 386.5 | 2.97× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,381,641.6 | 464,200.0 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,286.0 | 767.9 | 2.98× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 5,061.1 | 1,700.1 | 2.98× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 683.8 | 229.7 | 2.98× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,382,783.4 | 464,158.4 | 2.98× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,019.4 | 1,684.4 | 2.98× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,310.3 | 1,109.8 | 2.98× faster |
| integer positive | 3 elements, int64 | 239.0 | 80.1 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 683.1 | 228.8 | 2.99× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,787.3 | 598.7 | 2.99× faster |
| Output reuse: vecdot | 8 × 3, float64 | 538.2 | 180.2 | 2.99× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,063.1 | 355.6 | 2.99× faster |
| Output reuse: maximum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 1,065.0 | 356.2 | 2.99× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 624.9 | 209.0 | 2.99× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,644.0 | 883.8 | 2.99× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.9 | 3.00× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,669.6 | 891.1 | 3.00× faster |
| arange: float dtype | 576 elements | 474.7 | 158.4 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 695.5 | 232.1 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,785,550.0 | 929,225.0 | 3.00× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,785,975.0 | 929,233.4 | 3.00× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 2, float64 | 1,068.8 | 356.5 | 3.00× faster |
| Output reuse: minimum: paired column views, reversed, left | 512 rows, parent width 3, float64 | 1,067.9 | 356.0 | 3.00× faster |
| in-place true divide | 1,024 elements | 750.1 | 250.1 | 3.00× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,684.2 | 894.7 | 3.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.1 | 249.9 | 3.00× faster |
| Output reuse: sign | 8 × 3, float64 | 217.6 | 72.4 | 3.01× faster |
| positive | 3 elements | 240.7 | 80.1 | 3.01× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 619.8 | 206.1 | 3.01× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.4 | 230.1 | 3.01× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 626.2 | 208.0 | 3.01× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,666.5 | 2,875.0 | 3.01× faster |
| broadcast arrays | 1,024 elements | 748.6 | 248.3 | 3.01× faster |
| dot | 1,024 elements | 508.0 | 168.5 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 693.4 | 229.8 | 3.02× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 5,027.4 | 1,665.4 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.5 | 228.8 | 3.03× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,209.5 | 729.8 | 3.03× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,270.6 | 749.9 | 3.03× faster |
| determinant | 32 × 32 | 4,851.8 | 1,600.0 | 3.03× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,769.7 | 582.7 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,479.5 | 4,437.5 | 3.04× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 465.3 | 153.0 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,562.0 | 4,458.5 | 3.04× faster |
| broadcast arrays | 3 elements | 760.2 | 249.9 | 3.04× faster |
| integer operator.negative | 3 elements, int64 | 249.7 | 82.1 | 3.04× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 465.8 | 153.0 | 3.04× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,361.4 | 1,432.0 | 3.05× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 611.1 | 200.6 | 3.05× faster |
| linalg.det | 32 × 32 | 4,872.7 | 1,599.5 | 3.05× faster |
| diff | 1,024 elements | 1,330.8 | 436.6 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,416.0 | 792.0 | 3.05× faster |
| Output reuse: logical not | 8 × 3, float64 | 214.6 | 70.3 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.6 | 916.2 | 3.06× faster |
| Arguments: searchsorted right | 512 elements | 675.0 | 220.8 | 3.06× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,666.4 | 2,833.5 | 3.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.8 | 915.7 | 3.06× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,035.6 | 1,644.2 | 3.06× faster |
| integer operator.invert | 3 elements, int64 | 251.2 | 82.0 | 3.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,967.3 | 642.3 | 3.06× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,804.4 | 4,833.0 | 3.06× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 5,588.3 | 1,823.3 | 3.06× faster |
| diag | 3 elements | 658.1 | 214.7 | 3.07× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 734.1 | 239.2 | 3.07× faster |
| logical xor | 3 elements | 265.6 | 86.5 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,207.7 | 718.8 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,206.7 | 718.4 | 3.07× faster |
| matmul | 1,024 elements | 677.9 | 220.3 | 3.08× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.5 | 320.8 | 3.08× faster |
| floor | 3 elements | 239.7 | 77.8 | 3.08× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 308.3 | 3.08× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,876.6 | 3,196.2 | 3.09× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,542.0 | 1,792.0 | 3.09× faster |
| true divide | 3 elements | 258.3 | 83.5 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,208.5 | 4,270.5 | 3.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 46,739.8 | 15,092.3 | 3.10× faster |
| hypot | 1,024 elements | 2,282.6 | 736.8 | 3.10× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,631.6 | 849.4 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,584.0 | 1,479.0 | 3.10× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,635.2 | 850.1 | 3.10× faster |
| add | 3 elements | 264.1 | 85.2 | 3.10× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 22,049.5 | 7,111.4 | 3.10× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 1,478.1 | 476.6 | 3.10× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 46,826.5 | 15,089.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,125.0 | 4,229.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 792.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 791.0 | 3.11× faster |
| subtract | 3 elements | 263.0 | 84.6 | 3.11× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,841.9 | 5,419.2 | 3.11× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,122.4 | 682.8 | 3.11× faster |
| divide | 3 elements | 258.7 | 83.2 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.0 | 749.9 | 3.11× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 2,654.2 | 853.1 | 3.11× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,838.6 | 5,405.6 | 3.12× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,274.8 | 1,050.2 | 3.12× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 42,833.3 | 13,722.3 | 3.12× faster |
| Contour: multiply row | 36 × 2, float64 | 701.0 | 224.6 | 3.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 753.3 | 241.2 | 3.12× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,215.2 | 7,104.1 | 3.13× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 2,660.8 | 850.9 | 3.13× faster |
| multiply | 3 elements | 263.7 | 84.3 | 3.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 226.9 | 72.4 | 3.13× faster |
| Output reuse: invert | 8 × 3, int64 | 204.5 | 65.2 | 3.14× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,775.2 | 566.0 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,208.0 | 4,208.0 | 3.14× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,769.7 | 563.6 | 3.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 730.8 | 232.4 | 3.14× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,904.2 | 923.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,249.9 | 4,209.0 | 3.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 356.5 | 113.2 | 3.15× faster |
| frombuffer.offset | 3 elements | 330.6 | 105.0 | 3.15× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,392.1 | 1,710.1 | 3.15× faster |
| logical or | 3 elements | 268.2 | 85.0 | 3.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,500.0 | 792.0 | 3.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 792.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 792.0 | 3.16× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,101.8 | 2,249.6 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 732.1 | 231.8 | 3.16× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,932.0 | 1,874.9 | 3.16× faster |
| ceil | 3 elements | 239.9 | 75.8 | 3.16× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,541.0 | 1,750.0 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 330.2 | 104.3 | 3.17× faster |
| Output reuse: amax | 512 × 3, float64 | 6,589.6 | 2,080.8 | 3.17× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,819.3 | 6,888.6 | 3.17× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 10,879.6 | 3,433.6 | 3.17× faster |
| integer operator.absolute | 3 elements, int64 | 253.0 | 79.8 | 3.17× faster |
| Contour: multiply row | 40 × 2, float64 | 719.8 | 227.1 | 3.17× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,608.3 | 1,137.5 | 3.17× faster |
| distance | 1,024 elements | 1,312.4 | 413.4 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,499.9 | 1,417.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,854.5 | 4,041.5 | 3.18× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 279,558.4 | 87,883.4 | 3.18× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,130.1 | 1,925.4 | 3.18× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,818.7 | 570.8 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 735.7 | 230.8 | 3.19× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,400.0 | 2,320.8 | 3.19× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,815.0 | 569.2 | 3.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,437.0 | 3,583.0 | 3.19× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,776.5 | 556.4 | 3.19× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,481.5 | 1,403.3 | 3.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,547.5 | 797.5 | 3.19× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,547.7 | 797.5 | 3.19× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,493.3 | 780.4 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,916.5 | 4,041.5 | 3.20× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,819.8 | 569.4 | 3.20× faster |
| random.rand | 3 elements | 360.9 | 112.9 | 3.20× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,810.6 | 879.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.9 | 208.5 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,315.6 | 723.0 | 3.20× faster |
| Arguments: ones like shape | 512 × 3, float64 | 987.5 | 308.3 | 3.20× faster |
| eye | 32 × 32 | 996.5 | 310.9 | 3.20× faster |
| in-place add | 1,024 elements | 666.9 | 208.0 | 3.21× faster |
| in-place subtract | 1,024 elements | 666.9 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 666.9 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.1 | 208.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.1 | 208.0 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,549.2 | 794.9 | 3.21× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,553.9 | 796.1 | 3.21× faster |
| inner | 1,024 elements | 616.2 | 192.0 | 3.21× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,437.5 | 3,562.5 | 3.21× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,859.7 | 3,382.2 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,833.3 | 570.8 | 3.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,374.9 | 3,541.5 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,555.3 | 795.3 | 3.21× faster |
| Arguments: argsort axis | 8 × 3, float64 | 903.3 | 281.0 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,015.0 | 2,804.4 | 3.21× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,729.2 | 537.5 | 3.22× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 11,048.8 | 3,433.1 | 3.22× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 173,283.4 | 53,833.2 | 3.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,064.6 | 33,562.1 | 3.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,143.8 | 33,583.9 | 3.22× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 750.1 | 3.22× faster |
| Arguments: unique equal nan | 512 elements | 7,512.5 | 2,331.3 | 3.22× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 852,750.0 | 264,600.0 | 3.22× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 853,533.4 | 264,783.4 | 3.22× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 43,305.7 | 13,430.3 | 3.22× faster |
| integer pow | 3 elements, int64 | 261.2 | 81.0 | 3.22× faster |
| floor divide | 3 elements | 275.1 | 85.3 | 3.23× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,213.5 | 1,305.6 | 3.23× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 24,671.9 | 7,643.3 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,057.1 | 2,805.7 | 3.23× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,283.0 | 1,326.4 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.0 | 916.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 916.0 | 3.23× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,290.0 | 1,328.1 | 3.23× faster |
| integer power | 3 elements, int64 | 261.5 | 80.9 | 3.23× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,933.0 | 3,384.0 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,680.8 | 829.8 | 3.23× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 607.5 | 188.0 | 3.23× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,681.3 | 829.7 | 3.23× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,681.6 | 829.1 | 3.23× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,681.3 | 828.9 | 3.23× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,721.7 | 7,641.2 | 3.24× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 95,730.0 | 29,588.3 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,098.2 | 33,406.4 | 3.24× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 21,346.6 | 6,594.2 | 3.24× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,466.7 | 1,070.8 | 3.24× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,683.3 | 828.8 | 3.24× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,300.3 | 1,328.1 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,064.7 | 33,356.9 | 3.24× faster |
| Output reuse: fmin | 8 × 3, float64 | 356.4 | 109.9 | 3.24× faster |
| sort | 3 elements, non-monotonic | 531.0 | 163.7 | 3.24× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,284.7 | 1,319.4 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 743.2 | 228.8 | 3.25× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,719,666.8 | 529,383.4 | 3.25× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,719,750.0 | 529,358.2 | 3.25× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,329.7 | 6,562.4 | 3.25× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 602.0 | 185.1 | 3.25× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 962.5 | 295.9 | 3.25× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,500.0 | 1,995.9 | 3.26× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 541.0 | 166.0 | 3.26× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,380.4 | 6,558.8 | 3.26× faster |
| array | 1,024 elements | 20,066.9 | 6,153.4 | 3.26× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,362.0 | 1,644.0 | 3.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,417.0 | 3,500.0 | 3.26× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,585.8 | 1,098.9 | 3.26× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 21,507.0 | 6,583.9 | 3.27× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,966.5 | 907.8 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,714.7 | 830.7 | 3.27× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 308,433.2 | 94,383.2 | 3.27× faster |
| integer add | 3 elements, int64 | 261.8 | 80.1 | 3.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,682.1 | 819.7 | 3.27× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 308,691.8 | 94,300.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 916.0 | 3.28× faster |
| Contour: multiply row | 47 × 2, float64 | 748.1 | 228.3 | 3.28× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,819.3 | 6,653.0 | 3.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,715.5 | 827.8 | 3.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,729.1 | 527.1 | 3.28× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,941.6 | 1,807.6 | 3.29× faster |
| stack | 1,024 elements | 1,559.8 | 474.4 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 13,991.2 | 4,252.3 | 3.29× faster |
| 2D vector unary plus | pre-existing rows | 250.8 | 76.0 | 3.30× faster |
| hstack | 1,024 elements | 1,153.4 | 349.6 | 3.30× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,234.4 | 1,283.0 | 3.30× faster |
| Arguments: ones dtype | 512 × 3, int64 | 866.7 | 262.5 | 3.30× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,333.3 | 3,430.5 | 3.30× faster |
| cumprod | 1,024 elements | 4,522.8 | 1,368.7 | 3.30× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,114.6 | 1,244.8 | 3.31× faster |
| integer less | 3 elements, int64 | 262.8 | 79.5 | 3.31× faster |
| 3D vector unary plus | pre-existing rows | 252.3 | 76.3 | 3.31× faster |
| logical and | 1,024 elements | 1,064.2 | 321.6 | 3.31× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 395.2 | 119.1 | 3.32× faster |
| integer operator.positive | 3 elements, int64 | 253.2 | 76.3 | 3.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,851.0 | 1,760.0 | 3.32× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,514.5 | 81,035.1 | 3.33× faster |
| integer not equal | 3 elements, int64 | 262.7 | 79.0 | 3.33× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,791.5 | 3,541.5 | 3.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 594.1 | 178.4 | 3.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,549.5 | 80,915.3 | 3.33× faster |
| Contour: multiply row | 48 × 2, float64 | 752.5 | 225.8 | 3.33× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,119.8 | 1,236.1 | 3.33× faster |
| integer equal | 3 elements, int64 | 264.3 | 79.3 | 3.33× faster |
| count nonzero | 1,024 elements | 513.9 | 154.1 | 3.34× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,099.0 | 10,220.5 | 3.34× faster |
| Array method: prod | 3 elements | 449.3 | 134.6 | 3.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,833.0 | 3,542.1 | 3.34× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,058.3 | 316.7 | 3.34× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 16,519.0 | 4,943.2 | 3.34× faster |
| integer less equal | 3 elements, int64 | 265.0 | 79.3 | 3.34× faster |
| squared length | 1,024 elements | 530.7 | 158.8 | 3.34× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 16,526.5 | 4,939.4 | 3.35× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,545.2 | 461.8 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,209.0 | 958.9 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 958.0 | 3.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,139.8 | 936.9 | 3.35× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,245.5 | 968.2 | 3.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,140.8 | 936.8 | 3.35× faster |
| integer greater | 3 elements, int64 | 263.3 | 78.5 | 3.35× faster |
| Output reuse: round | 512 × 3, float64 | 755.0 | 225.0 | 3.36× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,577.1 | 469.8 | 3.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,750.0 | 3,500.0 | 3.36× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 695.3 | 207.0 | 3.36× faster |
| integer greater equal | 3 elements, int64 | 264.8 | 78.9 | 3.36× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,774.2 | 528.2 | 3.36× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 173,983.2 | 51,800.0 | 3.36× faster |
| bitwise and | 3 elements | 264.7 | 78.8 | 3.36× faster |
| positive | 1,024 elements | 636.2 | 189.4 | 3.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,884.5 | 1,751.5 | 3.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,908.6 | 1,758.1 | 3.36× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,008.3 | 300.0 | 3.36× faster |
| Array method: max | 3 elements | 380.5 | 113.2 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 917.0 | 3.36× faster |
| bitwise or | 3 elements | 264.6 | 78.6 | 3.37× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,847.5 | 1,737.2 | 3.37× faster |
| bitwise xor | 3 elements | 264.6 | 78.6 | 3.37× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,484.9 | 1,330.5 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,229.5 | 958.0 | 3.37× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 16,715.9 | 4,958.4 | 3.37× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 16,704.5 | 4,954.5 | 3.37× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,458.3 | 432.5 | 3.37× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 16,697.0 | 4,950.7 | 3.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 362,764.7 | 107,547.6 | 3.37× faster |
| 3D vector negation | pre-existing rows | 252.6 | 74.9 | 3.37× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 391.0 | 115.9 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,812.5 | 3,500.0 | 3.37× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 402.2 | 119.1 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,956.1 | 579.3 | 3.38× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 362,870.3 | 107,433.9 | 3.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,395.1 | 413.0 | 3.38× faster |
| integer multiply | 3 elements, int64 | 262.6 | 77.7 | 3.38× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 57,500.0 | 17,008.4 | 3.38× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 16,712.1 | 4,943.2 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,859.7 | 2,620.4 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,861.8 | 2,620.8 | 3.38× faster |
| Output reuse: divide | 8 × 3, float64 | 345.5 | 102.1 | 3.38× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,764.7 | 521.4 | 3.38× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 967.2 | 285.6 | 3.39× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,309.6 | 8,654.4 | 3.39× faster |
| less | 3 elements | 270.6 | 79.9 | 3.39× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,327.1 | 8,654.4 | 3.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,397.2 | 412.2 | 3.39× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,536.5 | 453.1 | 3.39× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,130.1 | 333.0 | 3.39× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,408,550.0 | 414,991.8 | 3.39× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,407,200.0 | 414,558.2 | 3.39× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,896.0 | 2,618.5 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,896.0 | 2,617.7 | 3.40× faster |
| integer subtract | 3 elements, int64 | 260.9 | 76.6 | 3.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 747.7 | 219.4 | 3.41× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,270.6 | 3.41× faster |
| 2D vector negation | pre-existing rows | 252.2 | 73.9 | 3.41× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,125.8 | 2,087.5 | 3.41× faster |
| equal | 3 elements | 270.7 | 79.3 | 3.41× faster |
| less equal | 3 elements | 270.9 | 79.3 | 3.42× faster |
| Output reuse: isnan | 8 × 3, float64 | 212.2 | 62.1 | 3.42× faster |
| greater equal | 3 elements | 270.9 | 79.3 | 3.42× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.8 | 169.6 | 3.42× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,270.5 | 3,875.0 | 3.42× faster |
| not equal | 3 elements | 271.9 | 79.4 | 3.43× faster |
| Output reuse: signbit | 8 × 3, float64 | 203.9 | 59.5 | 3.43× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,272.7 | 1,829.6 | 3.43× faster |
| Output reuse: isinf | 8 × 3, float64 | 210.8 | 61.5 | 3.43× faster |
| copy | 3 elements | 293.7 | 85.6 | 3.43× faster |
| Contour: fill rows | 40 × 2, float64 | 504.0 | 146.9 | 3.43× faster |
| logical not | 1,024 elements | 639.6 | 186.2 | 3.43× faster |
| greater | 3 elements | 271.0 | 78.8 | 3.44× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 565.6 | 164.4 | 3.44× faster |
| rollaxis | 1 × 3 | 395.7 | 115.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,167.0 | 1,791.0 | 3.44× faster |
| eye | 2 × 2 | 687.8 | 199.7 | 3.44× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 111,345.8 | 32,310.0 | 3.45× faster |
| rollaxis | 16 × 64 | 397.0 | 115.1 | 3.45× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,122.5 | 1,484.6 | 3.45× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 792.0 | 229.5 | 3.45× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 314,375.0 | 91,091.6 | 3.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,966.1 | 569.2 | 3.45× faster |
| Array method: min | 3 elements | 381.5 | 110.4 | 3.45× faster |
| 3D vector subtraction | pre-existing rows | 277.2 | 80.2 | 3.46× faster |
| operator.matmul | 1,024 elements | 662.7 | 191.7 | 3.46× faster |
| right shift | 3 elements | 263.3 | 76.1 | 3.46× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,500.6 | 2,166.9 | 3.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,271.0 | 3,833.0 | 3.46× faster |
| int64 | scalar 1,024 | 192.7 | 55.6 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,209.0 | 1,792.0 | 3.46× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,627.0 | 1,045.6 | 3.47× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,487.5 | 2,158.4 | 3.47× faster |
| Arguments: bincount minlength | 512 elements | 983.3 | 283.4 | 3.47× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 20,150.0 | 5,800.0 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,777.8 | 2,811.9 | 3.48× faster |
| int64 | scalar 3 | 192.8 | 55.4 | 3.48× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,692.6 | 2,497.7 | 3.48× faster |
| mod | 3 elements | 276.2 | 79.3 | 3.48× faster |
| intp | scalar 3 | 191.6 | 55.0 | 3.48× faster |
| vecdot | 1,024 elements | 636.0 | 182.5 | 3.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,491.1 | 39,128.7 | 3.49× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 28,052.1 | 8,041.8 | 3.49× faster |
| Output reuse: isfinite | 8 × 3, float64 | 211.9 | 60.7 | 3.49× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,185.9 | 913.1 | 3.49× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,188.6 | 913.7 | 3.49× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,571.3 | 736.5 | 3.49× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,387.0 | 39,002.1 | 3.50× faster |
| Arguments: full dtype | 8 × 3, int64 | 628.7 | 179.8 | 3.50× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,296.9 | 942.7 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,125.0 | 1,750.0 | 3.50× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 16,447.0 | 4,696.9 | 3.50× faster |
| Output reuse: positive | 512 × 3, float64 | 747.8 | 213.4 | 3.50× faster |
| remainder | 3 elements | 276.3 | 78.8 | 3.51× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 16,469.7 | 4,697.0 | 3.51× faster |
| greater equal | 1,024 elements | 675.4 | 192.6 | 3.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,141.8 | 610.7 | 3.51× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,568.0 | 1,016.8 | 3.51× faster |
| 2D vector subtraction | pre-existing rows | 275.4 | 78.5 | 3.51× faster |
| greater | 1,024 elements | 675.3 | 192.3 | 3.51× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,349.0 | 96,067.5 | 3.51× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,916.7 | 7,948.0 | 3.51× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,711.1 | 487.0 | 3.51× faster |
| not equal | 1,024 elements | 675.6 | 192.3 | 3.51× faster |
| less equal | 1,024 elements | 676.1 | 192.4 | 3.51× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 317,350.0 | 90,275.0 | 3.52× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,769.7 | 503.1 | 3.52× faster |
| less | 1,024 elements | 675.3 | 192.0 | 3.52× faster |
| full | 1,024 elements | 668.5 | 190.0 | 3.52× faster |
| intp | scalar 1,024 | 192.1 | 54.6 | 3.52× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,723.7 | 95,950.6 | 3.52× faster |
| equal | 1,024 elements | 676.6 | 192.0 | 3.52× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,361.2 | 3,222.2 | 3.53× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 28,052.0 | 7,948.0 | 3.53× faster |
| left shift | 3 elements | 266.0 | 75.4 | 3.53× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.8 | 629.1 | 3.53× faster |
| Array protocol: iter | 3 int64 elements | 422.3 | 119.6 | 3.53× faster |
| 3D vector component-wise multiplication | pre-existing rows | 281.9 | 79.8 | 3.53× faster |
| Output reuse: subtract | 8 × 3, float64 | 351.6 | 99.5 | 3.53× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,808.7 | 511.7 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,625.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,895.5 | 1,666.0 | 3.54× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,811.7 | 511.2 | 3.54× faster |
| Array method: prod | 1,024 elements | 1,767.1 | 498.6 | 3.54× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,911.4 | 7,869.9 | 3.55× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 250.0 | 3.55× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,820.8 | 512.5 | 3.55× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,812.1 | 510.0 | 3.55× faster |
| Output reuse: multiply | 8 × 3, float64 | 353.2 | 99.4 | 3.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,946.5 | 828.8 | 3.56× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,799.3 | 505.8 | 3.56× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,655.0 | 746.3 | 3.56× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,268.9 | 1,761.4 | 3.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,979.0 | 3,645.5 | 3.56× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,774.9 | 498.1 | 3.56× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,041.0 | 292.0 | 3.57× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,822.9 | 511.3 | 3.57× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,041.9 | 292.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,084.0 | 583.9 | 3.57× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,005.5 | 842.1 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,250.0 | 1,750.1 | 3.57× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,277.1 | 637.5 | 3.57× faster |
| 3D vector addition | pre-existing rows | 282.0 | 78.9 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,812.5 | 1,625.0 | 3.58× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,672.5 | 747.1 | 3.58× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,949.3 | 26,245.4 | 3.58× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,981.1 | 26,248.7 | 3.58× faster |
| variable-count repeat | 8 elements, int64, reversed | 895.5 | 250.1 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,494.8 | 696.3 | 3.58× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,000.6 | 26,232.7 | 3.58× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,084.2 | 26,252.2 | 3.58× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,030.1 | 26,220.7 | 3.59× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 750.0 | 209.0 | 3.59× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,036.5 | 26,207.5 | 3.59× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,041.1 | 847.5 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,290.9 | 917.0 | 3.59× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,062.4 | 1,131.4 | 3.59× faster |
| 2D vector component-wise multiplication | pre-existing rows | 280.1 | 78.0 | 3.59× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 94,418.3 | 26,280.0 | 3.59× faster |
| integer operator.less equal | 3 elements, int64 | 278.1 | 77.4 | 3.59× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,840.8 | 512.1 | 3.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,161.9 | 601.4 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,583.5 | 718.4 | 3.60× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,584.3 | 718.3 | 3.60× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,125.0 | 312.5 | 3.60× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,519.1 | 421.9 | 3.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,005.7 | 834.3 | 3.60× faster |
| vstack | 3 elements | 1,165.2 | 323.3 | 3.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,915.9 | 3,584.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,104.4 | 583.9 | 3.60× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 27,661.5 | 7,656.2 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.9 | 542.0 | 3.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,979.8 | 547.7 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,875.0 | 1,625.0 | 3.62× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,963.1 | 4,413.3 | 3.62× faster |
| integer operator.less | 3 elements, int64 | 281.4 | 77.7 | 3.62× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.2 | 160.2 | 3.62× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,996.0 | 4,414.8 | 3.62× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,523.8 | 420.4 | 3.62× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 260,505.0 | 71,828.3 | 3.63× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,388.9 | 1,210.1 | 3.63× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 260,677.5 | 71,843.3 | 3.63× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 61,816.6 | 17,033.2 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,791.0 | 3.63× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,518.3 | 418.3 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,806.3 | 6,558.4 | 3.63× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.2 | 158.7 | 3.63× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,408.0 | 1,213.5 | 3.63× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 260,645.8 | 71,748.3 | 3.63× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,542.0 | 1,250.0 | 3.63× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,871.3 | 1,340.5 | 3.63× faster |
| Arguments: index tuple | 512 × 3, float64 | 954.1 | 262.5 | 3.63× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 584.8 | 160.8 | 3.64× faster |
| Output reuse: add | 8 × 3, float64 | 351.7 | 96.7 | 3.64× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,402.7 | 1,210.1 | 3.64× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 261,848.3 | 71,905.0 | 3.64× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,517.4 | 416.7 | 3.64× faster |
| arange: float stop | 10,000 elements | 3,552.9 | 975.6 | 3.64× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 603.7 | 165.7 | 3.64× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 157.9 | 3.64× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,404.5 | 1,208.3 | 3.65× faster |
| integer operator.equal | 3 elements, int64 | 280.6 | 77.0 | 3.65× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 598.6 | 164.2 | 3.65× faster |
| integer operator.not equal | 3 elements, int64 | 280.9 | 77.0 | 3.65× faster |
| 2D vector addition | pre-existing rows | 281.2 | 77.0 | 3.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,646.2 | 998.4 | 3.65× faster |
| diff | 3 elements | 1,160.5 | 317.7 | 3.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,852.1 | 6,529.2 | 3.65× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,536.2 | 420.4 | 3.65× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,164.1 | 592.1 | 3.65× faster |
| integer operator.greater equal | 3 elements, int64 | 281.6 | 77.0 | 3.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,162.9 | 591.1 | 3.66× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,529.2 | 417.9 | 3.66× faster |
| trace | 32 × 32 | 693.0 | 189.4 | 3.66× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 250.1 | 3.66× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,635.4 | 7,541.6 | 3.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.4 | 158.4 | 3.66× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 916.5 | 250.1 | 3.67× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,951.4 | 1,076.3 | 3.67× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 3,862.9 | 1,051.9 | 3.67× faster |
| logical xor | 1,024 elements | 974.5 | 264.9 | 3.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,223.0 | 604.2 | 3.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,155.9 | 585.9 | 3.68× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 3,868.1 | 1,050.2 | 3.68× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 5,468.3 | 1,484.2 | 3.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,359.9 | 1,181.8 | 3.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 583.7 | 158.2 | 3.69× faster |
| integer operator.greater | 3 elements, int64 | 283.1 | 76.7 | 3.69× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 73,955.0 | 20,030.8 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,854.5 | 1,583.9 | 3.70× faster |
| in-place mod | 1,024 elements | 2,000.0 | 541.0 | 3.70× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,594.7 | 2,324.2 | 3.70× faster |
| where | 1,024 elements | 1,058.5 | 286.2 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,562.4 | 1,770.6 | 3.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 585.4 | 157.9 | 3.71× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,854.5 | 500.0 | 3.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,854.5 | 500.0 | 3.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 586.9 | 158.2 | 3.71× faster |
| Array method: any | 3 elements | 742.5 | 200.0 | 3.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,623.4 | 2,322.6 | 3.71× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 5,608.3 | 1,510.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,750.1 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,499.9 | 1,750.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,895.5 | 1,583.9 | 3.72× faster |
| operator.right shift | 3 elements | 277.1 | 74.4 | 3.72× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,846.1 | 3,450.5 | 3.72× faster |
| Output reuse: trunc | 8 × 3, float64 | 208.7 | 56.0 | 3.73× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 74,366.7 | 19,955.8 | 3.73× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 21,583.2 | 5,791.6 | 3.73× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,020.5 | 542.0 | 3.73× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,698.7 | 724.0 | 3.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,523.9 | 945.2 | 3.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,699.1 | 723.8 | 3.73× faster |
| full like | 1,024 elements | 769.3 | 206.3 | 3.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 792.1 | 3.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 792.0 | 3.74× faster |
| Arguments: index tuple | 8 × 3, float64 | 947.5 | 253.5 | 3.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,916.9 | 1,583.0 | 3.74× faster |
| integer operator.add | 3 elements, int64 | 276.5 | 73.9 | 3.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,458.3 | 6,537.5 | 3.74× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,705.8 | 990.2 | 3.74× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,558.1 | 2,816.7 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,600.9 | 693.7 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.1 | 500.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,124.9 | 833.0 | 3.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,766.1 | 736.8 | 3.75× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,691.7 | 716.7 | 3.76× faster |
| array equiv | 3 elements | 944.2 | 251.3 | 3.76× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,543.8 | 6,514.6 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,812.5 | 1,542.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,459.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,583.5 | 1,479.5 | 3.77× faster |
| integer operator.subtract | 3 elements, int64 | 274.5 | 72.7 | 3.77× faster |
| integer operator.multiply | 3 elements, int64 | 278.1 | 73.7 | 3.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.1 | 885.7 | 3.78× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,989.8 | 3,960.5 | 3.78× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,865.9 | 7,360.5 | 3.79× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 209.1 | 3.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 792.0 | 3.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.8 | 884.1 | 3.79× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.0 | 883.1 | 3.79× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 560,703.2 | 147,844.5 | 3.79× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,615.5 | 689.3 | 3.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,358.4 | 885.1 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,853.9 | 1,541.5 | 3.80× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,916.4 | 1,557.7 | 3.80× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.2 | 74.3 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.9 | 417.0 | 3.80× faster |
| operator.left shift | 3 elements | 280.4 | 73.8 | 3.80× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 444.9 | 117.1 | 3.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,266.6 | 333.3 | 3.80× faster |
| operator.xor | 3 elements | 282.3 | 74.3 | 3.80× faster |
| integer operator.bitwise or | 3 elements, int64 | 281.4 | 74.0 | 3.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,359.0 | 882.8 | 3.80× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 686.9 | 180.5 | 3.81× faster |
| Output reuse: maximum | 8 × 3, float64 | 359.2 | 94.4 | 3.81× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 208.0 | 3.81× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,631.6 | 690.8 | 3.81× faster |
| Output reuse: minimum | 8 × 3, float64 | 358.4 | 94.1 | 3.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,510.4 | 1,445.8 | 3.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,527.1 | 1,450.0 | 3.81× faster |
| identity | 32 × 32 | 1,252.2 | 328.4 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,562.0 | 1,458.0 | 3.81× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 652.2 | 170.6 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,583.0 | 1,458.0 | 3.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,346.5 | 873.4 | 3.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.5 | 500.0 | 3.83× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 593,158.4 | 154,750.0 | 3.83× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,283.5 | 334.8 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,162.5 | 6,558.4 | 3.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,337.2 | 869.8 | 3.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,339.2 | 870.0 | 3.84× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,630.2 | 945.0 | 3.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,306.3 | 6,579.2 | 3.85× faster |
| count nonzero | 128 values, packed bool | 158.3 | 41.1 | 3.85× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 207,475.0 | 53,875.0 | 3.85× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 562.5 | 3.85× faster |
| Output reuse: copysign | 8 × 3, float64 | 349.2 | 90.5 | 3.86× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 207,900.0 | 53,883.4 | 3.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 660.6 | 171.2 | 3.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,748.0 | 1,229.2 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.9 | 212.5 | 3.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 792.1 | 3.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,344.4 | 864.1 | 3.87× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,510.0 | 390.0 | 3.87× faster |
| interp.unordered | 3 elements | 519.6 | 134.2 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,812.5 | 1,500.0 | 3.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.9 | 864.4 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,660.8 | 2,492.5 | 3.88× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,499.2 | 386.7 | 3.88× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,492.9 | 385.0 | 3.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,662.8 | 2,491.9 | 3.88× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,299.6 | 335.0 | 3.88× faster |
| array equiv | 1,024 elements | 1,408.4 | 362.8 | 3.88× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 797.3 | 205.2 | 3.89× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,004.2 | 258.4 | 3.89× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,510.0 | 388.3 | 3.89× faster |
| logical or | 1,024 elements | 1,061.3 | 272.6 | 3.89× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 812.5 | 208.5 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,564.6 | 6,554.1 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,886.4 | 739.9 | 3.90× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,418.8 | 6,508.3 | 3.91× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 756.8 | 193.8 | 3.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.8 | 581.3 | 3.91× faster |
| Array method: all | 1,024 elements | 1,057.9 | 270.7 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,270.5 | 1,604.5 | 3.91× faster |
| arange: float dtype | 10,000 elements | 3,550.1 | 907.6 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 500.0 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 500.0 | 3.92× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,589.2 | 660.8 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,862.6 | 730.1 | 3.92× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,207.9 | 562.5 | 3.93× faster |
| isclose | 128 × 128, strided int64, broadcast column | 54,050.2 | 13,768.9 | 3.93× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 759.0 | 193.3 | 3.93× faster |
| repeat | 1,024 elements | 1,270.7 | 323.5 | 3.93× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,588.5 | 658.6 | 3.93× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,641.7 | 417.3 | 3.93× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,026.1 | 260.8 | 3.93× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,554.1 | 649.1 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.5 | 1,583.0 | 3.94× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 460.8 | 117.0 | 3.94× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 28,119.7 | 7,140.6 | 3.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,038.4 | 771.2 | 3.94× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,932.2 | 7,088.6 | 3.94× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 28,140.6 | 7,140.6 | 3.94× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,907.8 | 3,021.4 | 3.94× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.1 | 792.0 | 3.95× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,937.5 | 7,078.1 | 3.95× faster |
| array equal | 3 elements | 802.7 | 203.3 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 875.0 | 3.95× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.9 | 169.4 | 3.95× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,270.5 | 1,584.1 | 3.96× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,648.9 | 1,173.7 | 3.96× faster |
| Arguments: take clip | 8 × 3, float64 | 729.4 | 184.0 | 3.96× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,312.5 | 582.9 | 3.97× faster |
| ravel multi index | 3 elements | 611.8 | 154.2 | 3.97× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,174.0 | 62,231.8 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 670.6 | 168.8 | 3.97× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,296.9 | 829.8 | 3.97× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,812.5 | 959.0 | 3.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,479.5 | 875.0 | 3.98× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,799.6 | 452.1 | 3.98× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,316.6 | 330.3 | 3.99× faster |
| Arguments: index range | 512 × 3, float64 | 16,833.3 | 4,220.9 | 3.99× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 246,767.2 | 61,869.1 | 3.99× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,845.8 | 462.5 | 3.99× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,815.5 | 3,460.8 | 3.99× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,084.3 | 1,022.9 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.1 | 459.0 | 3.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 652.8 | 163.4 | 4.00× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,336.2 | 1,585.2 | 4.00× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 249,151.7 | 62,327.7 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.0 | 791.5 | 4.00× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,798.3 | 449.6 | 4.00× faster |
| array equal | 1,024 elements | 1,271.5 | 317.8 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 124.9 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 833.1 | 208.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,099.9 | 1,023.8 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,100.9 | 1,023.1 | 4.01× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,912.8 | 726.4 | 4.01× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,399.5 | 349.0 | 4.01× faster |
| Output reuse: prod | 512 × 3, float64 | 3,787.0 | 943.9 | 4.01× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,611.5 | 401.0 | 4.02× faster |
| trace | 1 × 3 | 691.0 | 171.8 | 4.02× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,520.5 | 875.0 | 4.02× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,737.5 | 61,811.3 | 4.02× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 623.4 | 154.9 | 4.02× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 441.8 | 109.7 | 4.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,684.7 | 666.3 | 4.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,664.6 | 660.5 | 4.03× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 26,028.0 | 6,444.7 | 4.04× faster |
| ones | 1,024 elements | 722.2 | 178.8 | 4.04× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 937.5 | 4.04× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 10,867.7 | 2,683.7 | 4.05× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 23,236.0 | 5,736.3 | 4.05× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 517.4 | 127.7 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,250.0 | 1,542.0 | 4.05× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,901.1 | 1,944.0 | 4.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,057.6 | 752.3 | 4.06× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,541.6 | 379.1 | 4.07× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,755.7 | 1,415.2 | 4.07× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 446.6 | 109.8 | 4.07× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 90,319.7 | 22,180.7 | 4.07× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 64,429.6 | 15,821.4 | 4.07× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,295.2 | 1,545.1 | 4.07× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,796.2 | 440.8 | 4.07× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,494.9 | 9,687.5 | 4.08× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,801.2 | 441.7 | 4.08× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,795.8 | 440.0 | 4.08× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,157.2 | 1,263.2 | 4.08× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 90,333.3 | 22,125.0 | 4.08× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,679.0 | 1,145.7 | 4.08× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 937.5 | 229.5 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 459.0 | 4.09× faster |
| flatnonzero | 3 elements | 585.8 | 143.2 | 4.09× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,281.5 | 1,046.5 | 4.09× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,119.9 | 1,250.7 | 4.09× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 431.6 | 105.4 | 4.09× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 179,875.0 | 43,930.6 | 4.09× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,807.1 | 441.3 | 4.10× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 854.5 | 4.10× faster |
| integer divide | 3 elements, int64 | 555.1 | 135.2 | 4.10× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 528.3 | 128.6 | 4.11× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,155.0 | 2,471.7 | 4.11× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 717.9 | 174.5 | 4.11× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,619.0 | 879.0 | 4.12× faster |
| integer true divide | 3 elements, int64 | 557.7 | 135.2 | 4.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,623.0 | 878.4 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 718.8 | 174.2 | 4.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,296.4 | 2,494.8 | 4.13× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 534.2 | 129.4 | 4.13× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,314.8 | 1,044.6 | 4.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,305.2 | 2,494.8 | 4.13× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,060.5 | 740.1 | 4.14× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,292.2 | 553.9 | 4.14× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 675.8 | 163.2 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,520.5 | 1,333.0 | 4.14× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 359,430.3 | 86,680.7 | 4.15× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 26,055.7 | 6,277.7 | 4.15× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 542.0 | 4.15× faster |
| meshgrid | two 32-element vectors | 6,379.6 | 1,535.5 | 4.15× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 806.0 | 193.7 | 4.16× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,474.0 | 354.2 | 4.16× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 615.6 | 147.9 | 4.16× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 179,958.3 | 43,236.0 | 4.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 670.7 | 161.1 | 4.16× faster |
| 2D vector addition | indexed row, tuple as left operand | 538.1 | 129.2 | 4.17× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,070.6 | 737.1 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 671.6 | 161.1 | 4.17× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 48,416.7 | 11,611.3 | 4.17× faster |
| Output reuse: copysign | 512 × 3, float64 | 943.4 | 226.1 | 4.17× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,616.7 | 866.5 | 4.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.1 | 459.0 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,600.8 | 4,694.6 | 4.18× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,628.6 | 867.8 | 4.18× faster |
| cumsum | 1,024 elements | 4,473.5 | 1,069.8 | 4.18× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 683.4 | 163.4 | 4.18× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,212.1 | 10,807.7 | 4.18× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,305.2 | 551.0 | 4.18× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 682.5 | 163.1 | 4.18× faster |
| around | 1,024 elements | 797.7 | 190.5 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,624.9 | 624.9 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 624.9 | 4.20× faster |
| Arguments: take wrap | 8 × 3, float64 | 731.7 | 174.2 | 4.20× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 551.2 | 131.1 | 4.21× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 23,250.0 | 5,527.7 | 4.21× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 199.9 | 47.5 | 4.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,673.5 | 873.0 | 4.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,675.9 | 873.4 | 4.21× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 185.2 | 43.9 | 4.21× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 11,998.7 | 2,846.6 | 4.22× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 532.3 | 126.1 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 375.0 | 4.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,065.4 | 725.6 | 4.22× faster |
| argmax | 1,024 elements | 1,296.2 | 306.8 | 4.23× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,513.7 | 830.4 | 4.23× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,770.0 | 417.5 | 4.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,330.1 | 549.3 | 4.24× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,982.6 | 467.0 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 179.7 | 42.3 | 4.25× faster |
| squared length | 128 values, stepped bool | 204.4 | 48.1 | 4.25× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,133.1 | 266.8 | 4.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 556.8 | 131.1 | 4.25× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 539.7 | 126.9 | 4.25× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,607.9 | 378.0 | 4.25× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 535.6 | 125.8 | 4.26× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 526.7 | 123.5 | 4.27× faster |
| Array protocol: iter | 1,024 int64 elements | 19,860.0 | 4,653.8 | 4.27× faster |
| 3D vector addition | indexed row, tuple as left operand | 559.9 | 131.2 | 4.27× faster |
| interp | 3 elements | 522.3 | 122.1 | 4.28× faster |
| 2D vector addition | indexed row, tuple as right operand | 538.1 | 125.7 | 4.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 690.1 | 161.1 | 4.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 690.3 | 161.1 | 4.28× faster |
| round | 1,024 elements | 788.6 | 184.1 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 206.4 | 48.2 | 4.28× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,626.2 | 11,574.4 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,541.5 | 1,292.0 | 4.29× faster |
| Arguments: full like dtype | 8 × 3, int64 | 765.3 | 178.2 | 4.29× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 359,277.7 | 83,666.7 | 4.29× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,566.5 | 595.0 | 4.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,291.0 | 1,458.5 | 4.31× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,962.1 | 686.6 | 4.31× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 203.8 | 47.2 | 4.32× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,799.2 | 416.2 | 4.32× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,944.8 | 21,734.0 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,381.5 | 319.6 | 4.32× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,104.1 | 21,762.8 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 208.3 | 48.2 | 4.32× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 553.0 | 127.8 | 4.33× faster |
| in-place left shift | 3 elements | 541.0 | 125.0 | 4.33× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,541.7 | 587.0 | 4.33× faster |
| in-place floor divide | 3 elements | 541.0 | 124.9 | 4.33× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,415.9 | 326.9 | 4.33× faster |
| in-place bitwise xor | 3 elements | 541.4 | 125.0 | 4.33× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,069.2 | 21,698.3 | 4.34× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,595.7 | 598.6 | 4.34× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,210.9 | 21,719.4 | 4.34× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 48,388.7 | 11,152.7 | 4.34× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,562.9 | 590.7 | 4.34× faster |
| Output reuse: argmax | 8 × 3, float64 | 566.2 | 130.3 | 4.35× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,084.0 | 478.9 | 4.35× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 27,989.5 | 6,432.3 | 4.35× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,595.9 | 366.7 | 4.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,478.2 | 798.7 | 4.35× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,316.2 | 302.0 | 4.36× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 27,932.4 | 6,406.2 | 4.36× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 27,911.5 | 6,401.0 | 4.36× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 28,005.2 | 6,416.6 | 4.36× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,715.3 | 622.0 | 4.37× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,637.5 | 375.0 | 4.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,187.4 | 500.0 | 4.37× faster |
| floor divide | 1,024 elements | 5,164.3 | 1,180.2 | 4.38× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 548.6 | 125.3 | 4.38× faster |
| indices | 32 × 32 | 2,072.6 | 473.3 | 4.38× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,589.8 | 591.3 | 4.38× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,383.9 | 4,424.2 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 332.9 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 679.9 | 155.1 | 4.38× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,956.0 | 1,586.8 | 4.38× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,795.0 | 409.2 | 4.39× faster |
| identity | 2 × 2 | 940.6 | 214.3 | 4.39× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,597.5 | 591.5 | 4.39× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 560.2 | 127.5 | 4.39× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 681.3 | 155.0 | 4.40× faster |
| Output reuse: argmin | 8 × 3, float64 | 570.7 | 129.8 | 4.40× faster |
| 3D vector addition | indexed row, tuple as right operand | 559.9 | 127.2 | 4.40× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,036.1 | 235.4 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,393.9 | 2,134.3 | 4.40× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,803.1 | 1,318.1 | 4.40× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,921,750.0 | 436,275.0 | 4.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,644.0 | 826.8 | 4.41× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,801.3 | 1,316.0 | 4.41× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,800.2 | 1,315.0 | 4.41× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,791.7 | 1,312.5 | 4.41× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,853,641.6 | 872,766.6 | 4.42× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,703.1 | 8,984.4 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,583.5 | 583.0 | 4.43× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,620.3 | 365.5 | 4.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,928.6 | 886.2 | 4.43× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,326.6 | 750.3 | 4.43× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,809.2 | 407.9 | 4.44× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,921.9 | 9,000.0 | 4.44× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,710.1 | 608.4 | 4.45× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,775.8 | 847.4 | 4.46× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 326.8 | 73.3 | 4.46× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,453.0 | 1,672.1 | 4.46× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,385.8 | 310.8 | 4.46× faster |
| Output reuse: var | 512 × 3, float64 | 12,881.3 | 2,889.1 | 4.46× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,174.7 | 1,159.1 | 4.46× faster |
| Arguments: full like shape | 8 × 3, float64 | 802.1 | 179.6 | 4.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,971.8 | 886.7 | 4.48× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,615.1 | 806.2 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 634.9 | 141.6 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 632.5 | 140.9 | 4.49× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 780.3 | 173.9 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 628.4 | 140.0 | 4.49× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 334.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 671,766.6 | 149,400.0 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 636.7 | 141.6 | 4.50× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,907.0 | 868.6 | 4.50× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,402.1 | 311.7 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,625.0 | 583.5 | 4.50× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 834.7 | 185.5 | 4.50× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 64,003.3 | 14,224.6 | 4.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,721.2 | 827.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.1 | 500.0 | 4.50× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,908.0 | 868.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.1 | 4.50× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 12,041.7 | 2,673.7 | 4.50× faster |
| Output reuse: not equal | 512 × 3, float64 | 913.3 | 202.5 | 4.51× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,727.5 | 825.9 | 4.51× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,808.3 | 8,815.1 | 4.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,737.5 | 827.5 | 4.52× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,739.6 | 827.8 | 4.52× faster |
| Arguments: searchsorted right | 8 elements | 635.4 | 140.6 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 631.2 | 139.6 | 4.52× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,520.5 | 1,000.0 | 4.52× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.5 | 1,041.0 | 4.52× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,353,766.6 | 299,091.6 | 4.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,707.0 | 598.0 | 4.53× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,832.1 | 7,243.8 | 4.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,633.6 | 581.1 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 633.1 | 139.6 | 4.53× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 5,213.0 | 1,149.4 | 4.54× faster |
| Output reuse: std | 512 × 3, float64 | 13,390.6 | 2,949.3 | 4.54× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 458.6 | 4.54× faster |
| Arguments: index range | 8 × 3, float64 | 1,255.9 | 276.5 | 4.54× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,800.0 | 395.4 | 4.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,707.8 | 594.2 | 4.56× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,076.2 | 894.3 | 4.56× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,208.4 | 5,966.8 | 4.56× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 9,109.4 | 1,994.9 | 4.57× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,250.0 | 5,966.8 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,966.6 | 1,087.5 | 4.57× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,288.2 | 1,375.0 | 4.57× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,420.1 | 310.3 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,665.2 | 582.4 | 4.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,588.5 | 784.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 627.9 | 137.0 | 4.58× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,661.1 | 580.7 | 4.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,583.0 | 1,000.0 | 4.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,479.5 | 541.0 | 4.58× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,815.8 | 395.8 | 4.59× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 626.1 | 136.4 | 4.59× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,554.4 | 774.2 | 4.59× faster |
| Arguments: ones like shape | 8 × 3, float64 | 799.2 | 174.0 | 4.59× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,816.7 | 395.4 | 4.59× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,822.9 | 396.3 | 4.60× faster |
| integer operator.true divide | 3 elements, int64 | 577.0 | 125.4 | 4.60× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 958.0 | 208.0 | 4.60× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 9,119.8 | 1,979.1 | 4.61× faster |
| Output reuse: amin | 512 × 3, float64 | 6,594.4 | 1,429.8 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 627.8 | 136.1 | 4.61× faster |
| ptp | 1,024 elements | 1,552.9 | 336.0 | 4.62× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,828.7 | 395.4 | 4.62× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 12,048.7 | 2,604.2 | 4.63× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,124.9 | 459.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 332.9 | 4.63× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,928.8 | 5,373.1 | 4.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.1 | 583.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,646.0 | 1,000.0 | 4.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,804.1 | 1,462.5 | 4.65× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 199,307.6 | 42,808.1 | 4.66× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 750.6 | 160.8 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 500.0 | 4.67× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,811.3 | 387.9 | 4.67× faster |
| divmod | 3 elements | 630.3 | 135.0 | 4.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,181.3 | 466.8 | 4.67× faster |
| Arguments: var correction | 512 × 3, float64 | 13,164.6 | 2,816.6 | 4.67× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,287.5 | 2,837.5 | 4.68× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,435.6 | 1,159.5 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 199,227.6 | 42,472.6 | 4.69× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,477.8 | 528.1 | 4.69× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,052.9 | 2,137.4 | 4.70× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,162.4 | 884.9 | 4.70× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,116.6 | 2,787.5 | 4.71× faster |
| bincount | 1,024 elements | 1,555.8 | 330.2 | 4.71× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,934.8 | 410.4 | 4.71× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,322.6 | 492.3 | 4.72× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,773.3 | 375.4 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,562.5 | 541.9 | 4.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,402.3 | 719.4 | 4.73× faster |
| Arguments: fromiter count | 512 Python integers | 6,129.2 | 1,295.8 | 4.73× faster |
| prod | 1,024 elements | 2,165.9 | 457.6 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.5 | 625.0 | 4.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.0 | 562.5 | 4.74× faster |
| broadcast shapes | 1,024 elements | 764.3 | 161.1 | 4.74× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.9 | 4.74× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,792.7 | 5,005.2 | 4.75× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,962.9 | 2,937.0 | 4.75× faster |
| broadcast shapes | 3 elements | 767.7 | 161.5 | 4.75× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.5 | 4.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,582.9 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,583.5 | 542.0 | 4.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,507.5 | 735.7 | 4.77× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 731.8 | 153.3 | 4.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,384.9 | 499.4 | 4.78× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,320.4 | 276.5 | 4.78× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,788.7 | 374.2 | 4.78× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 733.1 | 153.3 | 4.78× faster |
| Arguments: std correction | 512 × 3, float64 | 13,683.4 | 2,858.3 | 4.79× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,212.3 | 879.9 | 4.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 583.0 | 4.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,792.0 | 583.0 | 4.79× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,650.0 | 2,850.0 | 4.79× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 305,836.1 | 63,832.3 | 4.79× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,287.5 | 477.0 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,499.9 | 312.5 | 4.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 625.0 | 4.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,926.8 | 817.4 | 4.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.1 | 667.1 | 4.81× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,835.4 | 2,875.0 | 4.81× faster |
| full | 3 elements | 494.1 | 102.6 | 4.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,207.9 | 666.0 | 4.82× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,167.4 | 1,071.6 | 4.82× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,220.2 | 875.1 | 4.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,708.3 | 354.2 | 4.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,280.4 | 887.0 | 4.83× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,658.3 | 8,629.3 | 4.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 460.1 | 95.2 | 4.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 500.0 | 4.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 500.0 | 4.83× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,204.7 | 1,074.6 | 4.84× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,645.9 | 545.9 | 4.85× faster |
| Arguments: ones dtype | 8 × 3, int64 | 639.8 | 132.0 | 4.85× faster |
| ones like | 1,024 elements | 885.7 | 182.7 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.9 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 463.7 | 95.5 | 4.85× faster |
| 2D vector addition | existing row, tuple as right operand | 463.4 | 95.4 | 4.86× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,877.1 | 1,004.2 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 583.0 | 4.86× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 638.6 | 131.4 | 4.86× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 449.7 | 92.5 | 4.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,064.1 | 630.0 | 4.86× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,042.0 | 2,062.5 | 4.87× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,875.0 | 8,805.3 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 290.9 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 290.9 | 4.87× faster |
| Output reuse: hypot | 8 × 3, float64 | 393.7 | 80.8 | 4.87× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,021.0 | 619.8 | 4.87× faster |
| Output reuse: less equal | 512 × 3, float64 | 912.7 | 187.2 | 4.88× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,875.0 | 8,791.6 | 4.88× faster |
| Output reuse: greater | 512 × 3, float64 | 913.5 | 187.3 | 4.88× faster |
| mean: empty rows | 10,000 elements | 6,302.8 | 1,291.9 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,624.9 | 332.9 | 4.88× faster |
| Output reuse: equal | 512 × 3, float64 | 914.0 | 187.2 | 4.88× faster |
| Output reuse: less | 512 × 3, float64 | 912.9 | 186.9 | 4.89× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 28,300.0 | 5,791.8 | 4.89× faster |
| Output reuse: greater equal | 512 × 3, float64 | 914.4 | 187.1 | 4.89× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,536.5 | 8,083.4 | 4.89× faster |
| vecdot | 3 elements | 486.9 | 99.5 | 4.89× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,976.6 | 403.6 | 4.90× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,916.5 | 2,020.5 | 4.91× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,209.8 | 1,061.4 | 4.91× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 10,862.5 | 2,212.5 | 4.91× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,214.9 | 1,062.1 | 4.91× faster |
| moveaxis | 16 × 64 | 1,580.1 | 321.8 | 4.91× faster |
| moveaxis | 1 × 3 | 1,587.0 | 323.1 | 4.91× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,869.0 | 2,619.2 | 4.91× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 463.7 | 94.2 | 4.92× faster |
| 2D vector subtraction | existing row, tuple as left operand | 462.9 | 94.1 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,014.8 | 611.0 | 4.93× faster |
| Arguments: isclose atol | 512 × 3, float64 | 10,881.3 | 2,204.2 | 4.94× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,229.5 | 1,667.0 | 4.94× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,023.7 | 409.6 | 4.94× faster |
| fromiter | 1,024 elements | 11,793.9 | 2,385.0 | 4.95× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 454.5 | 91.9 | 4.95× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,543.0 | 715.8 | 4.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,541.0 | 917.0 | 4.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,895.5 | 584.0 | 4.96× faster |
| zeros like | 1,024 elements | 814.8 | 164.2 | 4.96× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,025.4 | 609.7 | 4.96× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 4,513.5 | 908.5 | 4.97× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,381.7 | 277.9 | 4.97× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 690,357.1 | 138,716.2 | 4.98× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,387.7 | 680.7 | 4.98× faster |
| Arguments: bincount weights | 512 elements | 1,639.5 | 329.2 | 4.98× faster |
| 2D vector addition | existing row, tuple as left operand | 468.0 | 94.0 | 4.98× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 578.6 | 116.0 | 4.99× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 833.0 | 166.9 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.1 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.1 | 292.0 | 4.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 459.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.5 | 292.1 | 4.99× faster |
| stack | 3 elements | 1,242.7 | 248.8 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.9 | 292.1 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.9 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,393.7 | 278.7 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 3D vector subtraction | existing row, tuple as right operand | 483.6 | 96.5 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.5 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 290.9 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| where | 3 elements | 533.4 | 106.3 | 5.02× faster |
| matmul | 3 elements | 531.4 | 105.9 | 5.02× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,293.4 | 656.3 | 5.02× faster |
| mod | 1,024 elements | 5,232.7 | 1,041.9 | 5.02× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,569.7 | 710.3 | 5.03× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,641.0 | 326.3 | 5.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 583.9 | 5.03× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,231.4 | 641.8 | 5.04× faster |
| Array method: sum | 3 elements | 385.6 | 76.6 | 5.04× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,833.1 | 562.5 | 5.04× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 434,200.0 | 86,133.4 | 5.04× faster |
| 3D vector subtraction | existing row, tuple as left operand | 484.2 | 96.0 | 5.05× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,416.9 | 1,667.0 | 5.05× faster |
| 3D vector addition | existing row, tuple as right operand | 486.6 | 96.4 | 5.05× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,279.6 | 253.3 | 5.05× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,089.2 | 611.3 | 5.05× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,945.8 | 582.7 | 5.06× faster |
| remainder | 1,024 elements | 5,268.0 | 1,041.3 | 5.06× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 476.2 | 94.1 | 5.06× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 487.5 | 96.3 | 5.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 292.1 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,421,366.6 | 872,433.2 | 5.07× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,212,800.0 | 436,566.8 | 5.07× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,349.2 | 5,983.3 | 5.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 541.9 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,479.5 | 291.5 | 5.08× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,584.7 | 902.1 | 5.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,139.6 | 420.8 | 5.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,756.5 | 738.6 | 5.09× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,081.9 | 2,964.3 | 5.09× faster |
| full like | 3 elements | 617.0 | 121.1 | 5.09× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 3,771.8 | 740.6 | 5.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,458.0 | 875.0 | 5.09× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,176.6 | 426.8 | 5.10× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 478.3 | 93.6 | 5.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 488.6 | 95.3 | 5.13× faster |
| zeros like: dtype=float | 512 elements | 833.3 | 162.5 | 5.13× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 29,766.6 | 5,800.0 | 5.13× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,246.1 | 3,748.6 | 5.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 3,523.0 | 685.2 | 5.14× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,145.5 | 1,000.0 | 5.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| zeros like: dtype=int | 512 elements | 837.5 | 162.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,154.2 | 1,000.0 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 541.6 | 5.16× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 500.0 | 5.17× faster |
| all | 1,024 elements | 1,455.3 | 281.7 | 5.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 681.5 | 131.8 | 5.17× faster |
| in-place bitwise or | 3 elements | 541.0 | 104.5 | 5.18× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 683.1 | 131.8 | 5.18× faster |
| 3D vector addition | existing row, tuple as left operand | 491.8 | 94.9 | 5.18× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,347.2 | 2,187.5 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,542.0 | 875.1 | 5.19× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,171.8 | 996.4 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 875.0 | 5.19× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.1 | 520.5 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,459.3 | 1,624.1 | 5.21× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,295.4 | 632.5 | 5.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,311.5 | 635.1 | 5.21× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,624.0 | 885.6 | 5.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,315.3 | 634.8 | 5.22× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,569.6 | 3,172.5 | 5.22× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,816.7 | 539.2 | 5.22× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,273.5 | 14,216.9 | 5.22× faster |
| repeat | 3 elements | 578.2 | 110.6 | 5.23× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,648.0 | 5,666.7 | 5.23× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,194.4 | 992.0 | 5.24× faster |
| 2D vector cross product | pre-existing rows | 299.0 | 57.1 | 5.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,819.8 | 538.1 | 5.24× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 320.5 | 61.1 | 5.24× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 500.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 583.0 | 5.25× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,076.9 | 1,917.4 | 5.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 458.5 | 5.27× faster |
| zeros like: dtype=bool | 8 elements | 725.0 | 137.5 | 5.27× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,541.0 | 292.1 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 458.1 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.9 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 291.5 | 5.29× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,084.0 | 583.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,356.9 | 633.1 | 5.30× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,496.0 | 470.5 | 5.30× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,819.7 | 4,111.0 | 5.31× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,636.0 | 496.3 | 5.31× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,617.0 | 492.7 | 5.31× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,484.6 | 7,244.2 | 5.31× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,464.2 | 840.1 | 5.31× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 185,131.7 | 34,828.7 | 5.32× faster |
| sum | 1,024 elements | 1,060.1 | 199.1 | 5.32× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,930.2 | 738.0 | 5.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.1 | 249.9 | 5.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.1 | 249.9 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,334.0 | 250.1 | 5.33× faster |
| Output reuse: equal | 8 × 3, float64 | 362.1 | 67.8 | 5.34× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,801.6 | 711.9 | 5.34× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,558.3 | 291.6 | 5.34× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 885,266.6 | 165,641.6 | 5.34× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,627.5 | 304.4 | 5.35× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,625.5 | 303.9 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 1,791.0 | 5.35× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 292.0 | 5.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,629.1 | 304.2 | 5.36× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 291.5 | 5.36× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,629.0 | 676.6 | 5.36× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.5 | 1,833.0 | 5.36× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,214.5 | 226.2 | 5.37× faster |
| Output reuse: not equal | 8 × 3, float64 | 362.5 | 67.5 | 5.37× faster |
| integer operator.matmul | 3 elements, int64 | 504.0 | 93.8 | 5.38× faster |
| Output reuse: greater | 8 × 3, float64 | 363.4 | 67.6 | 5.38× faster |
| nonzero | 1,024 elements | 2,388.5 | 444.3 | 5.38× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,819.6 | 4,055.7 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 542.0 | 5.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 361.9 | 67.2 | 5.39× faster |
| Output reuse: greater equal | 8 × 3, float64 | 363.1 | 67.4 | 5.39× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,284.2 | 608.6 | 5.40× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,505.8 | 649.5 | 5.40× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,636.9 | 303.1 | 5.40× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,323.0 | 5,612.5 | 5.40× faster |
| Output reuse: less | 8 × 3, float64 | 362.9 | 67.1 | 5.41× faster |
| clip | 1,024 elements | 1,921.2 | 355.0 | 5.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,353.6 | 250.0 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,707.9 | 500.0 | 5.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 500.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.5 | 292.0 | 5.42× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,646.2 | 1,225.1 | 5.42× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,573.5 | 842.2 | 5.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,729.1 | 6,018.8 | 5.44× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,663.0 | 1,225.1 | 5.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,584.0 | 291.0 | 5.44× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,214.0 | 21,900.2 | 5.44× faster |
| integer divide | 1,024 elements, int64 | 1,616.4 | 296.5 | 5.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 542.0 | 5.46× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 554.5 | 101.5 | 5.47× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 270.5 | 5.47× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,177.8 | 21,784.0 | 5.47× faster |
| integer true divide | 1,024 elements, int64 | 1,617.2 | 295.5 | 5.47× faster |
| Output reuse: stack | 8 × 3, float64 | 1,463.2 | 267.0 | 5.48× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,560.9 | 831.6 | 5.48× faster |
| random.randint | 1,024 elements | 8,418.5 | 1,534.1 | 5.49× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,837.5 | 516.7 | 5.49× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,355.4 | 1,702.3 | 5.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 249.9 | 5.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,604.4 | 291.5 | 5.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,273.0 | 412.5 | 5.51× faster |
| broadcast to | 1,024 elements | 1,391.1 | 252.2 | 5.52× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,879.8 | 702.5 | 5.52× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 670.9 | 121.4 | 5.53× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,393.2 | 975.6 | 5.53× faster |
| meshgrid | two 3-element vectors | 5,820.2 | 1,052.3 | 5.53× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,544.7 | 820.4 | 5.54× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,814.6 | 327.5 | 5.54× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,871.7 | 698.6 | 5.54× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,499.9 | 270.5 | 5.54× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 270.5 | 5.55× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 218,500.0 | 39,387.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 458.0 | 5.55× faster |
| Arguments: split axis | 512 × 3, float64 | 3,608.3 | 650.0 | 5.55× faster |
| broadcast to | 3 elements | 1,401.9 | 252.5 | 5.55× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,070.8 | 5,954.2 | 5.55× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,249.0 | 764.0 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,624.9 | 292.0 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 292.0 | 5.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 220,896.9 | 39,667.1 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,625.1 | 650.9 | 5.57× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,318.1 | 236.7 | 5.57× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,817.1 | 326.3 | 5.57× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,686.6 | 841.4 | 5.57× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 186,349.4 | 33,446.5 | 5.57× faster |
| interp.unordered | 1,024 elements | 52,966.6 | 9,504.4 | 5.57× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,833.4 | 508.4 | 5.57× faster |
| Arguments: split axis | 8 × 3, float64 | 3,540.4 | 635.1 | 5.57× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,817.9 | 325.8 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 250.1 | 5.58× faster |
| zeros like: dtype=float | 8 elements | 720.9 | 129.1 | 5.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,252.6 | 760.3 | 5.59× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,818.8 | 325.0 | 5.60× faster |
| argwhere | 1,024 elements | 3,752.8 | 670.6 | 5.60× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 312.5 | 5.60× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,168.6 | 27,163.4 | 5.60× faster |
| amax | 1,024 elements | 936.1 | 166.9 | 5.61× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,295.1 | 586.8 | 5.62× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,418.7 | 964.8 | 5.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 541.0 | 5.62× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 11,968.8 | 2,125.0 | 5.63× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,334.0 | 236.7 | 5.64× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,583.0 | 458.0 | 5.64× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 197,357.9 | 34,982.0 | 5.64× faster |
| Arguments: allclose atol | 512 × 3, float64 | 11,972.9 | 2,120.9 | 5.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 417.0 | 5.65× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,658.1 | 824.2 | 5.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,354.5 | 416.5 | 5.65× faster |
| zeros like: dtype=int | 8 elements | 731.3 | 129.2 | 5.66× faster |
| amin | 1,024 elements | 944.6 | 166.9 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.1 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 250.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| flatnonzero | 1,024 elements | 2,632.6 | 464.4 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 249.9 | 5.67× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 287,100.0 | 50,600.0 | 5.67× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,354.2 | 2,000.0 | 5.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 792.0 | 5.68× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 9,222.2 | 1,623.0 | 5.68× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,631.8 | 287.1 | 5.68× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,612.6 | 1,160.8 | 5.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,349.1 | 587.6 | 5.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,515.8 | 792.1 | 5.70× faster |
| Array method: any | 1,024 elements | 1,130.5 | 198.1 | 5.71× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,625.0 | 1,160.8 | 5.71× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,540.1 | 269.7 | 5.71× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,528.1 | 267.4 | 5.71× faster |
| zeros like: dtype=bool | 512 elements | 762.5 | 133.4 | 5.72× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,792.5 | 313.3 | 5.72× faster |
| tile | 1,024 elements | 1,905.7 | 333.0 | 5.72× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,788.3 | 312.5 | 5.72× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,448.2 | 951.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 458.1 | 5.73× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,247.9 | 566.6 | 5.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,395.5 | 417.0 | 5.74× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 250.1 | 5.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 333.1 | 5.76× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,918.6 | 506.9 | 5.76× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,005.0 | 174.5 | 5.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,645.5 | 459.0 | 5.76× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,005.7 | 174.5 | 5.76× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 197,643.0 | 34,268.6 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.5 | 1,833.5 | 5.77× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,498.1 | 605.3 | 5.78× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,261.4 | 1,083.4 | 5.78× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,662.5 | 287.5 | 5.78× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 198,937.5 | 34,390.8 | 5.78× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 500.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.5 | 417.0 | 5.79× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 27,833.4 | 4,791.6 | 5.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 459.0 | 5.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,875.0 | 666.9 | 5.81× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 27,854.1 | 4,791.6 | 5.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 9,323.4 | 1,603.1 | 5.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,192.2 | 204.7 | 5.82× faster |
| array split | 1,024 elements | 3,544.3 | 608.5 | 5.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,338.2 | 229.7 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,317.4 | 225.9 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.1 | 250.1 | 5.83× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,322.6 | 226.8 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.5 | 250.1 | 5.83× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 500.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.1 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.9 | 249.9 | 5.84× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 329.1 | 56.3 | 5.84× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,707.9 | 292.1 | 5.85× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,206.8 | 548.0 | 5.85× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,034.5 | 39,985.4 | 5.85× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,981.8 | 338.5 | 5.85× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,957.8 | 39,957.6 | 5.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.5 | 459.0 | 5.86× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,714.5 | 633.3 | 5.87× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 328.8 | 56.0 | 5.87× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 173,267.3 | 29,489.6 | 5.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 333.1 | 5.88× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 332.9 | 5.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,211.8 | 205.9 | 5.89× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,410.0 | 918.9 | 5.89× faster |
| split | 1,024 elements | 3,891.4 | 658.3 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,708.0 | 458.0 | 5.91× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,933.3 | 495.9 | 5.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 250.1 | 5.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 249.9 | 5.92× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 57,900.6 | 9,777.4 | 5.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.0 | 667.1 | 5.93× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,761.9 | 465.2 | 5.94× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 436.8 | 73.6 | 5.94× faster |
| Arguments: flip axis | 512 × 3, float64 | 916.7 | 154.2 | 5.95× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,238.5 | 1,217.3 | 5.95× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,178.9 | 39,200.8 | 5.95× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,328.8 | 223.3 | 5.95× faster |
| argsort | 3 elements, non-monotonic | 719.1 | 120.8 | 5.95× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,405.2 | 572.2 | 5.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,520.1 | 39,227.2 | 5.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,785.6 | 635.7 | 5.95× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 83.9 | 5.96× faster |
| in-place multiply | 3 elements | 500.0 | 83.9 | 5.96× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 418.9 | 70.3 | 5.96× faster |
| rad2deg | 1,024 elements | 1,275.6 | 214.0 | 5.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 417.5 | 70.0 | 5.96× faster |
| take | 3 elements | 587.6 | 98.3 | 5.98× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 436.2 | 72.9 | 5.98× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 436.2 | 72.9 | 5.98× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,463.2 | 244.5 | 5.99× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,280.4 | 1,049.3 | 5.99× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,802.6 | 635.1 | 5.99× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,228.4 | 539.0 | 5.99× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,205.7 | 201.2 | 5.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.1 | 458.5 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 437.5 | 72.9 | 6.00× faster |
| degrees | 1,024 elements | 1,277.5 | 212.9 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 499.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 419.6 | 69.8 | 6.01× faster |
| inner | 3 elements | 474.1 | 78.8 | 6.02× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,949.4 | 822.0 | 6.02× faster |
| argmax | 3 elements | 611.6 | 101.6 | 6.02× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 83.0 | 6.02× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,056.2 | 1,170.8 | 6.03× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,270.5 | 542.0 | 6.03× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 436.2 | 72.3 | 6.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,020.5 | 500.0 | 6.04× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,683.6 | 608.9 | 6.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,829.9 | 632.8 | 6.05× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,682.8 | 608.2 | 6.05× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 197,256.9 | 32,557.0 | 6.06× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,617.8 | 11,979.7 | 6.06× faster |
| deg2rad | 1,024 elements | 1,276.9 | 210.6 | 6.06× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 436.2 | 71.9 | 6.06× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 705.5 | 116.4 | 6.06× faster |
| Array method: mean | 3 elements | 1,198.3 | 197.5 | 6.07× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,845.9 | 304.2 | 6.07× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,291.5 | 542.0 | 6.07× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,627.0 | 597.2 | 6.07× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,270.5 | 209.1 | 6.08× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,074,700.0 | 670,333.2 | 6.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,520.5 | 250.1 | 6.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,306.5 | 214.5 | 6.09× faster |
| Arguments: flip axis | 8 × 3, float64 | 895.0 | 146.8 | 6.10× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 356,166.8 | 58,391.6 | 6.10× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,045,983.4 | 334,916.8 | 6.11× faster |
| isneginf | 1,024 elements | 1,169.0 | 191.4 | 6.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,292.0 | 375.0 | 6.11× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,670.3 | 2,234.0 | 6.12× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,639.8 | 594.8 | 6.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 970.8 | 158.3 | 6.13× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,660.3 | 270.5 | 6.14× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,061.6 | 824.0 | 6.14× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,342.4 | 544.1 | 6.14× faster |
| searchsorted | 3 elements | 597.0 | 97.1 | 6.15× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,766.7 | 612.5 | 6.15× faster |
| around | 3 elements | 613.1 | 99.7 | 6.15× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,664.1 | 270.5 | 6.15× faster |
| expand dims | 3 elements | 928.8 | 150.9 | 6.15× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,701.7 | 764.0 | 6.15× faster |
| expand dims | 1,024 elements | 926.5 | 150.4 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.0 | 250.1 | 6.16× faster |
| hstack | 3 elements | 824.9 | 133.8 | 6.16× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 443.9 | 72.0 | 6.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 250.1 | 6.17× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 431.7 | 70.0 | 6.17× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 359,097.3 | 58,194.4 | 6.17× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 430.5 | 69.7 | 6.18× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,404.6 | 389.2 | 6.18× faster |
| radians | 1,024 elements | 1,277.4 | 206.7 | 6.18× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 209.0 | 6.18× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,760.4 | 608.4 | 6.18× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 209.0 | 6.18× faster |
| operator.matmul | 3 elements | 518.1 | 83.7 | 6.19× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,226.2 | 197.9 | 6.20× faster |
| Output reuse: stack | 512 × 3, float64 | 6,063.3 | 978.4 | 6.20× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 26,013.7 | 4,194.3 | 6.20× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,061.4 | 977.2 | 6.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,063.3 | 977.2 | 6.20× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,291.0 | 207.9 | 6.21× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,883.3 | 10,921.5 | 6.22× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,625.0 | 421.8 | 6.22× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 26,027.7 | 4,180.7 | 6.23× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,427.1 | 389.5 | 6.23× faster |
| argmin | 3 elements | 618.5 | 99.3 | 6.23× faster |
| array split | 3 elements | 3,078.6 | 494.1 | 6.23× faster |
| in-place add | 3 elements | 520.5 | 83.5 | 6.24× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,562.5 | 250.1 | 6.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,562.5 | 250.0 | 6.25× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,472.1 | 715.0 | 6.25× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 364,875.0 | 58,325.0 | 6.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 903.3 | 144.4 | 6.26× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,977.4 | 316.0 | 6.26× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 321.9 | 51.4 | 6.26× faster |
| in-place subtract | 3 elements | 520.5 | 83.0 | 6.27× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 366,316.6 | 58,366.8 | 6.28× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 790.3 | 125.8 | 6.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,792.9 | 444.7 | 6.28× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,312.5 | 209.0 | 6.28× faster |
| split | 3 elements | 3,429.0 | 545.9 | 6.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,834.0 | 292.0 | 6.28× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,146.0 | 500.0 | 6.29× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 366,475.0 | 58,208.4 | 6.30× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,929.5 | 4,594.4 | 6.30× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,328.1 | 5,602.3 | 6.31× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,641.4 | 577.4 | 6.31× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 333,233.0 | 52,814.5 | 6.31× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 90,333.3 | 14,305.7 | 6.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 419.5 | 66.4 | 6.32× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 186,745.1 | 29,538.3 | 6.32× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,665.2 | 579.3 | 6.33× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 90,361.0 | 14,278.0 | 6.33× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 179,916.7 | 28,416.7 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 250.0 | 6.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 249.9 | 6.33× faster |
| Output reuse: right shift | 8 × 3, int64 | 418.5 | 66.0 | 6.34× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,639.2 | 573.1 | 6.35× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,682.9 | 736.7 | 6.36× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,363.3 | 685.8 | 6.36× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.5 | 209.1 | 6.38× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,045.8 | 1,575.0 | 6.38× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,718.4 | 426.1 | 6.38× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,946.7 | 775.2 | 6.38× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 209.0 | 6.38× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,419.5 | 1,003.6 | 6.40× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,942.4 | 20,453.8 | 6.40× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,523.8 | 705.3 | 6.41× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,937.5 | 458.0 | 6.41× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,837.9 | 20,355.9 | 6.43× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 23,250.0 | 3,611.0 | 6.44× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 23,302.1 | 3,614.5 | 6.45× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,089.5 | 479.2 | 6.45× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 190,557.5 | 29,552.6 | 6.45× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,572.8 | 709.0 | 6.45× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 191,261.8 | 29,633.0 | 6.45× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,084.8 | 167.9 | 6.46× faster |
| mean: empty rows | 576 elements | 3,491.8 | 538.2 | 6.49× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 23,264.0 | 3,583.3 | 6.49× faster |
| in-place true divide | 3 elements | 542.0 | 83.5 | 6.49× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 250.1 | 6.50× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,516.6 | 1,001.9 | 6.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,598.0 | 706.9 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,354.5 | 208.0 | 6.51× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.5 | 208.0 | 6.51× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,528.7 | 1,001.9 | 6.52× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 5,468.3 | 837.5 | 6.53× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 859.2 | 131.5 | 6.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,727.8 | 723.4 | 6.54× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 23,401.1 | 3,578.1 | 6.54× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,117.2 | 475.9 | 6.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,187.4 | 333.5 | 6.56× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,486.7 | 988.8 | 6.56× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 48,375.0 | 7,361.0 | 6.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,697.9 | 258.3 | 6.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 48,375.0 | 7,347.3 | 6.58× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,185.4 | 331.3 | 6.60× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 197,286.3 | 29,903.2 | 6.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,149.1 | 477.2 | 6.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.1 | 208.0 | 6.61× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,138.9 | 777.1 | 6.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,683.4 | 254.2 | 6.62× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 359,138.7 | 54,208.3 | 6.63× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 260,426.4 | 39,298.9 | 6.63× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,153.5 | 777.1 | 6.63× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 197,120.2 | 29,683.9 | 6.64× faster |
| linspace: dtype=int64 | 512 samples | 3,875.0 | 583.3 | 6.64× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 260,422.4 | 39,195.8 | 6.64× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 179,861.3 | 27,027.6 | 6.65× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,112.5 | 615.4 | 6.68× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 5,194.4 | 777.0 | 6.68× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 877.6 | 131.2 | 6.69× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,635.4 | 543.3 | 6.69× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,627.0 | 1,289.2 | 6.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,147.9 | 320.9 | 6.69× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,204.3 | 179.7 | 6.70× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,194.4 | 774.9 | 6.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 883.8 | 131.8 | 6.70× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 884.0 | 131.8 | 6.70× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,414.9 | 956.7 | 6.71× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,543.8 | 379.2 | 6.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,472.6 | 517.5 | 6.71× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,760.9 | 709.2 | 6.71× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,241.7 | 333.3 | 6.73× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,962.5 | 1,183.3 | 6.73× faster |
| Output reuse: radians | 512 × 3, float64 | 1,715.3 | 254.7 | 6.73× faster |
| diagflat | 32 elements | 2,574.9 | 381.2 | 6.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,479.5 | 515.0 | 6.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 666.0 | 6.76× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,599.8 | 976.6 | 6.76× faster |
| mean | 1,024 elements | 1,583.5 | 234.1 | 6.77× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,821.3 | 860.3 | 6.77× faster |
| dot | 3 elements | 369.1 | 54.5 | 6.77× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 196,755.0 | 29,065.1 | 6.77× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 209.1 | 6.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 3,774.7 | 557.3 | 6.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,554,283.4 | 671,516.6 | 6.78× faster |
| 3D vector dot product | pre-existing rows | 370.1 | 54.5 | 6.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,416.0 | 208.5 | 6.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.0 | 417.0 | 6.79× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,648.4 | 977.4 | 6.80× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,102.1 | 308.4 | 6.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,541.0 | 666.0 | 6.82× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 68,222.3 | 10,000.0 | 6.82× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 68,347.0 | 10,013.7 | 6.83× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 198,942.6 | 29,087.7 | 6.84× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,562.5 | 666.9 | 6.84× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.6 | 762.5 | 6.84× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,010.3 | 732.3 | 6.84× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 198,490.1 | 28,987.6 | 6.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 875.0 | 6.86× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,246.2 | 763.5 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| 2D vector dot product | pre-existing rows | 369.4 | 53.7 | 6.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,157.7 | 459.1 | 6.88× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 199,710.7 | 29,021.5 | 6.88× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,714.0 | 248.6 | 6.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,022.8 | 727.9 | 6.90× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,597.8 | 231.4 | 6.91× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 75,504.0 | 10,929.0 | 6.91× faster |
| Output reuse: round | 8 × 3, float64 | 565.6 | 81.9 | 6.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 208.0 | 6.91× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,599.1 | 231.0 | 6.92× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,076.2 | 21,894.4 | 6.95× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 12,027.7 | 1,729.2 | 6.96× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,064.4 | 1,015.2 | 6.96× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.5 | 500.0 | 6.96× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,999.2 | 5,600.2 | 6.96× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 850,058.4 | 121,916.6 | 6.97× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 847,608.2 | 121,558.2 | 6.97× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 282,750.0 | 40,550.0 | 6.97× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 209.0 | 6.98× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.0 | 417.0 | 6.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,499.9 | 500.0 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 416.0 | 7.01× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,341.4 | 761.5 | 7.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,459.0 | 208.0 | 7.02× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 7,577.1 | 1,078.5 | 7.03× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,541.3 | 645.8 | 7.03× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 7,584.2 | 1,078.5 | 7.03× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,414.3 | 343.0 | 7.04× faster |
| round | 3 elements | 603.2 | 85.7 | 7.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,520.5 | 500.0 | 7.04× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,715,466.8 | 242,941.8 | 7.06× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,194.3 | 735.5 | 7.06× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,716,858.4 | 242,983.4 | 7.07× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 358,758.4 | 50,633.4 | 7.09× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 198,230.5 | 27,899.3 | 7.11× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 12,041.7 | 1,694.5 | 7.11× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,686.9 | 236.9 | 7.12× faster |
| ones | 3 elements | 559.2 | 78.5 | 7.12× faster |
| unique: return index | 8 elements | 2,641.7 | 370.8 | 7.12× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,795.0 | 813.1 | 7.13× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 7,687.7 | 1,078.3 | 7.13× faster |
| Arguments: take clip | 512 × 3, float64 | 4,460.5 | 625.0 | 7.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,462.7 | 485.0 | 7.14× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,084,691.6 | 151,816.8 | 7.14× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,085,433.4 | 151,800.0 | 7.15× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,672.2 | 513.2 | 7.16× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 213,799.0 | 29,841.0 | 7.16× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 855.5 | 119.3 | 7.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,237.1 | 590.2 | 7.18× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 208.5 | 7.19× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,151.3 | 160.0 | 7.20× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,184,050.0 | 303,358.2 | 7.20× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 874.3 | 121.4 | 7.20× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,104.5 | 292.0 | 7.21× faster |
| Arguments: unique options | 512 elements | 20,537.5 | 2,847.9 | 7.21× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 7,777.1 | 1,078.3 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,184,000.0 | 302,775.0 | 7.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.4 | 291.7 | 7.23× faster |
| Output reuse: all | 512 × 3, float64 | 4,429.3 | 612.3 | 7.23× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,705.6 | 235.2 | 7.25× faster |
| ones like | 3 elements | 717.8 | 99.0 | 7.25× faster |
| fabs | 1,024 elements | 1,292.9 | 178.2 | 7.25× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,664.2 | 505.0 | 7.26× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,508.3 | 758.3 | 7.26× faster |
| 3D vector squared length | pre-existing rows | 387.0 | 53.3 | 7.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.1 | 625.0 | 7.27× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,710.8 | 235.4 | 7.27× faster |
| linspace: dtype=bool | 512 samples | 3,422.9 | 470.8 | 7.27× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,520.5 | 209.0 | 7.27× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,249.7 | 721.5 | 7.28× faster |
| Output reuse: sum | 8 × 3, float64 | 1,123.5 | 154.4 | 7.28× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,295.2 | 864.6 | 7.28× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,604.6 | 4,063.3 | 7.29× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 9,145.9 | 1,255.1 | 7.29× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,847.9 | 5,055.6 | 7.29× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,628.5 | 4,063.1 | 7.29× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,871.7 | 5,054.2 | 7.30× faster |
| squared length | 3 elements | 388.5 | 53.2 | 7.30× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,237.0 | 717.3 | 7.30× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,291.7 | 861.1 | 7.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,145.5 | 292.0 | 7.35× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 9,119.8 | 1,239.6 | 7.36× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 400.4 | 54.4 | 7.36× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,022.7 | 950.7 | 7.39× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,733.3 | 234.6 | 7.39× faster |
| 2D vector squared length | pre-existing rows | 388.2 | 52.4 | 7.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 208.0 | 7.41× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 208.0 | 7.41× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,708.5 | 500.0 | 7.42× faster |
| unique: return index | 512 elements | 13,631.3 | 1,837.5 | 7.42× faster |
| argmin | 1,024 elements | 1,301.1 | 175.1 | 7.43× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,361.3 | 2,601.7 | 7.44× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,391.3 | 2,600.6 | 7.46× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 364.9 | 48.8 | 7.47× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 262,405.9 | 35,028.8 | 7.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.1 | 417.0 | 7.49× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 262,177.8 | 34,909.4 | 7.51× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,288.1 | 703.4 | 7.52× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,876.6 | 515.6 | 7.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,063.9 | 673.3 | 7.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,062.8 | 672.9 | 7.52× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 401.7 | 53.4 | 7.52× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,733.6 | 362.4 | 7.54× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,880.4 | 2,104.2 | 7.55× faster |
| allclose | 1,024 elements | 10,768.5 | 1,426.1 | 7.55× faster |
| linspace: dtype=int64 | 8 samples | 3,020.8 | 400.0 | 7.55× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,142.7 | 151.2 | 7.56× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,921.2 | 2,105.0 | 7.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,476.6 | 459.0 | 7.57× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,514.8 | 990.2 | 7.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,069.8 | 43,570.1 | 7.60× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,347.1 | 702.9 | 7.61× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 331,142.9 | 43,492.8 | 7.61× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 171,191.2 | 22,432.8 | 7.63× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,039.6 | 1,575.0 | 7.64× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,338.1 | 698.2 | 7.65× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,225.9 | 682.7 | 7.65× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 250.0 | 7.67× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,147.9 | 279.2 | 7.69× faster |
| cumsum | 3 elements | 870.0 | 113.0 | 7.70× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,608.9 | 338.5 | 7.71× faster |
| Arguments: interp period | 8 elements | 5,493.5 | 712.2 | 7.71× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,591,283.2 | 335,858.4 | 7.72× faster |
| outer | 3 elements | 1,114.2 | 143.9 | 7.75× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,738.2 | 224.4 | 7.75× faster |
| Output reuse: amax | 8 × 3, float64 | 1,177.5 | 151.9 | 7.75× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,869.8 | 884.7 | 7.77× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 569.7 | 73.3 | 7.77× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,556.7 | 4,307.6 | 7.79× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 417.0 | 7.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,229.5 | 541.0 | 7.82× faster |
| vector norm: ord=1, axis=0 | 8 elements | 979.1 | 125.0 | 7.83× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,649.1 | 465.1 | 7.85× faster |
| isposinf | 1,024 elements | 1,492.4 | 190.1 | 7.85× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,120.6 | 651.3 | 7.86× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,116.2 | 650.6 | 7.86× faster |
| Array protocol: contains | 1,024 int64 elements | 1,177.7 | 149.8 | 7.86× faster |
| random.uniform | 3 elements | 1,065.5 | 135.4 | 7.87× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,108.3 | 140.8 | 7.87× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,871.8 | 490.7 | 7.89× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,409.0 | 812.3 | 7.89× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,120.1 | 141.8 | 7.90× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 307,291.8 | 38,841.6 | 7.91× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,979.5 | 250.1 | 7.92× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,733.0 | 345.1 | 7.92× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 307,741.6 | 38,833.4 | 7.92× faster |
| coplanar: integer points | 10,000 elements | 90,961.8 | 11,452.2 | 7.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,979.0 | 375.0 | 7.94× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,643.0 | 458.5 | 7.94× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,380.3 | 1,177.1 | 7.97× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 579,046.2 | 72,647.6 | 7.97× faster |
| outer | 1,024 elements | 8,281.3 | 1,038.1 | 7.98× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 167.1 | 7.98× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,334.0 | 167.1 | 7.99× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,652.5 | 457.2 | 7.99× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.5 | 520.5 | 8.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,646.6 | 454.6 | 8.02× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,097.5 | 261.5 | 8.02× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,788.2 | 222.7 | 8.03× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,768.7 | 220.0 | 8.04× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,041.6 | 2,612.5 | 8.05× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 270,218.3 | 33,489.9 | 8.07× faster |
| take | 1,024 elements | 2,908.5 | 360.4 | 8.07× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,687.5 | 456.4 | 8.08× faster |
| Output reuse: prod | 8 × 3, float64 | 1,104.5 | 136.6 | 8.09× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,526.7 | 188.7 | 8.09× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,695.4 | 456.6 | 8.09× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 270,701.4 | 33,415.3 | 8.10× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,778.9 | 20,130.3 | 8.14× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,155.3 | 878.8 | 8.14× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,479.2 | 304.2 | 8.15× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,252.6 | 642.9 | 8.17× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,917.0 | 1,458.0 | 8.17× faster |
| linspace: retstep=True | 512 samples | 2,866.7 | 350.0 | 8.19× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,615.8 | 19,857.0 | 8.24× faster |
| var | 1,024 elements | 5,157.9 | 625.5 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 333.1 | 8.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 333.0 | 8.26× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,481.3 | 300.0 | 8.27× faster |
| 3D vector squared distance | pre-existing rows | 635.2 | 76.7 | 8.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,145.5 | 499.9 | 8.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,172.3 | 47,867.9 | 8.30× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,888.1 | 468.2 | 8.30× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,716.5 | 206.7 | 8.31× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,282.4 | 47,789.5 | 8.31× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,893.1 | 467.2 | 8.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| std | 1,024 elements | 5,460.5 | 654.8 | 8.34× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 293,787.0 | 35,203.2 | 8.35× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,359.4 | 1,119.9 | 8.36× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,825.0 | 337.5 | 8.37× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,669.5 | 438.2 | 8.37× faster |
| isneginf | 3 elements | 816.5 | 97.5 | 8.37× faster |
| Output reuse: amin | 8 × 3, float64 | 1,189.0 | 141.9 | 8.38× faster |
| indices | 2 × 2 | 1,521.0 | 181.5 | 8.38× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,117.5 | 848.6 | 8.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 208.5 | 8.39× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,699.6 | 559.4 | 8.40× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,701.3 | 202.2 | 8.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 500.0 | 8.42× faster |
| squared distance | 3 elements | 645.1 | 76.5 | 8.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,445.9 | 645.8 | 8.43× faster |
| cross | 1,024 × 3 | 15,030.0 | 1,771.9 | 8.48× faster |
| cumprod | 3 elements | 817.2 | 96.3 | 8.49× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,757.6 | 557.7 | 8.53× faster |
| linspace: endpoint=False | 512 samples | 2,654.1 | 308.3 | 8.61× faster |
| linspace: dtype=bool | 8 samples | 2,797.9 | 325.0 | 8.61× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.61× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,854.0 | 1,375.0 | 8.62× faster |
| 2D vector squared distance | pre-existing rows | 638.7 | 74.0 | 8.63× faster |
| diagflat | 3 elements | 2,292.0 | 265.1 | 8.65× faster |
| Arguments: index memoryview | 8 × 3, float64 | 972.2 | 112.4 | 8.65× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,120.9 | 129.2 | 8.68× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,266.7 | 145.9 | 8.68× faster |
| Output reuse: any | 8 × 3, float64 | 1,127.5 | 129.6 | 8.70× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 167.1 | 8.73× faster |
| logical and: int64 / int scalar first | 576 elements | 1,100.9 | 125.7 | 8.76× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 13,062.3 | 1,491.7 | 8.76× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,113.6 | 17,348.1 | 8.77× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 400.5 | 45.6 | 8.78× faster |
| Output reuse: all | 8 × 3, float64 | 1,124.8 | 128.1 | 8.78× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,232.9 | 594.0 | 8.81× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,232.9 | 593.9 | 8.81× faster |
| logical and: int64 / int scalar | 576 elements | 1,099.7 | 124.8 | 8.81× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 400.9 | 45.4 | 8.83× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 799.0 | 90.4 | 8.84× faster |
| zeros like | 3 elements | 647.8 | 73.2 | 8.86× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,099.6 | 237.1 | 8.86× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,155.3 | 806.8 | 8.87× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,031.9 | 116.0 | 8.89× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,285.5 | 594.0 | 8.90× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,104.9 | 236.5 | 8.90× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,688.9 | 301.3 | 8.93× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,030.7 | 562.0 | 8.95× faster |
| Output reuse: any | 512 × 3, float64 | 4,115.3 | 459.1 | 8.96× faster |
| Output reuse: logical xor | 8 × 3, float64 | 882.6 | 98.4 | 8.97× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 209.1 | 8.97× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 167.1 | 8.98× faster |
| interp.periodic | 3 elements | 5,276.7 | 587.4 | 8.98× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,071.2 | 453.1 | 8.98× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,352.7 | 595.2 | 8.99× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,351.3 | 594.8 | 9.00× faster |
| ptp | 3 elements | 1,363.2 | 151.4 | 9.01× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,300.9 | 144.4 | 9.01× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,365.8 | 595.4 | 9.01× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,285.0 | 585.7 | 9.02× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,088.5 | 453.1 | 9.02× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,699.4 | 631.1 | 9.03× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,795.8 | 198.8 | 9.04× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,385.4 | 595.4 | 9.04× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,801.7 | 198.8 | 9.06× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,595.8 | 616.7 | 9.07× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,172.9 | 2,212.5 | 9.12× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.0 | 332.9 | 9.13× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,687.0 | 294.0 | 9.14× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,909.3 | 536.4 | 9.15× faster |
| linspace: retstep=True | 8 samples | 2,445.9 | 266.7 | 9.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 878.3 | 95.3 | 9.22× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 309,744.6 | 33,506.5 | 9.24× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,589.6 | 387.5 | 9.26× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 309,651.0 | 33,416.9 | 9.27× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 262,202.2 | 28,264.0 | 9.28× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,187.0 | 666.5 | 9.28× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,152.4 | 29,177.4 | 9.29× faster |
| prod | 3 elements | 850.2 | 91.5 | 9.30× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,169.0 | 29,098.0 | 9.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 263,055.7 | 28,195.8 | 9.33× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,681.6 | 608.4 | 9.34× faster |
| linspace: endpoint=False | 8 samples | 2,258.3 | 241.6 | 9.35× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,085.1 | 116.0 | 9.35× faster |
| any | 3 elements | 1,098.8 | 117.2 | 9.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,898.1 | 308.3 | 9.40× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,042.5 | 27,670.1 | 9.43× faster |
| 3D vector distance | pre-existing rows | 966.4 | 102.4 | 9.43× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,540.0 | 27,610.0 | 9.44× faster |
| Contour: bound column add | 40 × 2, float64 | 340.2 | 36.0 | 9.44× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,926.1 | 521.4 | 9.45× faster |
| distance | 3 elements | 970.8 | 102.7 | 9.45× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,284.6 | 27,518.7 | 9.46× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,904.1 | 27,654.0 | 9.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,004.1 | 27,541.5 | 9.48× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,440.4 | 152.0 | 9.48× faster |
| linspace: dtype=float64 | 512 samples | 3,041.7 | 320.9 | 9.48× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,097.3 | 115.7 | 9.48× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,189.9 | 125.4 | 9.49× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,748.5 | 27,586.1 | 9.49× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,321.7 | 139.2 | 9.50× faster |
| nansum | 1,024 elements, finite/NaN | 4,155.0 | 435.6 | 9.54× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,190.8 | 439.2 | 9.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,167.0 | 645.5 | 9.55× faster |
| isclose | 1,024 elements | 9,760.0 | 1,015.3 | 9.61× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 42,355.2 | 4,390.7 | 9.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,758.3 | 1,320.9 | 9.66× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,982.4 | 515.7 | 9.66× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,532.2 | 158.4 | 9.67× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 131,669.4 | 13,605.9 | 9.68× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 262,131.8 | 27,065.2 | 9.69× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 261,996.0 | 27,010.8 | 9.70× faster |
| linspace | 1,024 elements | 3,019.2 | 311.2 | 9.70× faster |
| Array method: all | 3 elements | 644.9 | 66.5 | 9.70× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,185.5 | 37,782.1 | 9.72× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,538.1 | 37,703.8 | 9.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 332.9 | 9.76× faster |
| 2D vector distance | pre-existing rows | 965.2 | 98.8 | 9.77× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 262,127.4 | 26,827.1 | 9.77× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,243.8 | 229.2 | 9.79× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,553.2 | 567.1 | 9.79× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 9,447.9 | 963.5 | 9.81× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,273.1 | 537.6 | 9.81× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,146.0 | 625.0 | 9.83× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 9,427.1 | 958.4 | 9.84× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,609.3 | 1,180.2 | 9.84× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,566.6 | 159.2 | 9.84× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 262,138.2 | 26,588.6 | 9.86× faster |
| Output reuse: take | 512 × 3, float64 | 3,819.1 | 387.1 | 9.87× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 99,417.3 | 10,064.3 | 9.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 875.6 | 88.3 | 9.91× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,362.6 | 540.0 | 9.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,550.0 | 1,262.5 | 9.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,564.6 | 1,262.5 | 9.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,250.1 | 625.0 | 10.00× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,673.5 | 566.6 | 10.01× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,613.5 | 160.8 | 10.03× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,093.7 | 308.3 | 10.03× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,258.3 | 225.0 | 10.04× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,581.3 | 157.5 | 10.04× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,192.8 | 118.5 | 10.06× faster |
| Output reuse: take | 8 × 3, float64 | 977.9 | 96.9 | 10.09× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,646.5 | 258.5 | 10.24× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,131.8 | 401.0 | 10.30× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,138.5 | 401.2 | 10.31× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,117.4 | 689.5 | 10.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,729.5 | 167.1 | 10.35× faster |
| clip | 3 elements | 1,202.7 | 115.8 | 10.39× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,027.8 | 14,622.2 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 625.0 | 10.40× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,042.0 | 292.0 | 10.42× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,520.5 | 625.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,521.0 | 625.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,542.0 | 625.0 | 10.47× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 154,041.9 | 14,714.3 | 10.47× faster |
| linspace: dtype=float64 | 8 samples | 2,625.0 | 250.0 | 10.50× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,442.8 | 895.8 | 10.54× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,047.9 | 193.3 | 10.59× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,764.4 | 444.8 | 10.71× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,647.0 | 153.3 | 10.74× faster |
| isposinf | 3 elements | 1,044.6 | 97.2 | 10.75× faster |
| roll | 1,024 elements | 3,522.2 | 326.5 | 10.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.1 | 292.0 | 10.85× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,070.4 | 24,960.1 | 10.86× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,062.2 | 24,955.8 | 10.86× faster |
| amax | 3 elements | 835.2 | 76.8 | 10.87× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,621.5 | 149.2 | 10.87× faster |
| linalg.norm | 3 elements | 676.0 | 61.7 | 10.96× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,058.5 | 24,702.2 | 10.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,055.6 | 24,701.0 | 10.97× faster |
| amin | 3 elements | 836.9 | 76.2 | 10.98× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,681.6 | 153.0 | 10.99× faster |
| 3D vector length (norm) | pre-existing rows | 678.7 | 61.7 | 11.00× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,087.1 | 643.9 | 11.01× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,181.0 | 379.7 | 11.01× faster |
| sum | 3 elements | 865.3 | 78.5 | 11.03× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,687.3 | 153.0 | 11.03× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 7,506.0 | 679.6 | 11.05× faster |
| 2D vector length (norm) | pre-existing rows | 676.7 | 60.7 | 11.15× faster |
| squared length | 16,384 values, stepped bool | 5,452.0 | 483.3 | 11.28× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,122.3 | 19,160.2 | 11.33× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,633.4 | 19,156.1 | 11.36× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 7,712.3 | 678.5 | 11.37× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 7,825.0 | 685.0 | 11.42× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,400.0 | 645.8 | 11.46× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 311,125.0 | 27,133.4 | 11.47× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,046.0 | 18,926.7 | 11.47× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,230.5 | 107.2 | 11.48× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,527.6 | 18,929.9 | 11.49× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 313,775.0 | 27,291.6 | 11.50× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,066.7 | 266.7 | 11.50× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,038.1 | 89.9 | 11.55× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 7,917.9 | 684.8 | 11.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 209.0 | 11.56× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,813.3 | 413.8 | 11.63× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,200.0 | 446.4 | 11.65× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 41,153.0 | 3,528.0 | 11.66× faster |
| random.randint | 3 elements | 2,205.1 | 188.2 | 11.71× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,401.1 | 802.1 | 11.72× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,604.7 | 136.1 | 11.79× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 41,055.6 | 3,458.3 | 11.87× faster |
| Arguments: size axis | 512 × 3, float64 | 1,293.7 | 108.4 | 11.93× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,031.4 | 86.4 | 11.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,822.9 | 1,233.3 | 12.02× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,125.6 | 342.5 | 12.05× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,092.6 | 12,523.8 | 12.14× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,015.2 | 12,496.0 | 12.17× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 366,516.6 | 30,100.0 | 12.18× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,310.9 | 12,497.2 | 12.19× faster |
| interp | 1,024 elements | 4,969.5 | 407.6 | 12.19× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 457,240.6 | 37,391.6 | 12.23× faster |
| mean | 3 elements | 1,377.9 | 112.4 | 12.26× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,100.7 | 333.3 | 12.30× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 373,883.2 | 30,350.0 | 12.32× faster |
| Arguments: size axis | 8 × 3, float64 | 1,273.5 | 103.3 | 12.32× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 373,650.0 | 30,291.6 | 12.34× faster |
| any | 1,024 elements | 1,490.5 | 120.8 | 12.34× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,092.0 | 331.6 | 12.34× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,058.6 | 407.8 | 12.40× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 378,600.0 | 30,316.6 | 12.49× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,504.1 | 279.2 | 12.55× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,753.5 | 218.9 | 12.58× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,525.0 | 120.9 | 12.61× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,945.1 | 153.3 | 12.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,854.5 | 459.0 | 12.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,854.0 | 458.5 | 12.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,854.5 | 458.1 | 12.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,875.0 | 458.1 | 12.82× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 138,691.8 | 10,791.8 | 12.85× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,123.9 | 319.8 | 12.90× faster |
| determinant | 3 × 3 | 1,448.0 | 111.8 | 12.95× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 41,764.0 | 3,222.3 | 12.96× faster |
| linalg.det | 3 × 3 | 1,453.7 | 111.8 | 13.00× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,796.6 | 16,292.1 | 13.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 249.9 | 13.09× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,880.4 | 16,202.0 | 13.14× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 41,611.3 | 3,152.7 | 13.20× faster |
| Output reuse: mean | 8 × 3, float64 | 2,045.3 | 154.7 | 13.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,252.0 | 169.3 | 13.30× faster |
| Output reuse: isneginf | 8 × 3, float64 | 758.4 | 57.0 | 13.31× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,370.4 | 402.8 | 13.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,254.2 | 168.9 | 13.34× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 41,486.0 | 3,097.3 | 13.39× faster |
| sum | 128 values, packed bool | 1,250.6 | 93.3 | 13.40× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,654.1 | 2,287.5 | 13.40× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,263.1 | 2,630.6 | 13.40× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,354.4 | 250.1 | 13.41× faster |
| sum | 16,384 values, packed bool | 4,729.9 | 349.4 | 13.54× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 415,616.6 | 30,666.8 | 13.55× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,208.1 | 458.0 | 13.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,749.9 | 129.0 | 13.57× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 68,170.0 | 5,018.1 | 13.58× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,072,116.6 | 299,300.0 | 13.61× faster |
| Output reuse: clip | 8 × 3, float64 | 1,173.6 | 86.3 | 13.61× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 459.0 | 13.62× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 106,402.6 | 7,805.3 | 13.63× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,038,158.4 | 149,408.4 | 13.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,250.0 | 458.1 | 13.64× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,335.2 | 464.3 | 13.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 458.0 | 13.65× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 249.9 | 13.67× faster |
| unique: return counts | 8 elements | 4,406.3 | 320.8 | 13.74× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,482.8 | 107.5 | 13.79× faster |
| argwhere | 3 elements | 1,267.6 | 91.9 | 13.80× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,310.4 | 2,260.4 | 13.85× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,638.7 | 3,000.0 | 13.88× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 106,222.3 | 7,652.7 | 13.88× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,380.3 | 387.1 | 13.90× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,166.7 | 2,958.3 | 13.92× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,918.8 | 137.5 | 13.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 250.1 | 14.00× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,965.4 | 425.8 | 14.01× faster |
| all | 3 elements | 1,064.3 | 75.7 | 14.05× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 60,665.3 | 4,299.3 | 14.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,292.0 | 375.0 | 14.11× faster |
| tile | 3 elements | 1,639.1 | 116.0 | 14.12× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 106,430.3 | 7,500.0 | 14.19× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 16,155.3 | 1,136.4 | 14.22× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 106,416.7 | 7,472.0 | 14.24× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,425.9 | 99.9 | 14.27× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,679.9 | 186.1 | 14.40× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 268,191.6 | 18,570.4 | 14.44× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,030.4 | 347.6 | 14.47× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,018.2 | 139.3 | 14.49× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 268,474.5 | 18,486.5 | 14.52× faster |
| linspace | 3 elements | 2,311.5 | 158.7 | 14.56× faster |
| normalize | 3 elements | 1,098.2 | 75.3 | 14.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,647.8 | 18,524.4 | 14.61× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,767.5 | 18,450.1 | 14.62× faster |
| roll | 3 elements | 3,328.4 | 227.6 | 14.62× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,643.0 | 18,497.0 | 14.63× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,135.1 | 419.2 | 14.64× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,335.8 | 18,351.4 | 14.68× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,725.0 | 525.0 | 14.71× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,708.3 | 2,289.6 | 14.72× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,737.5 | 18,312.1 | 14.73× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,801.2 | 2,629.4 | 14.76× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,132.8 | 144.4 | 14.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,542.0 | 375.0 | 14.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,305.0 | 18,217.7 | 14.78× faster |
| 3D vector normalization | pre-existing rows | 1,119.7 | 75.3 | 14.87× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,466.7 | 1,841.6 | 14.91× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,448.0 | 1,839.5 | 14.92× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 75,087.9 | 5,018.3 | 14.96× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,322.6 | 420.6 | 15.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,022.9 | 2,262.5 | 15.04× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 5,093.6 | 337.7 | 15.08× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,538,925.0 | 299,341.8 | 15.16× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,268,808.4 | 149,408.4 | 15.19× faster |
| 2D vector normalization | pre-existing rows | 1,119.7 | 73.7 | 15.19× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,548.0 | 1,808.3 | 15.23× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 13,602.1 | 891.7 | 15.25× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,872.9 | 1,808.4 | 15.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,792.0 | 375.0 | 15.45× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,915.3 | 381.9 | 15.49× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 13,102.1 | 841.7 | 15.57× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,315.1 | 146.2 | 15.84× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,490.5 | 156.8 | 15.89× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,127.6 | 320.7 | 15.99× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,883.5 | 428.4 | 16.07× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,835.5 | 425.0 | 16.08× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 16,193.2 | 992.5 | 16.32× faster |
| Output reuse: var | 8 × 3, float64 | 5,027.8 | 307.8 | 16.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,458.0 | 334.0 | 16.34× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,427.1 | 760.4 | 16.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 16,242.5 | 992.4 | 16.37× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 16,257.5 | 988.6 | 16.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,833.5 | 354.5 | 16.46× faster |
| Arguments: unique equal nan | 8 elements | 4,314.7 | 262.2 | 16.46× faster |
| Arguments: unique options | 8 elements | 7,633.3 | 463.4 | 16.47× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,707.4 | 767.9 | 16.55× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 295,294.3 | 17,746.4 | 16.64× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,741.4 | 1,666.6 | 16.65× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 295,668.1 | 17,733.6 | 16.67× faster |
| nanmax | 3 elements, finite/NaN | 1,547.5 | 92.8 | 16.67× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 296,291.7 | 17,769.3 | 16.67× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 296,349.9 | 17,720.7 | 16.72× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,295.9 | 1,570.9 | 16.74× faster |
| random.seed | seed value | 1,520.6 | 90.4 | 16.82× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,393.8 | 1,566.6 | 16.85× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,058.3 | 1,541.7 | 16.90× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,958.0 | 292.1 | 16.97× faster |
| nanmin | 3 elements, finite/NaN | 1,537.2 | 90.5 | 16.98× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,379.1 | 1,541.7 | 17.11× faster |
| Output reuse: isposinf | 8 × 3, float64 | 978.6 | 56.8 | 17.24× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,041.5 | 292.0 | 17.27× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,097.1 | 348.9 | 17.48× faster |
| Output reuse: std | 8 × 3, float64 | 5,300.7 | 299.6 | 17.69× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,294.7 | 622.9 | 18.13× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,589.4 | 11,983.1 | 18.16× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,966.7 | 162.5 | 18.26× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 217,692.2 | 11,889.5 | 18.31× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,247.4 | 284.3 | 18.46× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,038.1 | 160.2 | 18.97× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,562.5 | 292.0 | 19.05× faster |
| Arguments: var correction | 8 × 3, float64 | 5,207.9 | 269.9 | 19.30× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,646.0 | 292.0 | 19.34× faster |
| Array protocol: contains | 3 int64 elements | 986.7 | 50.8 | 19.43× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,883.8 | 147.0 | 19.62× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 282,599.8 | 14,305.1 | 19.76× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,420.9 | 679.2 | 19.76× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 283,586.7 | 14,282.2 | 19.86× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 281,624.8 | 14,075.1 | 20.01× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 281,270.7 | 14,053.0 | 20.01× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,356.8 | 506.0 | 20.47× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,673.4 | 10,925.3 | 20.56× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,609.2 | 10,910.2 | 20.59× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,534.6 | 10,354.0 | 20.82× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 211,989.8 | 10,165.2 | 20.85× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 228,502.6 | 10,927.4 | 20.91× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 228,530.0 | 10,894.7 | 20.98× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,644.6 | 10,241.7 | 21.06× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,825.7 | 10,149.2 | 21.07× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,101.9 | 10,040.6 | 21.12× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,867.4 | 10,091.1 | 21.19× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,625.2 | 10,136.3 | 21.37× faster |
| unique: return counts | 512 elements | 7,541.6 | 352.1 | 21.42× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,547.8 | 257.7 | 21.53× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,159.7 | 239.0 | 21.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,540.1 | 10,026.4 | 21.60× faster |
| Arguments: std correction | 8 × 3, float64 | 5,472.9 | 245.0 | 22.34× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,273.1 | 101.1 | 22.47× faster |
| unique | 3 elements | 3,583.0 | 158.2 | 22.65× faster |
| nansum | 3 elements, finite/NaN | 2,125.1 | 93.8 | 22.67× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,431.6 | 237.8 | 22.84× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 3,789.4 | 160.8 | 23.56× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,195.0 | 157.9 | 26.56× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,367.6 | 9,115.2 | 27.14× faster |
| coplanar: integer points | 576 elements | 18,864.5 | 693.3 | 27.21× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,175.8 | 152.5 | 27.38× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,407.7 | 9,022.6 | 27.42× faster |
| unique | 1,024 elements | 13,640.4 | 487.8 | 27.96× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,864.9 | 1,323.9 | 28.60× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,515.1 | 361.9 | 29.06× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,875.3 | 528.0 | 30.07× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,295.8 | 597.9 | 30.60× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,776.2 | 253.9 | 30.63× faster |
| Arguments: isclose atol | 8 × 3, float64 | 7,795.3 | 253.6 | 30.73× faster |
| unique: axis=0, return index | 8 × 2 | 13,093.7 | 425.0 | 30.81× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 337,027.4 | 10,765.6 | 31.31× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 337,093.9 | 10,698.2 | 31.51× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,812.4 | 6,302.1 | 32.18× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 309,981.8 | 9,497.9 | 32.64× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 27,604.1 | 843.7 | 32.72× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 310,129.4 | 9,414.6 | 32.94× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,091.6 | 852.1 | 32.97× faster |
| unique: axis=0, return counts | 8 × 2 | 14,762.5 | 437.5 | 33.74× faster |
| unique: axis=0, return counts | 512 × 2 | 146,770.8 | 3,933.3 | 37.31× faster |
| std | 3 elements | 4,742.7 | 124.9 | 37.97× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 8,780.2 | 228.5 | 38.42× faster |
| isclose | 3 elements | 7,521.6 | 194.5 | 38.68× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 165,012.4 | 4,112.5 | 40.12× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 60,973.1 | 1,392.4 | 43.79× faster |
| unique: axis=0, return index | 512 × 2 | 157,197.9 | 3,433.3 | 45.79× faster |
| var | 3 elements | 4,421.1 | 93.0 | 47.53× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 311,711.1 | 6,494.1 | 48.00× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 311,827.6 | 6,423.1 | 48.55× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 8,709.1 | 176.6 | 49.32× faster |
| Arguments: allclose atol | 8 × 3, float64 | 8,725.6 | 176.3 | 49.51× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,331.7 | 4,828.6 | 50.39× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,267.3 | 4,825.2 | 50.42× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,218.9 | 4,741.1 | 51.30× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,340.7 | 4,709.6 | 51.67× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 322,103.2 | 5,781.0 | 55.72× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 295,295.5 | 5,224.2 | 56.52× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 322,210.0 | 5,675.1 | 56.78× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 295,431.3 | 5,141.7 | 57.46× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 298,850.5 | 4,847.6 | 61.65× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 298,965.0 | 4,723.0 | 63.30× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 9,688.8 | 148.6 | 65.18× faster |
| allclose | 3 elements | 8,514.5 | 125.8 | 67.67× faster |
| 3D vector cross product | pre-existing rows | 9,538.1 | 79.3 | 120.24× faster |
| cross | 3 elements | 9,550.8 | 79.3 | 120.41× faster |
| Array protocol: repr | 3 int64 elements | 9,950.6 | 81.8 | 121.67× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,375.6 | 133.9 | 189.58× faster |
| coplanar | 4 points | 11,724.1 | 49.9 | 234.97× faster |
| coplanar | 1,024 points | 702,762.4 | 1,083.3 | 648.70× faster |
| get vector math | Python setting | — | 41.8 | — |
| set vector math | Python setting | — | 40.8 | — |
| vector math | Python setting | — | 766.5 | — |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental and public output-reuse timings use six alternating 200-call batches per backend.
Shape cases reorder or remove axes; sorts use non-monotonic input.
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
