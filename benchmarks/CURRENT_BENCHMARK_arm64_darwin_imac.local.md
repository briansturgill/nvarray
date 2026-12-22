# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-22 07:46 MST on **imac.local**

Transcendental math: **scalar default**

**8813 benchmark measurements** · **4405 NumPy comparisons**

nvarray faster than NumPy: **4194/4405**
Output reuse at or above 2.0× NumPy: **874/1070**
Median nvarray vs NumPy: **2.98× faster** · Average nvarray vs NumPy: **4.68× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 4,013.7 | 46,111.0 | 11.49× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 1,817.8 | 10,880.1 | 5.99× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 1,765.2 | 6,943.2 | 3.93× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,459.0 | 8,000.1 | 3.25× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,291.7 | 52,833.3 | 3.06× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,347.4 | 52,930.3 | 3.05× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,472.0 | 52,875.0 | 3.03× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,514.0 | 52,902.7 | 3.02× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,222.4 | 51,555.3 | 2.99× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,180.7 | 51,416.7 | 2.99× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,277.7 | 51,652.7 | 2.99× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,222.0 | 51,402.7 | 2.98× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,388.7 | 51,597.3 | 2.97× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,361.0 | 51,513.7 | 2.97× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,043.7 | 8,212.5 | 2.70× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 16,847.3 | 41,902.6 | 2.49× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 17,166.7 | 41,847.3 | 2.44× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 2,823.4 | 6,819.4 | 2.42× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 2,821.4 | 6,805.5 | 2.41× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 2,916.7 | 6,843.3 | 2.35× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 2,920.6 | 6,837.3 | 2.34× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 2,996.0 | 6,998.1 | 2.34× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 2,994.0 | 6,986.1 | 2.33× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,019.9 | 6,825.4 | 2.26× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,105.1 | 6,974.2 | 2.25× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,029.8 | 6,803.6 | 2.25× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,117.1 | 6,968.3 | 2.24× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,588.5 | 21,432.4 | 2.02× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,153.0 | 100,013.7 | 1.99× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,236.0 | 100,083.3 | 1.99× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,277.7 | 100,069.3 | 1.99× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,666.7 | 21,208.4 | 1.99× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,430.7 | 100,027.7 | 1.98× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,097.0 | 98,791.7 | 1.97× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,944.3 | 98,458.3 | 1.97× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,166.7 | 98,694.3 | 1.97× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,083.3 | 98,458.3 | 1.97× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,236.0 | 98,750.0 | 1.97× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,319.7 | 98,722.4 | 1.96× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,101.1 | 12,714.3 | 1.79× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,113.0 | 12,696.4 | 1.78× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,267.9 | 12,922.7 | 1.78× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,184.6 | 12,773.7 | 1.78× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,261.9 | 12,898.7 | 1.78× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,232.2 | 12,755.8 | 1.76× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,297.6 | 12,750.0 | 1.75× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,386.9 | 12,898.7 | 1.75× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,386.9 | 12,875.0 | 1.74× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,309.4 | 12,726.3 | 1.74× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,402.7 | 30,236.0 | 1.74× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,333.3 | 29,833.3 | 1.72× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,569.3 | 30,222.3 | 1.72× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 283.1 | 485.4 | 1.71× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,500.0 | 29,777.7 | 1.70× slower |
| arange: integer step **NumPy wins** | 10,000 elements | 1,747.6 | 2,959.7 | 1.69× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,486.3 | 29,319.7 | 1.68× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 295.9 | 493.7 | 1.67× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,583.3 | 29,291.6 | 1.67× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,513.6 | 28,736.3 | 1.64× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,639.0 | 28,708.3 | 1.63× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 44.2 | 59.6 | 1.35× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 44.2 | 59.3 | 1.34× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 39,002.1 | 51,660.4 | 1.32× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 1,468.6 | 1,809.9 | 1.23× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 4,927.1 | 5,895.9 | 1.20× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 3,969.7 | 4,731.1 | 1.19× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 3,984.8 | 4,723.5 | 1.19× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 4,963.5 | 5,880.3 | 1.18× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 46,889.0 | 54,944.7 | 1.17× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 46,875.0 | 54,902.7 | 1.17× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 46,916.7 | 54,930.3 | 1.17× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 46,916.7 | 54,888.7 | 1.17× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 9,447.9 | 10,875.0 | 1.15× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 9,473.9 | 10,885.4 | 1.15× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 80,875.0 | 90,972.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 80,888.7 | 90,888.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 80,958.3 | 90,958.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 81,000.0 | 91,000.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 80,972.3 | 90,958.3 | 1.12× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 41,250.0 | 46,291.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 80,986.3 | 90,847.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,152.7 | 90,958.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 81,166.7 | 90,958.4 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,180.3 | 90,958.4 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,097.0 | 90,861.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,264.0 | 90,930.6 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,194.3 | 90,833.4 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,208.3 | 90,847.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,305.3 | 90,944.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,277.6 | 90,903.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,236.0 | 90,847.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,278.0 | 90,889.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,278.0 | 90,889.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,333.3 | 90,875.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,347.0 | 90,888.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,402.7 | 90,944.3 | 1.12× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,527.7 | 30,750.0 | 1.12× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 461.5 | 515.4 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,361.0 | 90,833.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,458.4 | 90,861.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 81,500.0 | 90,833.4 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,527.7 | 90,861.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,444.7 | 90,764.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,555.7 | 30,708.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,472.3 | 90,791.6 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,486.3 | 90,778.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,555.3 | 90,833.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,583.3 | 30,708.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,528.0 | 90,750.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,625.0 | 30,708.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,639.0 | 30,722.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,611.3 | 30,680.7 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,625.0 | 30,680.7 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,666.7 | 30,722.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,680.7 | 30,736.0 | 1.11× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 576 × 3 | 2,657.2 | 2,948.8 | 1.11× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 475.0 | 527.1 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,694.3 | 30,694.7 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,708.4 | 30,694.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,722.4 | 30,708.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,680.3 | 30,625.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,764.0 | 30,708.3 | 1.11× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 576 × 3 | 2,665.9 | 2,947.4 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,777.7 | 30,708.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,791.7 | 30,694.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,694.7 | 30,583.4 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,819.3 | 30,708.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,694.4 | 30,569.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,778.0 | 30,653.0 | 1.10× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 686.0 | 757.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,805.7 | 30,666.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,750.0 | 30,597.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,847.0 | 30,680.6 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,750.0 | 30,569.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,764.0 | 30,583.3 | 1.10× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,250.0 | 45,430.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,875.0 | 30,680.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,902.7 | 30,708.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,916.7 | 30,694.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,902.7 | 30,666.7 | 1.10× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 41,444.7 | 45,486.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,944.3 | 30,653.0 | 1.10× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 46,805.7 | 51,041.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 10,898.9 | 11,875.0 | 1.09× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 46,889.0 | 50,986.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,875.0 | 11,821.4 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 10,922.7 | 11,869.1 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,815.4 | 11,744.1 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,815.6 | 11,738.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 10,833.3 | 11,750.0 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,833.4 | 11,750.0 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,821.4 | 11,726.1 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 10,827.4 | 11,726.1 | 1.08× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 10,000.0 | 10,825.7 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,922.6 | 11,821.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 10,976.2 | 11,875.0 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,916.7 | 11,809.6 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,922.7 | 11,815.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,922.6 | 11,809.6 | 1.08× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 10,053.1 | 10,867.5 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,153.0 | 9,893.7 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,011.9 | 11,863.1 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,970.3 | 11,815.6 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,964.3 | 11,797.6 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 11,005.9 | 11,839.3 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,970.3 | 11,797.6 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,988.1 | 11,809.6 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,994.0 | 11,809.6 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,053.6 | 11,869.1 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,976.2 | 11,785.7 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,994.0 | 11,797.7 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,113.1 | 11,839.3 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 11,077.4 | 11,791.6 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 11,089.3 | 11,779.7 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 11,113.1 | 11,803.6 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 11,136.9 | 11,827.4 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,113.1 | 11,779.7 | 1.06× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,965.9 | 10,537.9 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,023.8 | 4,200.4 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,027.8 | 4,200.4 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,027.8 | 4,198.4 | 1.04× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 10,007.6 | 10,428.0 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,021.8 | 4,190.5 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 691.4 | 718.9 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 4,035.7 | 4,186.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.6 | 61.8 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,041.7 | 4,186.5 | 1.04× slower |
| stack: rank 3, int64, contiguous, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 16,889.0 | 17,486.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.6 | 61.6 | 1.03× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 10,007.5 | 10,284.1 | 1.03× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 10,037.9 | 10,306.8 | 1.03× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,388.8 | 18,875.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,109.1 | 4,216.2 | 1.03× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,111.1 | 4,212.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,132.9 | 4,218.2 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,134.9 | 4,216.2 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,135.0 | 4,210.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,142.9 | 4,218.2 | 1.02× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 41,152.7 | 41,833.3 | 1.02× slower |
| pow **NumPy wins** | 1,024 elements | 7,674.0 | 7,784.7 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,674.6 | 7,783.9 | 1.01× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,423.7 | 18,659.7 | 1.01× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 411.7 | 416.7 | 1.01× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,027.7 | 41,388.7 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,200.4 | 4,216.3 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,202.4 | 4,218.2 | 1.00× slower |
| asarray **NumPy wins** | 3 elements | 59.9 | 60.1 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,188.5 | 4,198.4 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 9 | 4,186.5 | 4,194.4 | 1.00× slower |
| asarray **NumPy wins** | 1,024 elements | 59.8 | 59.9 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,198.4 | 4,200.4 | 1.00× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,202.4 | 4,202.4 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,212.3 | 4,212.3 | 1.00× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.5 | 13,208.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | 1.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,200.4 | 4,196.4 | 1.00× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 15,427.7 | 15,392.0 | 1.00× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 10,007.5 | 9,958.4 | 1.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,220.2 | 4,198.4 | 1.01× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,963.9 | 9,886.6 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,699.9 | 6,639.5 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,226.2 | 4,186.5 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.5 | 13,208.0 | 1.01× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 10,034.1 | 9,928.0 | 1.01× faster |
| arctan2 | 1,024 elements | 6,823.6 | 6,748.2 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.5 | 21,834.0 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,232.1 | 4,182.6 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,270.5 | 12,125.0 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,236.1 | 4,184.5 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.5 | 11,708.5 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,613.3 | 10,467.1 | 1.01× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 308,150.0 | 303,800.0 | 1.01× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 7,950.7 | 7,822.0 | 1.02× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 7,897.7 | 7,757.6 | 1.02× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 28,046.2 | 27,545.0 | 1.02× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,870.3 | 9,690.1 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,104.5 | 9,917.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,291.4 | 21,875.0 | 1.02× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 7,962.2 | 7,803.1 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,045.1 | 11,800.6 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,609.8 | 6,470.8 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,271.9 | 4,180.6 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 211.9 | 207.3 | 1.02× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 7,954.5 | 7,769.0 | 1.02× faster |
| arcsinh | 1,024 elements | 7,276.8 | 7,105.3 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,289.7 | 4,186.5 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 13,125.0 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,818.8 | 7,622.7 | 1.03× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,409.7 | 17,930.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,169.1 | 5,999.8 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,084.0 | 11,749.9 | 1.03× faster |
| arcsin | 1,024 elements | 4,532.0 | 4,405.8 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,751.2 | 9,470.6 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.1 | 12,333.5 | 1.03× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,166.6 | 6,954.5 | 1.03× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 311,800.0 | 302,333.4 | 1.03× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,383.7 | 5,219.4 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,167.0 | 1.03× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,395.4 | 5,227.5 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,321.4 | 4,182.5 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,327.4 | 4,186.5 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,321.4 | 4,178.6 | 1.03× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,451.3 | 17,826.3 | 1.04× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,327.4 | 4,180.6 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,422.9 | 5,232.2 | 1.04× faster |
| log1p | 1,024 elements | 4,589.4 | 4,427.3 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 9,958.5 | 1.04× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,174.3 | 6,901.5 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.4 | 9,958.5 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.9 | 9,208.0 | 1.04× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,364.5 | 8,994.7 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,660.8 | 9,275.8 | 1.04× faster |
| Arguments: sort axis | 512 × 3, float64 | 54,083.3 | 51,666.7 | 1.05× faster |
| Array method: tolist | 3 elements | 112.9 | 107.7 | 1.05× faster |
| Array method: reshape | 1,024 elements | 143.4 | 136.8 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,937.6 | 1.05× faster |
| arccos | 1,024 elements | 4,172.6 | 3,977.1 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 8,028.8 | 7,651.9 | 1.05× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,125.0 | 6,787.9 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,783.1 | 5,497.8 | 1.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 16,458.3 | 15,597.3 | 1.06× faster |
| tan | 1,024 elements | 3,560.9 | 3,374.4 | 1.06× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,577.7 | 6,222.9 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 7,208.4 | 1.06× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 7,871.2 | 7,428.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 8,583.0 | 1.06× faster |
| sinh | 1,024 elements | 3,503.2 | 3,286.4 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.5 | 8,833.0 | 1.07× faster |
| arctan | 1,024 elements | 3,991.1 | 3,725.6 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,924.4 | 3,653.5 | 1.07× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,782.5 | 6,309.2 | 1.08× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 7,981.1 | 7,420.5 | 1.08× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,145.4 | 4,781.1 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 205.3 | 190.6 | 1.08× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,369.7 | 8,671.9 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,375.0 | 6,812.5 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,698.6 | 4,334.6 | 1.08× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 16,972.0 | 15,652.7 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,656.0 | 4,291.4 | 1.08× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 319,358.4 | 293,633.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.7 | 1.09× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 936.3 | 859.9 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,651.5 | 4,270.4 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,833.5 | 1.09× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,088.5 | 997.2 | 1.09× faster |
| log10 | 1,024 elements | 3,579.8 | 3,279.1 | 1.09× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,049.3 | 6,443.2 | 1.09× faster |
| exp | 1,024 elements | 2,765.9 | 2,524.9 | 1.10× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 646,408.2 | 589,850.0 | 1.10× faster |
| log2 | 1,024 elements | 3,308.3 | 3,008.9 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,333.9 | 8,479.5 | 1.10× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,440.9 | 8,576.3 | 1.10× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,087.3 | 987.0 | 1.10× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,092.7 | 991.5 | 1.10× faster |
| log | 1,024 elements | 3,254.1 | 2,952.3 | 1.10× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,475.0 | 4,048.2 | 1.11× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 664,191.6 | 600,325.0 | 1.11× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 671,758.4 | 607,075.0 | 1.11× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,468.7 | 8,548.6 | 1.11× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,503.5 | 8,565.9 | 1.11× faster |
| expm1 | 1,024 elements | 3,241.7 | 2,921.7 | 1.11× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,479.2 | 8,541.7 | 1.11× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,090.1 | 982.2 | 1.11× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,390.0 | 1,252.3 | 1.11× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,454.9 | 8,517.3 | 1.11× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 670,216.6 | 603,016.8 | 1.11× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,524.2 | 8,562.5 | 1.11× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,080.7 | 971.5 | 1.11× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,750.0 | 5,167.0 | 1.11× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,513.8 | 8,548.6 | 1.11× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,558.5 | 3,195.7 | 1.11× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,076.9 | 966.6 | 1.11× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,691.9 | 2,413.8 | 1.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,971.8 | 1,765.6 | 1.12× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,510.4 | 8,513.9 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,245.0 | 9,156.3 | 1.12× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 671,258.4 | 599,816.6 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,717.2 | 3,306.9 | 1.12× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,333.3 | 16,291.7 | 1.13× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,347.2 | 16,298.7 | 1.13× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 18,284.7 | 16,243.0 | 1.13× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,354.2 | 16,284.8 | 1.13× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,250.6 | 9,094.6 | 1.13× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,333.3 | 16,257.0 | 1.13× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,022.7 | 6,227.3 | 1.13× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 18,319.5 | 16,243.2 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,569.6 | 46,609.9 | 1.13× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 18,340.3 | 16,243.0 | 1.13× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,278.2 | 5,559.4 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,254.7 | 58,647.4 | 1.13× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,854.1 | 12,260.4 | 1.13× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 18,381.8 | 16,263.8 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,982.6 | 1,750.3 | 1.13× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,911.5 | 12,260.4 | 1.13× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,895.9 | 12,239.6 | 1.14× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,911.5 | 12,244.9 | 1.14× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,916.6 | 12,244.8 | 1.14× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,916.6 | 12,239.5 | 1.14× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,911.5 | 12,234.4 | 1.14× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,921.9 | 12,239.6 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 60,360.6 | 53,066.3 | 1.14× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,947.9 | 8,739.6 | 1.14× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,041.5 | 1,792.0 | 1.14× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,961.8 | 8,708.3 | 1.14× faster |
| sin | 1,024 elements | 2,769.3 | 2,417.6 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 958.0 | 833.0 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 154.2 | 133.6 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.0 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 6,521.0 | 1.16× faster |
| cos | 1,024 elements | 2,849.3 | 2,458.9 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,770.8 | 1,527.1 | 1.16× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,853.5 | 2,456.0 | 1.16× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,752.3 | 5,811.3 | 1.16× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,082.9 | 1,792.0 | 1.16× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,937.5 | 8,531.2 | 1.16× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,954.8 | 8,531.3 | 1.17× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.1 | 500.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,700.5 | 38,254.2 | 1.17× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 20,291.7 | 17,347.0 | 1.17× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 59,389.0 | 50,611.3 | 1.17× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,305.3 | 50,500.0 | 1.17× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 59,389.0 | 50,555.7 | 1.17× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,097.4 | 34,958.3 | 1.18× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,319.3 | 50,402.7 | 1.18× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,091.3 | 16,194.3 | 1.18× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 41,291.7 | 34,986.0 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 458.0 | 1.18× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,806.2 | 2,350.0 | 1.19× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,403.0 | 34,653.0 | 1.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,291.7 | 34,500.0 | 1.20× faster |
| Array method: transpose | 3 elements | 154.4 | 128.9 | 1.20× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,458.0 | 1.20× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,101.6 | 89,581.6 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,251.4 | 1,034.8 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 99.7 | 82.4 | 1.21× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,719.5 | 3,071.9 | 1.21× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,458.0 | 4,500.0 | 1.21× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,573.4 | 4,569.4 | 1.22× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 191.9 | 157.3 | 1.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,261.0 | 88,703.6 | 1.22× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,585.3 | 4,575.4 | 1.22× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 3,833.3 | 3,139.0 | 1.22× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,006.9 | 4,097.2 | 1.22× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,010.4 | 4,099.0 | 1.22× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,595.2 | 4,573.4 | 1.22× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,599.2 | 4,575.4 | 1.22× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,587.3 | 4,565.5 | 1.22× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,589.3 | 4,565.5 | 1.22× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,597.2 | 4,563.5 | 1.23× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,593.2 | 4,557.6 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 101.2 | 82.5 | 1.23× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,018.4 | 12,196.4 | 1.23× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,008.7 | 4,066.0 | 1.23× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,994.8 | 4,052.1 | 1.23× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,010.4 | 4,064.2 | 1.23× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,007.0 | 4,059.0 | 1.23× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,059.0 | 4,095.5 | 1.24× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,059.0 | 4,093.7 | 1.24× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 5,010.4 | 4,053.8 | 1.24× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,012.2 | 4,053.8 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.4 | 87.5 | 1.24× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,000.0 | 3,222.3 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,850.8 | 11,148.2 | 1.24× faster |
| Array method: reshape | 3 elements | 143.5 | 115.5 | 1.24× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,062.5 | 4,060.8 | 1.25× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,704.3 | 4,575.4 | 1.25× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,698.4 | 4,569.4 | 1.25× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,045.1 | 4,045.1 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 520.5 | 417.0 | 1.25× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 364.5 | 291.7 | 1.25× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,720.2 | 4,561.5 | 1.25× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,730.2 | 4,567.5 | 1.25× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,283.3 | 16,143.8 | 1.26× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,132.7 | 5,663.8 | 1.26× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 9,632.5 | 7,636.4 | 1.26× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,147.9 | 5,664.2 | 1.26× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 46,430.7 | 36,736.0 | 1.26× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,228.3 | 5,717.7 | 1.26× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,226.3 | 5,710.8 | 1.27× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,051.3 | 11,082.3 | 1.27× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,553.1 | 2,796.0 | 1.27× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,625.0 | 7,571.9 | 1.27× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,557.7 | 2,792.2 | 1.27× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,590.9 | 7,522.7 | 1.27× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,272.9 | 9,618.3 | 1.28× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 47,083.3 | 36,875.0 | 1.28× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 9,647.7 | 7,545.5 | 1.28× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 94,014.0 | 73,444.3 | 1.28× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 94,458.3 | 73,583.3 | 1.28× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,875.2 | 8,464.8 | 1.28× faster |
| Arguments: astype copy | 512 × 3, float64 | 112.5 | 87.5 | 1.29× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 94,555.4 | 73,444.3 | 1.29× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 94,027.6 | 72,944.3 | 1.29× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,933.1 | 8,479.6 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 710.3 | 550.7 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 172.9 | 134.0 | 1.29× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 47,430.7 | 36,666.7 | 1.29× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 47,541.7 | 36,708.3 | 1.30× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,382.1 | 9,548.3 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 402,833.4 | 309,941.6 | 1.30× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,895.8 | 18,361.2 | 1.30× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 403,375.0 | 309,841.8 | 1.30× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 382.4 | 293.6 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.4 | 100.7 | 1.30× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 386.2 | 295.8 | 1.31× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,944.5 | 18,333.3 | 1.31× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,020.1 | 115,542.4 | 1.31× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 364.4 | 278.0 | 1.31× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,534.6 | 115,600.7 | 1.31× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,265.6 | 4,750.0 | 1.32× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,447.9 | 7,156.3 | 1.32× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,591.6 | 1,202.5 | 1.32× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,234.4 | 12,260.4 | 1.32× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,395.6 | 114,332.0 | 1.32× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,946.4 | 114,365.3 | 1.33× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 6,359.4 | 4,781.3 | 1.33× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 733,741.6 | 551,158.2 | 1.33× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,973.9 | 21,010.4 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,984.4 | 20,984.4 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 108.3 | 81.1 | 1.34× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,364.0 | 4,017.1 | 1.34× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,442.6 | 7,062.5 | 1.34× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,442.6 | 7,057.3 | 1.34× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 93,889.0 | 69,736.0 | 1.35× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 93,972.3 | 69,764.0 | 1.35× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,432.4 | 7,000.0 | 1.35× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 6,354.1 | 4,708.4 | 1.35× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,060.8 | 3,008.7 | 1.35× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 94,611.0 | 70,097.0 | 1.35× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 94,597.0 | 70,055.4 | 1.35× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,604.1 | 12,281.2 | 1.35× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,069.4 | 3,008.7 | 1.35× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,923.5 | 17,680.5 | 1.35× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,619.9 | 12,281.2 | 1.35× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,236.0 | 34,902.7 | 1.35× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,614.6 | 12,270.7 | 1.35× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,194.3 | 34,819.3 | 1.36× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 47,500.0 | 35,041.7 | 1.36× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 771,472.3 | 567,694.3 | 1.36× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,797.6 | 2,057.6 | 1.36× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 47,458.3 | 34,902.7 | 1.36× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 380,708.3 | 279,944.3 | 1.36× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 764,569.7 | 562,125.0 | 1.36× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,045.2 | 2,974.0 | 1.36× faster |
| arange: integer step | 576 elements | 407.8 | 299.8 | 1.36× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,048.6 | 2,975.7 | 1.36× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 380,597.3 | 279,514.0 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 459.0 | 1.36× faster |
| Array method: ravel | 3 elements | 97.5 | 71.5 | 1.36× faster |
| Array method: ravel | 1,024 elements | 97.5 | 71.5 | 1.36× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,923.7 | 17,555.5 | 1.36× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 775,680.3 | 566,847.0 | 1.37× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,946.2 | 2,152.8 | 1.37× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,947.9 | 2,152.8 | 1.37× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 6,291.6 | 4,593.7 | 1.37× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,942.7 | 2,148.4 | 1.37× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,943.6 | 2,148.4 | 1.37× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 190,875.0 | 139,305.3 | 1.37× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,950.5 | 2,151.9 | 1.37× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,950.5 | 2,151.9 | 1.37× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,950.5 | 2,151.9 | 1.37× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,952.3 | 2,152.8 | 1.37× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 190,861.0 | 139,111.0 | 1.37× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 109,139.0 | 79,528.0 | 1.37× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 380.8 | 277.5 | 1.37× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,947.0 | 2,145.8 | 1.37× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,958.3 | 2,153.6 | 1.37× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,957.5 | 2,152.8 | 1.37× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,956.6 | 2,151.0 | 1.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 6,458.4 | 4,697.9 | 1.37× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 380,652.6 | 276,819.3 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 332.9 | 1.38× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 380,514.0 | 276,583.3 | 1.38× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 191,041.7 | 138,764.0 | 1.38× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,902.7 | 138,583.4 | 1.38× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 191,111.4 | 138,722.4 | 1.38× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,875.0 | 138,430.4 | 1.38× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 382,014.0 | 276,638.7 | 1.38× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 385,361.0 | 278,958.3 | 1.38× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,787.7 | 2,017.9 | 1.38× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 6,156.2 | 4,448.0 | 1.38× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 191,097.3 | 137,916.6 | 1.39× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 191,027.6 | 137,833.3 | 1.39× faster |
| float64 | scalar 1,024 | 86.5 | 62.3 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 110,486.0 | 79,528.0 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,475.2 | 1,061.4 | 1.39× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 782,014.0 | 562,333.3 | 1.39× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 6,145.9 | 4,416.6 | 1.39× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,385.4 | 4,583.3 | 1.39× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 17,305.3 | 12,416.7 | 1.39× faster |
| zeros | 1,024 elements | 241.5 | 173.2 | 1.39× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 17,263.7 | 12,375.0 | 1.40× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,359.4 | 4,557.3 | 1.40× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 110,458.3 | 79,152.6 | 1.40× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 385,569.3 | 276,278.0 | 1.40× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 389,333.3 | 278,889.0 | 1.40× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 110,486.0 | 79,125.0 | 1.40× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,362.2 | 975.0 | 1.40× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,801.2 | 7,729.6 | 1.40× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,335.4 | 5,960.9 | 1.40× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,892.9 | 2,067.5 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.5 | 833.5 | 1.40× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 297.8 | 212.5 | 1.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,378.2 | 983.3 | 1.40× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 362.5 | 258.3 | 1.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,380.1 | 983.3 | 1.40× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,791.7 | 33,319.7 | 1.40× faster |
| float64 | scalar 3 | 87.1 | 62.0 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,900.8 | 2,059.5 | 1.41× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 439,966.6 | 312,291.8 | 1.41× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 111,888.7 | 79,389.0 | 1.41× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,375.0 | 5,940.5 | 1.41× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 111,972.0 | 79,416.6 | 1.41× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,136.4 | 5,060.6 | 1.41× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,094.6 | 5,030.3 | 1.41× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 440,983.2 | 312,516.6 | 1.41× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,125.0 | 5,049.3 | 1.41× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 308,541.8 | 218,641.6 | 1.41× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,895.8 | 4,176.6 | 1.41× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,986.0 | 33,277.7 | 1.41× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 47,153.0 | 33,389.0 | 1.41× faster |
| Arguments: ravel multi index modes | 512 elements | 2,145.8 | 1,518.8 | 1.41× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,637.4 | 1,864.0 | 1.41× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 442,175.0 | 312,500.0 | 1.41× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 111,902.7 | 79,069.6 | 1.42× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 445,200.0 | 314,216.6 | 1.42× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,611.1 | 1,842.1 | 1.42× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 111,889.0 | 78,930.7 | 1.42× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 6,948.3 | 4,895.6 | 1.42× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,974.8 | 7,722.1 | 1.42× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,905.0 | 4,152.2 | 1.42× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,666.6 | 7,489.6 | 1.42× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,944.7 | 4,172.0 | 1.42× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,913.1 | 4,147.7 | 1.43× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,241.6 | 870.8 | 1.43× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,463.6 | 4,526.0 | 1.43× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 312,875.0 | 218,950.0 | 1.43× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,677.1 | 7,463.5 | 1.43× faster |
| Arguments: ravel multi index modes | 8 elements | 622.4 | 435.0 | 1.43× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,106.1 | 4,965.9 | 1.43× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,152.7 | 32,902.7 | 1.43× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,960.9 | 4,154.4 | 1.43× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,466.7 | 5,898.9 | 1.44× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 20,772.7 | 14,450.7 | 1.44× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,152.7 | 32,778.0 | 1.44× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 298,425.0 | 206,983.4 | 1.44× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,449.7 | 5,850.3 | 1.44× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 47,236.0 | 32,694.3 | 1.44× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,965.9 | 14,511.4 | 1.44× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 298.0 | 206.2 | 1.44× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 47,264.0 | 32,708.4 | 1.45× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 20,894.0 | 14,447.0 | 1.45× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,545.3 | 2,449.2 | 1.45× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 21,000.0 | 14,503.8 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,968.2 | 2,049.6 | 1.45× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,419.8 | 5,120.4 | 1.45× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,357.7 | 935.9 | 1.45× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,675.8 | 104,450.6 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,970.2 | 2,043.7 | 1.45× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,546.5 | 5,880.2 | 1.45× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,444.8 | 5,118.8 | 1.45× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 143,902.7 | 98,861.4 | 1.46× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 452,841.6 | 310,900.0 | 1.46× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 452,650.0 | 310,758.2 | 1.46× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 10,000.0 | 6,863.6 | 1.46× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,687.5 | 3,213.6 | 1.46× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 454,083.2 | 311,308.2 | 1.46× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,001.4 | 4,112.2 | 1.46× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 454,750.0 | 311,566.8 | 1.46× faster |
| Array method: tolist | 1,024 elements | 26,611.9 | 18,221.7 | 1.46× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,047.2 | 4,139.9 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 2,996.0 | 2,049.6 | 1.46× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,090.9 | 4,166.0 | 1.46× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,425.0 | 1,657.7 | 1.46× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 144,750.0 | 98,861.0 | 1.46× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 144,805.3 | 98,875.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,002.0 | 2,049.6 | 1.46× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 144,847.4 | 98,833.3 | 1.47× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,432.1 | 1,658.3 | 1.47× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,427.4 | 4,382.0 | 1.47× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,434.0 | 1,659.0 | 1.47× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 328.1 | 223.5 | 1.47× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 276.4 | 188.2 | 1.47× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,434.0 | 1,657.7 | 1.47× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 783,591.6 | 533,633.4 | 1.47× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 4,880.2 | 3,322.9 | 1.47× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,279.1 | 3,593.7 | 1.47× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,436.5 | 1,658.3 | 1.47× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,637.0 | 5,876.9 | 1.47× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 776,725.0 | 528,458.2 | 1.47× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,108.7 | 4,152.5 | 1.47× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,442.3 | 1,659.6 | 1.47× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,441.7 | 1,659.0 | 1.47× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 4,822.9 | 3,276.0 | 1.47× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,441.7 | 1,657.7 | 1.47× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 782,783.4 | 530,950.0 | 1.47× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,444.0 | 4,370.5 | 1.47× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,988.6 | 6,772.7 | 1.47× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,450.0 | 1,660.3 | 1.48× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,106.1 | 4,136.1 | 1.48× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,677.6 | 5,876.6 | 1.48× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,448.1 | 1,657.0 | 1.48× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,457.0 | 1,660.9 | 1.48× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,715.7 | 5,891.2 | 1.48× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,456.4 | 1,659.0 | 1.48× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,744.7 | 3,203.1 | 1.48× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,694.5 | 5,858.3 | 1.48× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 792,733.4 | 531,316.6 | 1.49× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 152,096.6 | 101,848.7 | 1.49× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,705.5 | 5,828.5 | 1.49× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,830.7 | 5,908.5 | 1.49× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 864,458.3 | 577,916.7 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,443.6 | 964.8 | 1.50× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,673.1 | 5,127.7 | 1.50× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,846.1 | 5,905.1 | 1.50× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,666.0 | 1.50× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,697.1 | 5,127.9 | 1.50× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 324.4 | 215.9 | 1.50× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,841.2 | 5,876.5 | 1.50× faster |
| sqrt | 1,024 elements | 595.2 | 395.6 | 1.50× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,542.6 | 1,689.5 | 1.50× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,862.4 | 5,882.9 | 1.51× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,843.9 | 5,867.9 | 1.51× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 53,944.3 | 35,791.7 | 1.51× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 96,000.0 | 63,555.7 | 1.51× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 96,000.0 | 63,555.7 | 1.51× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,087.3 | 2,043.6 | 1.51× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 95,889.0 | 63,472.3 | 1.51× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 95,889.0 | 63,472.3 | 1.51× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,856.4 | 5,842.0 | 1.52× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,888.0 | 5,861.8 | 1.52× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 331.8 | 218.5 | 1.52× faster |
| Arguments: empty dtype | 8 × 3, int64 | 188.1 | 123.5 | 1.52× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 48,361.4 | 31,736.0 | 1.52× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,786.5 | 7,073.0 | 1.53× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,855.8 | 5,150.6 | 1.53× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 48,347.4 | 31,694.7 | 1.53× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,473.7 | 966.0 | 1.53× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 48,347.4 | 31,680.3 | 1.53× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,552.6 | 1,671.8 | 1.53× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,857.5 | 5,144.8 | 1.53× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 48,402.7 | 31,680.6 | 1.53× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,770.7 | 7,046.9 | 1.53× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 48,403.0 | 31,666.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,085.3 | 2,017.9 | 1.53× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,859.4 | 7,099.0 | 1.53× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 48,361.0 | 31,611.0 | 1.53× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 48,402.7 | 31,625.0 | 1.53× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 48,389.0 | 31,611.0 | 1.53× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,481.0 | 6,185.8 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,649.6 | 1,075.4 | 1.53× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,183.3 | 2,725.0 | 1.54× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,861.2 | 16,194.5 | 1.54× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 886,583.3 | 577,472.0 | 1.54× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 48,708.3 | 31,722.4 | 1.54× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 786,008.4 | 511,800.0 | 1.54× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,861.0 | 16,187.5 | 1.54× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,120.2 | 729.0 | 1.54× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 48,777.7 | 31,736.3 | 1.54× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,861.2 | 16,173.7 | 1.54× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 10,859.4 | 7,062.5 | 1.54× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 781,725.0 | 508,016.6 | 1.54× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 48,833.3 | 31,722.0 | 1.54× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,962.2 | 6,469.6 | 1.54× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 55,111.0 | 35,777.6 | 1.54× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,854.2 | 16,132.0 | 1.54× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 55,153.0 | 35,791.7 | 1.54× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 292.8 | 190.0 | 1.54× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 48,805.3 | 31,666.7 | 1.54× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,460.2 | 947.4 | 1.54× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,491.2 | 4,211.6 | 1.54× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 55,125.0 | 35,764.0 | 1.54× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 55,208.3 | 35,805.3 | 1.54× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 886,236.3 | 574,597.4 | 1.54× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,499.3 | 4,210.7 | 1.54× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,992.5 | 6,473.5 | 1.54× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 55,278.0 | 35,805.7 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,635.6 | 1,059.2 | 1.54× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 55,208.3 | 35,750.0 | 1.54× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 280.7 | 181.8 | 1.54× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,781.3 | 6,979.3 | 1.54× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 55,305.7 | 35,764.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 3,434.0 | 2,218.6 | 1.55× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 3,437.2 | 2,219.2 | 1.55× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,516.3 | 978.3 | 1.55× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,538.0 | 1,637.4 | 1.55× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 890,361.0 | 573,930.6 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 67,972.0 | 43,791.7 | 1.55× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 10,890.6 | 7,015.6 | 1.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,806.8 | 9,537.8 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 23,229.1 | 14,958.4 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 23,265.6 | 14,979.1 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,041.7 | 43,805.3 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 68,097.3 | 43,833.3 | 1.55× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,829.5 | 9,545.5 | 1.55× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 3,453.2 | 2,221.2 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 68,097.3 | 43,791.6 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 68,055.7 | 43,750.0 | 1.56× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 329.0 | 211.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,111.3 | 43,777.7 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,459.0 | 2,222.4 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 68,166.7 | 43,791.6 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,111.3 | 43,750.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 68,166.7 | 43,778.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,180.7 | 43,777.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 68,180.7 | 43,777.6 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 23,296.9 | 14,958.2 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,459.0 | 2,220.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 68,236.0 | 43,791.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 68,236.3 | 43,791.6 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 3,465.4 | 2,223.7 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,462.8 | 2,221.8 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 68,222.4 | 43,764.0 | 1.56× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 575,433.2 | 369,100.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 9,093.2 | 5,831.4 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,109.1 | 5,841.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 9,095.2 | 5,831.4 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,111.1 | 5,841.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 23,234.4 | 14,895.7 | 1.56× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 53,941.6 | 34,575.0 | 1.56× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,776.5 | 9,469.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,291.7 | 43,764.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 23,135.4 | 14,822.9 | 1.56× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 268.8 | 172.2 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,264.0 | 43,736.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 3,446.8 | 2,208.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,319.7 | 43,763.7 | 1.56× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,939.6 | 5,084.8 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 68,361.0 | 43,778.0 | 1.56× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 53,991.6 | 34,575.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 68,152.7 | 43,638.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 68,166.7 | 43,639.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 68,305.6 | 43,722.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 23,255.1 | 14,885.4 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,127.0 | 5,841.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,208.4 | 43,652.6 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,475.6 | 2,224.4 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 23,156.3 | 14,817.7 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 23,255.1 | 14,880.3 | 1.56× faster |
| nvarray | 1,024 elements | 247.9 | 158.6 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 68,208.3 | 43,639.0 | 1.56× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,083.5 | 1,333.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 68,430.7 | 43,777.6 | 1.56× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 440,133.4 | 281,550.0 | 1.56× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,791.7 | 9,462.1 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 23,343.7 | 14,932.2 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 23,166.8 | 14,817.6 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 23,385.5 | 14,953.1 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 23,166.6 | 14,812.5 | 1.56× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 64,875.0 | 41,472.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,291.7 | 43,652.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 68,444.3 | 43,750.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,430.7 | 43,736.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 3,453.2 | 2,207.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 68,264.0 | 43,625.0 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 23,187.5 | 14,817.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 9,129.0 | 5,833.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 23,182.4 | 14,812.5 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 9,182.5 | 5,867.1 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 23,281.3 | 14,869.7 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 23,291.8 | 14,875.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 23,406.2 | 14,947.9 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 23,286.5 | 14,869.9 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 23,302.1 | 14,875.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 3,459.6 | 2,207.7 | 1.57× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 65,069.3 | 41,514.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,485.3 | 947.4 | 1.57× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,638.9 | 1,682.9 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 9,206.3 | 5,871.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 23,348.9 | 14,885.4 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 286.5 | 182.5 | 1.57× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 65,069.7 | 41,430.4 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 23,473.9 | 14,932.3 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 23,343.8 | 14,849.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 9,216.3 | 5,861.1 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 23,463.5 | 14,916.7 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 9,218.3 | 5,859.1 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 23,364.6 | 14,849.0 | 1.57× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 65,264.0 | 41,458.3 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 9,218.2 | 5,855.2 | 1.57× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 256.7 | 163.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 23,432.4 | 14,854.1 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 23,437.5 | 14,854.2 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 23,421.9 | 14,843.8 | 1.58× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 276.4 | 175.1 | 1.58× faster |
| sqrt out **Below 2.0×** | 512 elements | 420.9 | 266.6 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 23,437.5 | 14,843.7 | 1.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 9,252.0 | 5,849.2 | 1.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 9,261.9 | 5,851.2 | 1.58× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,913.7 | 1,207.5 | 1.58× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,908.9 | 1,204.5 | 1.58× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 317.8 | 200.5 | 1.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 9,275.8 | 5,847.2 | 1.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 9,273.8 | 5,845.2 | 1.59× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,909.4 | 1,203.2 | 1.59× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 219.4 | 138.2 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,291.7 | 5,853.1 | 1.59× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,909.4 | 1,202.8 | 1.59× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,053.0 | 5,072.0 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,299.6 | 5,857.1 | 1.59× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,826.7 | 3,668.1 | 1.59× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,912.4 | 1,203.2 | 1.59× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,831.7 | 3,667.3 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,537.8 | 2,224.4 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 9,309.5 | 5,853.2 | 1.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 9,309.5 | 5,851.2 | 1.59× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,912.8 | 1,201.9 | 1.59× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 200.9 | 126.3 | 1.59× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,640.2 | 6,681.8 | 1.59× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,060.6 | 5,060.6 | 1.59× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,913.2 | 1,201.0 | 1.59× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,621.2 | 6,666.6 | 1.59× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,913.7 | 1,201.0 | 1.59× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,918.0 | 1,203.6 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,548.7 | 2,223.7 | 1.60× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,918.4 | 1,201.5 | 1.60× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,921.8 | 1,203.6 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,548.7 | 2,222.4 | 1.60× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 8,147.7 | 5,102.3 | 1.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,317.5 | 5,831.4 | 1.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 9,325.4 | 5,831.4 | 1.60× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 8,155.4 | 5,098.5 | 1.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,321.4 | 5,827.4 | 1.60× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 269.3 | 168.2 | 1.60× faster |
| iterable | 3 elements | 93.5 | 58.4 | 1.60× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 268.5 | 167.7 | 1.60× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 53,361.0 | 33,319.3 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,544.9 | 2,213.5 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,541.7 | 2,210.9 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 9,359.1 | 5,835.3 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 9,369.0 | 5,835.3 | 1.61× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 315.2 | 196.3 | 1.61× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,554.5 | 2,212.8 | 1.61× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,927.0 | 1,199.3 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,462.1 | 6,507.5 | 1.61× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,385.0 | 5,835.6 | 1.61× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,658.4 | 7,870.6 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 9,396.8 | 5,835.3 | 1.61× faster |
| iterable | 1,024 elements | 94.2 | 58.4 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,412.7 | 5,831.3 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,408.7 | 5,825.4 | 1.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,412.7 | 5,827.4 | 1.62× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,511.4 | 6,507.5 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,571.2 | 2,209.0 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,573.1 | 2,209.0 | 1.62× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 18,933.4 | 11,675.0 | 1.62× faster |
| maximum | 1,024 elements | 496.9 | 305.9 | 1.62× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,479.6 | 5,833.5 | 1.63× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 19,000.0 | 11,675.0 | 1.63× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,661.0 | 13,920.4 | 1.63× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,829.5 | 2,352.3 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,566.0 | 2,190.4 | 1.63× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 4,958.5 | 3,042.0 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,577.6 | 2,194.2 | 1.63× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 299,108.4 | 183,391.8 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,577.6 | 2,191.7 | 1.63× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 446,191.6 | 273,125.0 | 1.63× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 749.9 | 458.0 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,557.7 | 950.6 | 1.64× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 208,141.8 | 126,358.2 | 1.65× faster |
| minimum | 1,024 elements | 497.0 | 301.5 | 1.65× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 208,583.4 | 126,391.8 | 1.65× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,458.3 | 11,173.7 | 1.65× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,493.0 | 11,180.5 | 1.65× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,731.1 | 2,253.8 | 1.66× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,878.7 | 2,340.9 | 1.66× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,374.5 | 829.5 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,653.8 | 2,203.8 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,647.4 | 2,195.5 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,654.5 | 2,198.7 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,648.1 | 2,193.6 | 1.66× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,750.0 | 2,253.8 | 1.66× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 458,725.0 | 275,558.4 | 1.66× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,374,750.0 | 825,141.6 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,658.3 | 2,194.9 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,658.3 | 2,193.6 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 500.0 | 1.67× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 629,695.1 | 377,126.2 | 1.67× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,269.7 | 6,737.2 | 1.67× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 629,825.1 | 376,131.3 | 1.67× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 539,366.8 | 322,050.0 | 1.67× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 53,944.3 | 32,208.3 | 1.67× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 630,627.8 | 376,290.2 | 1.68× faster |
| Array method: copy | 1,024 elements | 337.0 | 200.8 | 1.68× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 53,986.0 | 32,166.7 | 1.68× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,328.1 | 1,980.4 | 1.68× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,817.2 | 1,081.1 | 1.68× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 541,908.2 | 322,375.0 | 1.68× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,838.6 | 1,093.8 | 1.68× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 631,593.3 | 375,709.0 | 1.68× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 1,786.5 | 1,062.5 | 1.68× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 272,158.2 | 161,783.4 | 1.68× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 537,958.4 | 319,658.4 | 1.68× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 272,341.8 | 161,783.4 | 1.68× faster |
| Arguments: repeat counts | 8 × 3, float64 | 564.0 | 334.8 | 1.68× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 245.8 | 145.9 | 1.68× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 730,100.0 | 433,208.2 | 1.69× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 272,691.8 | 161,783.4 | 1.69× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 730,025.0 | 433,016.8 | 1.69× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,823.1 | 1,081.1 | 1.69× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 272,775.0 | 161,758.4 | 1.69× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 281.3 | 166.6 | 1.69× faster |
| concatenate | 1,024 elements | 683.1 | 404.3 | 1.69× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,697.9 | 16,369.8 | 1.69× faster |
| empty | 1,024 elements | 146.5 | 86.5 | 1.69× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,687.5 | 16,354.1 | 1.69× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 27,640.6 | 16,317.6 | 1.69× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,718.8 | 1,014.6 | 1.69× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 541,108.2 | 319,400.0 | 1.69× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,208.3 | 37,305.3 | 1.69× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 63,347.3 | 37,347.0 | 1.70× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 27,656.2 | 16,302.0 | 1.70× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,361.0 | 37,347.3 | 1.70× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,360.7 | 3,159.8 | 1.70× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 63,319.3 | 37,305.7 | 1.70× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,335.5 | 1,963.0 | 1.70× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 244,566.6 | 143,775.0 | 1.70× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,479,641.6 | 867,583.2 | 1.71× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,479,933.2 | 867,258.2 | 1.71× faster |
| Array method: flatten | 1,024 elements | 336.3 | 197.1 | 1.71× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 275,966.8 | 161,350.0 | 1.71× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,631.4 | 1,536.8 | 1.71× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 276,275.0 | 161,333.4 | 1.71× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,487.1 | 4,364.8 | 1.72× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,573.7 | 917.3 | 1.72× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,633.1 | 1,534.2 | 1.72× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,500.0 | 4,368.3 | 1.72× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,229.2 | 5,955.6 | 1.72× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,806.8 | 5,109.9 | 1.72× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,521.0 | 3,203.3 | 1.72× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 604.5 | 1.72× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,388.1 | 4,865.2 | 1.72× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,786.5 | 7,415.0 | 1.72× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,504.5 | 5,507.5 | 1.73× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,860.0 | 7,447.3 | 1.73× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,476.3 | 1,433.6 | 1.73× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,215.9 | 5,901.5 | 1.73× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 12,182.3 | 7,036.4 | 1.73× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,750.0 | 5,053.0 | 1.73× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,197.0 | 5,886.4 | 1.73× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,109.4 | 6,989.6 | 1.73× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,525.8 | 5,497.4 | 1.73× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.1 | 167.8 | 1.73× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,458.3 | 10,632.0 | 1.74× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 280,125.0 | 161,350.0 | 1.74× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,451.5 | 10,618.0 | 1.74× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,568.0 | 5,505.2 | 1.74× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 269,308.4 | 154,933.4 | 1.74× faster |
| empty | 3 elements | 118.8 | 68.4 | 1.74× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 280,550.0 | 161,325.0 | 1.74× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,491.7 | 4,882.7 | 1.74× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,704.2 | 15,924.8 | 1.74× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 995.4 | 572.1 | 1.74× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 290.9 | 167.1 | 1.74× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,000.2 | 4,019.4 | 1.74× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,356.7 | 778.5 | 1.74× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 10,303.1 | 5,901.5 | 1.75× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 10,306.8 | 5,901.5 | 1.75× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,595.7 | 5,494.4 | 1.75× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,027.9 | 4,015.4 | 1.75× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,818.6 | 112,746.7 | 1.75× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,867.5 | 112,742.1 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,744.2 | 112,558.2 | 1.76× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 434,000.0 | 247,008.4 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,763.0 | 112,520.5 | 1.76× faster |
| frombuffer.writable | 3 elements | 147.0 | 83.5 | 1.76× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 292.4 | 166.0 | 1.76× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,752.8 | 4,938.5 | 1.77× faster |
| Arguments: empty dtype | 512 × 3, int64 | 229.1 | 129.2 | 1.77× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 879,525.0 | 494,858.4 | 1.78× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 63,944.3 | 35,819.3 | 1.79× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 63,986.0 | 35,833.3 | 1.79× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 64,014.0 | 35,819.6 | 1.79× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 528.3 | 295.5 | 1.79× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 64,069.3 | 35,833.3 | 1.79× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 395.5 | 1.79× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,719.7 | 958.4 | 1.79× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,134.5 | 2,856.7 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,149.9 | 2,863.3 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.1 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.1 | 417.0 | 1.80× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 390.3 | 217.0 | 1.80× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 9,174.2 | 5,087.2 | 1.80× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,732.1 | 7,055.7 | 1.80× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 9,155.3 | 5,068.2 | 1.81× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 576 × 3 | 5,185.7 | 2,869.9 | 1.81× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 576 × 3 | 5,186.4 | 2,867.7 | 1.81× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,049.2 | 5,000.0 | 1.81× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 1,659.1 | 916.6 | 1.81× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 25,354.4 | 14,001.2 | 1.81× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 25,364.8 | 14,004.2 | 1.81× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 392.5 | 216.7 | 1.81× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,041.7 | 4,988.6 | 1.81× faster |
| bitwise xor | 1,024 elements | 448.2 | 247.3 | 1.81× faster |
| frombuffer.writable | 1,024 elements | 151.5 | 83.5 | 1.81× faster |
| bitwise and | 1,024 elements | 448.1 | 247.1 | 1.81× faster |
| bitwise or | 1,024 elements | 448.3 | 246.9 | 1.82× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,346,066.6 | 739,216.8 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,166.9 | 1.82× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,353.5 | 1,840.3 | 1.82× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 | 5,131.6 | 2,812.1 | 1.82× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,029.9 | 1,110.7 | 1.83× faster |
| sin out **Below 2.0×** | 8 elements | 266.7 | 145.8 | 1.83× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 | 5,137.4 | 2,807.8 | 1.83× faster |
| zeros | 3 elements | 125.8 | 68.8 | 1.83× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 30,083.3 | 16,429.1 | 1.83× faster |
| nvarray | 3 elements | 126.2 | 68.7 | 1.84× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 483.4 | 262.5 | 1.84× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 390.5 | 211.8 | 1.84× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 393.2 | 213.0 | 1.85× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,477.3 | 2,964.4 | 1.85× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,792.1 | 3,132.3 | 1.85× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,347.9 | 1,809.5 | 1.85× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.6 | 157.9 | 1.85× faster |
| arange: bool | 1 elements | 192.7 | 103.9 | 1.86× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 41,639.0 | 22,430.3 | 1.86× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,491.0 | 2,957.3 | 1.86× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,611.3 | 22,389.0 | 1.86× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 293.6 | 157.9 | 1.86× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,583.3 | 22,347.0 | 1.86× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 41,680.7 | 22,375.0 | 1.86× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,541.9 | 1,363.3 | 1.86× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 393.9 | 211.0 | 1.87× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,538.7 | 1,359.6 | 1.87× faster |
| arcsinh | 3 elements | 257.3 | 137.5 | 1.87× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 380.0 | 202.8 | 1.87× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 140,700.0 | 74,858.2 | 1.88× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 141,175.0 | 75,066.8 | 1.88× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 816.7 | 433.3 | 1.88× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 294.0 | 155.7 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,167.1 | 1.89× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,034.7 | 4,773.9 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,036.8 | 4,773.1 | 1.89× faster |
| Arguments: full array fill | 8 × 3, float64 | 478.1 | 252.5 | 1.89× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 473.4 | 249.9 | 1.89× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 388.0 | 204.8 | 1.89× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,379.2 | 3,891.6 | 1.90× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,920.9 | 32,126.7 | 1.90× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,800.2 | 5,160.8 | 1.90× faster |
| arange: bool | 2 elements | 197.8 | 104.0 | 1.90× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 820.8 | 431.2 | 1.90× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,361.0 | 1,240.0 | 1.90× faster |
| add | 1,024 elements | 455.6 | 238.9 | 1.91× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,566.0 | 7,114.8 | 1.91× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 461.5 | 241.9 | 1.91× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,569.2 | 7,112.1 | 1.91× faster |
| divide | 1,024 elements | 481.0 | 252.1 | 1.91× faster |
| true divide | 1,024 elements | 482.4 | 252.0 | 1.91× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 628.5 | 328.0 | 1.92× faster |
| operator.xor | 1,024 elements | 464.3 | 242.2 | 1.92× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 463.8 | 241.8 | 1.92× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 391.7 | 204.1 | 1.92× faster |
| right shift | 1,024 elements | 490.1 | 254.6 | 1.93× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,806.3 | 51,323.1 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.4 | 1,125.0 | 1.93× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 602.0 | 312.5 | 1.93× faster |
| subtract | 1,024 elements | 454.8 | 235.7 | 1.93× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 45,889.0 | 23,736.0 | 1.93× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 574,533.4 | 296,500.0 | 1.94× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,047.5 | 5,180.2 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.5 | 432.8 | 1.95× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 402,933.4 | 206,975.0 | 1.95× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 403,583.2 | 206,966.8 | 1.95× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,453.3 | 12,020.6 | 1.95× faster |
| arange: integer step float dtype | 576 elements | 500.8 | 256.4 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 406.8 | 208.0 | 1.96× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,117.5 | 5,170.6 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 747.7 | 381.5 | 1.96× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,734.4 | 1,394.5 | 1.96× faster |
| size | 1,024 elements | 145.1 | 74.0 | 1.96× faster |
| size | 3 elements | 145.1 | 74.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,207.9 | 1,125.0 | 1.96× faster |
| ndim | 1,024 elements | 120.8 | 61.6 | 1.96× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,514.6 | 2,807.8 | 1.96× faster |
| ndim | 3 elements | 120.7 | 61.5 | 1.96× faster |
| left shift | 1,024 elements | 461.7 | 234.7 | 1.97× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 108,486.0 | 55,000.0 | 1.97× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 46,833.3 | 23,722.0 | 1.97× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 108,736.0 | 55,014.0 | 1.98× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 108,569.3 | 54,889.0 | 1.98× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,094.6 | 8,133.7 | 1.98× faster |
| sqrt out **Below 2.0×** | 8 elements | 239.6 | 120.9 | 1.98× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 768.1 | 387.5 | 1.98× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 108,902.7 | 54,903.0 | 1.98× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 769.5 | 387.9 | 1.98× faster |
| operator.right shift | 1,024 elements | 502.2 | 252.8 | 1.99× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,283.3 | 2,153.5 | 1.99× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,630.1 | 4,838.6 | 1.99× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,598.9 | 4,812.5 | 1.99× faster |
| arcsin | 3 elements | 246.0 | 123.3 | 1.99× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 916.1 | 459.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.1 | 334.0 | 2.00× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,302.1 | 2,153.3 | 2.00× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,772.3 | 1,386.8 | 2.00× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,735.4 | 1,368.2 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 749.9 | 375.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 264.5 | 132.2 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 735.4 | 367.3 | 2.00× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 833.5 | 416.0 | 2.00× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,734.4 | 4,854.1 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,731.6 | 1,359.2 | 2.01× faster |
| Arguments: empty like shape | 8 × 3, float64 | 264.3 | 131.5 | 2.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,735.5 | 1,359.4 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,734.4 | 1,358.2 | 2.01× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 313,541.6 | 155,708.4 | 2.01× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,924.3 | 4,431.8 | 2.01× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,734.7 | 1,357.8 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 730.1 | 362.0 | 2.02× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,852.3 | 4,386.4 | 2.02× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,739.6 | 4,822.9 | 2.02× faster |
| integer absolute | 1,024 elements, int64 | 402.0 | 198.4 | 2.03× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 234.2 | 115.4 | 2.03× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,560.9 | 769.4 | 2.03× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,861.0 | 27,013.6 | 2.03× faster |
| operator.left shift | 1,024 elements | 472.7 | 232.7 | 2.03× faster |
| Output reuse: tan | 8 × 3, float64 | 275.9 | 135.8 | 2.03× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 55,014.0 | 27,069.7 | 2.03× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,750.0 | 26,930.3 | 2.03× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 280,333.4 | 137,850.0 | 2.03× faster |
| Output reuse: sign | 512 × 3, float64 | 986.9 | 485.2 | 2.03× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 320.8 | 157.6 | 2.04× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,637.4 | 1,295.3 | 2.04× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 313,058.4 | 153,675.0 | 2.04× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 313,683.4 | 153,950.0 | 2.04× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,625.0 | 26,750.0 | 2.04× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,328.7 | 1,140.1 | 2.04× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,519.3 | 2,700.5 | 2.04× faster |
| log1p | 3 elements | 246.8 | 120.7 | 2.04× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 845.8 | 413.6 | 2.04× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,519.0 | 9,537.9 | 2.05× faster |
| Array method: flatten | 3 elements | 172.2 | 84.1 | 2.05× faster |
| Array method: copy | 3 elements | 169.5 | 82.8 | 2.05× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,209.0 | 2,542.0 | 2.05× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,633.8 | 1,285.1 | 2.05× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 130,055.7 | 63,444.7 | 2.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 754.9 | 368.2 | 2.05× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 130,291.6 | 63,541.7 | 2.05× faster |
| divmod | 1,024 elements | 5,245.2 | 2,556.3 | 2.05× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,969.7 | 4,371.2 | 2.05× faster |
| frombuffer | 1,024 elements | 165.1 | 80.4 | 2.05× faster |
| frombuffer | 3 elements | 166.2 | 80.9 | 2.05× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,516.1 | 2,681.9 | 2.06× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,492.4 | 9,473.5 | 2.06× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,878.7 | 4,314.5 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,598.0 | 776.4 | 2.06× faster |
| where(condition): 2d | 512 × 2 | 4,479.1 | 2,175.0 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 404.7 | 196.3 | 2.06× faster |
| integer add | 1,024 elements, int64 | 446.6 | 216.6 | 2.06× faster |
| bitwise invert | 1,024 elements | 402.3 | 195.1 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 864.0 | 418.7 | 2.06× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 363.9 | 176.3 | 2.06× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 687.5 | 333.0 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,574.1 | 762.0 | 2.07× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,092.5 | 1,495.8 | 2.07× faster |
| Output reuse: subtract | 512 × 3, float64 | 549.4 | 265.6 | 2.07× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,570.8 | 24,920.2 | 2.07× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 313,783.4 | 151,616.6 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 864.3 | 417.5 | 2.07× faster |
| Output reuse: multiply | 512 × 3, float64 | 550.6 | 265.8 | 2.07× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,402.0 | 1,158.6 | 2.07× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 320.8 | 154.7 | 2.07× faster |
| arctan | 3 elements | 246.5 | 118.8 | 2.08× faster |
| bitwise not | 1,024 elements | 402.1 | 193.6 | 2.08× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,828.3 | 878.9 | 2.08× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,725.8 | 24,859.8 | 2.08× faster |
| sinh | 3 elements | 244.7 | 117.5 | 2.08× faster |
| multiply | 1,024 elements | 452.9 | 217.5 | 2.08× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,829.6 | 877.7 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 294.6 | 141.3 | 2.09× faster |
| expm1 | 3 elements | 244.5 | 117.2 | 2.09× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,786.7 | 6,128.3 | 2.09× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 106,902.7 | 51,222.3 | 2.09× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,174.3 | 7,268.9 | 2.09× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 490.4 | 234.9 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 403.2 | 193.0 | 2.09× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 15,178.0 | 7,265.1 | 2.09× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 319.2 | 152.7 | 2.09× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 10,578.1 | 5,057.3 | 2.09× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 92,791.7 | 44,347.3 | 2.09× faster |
| reshape | 1,024 elements | 409.8 | 195.8 | 2.09× faster |
| log | 3 elements | 244.8 | 117.0 | 2.09× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 106,958.4 | 51,083.3 | 2.09× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,509.6 | 1,198.5 | 2.09× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 286.8 | 136.9 | 2.10× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 319.4 | 152.4 | 2.10× faster |
| log10 | 3 elements | 245.0 | 116.9 | 2.10× faster |
| log2 | 3 elements | 244.6 | 116.7 | 2.10× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 314.6 | 150.0 | 2.10× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 7,935.6 | 3,784.1 | 2.10× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 416.1 | 2.10× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 416.0 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 572.9 | 272.3 | 2.10× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 192,216.6 | 91,291.6 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 571.6 | 271.5 | 2.11× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 321.9 | 152.8 | 2.11× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 192,366.6 | 91,266.6 | 2.11× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 192,041.6 | 90,916.8 | 2.11× faster |
| exp | 3 elements | 242.6 | 114.8 | 2.11× faster |
| square | 1,024 elements | 411.9 | 194.8 | 2.11× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 892.1 | 421.7 | 2.12× faster |
| nanmax | 1,024 elements, finite/NaN | 1,672.1 | 788.6 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 264.9 | 124.9 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 550.0 | 259.3 | 2.12× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,194.3 | 22,236.0 | 2.12× faster |
| arange | 1,024 elements | 427.9 | 201.6 | 2.12× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 94,041.7 | 44,305.7 | 2.12× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 327.3 | 154.2 | 2.12× faster |
| nanmin | 1,024 elements, finite/NaN | 1,673.3 | 787.9 | 2.12× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 47,180.7 | 22,208.4 | 2.12× faster |
| Array protocol: unpickle | 3 int64 elements | 1,854.5 | 872.1 | 2.13× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,152.7 | 53,666.6 | 2.13× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 192,966.6 | 90,700.0 | 2.13× faster |
| abs | 1,024 elements | 407.9 | 191.7 | 2.13× faster |
| absolute | 1,024 elements | 412.7 | 193.9 | 2.13× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,402.3 | 1,128.1 | 2.13× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,977.2 | 70,740.1 | 2.13× faster |
| invert | 1,024 elements | 406.4 | 190.4 | 2.13× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 114,097.0 | 53,402.7 | 2.14× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 50,805.7 | 23,750.0 | 2.14× faster |
| integer subtract | 1,024 elements, int64 | 448.5 | 209.7 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,895.5 | 4,624.9 | 2.14× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 292.0 | 2.14× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 320,902.3 | 149,859.3 | 2.14× faster |
| Arguments: bincount minlength | 8 elements | 309.2 | 144.4 | 2.14× faster |
| integer operator.negative | 1,024 elements, int64 | 419.2 | 195.6 | 2.14× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,148.9 | 1,935.9 | 2.14× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,569.7 | 1,664.7 | 2.14× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,614.8 | 1,219.3 | 2.14× faster |
| integer positive | 1,024 elements, int64 | 412.8 | 192.3 | 2.15× faster |
| Output reuse: sin | 8 × 3, float64 | 264.4 | 123.1 | 2.15× faster |
| trunc | 1,024 elements | 413.3 | 192.5 | 2.15× faster |
| ceil | 1,024 elements | 402.6 | 187.4 | 2.15× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 50,944.7 | 23,708.3 | 2.15× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 9,098.7 | 4,233.8 | 2.15× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 16,640.2 | 7,742.5 | 2.15× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 16,666.6 | 7,753.8 | 2.15× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,121.7 | 1,917.5 | 2.15× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 16,659.1 | 7,750.0 | 2.15× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 16,651.5 | 7,742.5 | 2.15× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 96,750.0 | 44,972.3 | 2.15× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,750.0 | 44,944.3 | 2.15× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 96,722.3 | 44,930.6 | 2.15× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 728.2 | 338.2 | 2.15× faster |
| integer operator.positive | 1,024 elements, int64 | 423.3 | 196.6 | 2.15× faster |
| Arguments: interp boundaries | 512 elements | 1,858.4 | 862.5 | 2.15× faster |
| arctan2 | 3 elements | 265.2 | 123.1 | 2.16× faster |
| negative | 1,024 elements | 419.6 | 194.7 | 2.16× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,639.0 | 44,819.4 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.0 | 2.16× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,831.7 | 69,897.4 | 2.16× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 9,097.5 | 4,215.8 | 2.16× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,251.8 | 1,043.4 | 2.16× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 762,194.3 | 352,694.3 | 2.16× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,777.7 | 21,639.0 | 2.16× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,694.3 | 21,583.4 | 2.16× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,317.7 | 1,071.2 | 2.16× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,622.1 | 1,211.3 | 2.16× faster |
| empty like | 3 elements | 185.6 | 85.7 | 2.17× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,421.9 | 1,118.4 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 793.1 | 366.2 | 2.17× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,625.0 | 750.1 | 2.17× faster |
| Output reuse: floor divide | 8 × 3, float64 | 475.7 | 219.6 | 2.17× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,045.5 | 6,943.2 | 2.17× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,163.5 | 1,920.1 | 2.17× faster |
| Output reuse: sum | 512 × 3, float64 | 4,129.5 | 1,904.0 | 2.17× faster |
| Array method: astype | 3 elements | 212.9 | 98.1 | 2.17× faster |
| concatenate | 3 elements | 384.9 | 177.4 | 2.17× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,833.3 | 21,583.4 | 2.17× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 15,053.0 | 6,935.6 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 682.5 | 314.3 | 2.17× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 358.3 | 164.9 | 2.17× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,014.0 | 21,611.0 | 2.18× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,375.6 | 45,219.4 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 724.5 | 333.0 | 2.18× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 380,694.6 | 174,902.7 | 2.18× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,995.1 | 11,013.0 | 2.18× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 380,653.0 | 174,528.0 | 2.18× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 137.5 | 2.18× faster |
| Output reuse: isfinite | 512 × 3, float64 | 351.1 | 160.8 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 922.7 | 422.5 | 2.18× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,532.0 | 1,159.3 | 2.18× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,333.3 | 1,067.7 | 2.19× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 771,944.3 | 353,041.7 | 2.19× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 587.6 | 268.7 | 2.19× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,265.6 | 1,034.7 | 2.19× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 326.0 | 148.9 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 959.8 | 438.2 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 672.9 | 307.1 | 2.19× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,403.1 | 2,466.0 | 2.19× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 191,111.0 | 87,208.3 | 2.19× faster |
| isinf | 1,024 elements | 391.8 | 178.8 | 2.19× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,091.7 | 954.2 | 2.19× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,355.9 | 1,074.7 | 2.19× faster |
| squeeze | 1 × 16 × 64 | 204.4 | 93.2 | 2.19× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 250,372.2 | 114,204.4 | 2.19× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,138.9 | 68,908.4 | 2.19× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 191,111.0 | 87,097.3 | 2.19× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.3 | 190.1 | 2.19× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 326.8 | 148.8 | 2.20× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 331.3 | 150.7 | 2.20× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,567.3 | 7,081.5 | 2.20× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,521.7 | 1,146.9 | 2.20× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 251,525.0 | 114,392.4 | 2.20× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 917.0 | 417.0 | 2.20× faster |
| floor | 1,024 elements | 413.3 | 187.7 | 2.20× faster |
| isnan | 1,024 elements | 393.4 | 178.4 | 2.20× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,274.3 | 1,031.3 | 2.21× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,347.2 | 1,064.2 | 2.21× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 114,055.4 | 51,694.3 | 2.21× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,181.5 | 1,892.9 | 2.21× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,916.3 | 1,320.0 | 2.21× faster |
| integer less equal | 1,024 elements, int64 | 428.2 | 193.8 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,100.0 | 950.0 | 2.21× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,058.1 | 6,358.9 | 2.21× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,131.5 | 1,868.3 | 2.21× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,180.7 | 51,625.0 | 2.21× faster |
| Output reuse: degrees | 8 × 3, float64 | 226.2 | 102.3 | 2.21× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,566.7 | 1,612.5 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 509.6 | 230.2 | 2.21× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 580.1 | 262.0 | 2.21× faster |
| Arguments: unravel index order | 8 coordinates, F order | 641.0 | 289.4 | 2.22× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 821,425.0 | 370,691.6 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 800.1 | 361.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,334.0 | 2.22× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 282.6 | 127.4 | 2.22× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 689.5 | 310.7 | 2.22× faster |
| fmin | 1,024 elements | 512.5 | 230.9 | 2.22× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,416.8 | 1,088.4 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 316.7 | 142.6 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 704.4 | 317.2 | 2.22× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,524.5 | 1,136.4 | 2.22× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,307.7 | 4,189.6 | 2.22× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 150.0 | 2.22× faster |
| integer minimum | 1,024 elements, int64 | 504.7 | 227.1 | 2.22× faster |
| integer less | 1,024 elements, int64 | 428.6 | 192.8 | 2.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 97,930.7 | 44,027.7 | 2.22× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,302.1 | 1,034.7 | 2.22× faster |
| integer maximum | 1,024 elements, int64 | 504.6 | 226.8 | 2.23× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 98,028.0 | 44,028.0 | 2.23× faster |
| integer operator.add | 1,024 elements, int64 | 460.8 | 207.0 | 2.23× faster |
| Arguments: tile reps | 512 × 3, float64 | 14,000.0 | 6,287.5 | 2.23× faster |
| integer equal | 1,024 elements, int64 | 429.7 | 193.0 | 2.23× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 98,083.3 | 43,958.3 | 2.23× faster |
| integer greater equal | 1,024 elements, int64 | 432.3 | 193.7 | 2.23× faster |
| random.rand | 1,024 elements | 3,767.2 | 1,687.0 | 2.23× faster |
| integer greater | 1,024 elements, int64 | 430.7 | 192.9 | 2.23× faster |
| where(condition): 1d | 8 elements | 260.5 | 116.6 | 2.23× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 360.0 | 161.1 | 2.23× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 335.6 | 150.2 | 2.23× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 47,180.6 | 21,111.0 | 2.23× faster |
| Column-major output: add | 16 × 8, int64, transposed | 359.8 | 160.9 | 2.24× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,919.0 | 1,305.6 | 2.24× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 98,097.0 | 43,861.3 | 2.24× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 16,496.2 | 7,375.0 | 2.24× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,857.2 | 1,724.4 | 2.24× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 16,488.6 | 7,371.3 | 2.24× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 93,972.3 | 42,000.0 | 2.24× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 93,958.3 | 41,958.3 | 2.24× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,352.5 | 67,526.4 | 2.24× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,166.7 | 21,041.6 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,094.4 | 1,380.2 | 2.24× faster |
| fmax | 1,024 elements | 513.7 | 229.1 | 2.24× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,634.9 | 1,174.6 | 2.24× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,585.6 | 6,941.7 | 2.25× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,527.6 | 67,456.6 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,832.9 | 4,375.0 | 2.25× faster |
| Column-major output: add | 16 × 8, float64, transposed | 364.5 | 162.1 | 2.25× faster |
| integer operator.subtract | 1,024 elements, int64 | 463.1 | 205.9 | 2.25× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.4 | 328.5 | 2.25× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,220.6 | 67,158.5 | 2.25× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,522.4 | 1,120.2 | 2.25× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 359.7 | 159.7 | 2.25× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 359.5 | 159.4 | 2.26× faster |
| arccos | 3 elements | 235.2 | 104.2 | 2.26× faster |
| rint | 1,024 elements | 408.9 | 181.0 | 2.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,023.4 | 1,780.9 | 2.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,029.0 | 1,782.8 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,417.0 | 4,167.0 | 2.26× faster |
| sin | 3 elements | 234.6 | 103.6 | 2.26× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,517.0 | 109,735.6 | 2.26× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,154.4 | 109,568.0 | 2.26× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,801.1 | 1,676.0 | 2.27× faster |
| unravel index | 3 elements | 470.9 | 207.3 | 2.27× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,463.5 | 4,604.3 | 2.27× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 364.6 | 160.4 | 2.27× faster |
| integer not equal | 1,024 elements, int64 | 438.4 | 192.8 | 2.27× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 377.5 | 166.0 | 2.27× faster |
| tan | 3 elements | 235.6 | 103.5 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 734.2 | 322.6 | 2.28× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 275.0 | 120.8 | 2.28× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 8,655.3 | 3,799.3 | 2.28× faster |
| cos | 3 elements | 236.1 | 103.6 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 689.8 | 302.4 | 2.28× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,781.5 | 1,657.8 | 2.28× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 968,166.8 | 424,433.4 | 2.28× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,081.6 | 1,788.2 | 2.28× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 364.1 | 159.5 | 2.28× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,176.4 | 1,829.3 | 2.28× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,942,325.0 | 850,741.8 | 2.28× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,453.1 | 4,578.1 | 2.28× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,781.6 | 1,656.0 | 2.28× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,626.3 | 124,123.5 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 692.1 | 302.7 | 2.29× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,499.1 | 123,993.4 | 2.29× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 8,530.4 | 3,727.3 | 2.29× faster |
| shape | 3 elements | 135.9 | 59.4 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,541.0 | 4,167.0 | 2.29× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 932.0 | 406.9 | 2.29× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 362.9 | 158.4 | 2.29× faster |
| shape | 1,024 elements | 135.8 | 59.3 | 2.29× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 371.1 | 161.9 | 2.29× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 346.1 | 150.9 | 2.29× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 380,666.7 | 165,958.3 | 2.29× faster |
| atleast 1d | 1,024 elements | 161.8 | 70.5 | 2.29× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 11,614.5 | 5,062.5 | 2.29× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,113.1 | 1,792.7 | 2.29× faster |
| integer operator.invert | 1,024 elements, int64 | 423.3 | 184.3 | 2.30× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 380,694.7 | 165,653.0 | 2.30× faster |
| Output reuse: signbit | 512 × 3, float64 | 325.4 | 141.6 | 2.30× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 677.4 | 294.4 | 2.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 150,984.9 | 65,616.2 | 2.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,122.3 | 65,669.7 | 2.30× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,750.6 | 104,616.8 | 2.30× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 361.3 | 157.0 | 2.30× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 362.3 | 157.4 | 2.30× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 11,510.4 | 5,000.0 | 2.30× faster |
| atleast 1d | 3 elements | 161.9 | 70.3 | 2.30× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,108.5 | 1,784.1 | 2.30× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 677.4 | 293.9 | 2.30× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 769,778.0 | 334,000.0 | 2.30× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,556.8 | 3,712.2 | 2.31× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 191,028.0 | 82,847.4 | 2.31× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,092.0 | 1,774.3 | 2.31× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 191,166.6 | 82,888.7 | 2.31× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 363.1 | 157.4 | 2.31× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,471.4 | 104,224.5 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 587.9 | 254.7 | 2.31× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,363.1 | 104,137.8 | 2.31× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 11,531.3 | 4,994.7 | 2.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 972.7 | 421.2 | 2.31× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,192.9 | 2,681.9 | 2.31× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 106,264.0 | 45,986.0 | 2.31× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 362.6 | 156.9 | 2.31× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,815.2 | 104,591.8 | 2.31× faster |
| Arguments: full dtype | 512 × 3, int64 | 848.0 | 366.7 | 2.31× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,132.6 | 6,541.6 | 2.31× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,724.2 | 1,177.1 | 2.31× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 231,849.6 | 100,138.7 | 2.32× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,685.9 | 2,023.8 | 2.32× faster |
| integer floor divide | 1,024 elements, int64 | 1,602.1 | 691.7 | 2.32× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,619.9 | 2,858.2 | 2.32× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,429.8 | 103,807.0 | 2.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 241,302.7 | 104,120.3 | 2.32× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,616.3 | 1,991.3 | 2.32× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 366.7 | 158.1 | 2.32× faster |
| Output reuse: isinf | 512 × 3, float64 | 368.8 | 158.9 | 2.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 715.0 | 307.9 | 2.32× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,281.2 | 40,596.1 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 728.0 | 313.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,999.9 | 1,291.5 | 2.32× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 368.3 | 158.5 | 2.32× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 960.6 | 413.4 | 2.32× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,607.6 | 1,982.7 | 2.32× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 15,147.7 | 6,511.4 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 537.9 | 231.1 | 2.33× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 366.8 | 157.6 | 2.33× faster |
| Output reuse: isnan | 512 × 3, float64 | 369.6 | 158.8 | 2.33× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,128.3 | 40,429.2 | 2.33× faster |
| Column-major output: less | 16 × 8, float64, transposed | 367.7 | 157.9 | 2.33× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,879.2 | 1,665.8 | 2.33× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,184.0 | 40,430.2 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 692.4 | 297.2 | 2.33× faster |
| Column-major output: square | 16 × 8, float64, transposed | 333.4 | 143.1 | 2.33× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,272.7 | 6,553.0 | 2.33× faster |
| operator.divmod | 1,024 elements | 2,234.5 | 958.6 | 2.33× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 369.1 | 158.3 | 2.33× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,241.4 | 40,430.8 | 2.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 106,389.0 | 45,639.0 | 2.33× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 780,250.0 | 334,708.3 | 2.33× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 15,234.8 | 6,534.1 | 2.33× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,156.2 | 16,364.5 | 2.33× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,486.3 | 2,781.5 | 2.33× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 328.8 | 140.9 | 2.33× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 370.1 | 158.6 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 375.0 | 2.33× faster |
| Arguments: array dtype | 512 × 3, int64 | 81,533.4 | 34,937.5 | 2.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,250.0 | 2.33× faster |
| integer operator.less | 1,024 elements, int64 | 443.8 | 190.1 | 2.33× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,289.8 | 1,836.1 | 2.34× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 615.4 | 263.4 | 2.34× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,638.4 | 4,979.9 | 2.34× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,114.6 | 16,307.3 | 2.34× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,501.5 | 2,781.5 | 2.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 16,250.0 | 6,950.7 | 2.34× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,631.9 | 4,975.1 | 2.34× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,577.3 | 4,949.3 | 2.34× faster |
| Output reuse: radians | 8 × 3, float64 | 227.6 | 97.3 | 2.34× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 617.0 | 263.7 | 2.34× faster |
| arange: float stop | 576 elements | 499.5 | 213.4 | 2.34× faster |
| integer operator.greater equal | 1,024 elements, int64 | 446.4 | 190.7 | 2.34× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 334.3 | 142.8 | 2.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 106,402.7 | 45,458.3 | 2.34× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 244,753.6 | 104,533.5 | 2.34× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,760.4 | 1,605.6 | 2.34× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 234,666.4 | 100,185.7 | 2.34× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,538.2 | 1,935.8 | 2.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 106,403.0 | 45,333.3 | 2.35× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,588.5 | 2,807.0 | 2.35× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,582.1 | 4,933.0 | 2.35× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,453.9 | 619.2 | 2.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 244,423.5 | 104,060.6 | 2.35× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,078.2 | 2,160.8 | 2.35× faster |
| integer floor divide | 3 elements, int64 | 251.9 | 107.2 | 2.35× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.8 | 190.1 | 2.35× faster |
| integer operator.equal | 1,024 elements, int64 | 447.5 | 190.2 | 2.35× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,648.9 | 4,951.4 | 2.35× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,697.9 | 4,546.9 | 2.35× faster |
| fmin.different | 1,024 elements | 493.6 | 209.8 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 735.8 | 312.7 | 2.35× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,567.0 | 4,913.9 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 735.7 | 312.5 | 2.35× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,300.1 | 219,227.8 | 2.36× faster |
| where(condition): 2d | 8 × 2 | 441.6 | 187.5 | 2.36× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,650.7 | 4,945.3 | 2.36× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,564.0 | 4,907.8 | 2.36× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 553.8 | 235.0 | 2.36× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,190.2 | 929.5 | 2.36× faster |
| Output reuse: divmod | 8 × 3, float64 | 767.5 | 325.6 | 2.36× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 335.4 | 142.3 | 2.36× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 16,166.7 | 6,856.1 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 918.7 | 389.5 | 2.36× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,703.1 | 4,536.5 | 2.36× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 16,253.8 | 6,886.4 | 2.36× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,590.8 | 4,909.8 | 2.36× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 373.1 | 158.0 | 2.36× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,546.7 | 2,772.5 | 2.36× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 16,200.7 | 6,859.8 | 2.36× faster |
| count nonzero | 16,384 values, packed bool | 755.8 | 320.0 | 2.36× faster |
| Arguments: bincount weights | 8 elements | 334.2 | 141.5 | 2.36× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,633.3 | 4,923.3 | 2.36× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,305.9 | 552.5 | 2.36× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 396.8 | 167.7 | 2.37× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,639.4 | 4,919.4 | 2.37× faster |
| isfinite | 1,024 elements | 379.7 | 160.4 | 2.37× faster |
| Array method: max | 1,024 elements | 471.4 | 199.1 | 2.37× faster |
| operator.floordiv | 1,024 elements | 1,606.5 | 678.3 | 2.37× faster |
| pow | 3 elements | 271.0 | 114.4 | 2.37× faster |
| power | 3 elements | 271.0 | 114.4 | 2.37× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,945.8 | 217,927.3 | 2.37× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,312.5 | 1,396.2 | 2.37× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,966.7 | 1,671.4 | 2.37× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 517,296.7 | 217,950.6 | 2.37× faster |
| isnan | 3 elements | 243.9 | 102.7 | 2.37× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,572.8 | 4,874.1 | 2.37× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,662.8 | 6,593.8 | 2.38× faster |
| integer operator.greater | 1,024 elements, int64 | 452.0 | 190.0 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 633.5 | 266.3 | 2.38× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,324.8 | 1,397.5 | 2.38× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,428.1 | 3,121.2 | 2.38× faster |
| integer divmod | 1,024 elements, int64 | 2,224.8 | 934.4 | 2.38× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 400.6 | 168.1 | 2.38× faster |
| Array method: min | 1,024 elements | 474.5 | 199.0 | 2.38× faster |
| copysign | 3 elements | 266.6 | 111.8 | 2.38× faster |
| interp.periodic | 1,024 elements | 22,065.7 | 9,251.5 | 2.39× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 335.8 | 140.7 | 2.39× faster |
| squared length | 16,384 values, packed bool | 757.7 | 317.5 | 2.39× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,619.4 | 2,772.5 | 2.39× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,401.5 | 3,098.5 | 2.39× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,088.6 | 2,129.9 | 2.39× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,546.9 | 1,902.8 | 2.39× faster |
| signbit | 1,024 elements | 360.8 | 150.9 | 2.39× faster |
| integer remainder | 3 elements, int64 | 255.3 | 106.7 | 2.39× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 570.0 | 238.3 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 786.1 | 328.5 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 739.1 | 308.6 | 2.40× faster |
| integer mod | 3 elements, int64 | 255.4 | 106.6 | 2.40× faster |
| array | 3 elements | 222.1 | 92.7 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 624.7 | 260.7 | 2.40× faster |
| isinf | 3 elements | 245.1 | 102.3 | 2.40× faster |
| signbit | 3 elements | 236.9 | 98.9 | 2.40× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 597.0 | 249.0 | 2.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 571.3 | 238.0 | 2.40× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 518,553.1 | 215,524.5 | 2.41× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,405.6 | 3,908.2 | 2.41× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,372.2 | 62,874.1 | 2.41× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 301,468.5 | 125,123.5 | 2.41× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 301,472.5 | 125,078.5 | 2.41× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.1 | 190.1 | 2.41× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,560.3 | 62,836.1 | 2.41× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,269.0 | 1,769.5 | 2.41× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 637.9 | 264.3 | 2.41× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 4,710.1 | 1,951.4 | 2.41× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 302,097.1 | 125,078.4 | 2.42× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,107.7 | 6,668.5 | 2.42× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 302,170.3 | 125,095.2 | 2.42× faster |
| isfinite | 3 elements | 245.4 | 101.6 | 2.42× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,073.0 | 2,099.3 | 2.42× faster |
| Arguments: fromiter count | 8 Python integers | 427.7 | 177.0 | 2.42× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,702.2 | 1,945.5 | 2.42× faster |
| Output reuse: remainder | 8 × 3, float64 | 475.8 | 196.8 | 2.42× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,900.0 | 1,612.5 | 2.42× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 327.7 | 135.4 | 2.42× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,306.8 | 3,019.0 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 359.7 | 148.4 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 359.7 | 148.4 | 2.42× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,879.5 | 21,387.5 | 2.43× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,142.6 | 2,943.6 | 2.43× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 725.9 | 299.2 | 2.43× faster |
| arange: descending float | 576 elements | 529.8 | 218.3 | 2.43× faster |
| arange: fractional step | 576 elements | 530.1 | 218.4 | 2.43× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,592.8 | 1,891.9 | 2.43× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,945.1 | 800.8 | 2.43× faster |
| Arguments: tobytes order | 8 × 3, float64 | 243.1 | 100.0 | 2.43× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,637.3 | 13,834.4 | 2.43× faster |
| fromiter | 3 elements | 364.5 | 149.9 | 2.43× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,354.2 | 1,790.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.3 | 325.7 | 2.43× faster |
| Arguments: interp period | 512 elements | 9,554.2 | 3,927.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 790.5 | 324.9 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 494.3 | 203.1 | 2.43× faster |
| normalize | 1,024 elements | 1,467.0 | 602.7 | 2.43× faster |
| copy | 1,024 elements | 451.4 | 185.4 | 2.43× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 363,178.3 | 149,153.9 | 2.43× faster |
| reshape | 3 elements | 423.3 | 173.9 | 2.43× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,756.2 | 720.8 | 2.44× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,126.7 | 2,104.2 | 2.44× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,122.4 | 2,099.1 | 2.44× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,777.1 | 5,234.0 | 2.44× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 917.0 | 375.0 | 2.45× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,758.8 | 719.2 | 2.45× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 362,808.8 | 148,305.4 | 2.45× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,737.8 | 1,527.3 | 2.45× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,772.1 | 2,766.5 | 2.45× faster |
| allclose | 128 × 128, strided float64, broadcast column | 52,802.6 | 21,569.6 | 2.45× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,357.6 | 1,779.5 | 2.45× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,291.6 | 2,977.3 | 2.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,719.7 | 1,518.8 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,130.7 | 9,029.2 | 2.45× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 363,559.6 | 148,277.1 | 2.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,727.5 | 1,519.9 | 2.45× faster |
| operator.divmod | 3 elements | 608.9 | 248.1 | 2.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,002.1 | 408.3 | 2.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 492.8 | 200.7 | 2.46× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,352.2 | 550.4 | 2.46× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,792.5 | 2,764.6 | 2.46× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,083.7 | 95,243.4 | 2.46× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 356.1 | 144.9 | 2.46× faster |
| rad2deg | 3 elements | 229.3 | 93.2 | 2.46× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,090.3 | 1,661.5 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 731.1 | 296.9 | 2.46× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,592.5 | 1,864.6 | 2.46× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,068.4 | 6,523.2 | 2.46× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,363.9 | 553.6 | 2.46× faster |
| transpose | 1 × 3 | 243.2 | 98.5 | 2.47× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,627.2 | 1,064.3 | 2.47× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,425.0 | 577.1 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 732.6 | 296.5 | 2.47× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,813.1 | 2,756.9 | 2.47× faster |
| empty like | 1,024 elements | 212.9 | 86.1 | 2.47× faster |
| Array protocol: pickle | 3 int64 elements | 2,772.9 | 1,121.7 | 2.47× faster |
| Arguments: eye dtype | 512 × 3, int64 | 937.5 | 379.2 | 2.47× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,078.1 | 1,649.3 | 2.47× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 405.3 | 163.9 | 2.47× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,627.9 | 1,062.1 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 730.8 | 295.2 | 2.48× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,445.9 | 584.1 | 2.48× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 703.1 | 284.0 | 2.48× faster |
| arange: integer step float dtype | 10,000 elements | 3,543.4 | 1,428.4 | 2.48× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 610.0 | 245.8 | 2.48× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 365,157.9 | 147,078.3 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 729.7 | 293.8 | 2.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,768.7 | 1,517.4 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.4 | 272.6 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 585.0 | 235.4 | 2.49× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 236,631.5 | 95,205.5 | 2.49× faster |
| radians | 3 elements | 229.4 | 92.3 | 2.49× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,178.8 | 2,081.6 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,667.0 | 1,875.0 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 686.4 | 275.7 | 2.49× faster |
| deg2rad | 3 elements | 230.1 | 92.3 | 2.49× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 589.8 | 236.5 | 2.49× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 677.7 | 271.5 | 2.50× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,095.9 | 839.5 | 2.50× faster |
| transpose | 16 × 64 | 244.1 | 97.7 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 678.2 | 271.5 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 694.5 | 277.7 | 2.50× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 6,010.0 | 2,402.5 | 2.50× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 6,021.7 | 2,406.7 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 679.2 | 271.3 | 2.50× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,898.7 | 2,755.8 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 704.7 | 281.4 | 2.50× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,817.2 | 725.4 | 2.51× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,790.4 | 6,696.5 | 2.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,002.4 | 798.5 | 2.51× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,377.3 | 6,130.8 | 2.51× faster |
| where(condition): 1d | 512 elements | 1,097.9 | 437.5 | 2.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,052.7 | 1,215.8 | 2.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,708.1 | 1,875.0 | 2.51× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,833.0 | 2.51× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 796.4 | 317.1 | 2.51× faster |
| integer abs | 3 elements, int64 | 229.5 | 91.2 | 2.52× faster |
| degrees | 3 elements | 234.8 | 93.4 | 2.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,959.0 | 3,958.5 | 2.52× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,610.3 | 1,831.5 | 2.52× faster |
| minimum | 3 elements | 260.0 | 103.2 | 2.52× faster |
| integer absolute | 3 elements, int64 | 229.5 | 91.1 | 2.52× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,979.5 | 3,958.0 | 2.52× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 587.7 | 233.1 | 2.52× faster |
| squared distance | 1,024 elements | 967.1 | 383.3 | 2.52× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 256.0 | 101.5 | 2.52× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.1 | 228.5 | 2.53× faster |
| round.decimals | 1,024 elements | 1,989.3 | 787.3 | 2.53× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,757.5 | 695.0 | 2.53× faster |
| Arguments: full like array fill | 8 × 3, float64 | 580.3 | 229.5 | 2.53× faster |
| around.decimals | 1,024 elements | 1,955.3 | 772.9 | 2.53× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,095.2 | 828.1 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 517.8 | 204.6 | 2.53× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,767.1 | 697.9 | 2.53× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 970.8 | 383.3 | 2.53× faster |
| invert | 3 elements | 230.0 | 90.7 | 2.53× faster |
| integer divmod | 3 elements, int64 | 597.9 | 235.8 | 2.54× faster |
| bitwise invert | 3 elements | 229.9 | 90.7 | 2.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 799.5 | 315.1 | 2.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 583.2 | 229.8 | 2.54× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,651.0 | 1,831.4 | 2.54× faster |
| hypot | 3 elements | 256.9 | 101.1 | 2.54× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 582.1 | 229.0 | 2.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 801.9 | 315.4 | 2.54× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,827.7 | 718.9 | 2.54× faster |
| bitwise not | 3 elements | 231.9 | 91.1 | 2.55× faster |
| maximum | 3 elements | 259.7 | 102.0 | 2.55× faster |
| copysign | 1,024 elements | 710.0 | 278.6 | 2.55× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 27,609.4 | 10,833.4 | 2.55× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,830.0 | 718.0 | 2.55× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 9,644.2 | 3,781.7 | 2.55× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 106,833.3 | 41,888.7 | 2.55× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 106,833.3 | 41,875.0 | 2.55× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,634.8 | 6,125.9 | 2.55× faster |
| isscalar | 3 elements | 470.7 | 184.4 | 2.55× faster |
| isscalar | 1,024 elements | 471.5 | 184.6 | 2.55× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,666.8 | 10,828.1 | 2.56× faster |
| 2D vector component-wise division | pre-existing rows | 263.2 | 103.0 | 2.56× faster |
| square | 3 elements | 242.3 | 94.8 | 2.56× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,044.6 | 6,665.6 | 2.56× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 27,677.1 | 10,822.9 | 2.56× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 596.5 | 233.2 | 2.56× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 748.5 | 292.6 | 2.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 9,673.3 | 3,781.6 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 628.6 | 245.7 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.9 | 266.9 | 2.56× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,402.9 | 1,329.7 | 2.56× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,812.5 | 707.9 | 2.56× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,052.6 | 6,657.7 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,006.3 | 783.2 | 2.56× faster |
| unravel index | 1,024 elements | 1,881.0 | 734.3 | 2.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 225,210.6 | 87,902.7 | 2.56× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 575.0 | 224.0 | 2.57× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 340.5 | 132.5 | 2.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.3 | 265.5 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 592.1 | 230.1 | 2.57× faster |
| logical and | 3 elements | 259.2 | 100.6 | 2.58× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 399.9 | 155.2 | 2.58× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,154.4 | 7,041.7 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 545.0 | 211.3 | 2.58× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 593.4 | 230.0 | 2.58× faster |
| integer negative | 3 elements, int64 | 228.0 | 88.3 | 2.58× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 8,040.8 | 3,114.4 | 2.58× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 8,053.3 | 3,119.2 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 586.8 | 227.2 | 2.58× faster |
| arange: descending float | 10,000 elements | 3,596.5 | 1,392.3 | 2.58× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 3,709.0 | 2.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 579.6 | 224.3 | 2.58× faster |
| arange: fractional step | 10,000 elements | 3,594.8 | 1,390.9 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 573.2 | 221.7 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 715.5 | 276.5 | 2.59× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 97,042,243.0 | 37,505,034.7 | 2.59× faster |
| atleast 2d | 1,024 elements | 309.7 | 119.7 | 2.59× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 398,482.6 | 153,996.1 | 2.59× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 303,576.5 | 117,311.7 | 2.59× faster |
| atleast 2d | 3 elements | 309.5 | 119.6 | 2.59× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,112.7 | 88,143.6 | 2.59× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.3 | 220.7 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 688.6 | 266.0 | 2.59× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 680.3 | 262.7 | 2.59× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,069.4 | 412.8 | 2.59× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,333.4 | 5,916.6 | 2.59× faster |
| squared length | 128 values, packed bool | 155.5 | 60.0 | 2.59× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,520.3 | 117,085.1 | 2.59× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 228,623.7 | 88,189.6 | 2.59× faster |
| sign | 3 elements | 236.3 | 91.2 | 2.59× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.1 | 916.0 | 2.59× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,756.5 | 117,131.3 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 530.9 | 204.7 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 708.0 | 272.9 | 2.59× faster |
| Output reuse: sqrt | 8 × 3, float64 | 202.0 | 77.8 | 2.60× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 682.1 | 262.7 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.2 | 221.7 | 2.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,479.5 | 4,416.4 | 2.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 584.3 | 224.8 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 544.7 | 209.5 | 2.60× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,419.8 | 87,846.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,458.0 | 4,020.5 | 2.60× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,506.6 | 87,843.2 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 696.8 | 267.7 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.6 | 219.9 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 576.3 | 221.3 | 2.60× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,352.0 | 5,891.7 | 2.61× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 580.4 | 222.7 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 698.4 | 267.9 | 2.61× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,522.9 | 5,954.2 | 2.61× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 10,318.2 | 3,957.1 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 577.4 | 221.4 | 2.61× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 220.1 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 577.6 | 221.4 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 574.5 | 220.1 | 2.61× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 304,192.8 | 116,462.3 | 2.61× faster |
| count nonzero | 3 elements | 170.6 | 65.3 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 699.5 | 267.7 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,540.9 | 4,416.4 | 2.61× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 230,290.4 | 88,071.5 | 2.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.1 | 220.7 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 529.3 | 202.3 | 2.62× faster |
| sign | 1,024 elements | 978.3 | 373.9 | 2.62× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,390,291.8 | 531,275.0 | 2.62× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,516.7 | 1,342.6 | 2.62× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 582.4 | 222.3 | 2.62× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 788.3 | 300.8 | 2.62× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,173,400.0 | 828,625.0 | 2.62× faster |
| vstack | 1,024 elements | 1,471.3 | 560.7 | 2.62× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,279.2 | 487.5 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 531.1 | 202.4 | 2.62× faster |
| linalg.norm | 1,024 elements | 814.0 | 310.2 | 2.62× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,175,350.0 | 828,683.4 | 2.63× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,392,791.8 | 530,416.8 | 2.63× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 581.9 | 221.4 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 691.6 | 263.0 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 701.0 | 266.6 | 2.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,084.0 | 792.0 | 2.63× faster |
| Arguments: full like dtype | 512 × 3, int64 | 997.9 | 379.1 | 2.63× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 280,290.1 | 106,440.4 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,000.1 | 3,417.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,132.5 | 809.6 | 2.63× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,147.6 | 1,953.1 | 2.64× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 667,967.4 | 253,158.7 | 2.64× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,850.3 | 1,079.7 | 2.64× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,591.4 | 981.0 | 2.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 689.3 | 260.9 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 739.9 | 279.9 | 2.64× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,217.3 | 1,974.0 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 589.8 | 222.8 | 2.65× faster |
| bincount | 3 elements | 244.1 | 92.2 | 2.65× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,248,520.7 | 10,279,520.8 | 2.65× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 254.4 | 95.9 | 2.65× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,050.0 | 395.8 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 582.7 | 219.4 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 710.3 | 267.4 | 2.66× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,413.2 | 1,661.5 | 2.66× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,427.1 | 1,666.7 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,020.6 | 3,395.5 | 2.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,104.5 | 792.0 | 2.66× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 806.9 | 303.6 | 2.66× faster |
| integer operator.power | 1,024 elements, int64 | 1,824.2 | 686.2 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 743.3 | 279.6 | 2.66× faster |
| arange | 3 elements | 258.5 | 97.1 | 2.66× faster |
| result type | 3 elements | 134.7 | 50.6 | 2.66× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,231.0 | 106,424.7 | 2.66× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 283,638.5 | 106,526.5 | 2.66× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.6 | 86.6 | 2.66× faster |
| in-place power | 1,024 elements | 666.0 | 250.1 | 2.66× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,825.1 | 106,550.2 | 2.66× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,376.0 | 2,392.7 | 2.66× faster |
| result type | 1,024 elements | 134.8 | 50.6 | 2.66× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,601.6 | 975.9 | 2.67× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,659.5 | 622.3 | 2.67× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 254.6 | 95.4 | 2.67× faster |
| rint | 3 elements | 239.9 | 89.9 | 2.67× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,468.5 | 7,285.5 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.3 | 232.4 | 2.67× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 237,491.7 | 88,834.0 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,584.0 | 4,333.0 | 2.67× faster |
| searchsorted | 1,024 elements | 8,124.2 | 3,033.6 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 628.3 | 234.5 | 2.68× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.9 | 232.1 | 2.68× faster |
| integer maximum | 3 elements, int64 | 252.6 | 94.2 | 2.68× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 702.1 | 261.8 | 2.68× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 391.3 | 145.8 | 2.68× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 4,732.5 | 1,764.0 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 703.9 | 262.4 | 2.68× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 244.3 | 91.0 | 2.68× faster |
| sqrt | 3 elements | 227.4 | 84.7 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.5 | 236.0 | 2.68× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,864.4 | 4,419.1 | 2.68× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,441.0 | 6,122.5 | 2.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,648.9 | 613.0 | 2.69× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 629.1 | 233.7 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 727.9 | 270.3 | 2.69× faster |
| integer minimum | 3 elements, int64 | 252.9 | 93.9 | 2.69× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,898.6 | 4,416.4 | 2.69× faster |
| flip | 1,024 elements | 270.8 | 100.5 | 2.69× faster |
| fabs | 3 elements | 241.5 | 89.6 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,792.0 | 4,375.0 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 3,895.5 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 728.4 | 270.2 | 2.70× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 657.2 | 243.8 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 628.9 | 233.1 | 2.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,583.4 | 4,292.0 | 2.70× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,872.3 | 693.5 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,667.0 | 3,208.1 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,667.0 | 3,208.1 | 2.70× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 239,363.6 | 88,511.9 | 2.70× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,833.6 | 4,375.0 | 2.70× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,874.8 | 692.7 | 2.71× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,254.2 | 34,809.9 | 2.71× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,359.8 | 34,835.2 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 582.4 | 214.8 | 2.71× faster |
| absolute | 3 elements | 234.9 | 86.6 | 2.71× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,540.2 | 13,465.8 | 2.71× faster |
| Output reuse: square | 8 × 3, float64 | 208.1 | 76.7 | 2.71× faster |
| Output reuse: mean | 512 × 3, float64 | 5,176.8 | 1,905.1 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 632.8 | 232.8 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,835.9 | 675.0 | 2.72× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,617.1 | 13,457.9 | 2.72× faster |
| diag | 32 elements | 890.1 | 327.1 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 591.0 | 217.1 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,831.6 | 672.9 | 2.72× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,037.2 | 1,115.6 | 2.72× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 632.5 | 232.3 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 597.5 | 219.2 | 2.73× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,052.8 | 753.0 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 749.2 | 274.7 | 2.73× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,659.4 | 974.4 | 2.73× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,909.1 | 2,897.7 | 2.73× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.8 | 232.1 | 2.73× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 552.2 | 202.2 | 2.73× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,875.0 | 2,882.5 | 2.73× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.5 | 210.5 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.9 | 232.1 | 2.74× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,789.5 | 652.8 | 2.74× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,803.1 | 2,844.6 | 2.74× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,814.4 | 2,848.5 | 2.74× faster |
| 3D vector absolute value | pre-existing rows | 235.7 | 85.9 | 2.74× faster |
| abs | 3 elements | 237.5 | 86.5 | 2.74× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.4 | 231.1 | 2.75× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 635.4 | 231.4 | 2.75× faster |
| column stack | 3 elements | 1,072.5 | 390.6 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 717.8 | 261.4 | 2.75× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 390.5 | 142.1 | 2.75× faster |
| Output reuse: floor | 8 × 3, float64 | 208.4 | 75.8 | 2.75× faster |
| flip | 3 elements | 270.0 | 98.2 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.7 | 231.6 | 2.75× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,674.7 | 972.2 | 2.75× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,833.6 | 3,210.7 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.8 | 210.6 | 2.75× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,672.5 | 970.8 | 2.75× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,576.0 | 935.7 | 2.75× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,745.8 | 2,085.5 | 2.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 599.0 | 217.1 | 2.76× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,668.1 | 967.1 | 2.76× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,576.0 | 933.5 | 2.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 599.4 | 217.1 | 2.76× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 166.0 | 2.77× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,793.1 | 648.4 | 2.77× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,841.3 | 8,258.3 | 2.77× faster |
| Output reuse: concatenate | 8 × 3, float64 | 529.0 | 191.1 | 2.77× faster |
| trunc | 3 elements | 245.6 | 88.8 | 2.77× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,851.9 | 8,255.4 | 2.77× faster |
| 2D vector absolute value | pre-existing rows | 236.1 | 85.2 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,376.8 | 1,218.1 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,166.1 | 3,667.0 | 2.77× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.4 | 209.0 | 2.77× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,894.9 | 1,404.7 | 2.77× faster |
| Arguments: astype dtype | 8 × 3, float64 | 236.9 | 85.4 | 2.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 866.7 | 312.5 | 2.77× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.9 | 208.7 | 2.77× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 464,850.0 | 167,450.0 | 2.78× faster |
| Arguments: diag offset | 8 × 3, float64 | 586.6 | 211.2 | 2.78× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.4 | 209.3 | 2.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 606.3 | 218.3 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,187.5 | 3,667.0 | 2.78× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,545.9 | 556.2 | 2.78× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 606.6 | 218.3 | 2.78× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.8 | 206.1 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.5 | 209.1 | 2.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.3 | 663.9 | 2.78× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 641.9 | 230.5 | 2.79× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 640.3 | 229.8 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.9 | 207.7 | 2.79× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 591.9 | 212.3 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 724.3 | 259.6 | 2.79× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,917.0 | 4,270.5 | 2.79× faster |
| Output reuse: rint | 8 × 3, float64 | 202.0 | 72.3 | 2.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,628.3 | 582.7 | 2.79× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 584.1 | 209.0 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 265.9 | 95.1 | 2.80× faster |
| Output reuse: abs | 8 × 3, float64 | 210.4 | 75.2 | 2.80× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 605.7 | 216.4 | 2.80× faster |
| Arguments: sort axis | 8 × 3, float64 | 774.2 | 276.5 | 2.80× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,917.0 | 4,250.1 | 2.80× faster |
| integer pow | 1,024 elements, int64 | 1,811.6 | 646.0 | 2.80× faster |
| negative | 3 elements | 235.0 | 83.8 | 2.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,975.3 | 704.3 | 2.80× faster |
| Arguments: diag offset | 512 × 3, float64 | 608.3 | 216.7 | 2.81× faster |
| nonzero | 3 elements | 340.6 | 121.3 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 705.2 | 251.0 | 2.81× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 666.8 | 237.2 | 2.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,384.9 | 1,203.9 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 428.4 | 152.3 | 2.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 209.2 | 74.4 | 2.81× faster |
| Arguments: reshape copy | 8 × 3, float64 | 682.2 | 242.5 | 2.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,963.1 | 697.8 | 2.81× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 465,783.2 | 165,450.0 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,045.9 | 725.4 | 2.82× faster |
| ix | 1,024 elements | 1,294.9 | 459.1 | 2.82× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,515.0 | 3,018.0 | 2.82× faster |
| integer power | 1,024 elements, int64 | 1,811.9 | 642.2 | 2.82× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 591.0 | 209.5 | 2.82× faster |
| fmin | 3 elements | 275.5 | 97.6 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 747.4 | 264.6 | 2.82× faster |
| 3D vector component-wise division | pre-existing rows | 264.3 | 93.6 | 2.82× faster |
| Output reuse: negative | 8 × 3, float64 | 210.5 | 74.5 | 2.83× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,148.4 | 81,053.2 | 2.83× faster |
| Arguments: eye dtype | 8 × 3, int64 | 705.7 | 249.6 | 2.83× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,055.4 | 3,554.3 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,511.4 | 887.7 | 2.83× faster |
| operator.floordiv | 3 elements | 270.0 | 95.4 | 2.83× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 228,994.3 | 80,920.2 | 2.83× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,508.6 | 886.4 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,509.4 | 886.6 | 2.83× faster |
| in-place multiply | 1,024 elements | 708.0 | 250.1 | 2.83× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,752.7 | 1,325.2 | 2.83× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.0 | 249.9 | 2.83× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,755.0 | 1,325.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,515.5 | 887.5 | 2.83× faster |
| Output reuse: left shift | 512 × 3, int64 | 594.5 | 209.7 | 2.84× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,063.2 | 3,549.3 | 2.84× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,335.8 | 6,815.0 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,520.0 | 887.7 | 2.84× faster |
| diagonal | 32 × 32 | 404.9 | 142.6 | 2.84× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,379.0 | 6,820.2 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 710.8 | 250.0 | 2.84× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.4 | 221.0 | 2.84× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 868.6 | 305.5 | 2.84× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.6 | 220.7 | 2.85× faster |
| squeeze | 1 × 3 | 198.4 | 69.5 | 2.86× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 704.9 | 246.8 | 2.86× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,157.5 | 404.9 | 2.86× faster |
| fmax | 3 elements | 274.7 | 96.0 | 2.86× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,116.9 | 1,788.8 | 2.86× faster |
| integer positive | 3 elements, int64 | 229.2 | 80.1 | 2.86× faster |
| Array method: astype | 1,024 elements | 651.0 | 227.5 | 2.86× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 704.8 | 246.3 | 2.86× faster |
| Output reuse: positive | 8 × 3, float64 | 214.5 | 74.9 | 2.86× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,591.1 | 2,999.5 | 2.86× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 591.4 | 206.4 | 2.87× faster |
| diagonal | 1 × 3 | 405.2 | 141.4 | 2.87× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,873.5 | 3,788.0 | 2.87× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 5,083.3 | 1,769.7 | 2.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 738.4 | 256.8 | 2.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,395.5 | 833.0 | 2.88× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 234.9 | 81.7 | 2.88× faster |
| Output reuse: right shift | 512 × 3, int64 | 594.4 | 206.6 | 2.88× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,027.6 | 357.1 | 2.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,740.2 | 950.2 | 2.88× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,160.1 | 1,785.1 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 733.4 | 253.6 | 2.89× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,034.7 | 357.4 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 791.0 | 2.90× faster |
| column stack | 1,024 elements | 1,863.0 | 642.2 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 715.3 | 246.4 | 2.90× faster |
| Output reuse: minimum | 512 × 3, float64 | 918.6 | 316.4 | 2.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,795.6 | 962.4 | 2.90× faster |
| round.decimals | 3 elements | 1,467.1 | 505.0 | 2.91× faster |
| Output reuse: maximum | 512 × 3, float64 | 919.7 | 316.6 | 2.91× faster |
| Array method: sum | 1,024 elements | 572.0 | 196.9 | 2.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 693.4 | 238.3 | 2.91× faster |
| Arguments: interp boundaries | 8 elements | 921.9 | 316.7 | 2.91× faster |
| matmul | 1,024 elements | 659.5 | 226.5 | 2.91× faster |
| positive | 3 elements | 233.9 | 80.3 | 2.91× faster |
| logical not | 3 elements | 235.7 | 80.9 | 2.91× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 723.8 | 248.4 | 2.91× faster |
| bool | scalar 3 | 164.9 | 56.6 | 2.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 694.0 | 238.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 755.4 | 258.8 | 2.92× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,541.5 | 2,919.8 | 2.93× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,578.4 | 2,931.2 | 2.93× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 362,075.0 | 123,658.4 | 2.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,452.7 | 1,179.1 | 2.93× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,770.5 | 604.5 | 2.93× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,902.6 | 1,332.4 | 2.93× faster |
| bool | scalar 1,024 | 166.0 | 56.7 | 2.93× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,112.8 | 720.3 | 2.93× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,875.0 | 2.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,384.3 | 1,153.0 | 2.94× faster |
| Output reuse: vecdot | 8 × 3, float64 | 538.4 | 183.4 | 2.94× faster |
| fliplr | 1,024 elements | 233.6 | 79.6 | 2.94× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,777.8 | 605.3 | 2.94× faster |
| integer operator.negative | 3 elements, int64 | 239.5 | 81.5 | 2.94× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 690.9 | 235.0 | 2.94× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,629.4 | 893.3 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 722.8 | 245.4 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,613.3 | 885.1 | 2.95× faster |
| logical and: int64 / float scalar first | 576 elements | 1,018.9 | 344.9 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,957.2 | 662.4 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,613.1 | 884.1 | 2.96× faster |
| ix | 3 elements | 1,300.9 | 440.1 | 2.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,615.1 | 884.6 | 2.96× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,616.9 | 884.8 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.3 | 887.5 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 691.4 | 233.7 | 2.96× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,627.9 | 888.2 | 2.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.1 | 777.3 | 2.96× faster |
| random.uniform | 1,024 elements | 5,104.0 | 1,724.3 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,046.4 | 2,718.2 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,812.6 | 4,666.0 | 2.96× faster |
| logical and: int64 / float scalar | 576 elements | 1,018.6 | 344.1 | 2.96× faster |
| around.decimals | 3 elements | 1,429.0 | 482.5 | 2.96× faster |
| Output reuse: clip | 512 × 3, float64 | 2,170.9 | 733.0 | 2.96× faster |
| fliplr | 3 elements | 234.8 | 79.2 | 2.97× faster |
| logical xor | 3 elements | 256.7 | 86.4 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 792.0 | 2.97× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,812.4 | 5,651.5 | 2.97× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,382,950.0 | 464,866.6 | 2.97× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,816.9 | 5,650.2 | 2.98× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,388.8 | 1,138.3 | 2.98× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,384,775.0 | 464,933.4 | 2.98× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,663.0 | 894.0 | 2.98× faster |
| divide | 3 elements | 248.1 | 83.3 | 2.98× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,235,300.0 | 414,350.0 | 2.98× faster |
| dot | 1,024 elements | 505.5 | 169.6 | 2.98× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 611.5 | 205.1 | 2.98× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,659.4 | 891.8 | 2.98× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,775,308.4 | 930,483.4 | 2.98× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,775,175.0 | 930,408.4 | 2.98× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,236,866.6 | 414,375.0 | 2.98× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 728.8 | 244.1 | 2.99× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,279.5 | 763.2 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,834.0 | 4,625.0 | 2.99× faster |
| true divide | 3 elements | 249.9 | 83.5 | 2.99× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 623.8 | 208.4 | 2.99× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.9 | 3.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.9 | 3.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,845.7 | 950.0 | 3.00× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,964.9 | 1,657.4 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 687.5 | 229.5 | 3.00× faster |
| floor | 3 elements | 233.8 | 78.0 | 3.00× faster |
| logical or | 3 elements | 258.6 | 86.3 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.1 | 229.8 | 3.00× faster |
| in-place true divide | 1,024 elements | 749.9 | 250.0 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 460.0 | 153.3 | 3.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 460.0 | 153.3 | 3.00× faster |
| broadcast arrays | 1,024 elements | 748.8 | 249.6 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.5 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 689.0 | 229.5 | 3.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| integer operator.absolute | 3 elements, int64 | 241.8 | 80.4 | 3.01× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,056.5 | 683.9 | 3.01× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,417.0 | 4,458.9 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 697.6 | 231.8 | 3.01× faster |
| integer operator.invert | 3 elements, int64 | 243.2 | 80.7 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 701.8 | 232.9 | 3.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,041.0 | 3,000.0 | 3.01× faster |
| broadcast arrays | 3 elements | 757.2 | 250.8 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 693.8 | 229.8 | 3.02× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 5,000.0 | 1,656.0 | 3.02× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 696.0 | 230.5 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 699.1 | 231.1 | 3.02× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 791.5 | 3.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,958.0 | 2,959.0 | 3.03× faster |
| add | 3 elements | 258.1 | 85.2 | 3.03× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 607.4 | 200.5 | 3.03× faster |
| diff | 1,024 elements | 1,352.2 | 446.2 | 3.03× faster |
| linalg.det | 32 × 32 | 4,819.2 | 1,589.9 | 3.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,960.8 | 646.5 | 3.03× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,332.2 | 1,427.3 | 3.04× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 699.4 | 230.3 | 3.04× faster |
| Arguments: searchsorted right | 512 elements | 670.9 | 220.9 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.0 | 4,438.0 | 3.04× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,361.7 | 1,105.0 | 3.04× faster |
| Output reuse: sign | 8 × 3, float64 | 217.5 | 71.5 | 3.04× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,997.5 | 1,640.3 | 3.05× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,001.7 | 1,641.5 | 3.05× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,111.5 | 692.9 | 3.05× faster |
| Output reuse: logical not | 8 × 3, float64 | 216.0 | 70.8 | 3.05× faster |
| multiply | 3 elements | 256.2 | 84.0 | 3.05× faster |
| determinant | 32 × 32 | 4,853.7 | 1,590.0 | 3.05× faster |
| diag | 3 elements | 644.9 | 211.2 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 749.9 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.1 | 749.9 | 3.06× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 733.6 | 240.0 | 3.06× faster |
| subtract | 3 elements | 256.2 | 83.8 | 3.06× faster |
| ceil | 3 elements | 232.8 | 76.1 | 3.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,821.6 | 922.9 | 3.06× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,822.1 | 922.9 | 3.06× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 702.1 | 229.3 | 3.06× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,863.7 | 3,220.6 | 3.06× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,937.5 | 4,875.0 | 3.06× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,244.0 | 730.8 | 3.07× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,769.8 | 575.2 | 3.08× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,181.1 | 7,201.3 | 3.08× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 42,875.0 | 13,916.6 | 3.08× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 770.5 | 249.9 | 3.08× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 46,691.3 | 15,095.4 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 745.1 | 240.9 | 3.09× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 46,704.6 | 15,098.8 | 3.09× faster |
| hypot | 1,024 elements | 2,274.8 | 735.3 | 3.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 720.9 | 232.4 | 3.10× faster |
| in-place subtract | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 792.0 | 3.10× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,666.0 | 2,792.0 | 3.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,224.4 | 716.6 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,222.7 | 715.8 | 3.11× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,770.6 | 3.11× faster |
| Output reuse: fabs | 8 × 3, float64 | 226.2 | 72.8 | 3.11× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 187.5 | 3.11× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,687.0 | 2,792.0 | 3.11× faster |
| integer power | 3 elements, int64 | 252.6 | 81.1 | 3.11× faster |
| floor divide | 3 elements | 266.7 | 85.6 | 3.11× faster |
| integer pow | 3 elements, int64 | 253.1 | 81.2 | 3.12× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,280.6 | 1,052.7 | 3.12× faster |
| arange: float dtype | 576 elements | 490.2 | 157.1 | 3.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 962.5 | 308.3 | 3.12× faster |
| eye | 32 × 32 | 982.0 | 313.5 | 3.13× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 727.5 | 232.1 | 3.13× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,916.7 | 929.2 | 3.14× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,062.8 | 2,248.5 | 3.14× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,819.3 | 6,944.4 | 3.14× faster |
| frombuffer.offset | 3 elements | 326.4 | 103.7 | 3.15× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,906.2 | 1,876.0 | 3.15× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 787.9 | 250.2 | 3.15× faster |
| integer add | 3 elements, int64 | 252.9 | 80.2 | 3.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 792.0 | 3.16× faster |
| Output reuse: amax | 512 × 3, float64 | 6,567.5 | 2,080.4 | 3.16× faster |
| integer operator.positive | 3 elements, int64 | 241.1 | 76.4 | 3.16× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,781.2 | 564.2 | 3.16× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,767.7 | 559.8 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 727.1 | 229.5 | 3.17× faster |
| Arguments: ones like shape | 512 × 3, float64 | 977.1 | 308.3 | 3.17× faster |
| distance | 1,024 elements | 1,301.7 | 410.6 | 3.17× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 42,833.3 | 13,500.0 | 3.17× faster |
| inner | 1,024 elements | 614.7 | 193.6 | 3.17× faster |
| integer less | 3 elements, int64 | 253.5 | 79.9 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,114.6 | 1,924.7 | 3.18× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,389.6 | 2,320.8 | 3.18× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 280,125.0 | 87,916.6 | 3.19× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,187.5 | 1,314.2 | 3.19× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,772.2 | 556.1 | 3.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,583.0 | 1,437.5 | 3.19× faster |
| Arguments: ones dtype | 512 × 3, int64 | 837.5 | 262.5 | 3.19× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,260.4 | 1,335.1 | 3.19× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,816.8 | 569.2 | 3.19× faster |
| sort | 3 elements, non-monotonic | 525.5 | 164.6 | 3.19× faster |
| integer not equal | 3 elements, int64 | 253.3 | 79.3 | 3.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,545.1 | 796.4 | 3.20× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,267.4 | 1,335.1 | 3.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,545.6 | 796.4 | 3.20× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,382.1 | 6,688.2 | 3.20× faster |
| integer less equal | 3 elements, int64 | 254.7 | 79.7 | 3.20× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,485.0 | 1,402.2 | 3.20× faster |
| integer equal | 3 elements, int64 | 253.6 | 79.2 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.5 | 308.4 | 3.20× faster |
| in-place add | 1,024 elements | 666.0 | 207.9 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| integer greater equal | 3 elements, int64 | 254.8 | 79.5 | 3.20× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,536.6 | 1,102.8 | 3.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,541.0 | 792.0 | 3.21× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,863.6 | 3,385.5 | 3.21× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 849,066.6 | 264,450.0 | 3.21× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,552.1 | 794.4 | 3.21× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,272.6 | 1,329.8 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,521.1 | 4,208.0 | 3.21× faster |
| random.rand | 3 elements | 356.8 | 110.9 | 3.22× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,813.8 | 564.0 | 3.22× faster |
| integer greater | 3 elements, int64 | 253.9 | 78.9 | 3.22× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 173,250.0 | 53,866.6 | 3.22× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,269.1 | 1,326.4 | 3.22× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 851,983.4 | 264,608.2 | 3.22× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,953.8 | 917.3 | 3.22× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,616.5 | 7,640.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,033.0 | 2,803.4 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 736.2 | 228.2 | 3.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,841.6 | 570.8 | 3.23× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 24,655.6 | 7,639.2 | 3.23× faster |
| 2D vector unary plus | pre-existing rows | 245.2 | 76.0 | 3.23× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 608.2 | 188.4 | 3.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,500.0 | 3,562.5 | 3.23× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,392.0 | 33,578.3 | 3.23× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,934.6 | 3,387.1 | 3.23× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,317.9 | 33,552.2 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,335.1 | 723.3 | 3.23× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,445.9 | 1,066.7 | 3.23× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,805.7 | 6,750.0 | 3.23× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 956.2 | 295.8 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,072.8 | 2,804.4 | 3.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,739.6 | 537.5 | 3.24× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.0 | 1,416.0 | 3.24× faster |
| bitwise xor | 3 elements | 255.1 | 78.8 | 3.24× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,713,441.8 | 528,966.6 | 3.24× faster |
| 3D vector unary plus | pre-existing rows | 246.7 | 76.1 | 3.24× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,714,391.6 | 528,933.4 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,186.0 | 33,344.6 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,315.3 | 33,383.3 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,520.5 | 4,167.0 | 3.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,694.2 | 830.1 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,694.5 | 829.7 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,693.8 | 829.1 | 3.25× faster |
| bitwise or | 3 elements | 254.8 | 78.4 | 3.25× faster |
| bitwise and | 3 elements | 254.9 | 78.4 | 3.25× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,109.4 | 1,263.9 | 3.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,696.3 | 829.3 | 3.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 388.5 | 119.5 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 916.0 | 3.25× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,336.3 | 6,558.8 | 3.25× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 307,858.4 | 94,600.0 | 3.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,458.0 | 3,520.5 | 3.25× faster |
| array | 1,024 elements | 20,065.4 | 6,165.1 | 3.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 388.8 | 119.5 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,834.0 | 4,250.1 | 3.25× faster |
| Arguments: unique equal nan | 512 elements | 7,572.9 | 2,325.0 | 3.26× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,208.3 | 1,291.7 | 3.26× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,541.0 | 3,541.0 | 3.26× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,508.3 | 1,995.9 | 3.26× faster |
| positive | 1,024 elements | 632.7 | 194.0 | 3.26× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 605.0 | 185.4 | 3.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 357.6 | 109.6 | 3.26× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,816.6 | 556.3 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,693.7 | 824.4 | 3.27× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 307,666.6 | 94,158.2 | 3.27× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,729.2 | 529.2 | 3.27× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,816.9 | 860.6 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 916.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 916.5 | 3.27× faster |
| cumprod | 1,024 elements | 4,478.8 | 1,368.1 | 3.27× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,726.1 | 832.2 | 3.28× faster |
| less | 3 elements | 262.0 | 79.9 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,791.5 | 4,208.0 | 3.28× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,109.4 | 1,253.5 | 3.28× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,916.7 | 1,803.5 | 3.28× faster |
| squared length | 1,024 elements | 522.2 | 159.1 | 3.28× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,354.2 | 3,458.3 | 3.28× faster |
| Output reuse: invert | 8 × 3, int64 | 204.3 | 62.2 | 3.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 3,500.0 | 3.29× faster |
| fmin.different | 3 elements | 255.9 | 77.8 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,692.9 | 818.7 | 3.29× faster |
| greater equal | 3 elements | 262.0 | 79.6 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,167.0 | 4,000.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,167.0 | 3,999.9 | 3.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 959.2 | 291.3 | 3.29× faster |
| logical and | 1,024 elements | 1,053.9 | 319.8 | 3.30× faster |
| Arguments: bincount minlength | 512 elements | 975.0 | 295.8 | 3.30× faster |
| Arguments: argsort axis | 8 × 3, float64 | 915.8 | 277.7 | 3.30× faster |
| Output reuse: round | 512 × 3, float64 | 749.4 | 227.2 | 3.30× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,729.7 | 827.3 | 3.30× faster |
| frombuffer.offset | 1,024 elements | 344.7 | 104.4 | 3.30× faster |
| not equal | 3 elements | 262.0 | 79.3 | 3.30× faster |
| stack | 1,024 elements | 1,591.3 | 481.7 | 3.30× faster |
| equal | 3 elements | 262.0 | 79.3 | 3.30× faster |
| less equal | 3 elements | 262.2 | 79.3 | 3.31× faster |
| right shift | 3 elements | 252.7 | 76.4 | 3.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,167.0 | 958.0 | 3.31× faster |
| integer multiply | 3 elements, int64 | 256.2 | 77.5 | 3.31× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 591.6 | 178.4 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 14,094.6 | 4,248.3 | 3.32× faster |
| 3D vector negation | pre-existing rows | 246.8 | 74.4 | 3.32× faster |
| greater | 3 elements | 262.3 | 79.0 | 3.32× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,246.6 | 976.3 | 3.33× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,832.2 | 1,753.2 | 3.33× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,664.3 | 81,048.9 | 3.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,388.6 | 417.3 | 3.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,477.4 | 80,945.3 | 3.33× faster |
| copy | 3 elements | 287.9 | 86.5 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 385.1 | 115.6 | 3.33× faster |
| 2D vector negation | pre-existing rows | 246.6 | 74.0 | 3.33× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 987.5 | 295.9 | 3.34× faster |
| integer subtract | 3 elements, int64 | 255.0 | 76.3 | 3.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,500.0 | 4,041.0 | 3.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,801.2 | 1,735.2 | 3.34× faster |
| 3D vector subtraction | pre-existing rows | 269.7 | 80.7 | 3.34× faster |
| Output reuse: divide | 8 × 3, float64 | 344.2 | 102.9 | 3.34× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,879.1 | 1,757.2 | 3.35× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,125.8 | 10,190.3 | 3.35× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,112.8 | 332.3 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,209.0 | 958.0 | 3.35× faster |
| Output reuse: signbit | 8 × 3, float64 | 204.2 | 60.9 | 3.35× faster |
| left shift | 3 elements | 254.5 | 75.8 | 3.36× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 173,991.6 | 51,808.4 | 3.36× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 361,881.2 | 107,546.6 | 3.36× faster |
| Output reuse: fmin | 8 × 3, float64 | 356.2 | 105.7 | 3.37× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 362,035.3 | 107,432.6 | 3.37× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,257.5 | 1,856.1 | 3.37× faster |
| mod | 3 elements | 267.8 | 79.4 | 3.37× faster |
| count nonzero | 1,024 elements | 515.0 | 152.7 | 3.37× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 693.8 | 205.7 | 3.37× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,772.9 | 525.6 | 3.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,875.0 | 3,520.5 | 3.37× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,490.4 | 1,330.8 | 3.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,398.5 | 1,599.8 | 3.37× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,192.9 | 8,648.8 | 3.38× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 57,533.2 | 17,025.0 | 3.38× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,056.3 | 312.5 | 3.38× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 564.9 | 167.0 | 3.38× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,059.3 | 2,086.6 | 3.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,385.6 | 409.5 | 3.38× faster |
| operator.matmul | 1,024 elements | 661.7 | 195.5 | 3.38× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,267.5 | 8,647.1 | 3.38× faster |
| 2D vector subtraction | pre-existing rows | 268.5 | 79.3 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,879.2 | 2,620.4 | 3.39× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,880.4 | 2,620.3 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,562.0 | 4,000.0 | 3.39× faster |
| remainder | 3 elements | 268.4 | 79.1 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.3 | 169.9 | 3.39× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,875.7 | 1,731.9 | 3.39× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,641.8 | 91,408.4 | 3.40× faster |
| Output reuse: isnan | 8 × 3, float64 | 211.4 | 62.2 | 3.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 208.5 | 3.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 748.9 | 220.2 | 3.40× faster |
| Output reuse: isinf | 8 × 3, float64 | 210.8 | 62.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,914.2 | 2,618.2 | 3.40× faster |
| Output reuse: positive | 512 × 3, float64 | 748.1 | 219.6 | 3.41× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,919.4 | 2,617.8 | 3.41× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,356.2 | 2,158.3 | 3.41× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,125.0 | 916.0 | 3.41× faster |
| less equal | 1,024 elements | 662.5 | 194.1 | 3.41× faster |
| Array method: min | 3 elements | 375.2 | 109.8 | 3.42× faster |
| vstack | 3 elements | 1,154.9 | 338.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.43× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,764.0 | 515.0 | 3.43× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 311,641.6 | 90,983.4 | 3.43× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.3 | 79.8 | 3.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,854.6 | 3,458.5 | 3.43× faster |
| Array method: max | 3 elements | 374.3 | 109.2 | 3.43× faster |
| vecdot | 1,024 elements | 632.8 | 184.4 | 3.43× faster |
| rollaxis | 16 × 64 | 394.5 | 114.9 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 291.0 | 3.44× faster |
| flatnonzero | 3 elements | 585.0 | 170.0 | 3.44× faster |
| less | 1,024 elements | 663.9 | 192.9 | 3.44× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,116.2 | 1,486.7 | 3.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,979.0 | 3,479.5 | 3.44× faster |
| full | 1,024 elements | 647.4 | 188.0 | 3.44× faster |
| greater equal | 1,024 elements | 667.9 | 193.8 | 3.45× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,533.0 | 444.5 | 3.45× faster |
| rollaxis | 1 × 3 | 396.7 | 115.0 | 3.45× faster |
| Output reuse: isfinite | 8 × 3, float64 | 211.4 | 61.3 | 3.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,937.5 | 3,458.5 | 3.45× faster |
| greater | 1,024 elements | 667.6 | 193.3 | 3.45× faster |
| not equal | 1,024 elements | 668.4 | 193.2 | 3.46× faster |
| logical not | 1,024 elements | 635.6 | 183.7 | 3.46× faster |
| hstack | 1,024 elements | 1,231.0 | 355.7 | 3.46× faster |
| eye | 2 × 2 | 675.6 | 195.2 | 3.46× faster |
| in-place power | 3 elements | 290.9 | 84.1 | 3.46× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,288.2 | 949.7 | 3.46× faster |
| integer operator.less | 3 elements, int64 | 270.5 | 78.1 | 3.46× faster |
| int64 | scalar 3 | 192.0 | 55.4 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,615.6 | 2,484.4 | 3.47× faster |
| equal | 1,024 elements | 669.2 | 192.9 | 3.47× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,786.2 | 514.6 | 3.47× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,766.9 | 509.0 | 3.47× faster |
| intp | scalar 1,024 | 192.4 | 55.4 | 3.47× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,792.5 | 516.3 | 3.47× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 20,175.0 | 5,808.2 | 3.47× faster |
| intp | scalar 3 | 192.5 | 55.4 | 3.47× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,550.3 | 446.2 | 3.47× faster |
| 3D vector addition | pre-existing rows | 274.3 | 78.9 | 3.48× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,635.1 | 2,483.4 | 3.48× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,375.0 | 3,270.8 | 3.48× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,570.1 | 739.0 | 3.48× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,623.0 | 1,041.7 | 3.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.8 | 919.9 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,794.6 | 2,811.2 | 3.48× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,535.2 | 2,162.7 | 3.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,204.3 | 919.6 | 3.48× faster |
| integer operator.less equal | 3 elements, int64 | 270.8 | 77.7 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,667.0 | 1,624.9 | 3.49× faster |
| int64 | scalar 1,024 | 192.9 | 55.3 | 3.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,104.5 | 1,750.0 | 3.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,693.9 | 2,492.0 | 3.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,511.9 | 39,123.7 | 3.49× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,604.1 | 459.6 | 3.49× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,565.9 | 1,021.4 | 3.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 254.2 | 3.49× faster |
| 2D vector component-wise multiplication | pre-existing rows | 272.1 | 77.9 | 3.49× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 16,420.5 | 4,696.9 | 3.50× faster |
| integer operator.not equal | 3 elements, int64 | 270.7 | 77.4 | 3.50× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,444.8 | 38,997.5 | 3.50× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 875.0 | 250.1 | 3.50× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,800.8 | 514.6 | 3.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 250.0 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 249.9 | 3.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,971.5 | 563.1 | 3.50× faster |
| integer operator.greater equal | 3 elements, int64 | 271.3 | 77.5 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.5 | 916.1 | 3.50× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,911.4 | 7,968.7 | 3.50× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 16,424.3 | 4,685.6 | 3.51× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,989.6 | 7,979.1 | 3.51× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,370.4 | 1,529.2 | 3.51× faster |
| Arguments: full dtype | 8 × 3, int64 | 623.4 | 177.5 | 3.51× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,916.7 | 7,947.9 | 3.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,292.0 | 1,790.9 | 3.51× faster |
| Output reuse: multiply | 8 × 3, float64 | 351.5 | 100.0 | 3.51× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,967.6 | 844.2 | 3.52× faster |
| Output reuse: subtract | 8 × 3, float64 | 351.6 | 100.0 | 3.52× faster |
| integer operator.equal | 3 elements, int64 | 272.1 | 77.4 | 3.52× faster |
| Array method: prod | 3 elements | 450.2 | 128.0 | 3.52× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,809.2 | 514.2 | 3.52× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 589.4 | 167.5 | 3.52× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,809.6 | 514.2 | 3.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 625.0 | 3.52× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 28,005.1 | 7,953.1 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,166.5 | 1,750.0 | 3.52× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,229.0 | 916.1 | 3.52× faster |
| integer operator.greater | 3 elements, int64 | 271.7 | 77.0 | 3.53× faster |
| arange: float stop | 10,000 elements | 3,547.6 | 1,005.4 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,187.0 | 1,750.0 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,187.5 | 1,750.0 | 3.54× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,817.5 | 513.7 | 3.54× faster |
| 2D vector addition | pre-existing rows | 273.2 | 77.1 | 3.54× faster |
| diff | 3 elements | 1,150.7 | 324.7 | 3.54× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,261.4 | 1,765.1 | 3.55× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,646.2 | 745.6 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,770.5 | 1,625.0 | 3.55× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,328.1 | 1,217.0 | 3.56× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,966.0 | 833.7 | 3.56× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,024.3 | 1,131.0 | 3.56× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,656.4 | 746.4 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,512.9 | 705.6 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,949.2 | 827.8 | 3.56× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,770.6 | 497.0 | 3.56× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,012.7 | 26,385.2 | 3.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,947.6 | 827.1 | 3.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 591.8 | 166.0 | 3.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,273.0 | 637.5 | 3.57× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,013.1 | 26,361.8 | 3.57× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,187.6 | 26,403.7 | 3.57× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,142.2 | 26,386.9 | 3.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,094.2 | 26,370.9 | 3.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.4 | 162.1 | 3.57× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,326.4 | 1,211.8 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,729.5 | 1,604.5 | 3.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,541.0 | 3,791.0 | 3.57× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,136.5 | 26,352.6 | 3.57× faster |
| Array method: prod | 1,024 elements | 1,765.1 | 493.9 | 3.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,738.3 | 486.3 | 3.57× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,326.4 | 1,210.1 | 3.58× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,508.7 | 421.9 | 3.58× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,343.8 | 1,213.5 | 3.58× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,166.5 | 604.5 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 500.0 | 3.58× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,968.9 | 828.1 | 3.59× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,807.2 | 503.6 | 3.59× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,515.6 | 422.3 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.5 | 1,625.0 | 3.59× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,508.7 | 420.2 | 3.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,978.4 | 828.8 | 3.59× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,518.3 | 422.5 | 3.59× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,012.3 | 838.1 | 3.59× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,968.3 | 825.8 | 3.59× faster |
| operator.right shift | 3 elements | 268.1 | 74.6 | 3.60× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,508.3 | 697.4 | 3.60× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,971.4 | 825.8 | 3.60× faster |
| Output reuse: add | 8 × 3, float64 | 350.9 | 97.5 | 3.60× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,250.1 | 3.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,183.3 | 606.3 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,827.5 | 1,340.3 | 3.60× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,892.3 | 4,411.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 577.8 | 160.2 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,548.5 | 706.1 | 3.61× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,517.9 | 420.4 | 3.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,976.7 | 547.2 | 3.61× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,521.3 | 420.4 | 3.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,178.2 | 601.9 | 3.62× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,957.9 | 4,408.5 | 3.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,599.4 | 717.8 | 3.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,583.0 | 3,750.0 | 3.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,603.4 | 717.1 | 3.63× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 61,825.0 | 17,025.0 | 3.63× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,173.7 | 598.5 | 3.63× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.9 | 308.3 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,566.4 | 705.7 | 3.64× faster |
| integer operator.subtract | 3 elements, int64 | 269.4 | 74.1 | 3.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,187.5 | 3,625.0 | 3.64× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.5 | 74.3 | 3.64× faster |
| operator.left shift | 3 elements | 269.4 | 74.0 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,771.0 | 1,583.0 | 3.65× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,858.3 | 6,539.6 | 3.65× faster |
| integer operator.add | 3 elements, int64 | 270.2 | 74.1 | 3.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,040.9 | 833.0 | 3.65× faster |
| operator.xor | 3 elements | 272.6 | 74.7 | 3.65× faster |
| Array protocol: iter | 3 int64 elements | 430.3 | 117.9 | 3.65× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.7 | 74.4 | 3.65× faster |
| logical xor | 1,024 elements | 967.2 | 264.4 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,421.7 | 934.9 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,425.8 | 935.7 | 3.66× faster |
| Array method: any | 3 elements | 708.9 | 193.4 | 3.66× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 3,859.0 | 1,052.9 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.5 | 500.0 | 3.67× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 458.5 | 125.0 | 3.67× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,922.9 | 6,522.9 | 3.67× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,525.4 | 415.8 | 3.67× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 917.0 | 249.9 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,659.7 | 997.1 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 964.5 | 262.5 | 3.67× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 1,167.0 | 3.68× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 3,868.8 | 1,051.5 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,145.5 | 583.0 | 3.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 792.0 | 3.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,209.0 | 3,584.0 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,375.0 | 1,458.0 | 3.69× faster |
| where | 1,024 elements | 1,053.5 | 285.7 | 3.69× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,176.1 | 590.2 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,180.0 | 589.8 | 3.70× faster |
| trace | 32 × 32 | 707.6 | 191.3 | 3.70× faster |
| Arguments: index tuple | 8 × 3, float64 | 943.6 | 255.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,709.0 | 1,541.0 | 3.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,367.7 | 1,178.5 | 3.71× faster |
| integer operator.multiply | 3 elements, int64 | 273.5 | 73.8 | 3.71× faster |
| Output reuse: trunc | 8 × 3, float64 | 208.6 | 56.0 | 3.72× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 561,855.7 | 150,591.9 | 3.73× faster |
| identity | 32 × 32 | 1,226.0 | 328.3 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,517.6 | 2,816.2 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,292.0 | 1,417.0 | 3.73× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 21,600.0 | 5,783.4 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,541.5 | 1,750.1 | 3.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,491.6 | 6,543.8 | 3.74× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,711.7 | 991.5 | 3.74× faster |
| array equiv | 3 elements | 925.2 | 246.9 | 3.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,190.9 | 584.5 | 3.75× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 27,927.1 | 7,447.9 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| count nonzero | 128 values, packed bool | 155.5 | 41.5 | 3.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,711.8 | 722.7 | 3.75× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 27,953.1 | 7,448.0 | 3.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,714.2 | 723.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,729.5 | 3.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,583.5 | 1,750.1 | 3.76× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.4 | 792.0 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,729.6 | 1,520.5 | 3.77× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 678.4 | 180.0 | 3.77× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,770.5 | 1,000.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,614.6 | 693.0 | 3.77× faster |
| full like | 1,024 elements | 781.1 | 206.8 | 3.78× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,618.4 | 693.0 | 3.78× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,585.4 | 6,504.2 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,586.8 | 948.2 | 3.78× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,495.8 | 395.4 | 3.78× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 27,832.5 | 7,354.7 | 3.78× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,990.9 | 3,961.2 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,833.0 | 1,541.0 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.5 | 209.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 444.6 | 117.3 | 3.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,355.0 | 885.1 | 3.79× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,786.1 | 3,368.5 | 3.80× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,494.6 | 393.8 | 3.80× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.5 | 208.5 | 3.80× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,917.5 | 1,558.3 | 3.80× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.5 | 3.80× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,266.7 | 333.3 | 3.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,364.1 | 885.1 | 3.80× faster |
| variable-count repeat | 8 elements, int64, contiguous | 791.0 | 208.0 | 3.80× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,363.4 | 884.3 | 3.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,363.1 | 884.1 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,708.5 | 3.80× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 336,528.1 | 88,423.0 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,709.0 | 1,500.0 | 3.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,487.5 | 1,441.7 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,006.3 | 6,566.6 | 3.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,495.9 | 1,441.7 | 3.81× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,636.7 | 691.5 | 3.81× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,364.1 | 882.0 | 3.81× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,499.6 | 392.9 | 3.82× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,514.2 | 395.4 | 3.83× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 593,800.0 | 154,916.8 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.1 | 1,500.0 | 3.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 656.4 | 171.2 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,769.2 | 722.3 | 3.83× faster |
| array equiv | 1,024 elements | 1,382.9 | 360.7 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 338,840.8 | 88,310.6 | 3.84× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 659.2 | 171.5 | 3.84× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.7 | 212.5 | 3.84× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 562.5 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,458.0 | 1,416.5 | 3.85× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 207,500.0 | 53,850.0 | 3.85× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 995.8 | 258.4 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.4 | 1,416.1 | 3.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,352.2 | 869.3 | 3.86× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,357.9 | 870.8 | 3.86× faster |
| Arguments: identity dtype | 8 × 8, int64 | 991.8 | 257.1 | 3.86× faster |
| Arguments: take clip | 8 × 3, float64 | 708.1 | 183.5 | 3.86× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,247.9 | 6,543.8 | 3.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,354.5 | 869.1 | 3.86× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 207,966.6 | 53,850.0 | 3.86× faster |
| Output reuse: copysign | 8 × 3, float64 | 349.5 | 90.3 | 3.87× faster |
| logical or | 1,024 elements | 1,055.1 | 272.6 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,375.0 | 6,556.3 | 3.87× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,293.1 | 334.0 | 3.87× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 794.7 | 205.2 | 3.87× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 515.5 | 133.0 | 3.88× faster |
| integer true divide | 3 elements, int64 | 532.5 | 137.3 | 3.88× faster |
| Output reuse: minimum | 8 × 3, float64 | 359.8 | 92.7 | 3.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,354.2 | 863.9 | 3.88× faster |
| integer divide | 3 elements, int64 | 533.2 | 137.3 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,676.1 | 2,491.1 | 3.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 579.2 | 3.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,684.6 | 948.2 | 3.89× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,680.5 | 2,490.6 | 3.89× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,357.1 | 863.6 | 3.89× faster |
| array equal | 3 elements | 792.2 | 203.8 | 3.89× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,293.4 | 845.5 | 3.90× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.1 | 116.0 | 3.90× faster |
| arange: float dtype | 10,000 elements | 3,543.4 | 909.2 | 3.90× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,034.4 | 63,340.1 | 3.90× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,741.6 | 1,214.6 | 3.90× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 503.4 | 128.8 | 3.91× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,313.3 | 335.4 | 3.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,570.8 | 6,529.1 | 3.92× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,081.5 | 63,343.2 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 500.0 | 3.92× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,902.7 | 740.2 | 3.92× faster |
| isclose | 128 × 128, strided int64, broadcast column | 53,919.1 | 13,737.1 | 3.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 562.5 | 3.93× faster |
| Output reuse: maximum | 8 × 3, float64 | 359.2 | 91.5 | 3.93× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 28,067.7 | 7,140.6 | 3.93× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 28,015.6 | 7,119.8 | 3.93× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,264.0 | 574.8 | 3.94× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 246,641.5 | 62,615.1 | 3.94× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,777.5 | 451.3 | 3.94× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,942.7 | 7,093.8 | 3.94× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 753.0 | 191.0 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,696.9 | 683.9 | 3.94× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.3 | 144.9 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.1 | 792.0 | 3.95× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,932.3 | 7,073.0 | 3.95× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 752.9 | 190.6 | 3.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 247,745.8 | 62,620.9 | 3.96× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,792.0 | 958.0 | 3.96× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,678.2 | 1,181.7 | 3.96× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,642.3 | 414.8 | 3.96× faster |
| array equal | 1,024 elements | 1,250.2 | 315.6 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,095.1 | 1,033.2 | 3.96× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.2 | 144.9 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,098.3 | 1,033.4 | 3.97× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,898.1 | 730.5 | 3.97× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 671.7 | 169.3 | 3.97× faster |
| Array method: all | 1,024 elements | 1,073.8 | 270.5 | 3.97× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,654.4 | 1,172.0 | 3.97× faster |
| ones | 1,024 elements | 711.9 | 179.2 | 3.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,076.2 | 1,025.4 | 3.98× faster |
| interp.unordered | 3 elements | 524.3 | 131.9 | 3.98× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,479.0 | 875.0 | 3.98× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,823.0 | 458.3 | 3.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,146.0 | 790.9 | 3.98× faster |
| Arguments: index range | 512 × 3, float64 | 16,808.3 | 4,225.0 | 3.98× faster |
| Output reuse: prod | 512 × 3, float64 | 3,757.2 | 943.4 | 3.98× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.2 | 168.8 | 3.98× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,780.8 | 447.1 | 3.98× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.6 | 143.7 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,146.0 | 1,541.0 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 459.0 | 3.99× faster |
| round | 1,024 elements | 755.5 | 189.2 | 3.99× faster |
| repeat | 1,024 elements | 1,262.7 | 316.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.5 | 542.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.5 | 792.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 1,999.9 | 500.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 522.2 | 130.5 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D vector addition | indexed row, tuple as left operand | 521.6 | 130.3 | 4.00× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,426.0 | 356.2 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 580.1 | 144.9 | 4.00× faster |
| trace | 1 × 3 | 696.8 | 174.0 | 4.01× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 583.0 | 145.5 | 4.01× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,126.8 | 3,026.4 | 4.01× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,187.5 | 1,542.0 | 4.01× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,356.0 | 1,583.5 | 4.01× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 665.4 | 165.7 | 4.02× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,313.1 | 326.9 | 4.02× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,579.2 | 392.7 | 4.02× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 444.8 | 110.5 | 4.02× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,779.0 | 3,423.3 | 4.03× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,846.5 | 1,949.1 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.0 | 1,542.0 | 4.03× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 623.2 | 154.7 | 4.03× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,790.0 | 444.2 | 4.03× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,586.3 | 641.1 | 4.03× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,539.5 | 629.4 | 4.03× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 708.7 | 175.6 | 4.04× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,592.8 | 641.1 | 4.04× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 582.0 | 143.9 | 4.05× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,209.0 | 792.1 | 4.05× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 26,000.0 | 6,416.7 | 4.05× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 10,868.5 | 2,682.3 | 4.05× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 442.2 | 109.1 | 4.05× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,134.8 | 2,499.6 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,166.1 | 1,520.5 | 4.06× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,798.3 | 443.3 | 4.06× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,797.1 | 442.9 | 4.06× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,556.2 | 383.3 | 4.06× faster |
| ravel multi index | 3 elements | 613.5 | 151.0 | 4.06× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,805.0 | 443.7 | 4.07× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,757.5 | 1,415.4 | 4.07× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 23,236.3 | 5,708.3 | 4.07× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 542.0 | 4.07× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,917,941.6 | 470,575.0 | 4.08× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 90,333.3 | 22,153.0 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 64,524.0 | 15,811.1 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.0 | 541.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,209.0 | 541.0 | 4.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,714.6 | 664.6 | 4.08× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 518.4 | 126.9 | 4.09× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,849,000.0 | 941,575.0 | 4.09× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 714.7 | 174.8 | 4.09× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,980.0 | 483.5 | 4.10× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 90,375.0 | 22,055.3 | 4.10× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,255.3 | 1,037.1 | 4.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,016.3 | 735.0 | 4.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,017.9 | 735.4 | 4.10× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 359,361.3 | 87,541.6 | 4.11× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,598.3 | 876.5 | 4.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,624.9 | 1,125.0 | 4.11× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,927.7 | 711.9 | 4.11× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 432.8 | 105.2 | 4.11× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,319.4 | 1,534.7 | 4.12× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 11,986.9 | 2,910.2 | 4.12× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,629.0 | 880.9 | 4.12× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 539.2 | 130.8 | 4.12× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 523.1 | 126.8 | 4.12× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,062.5 | 500.0 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,333.0 | 1,291.5 | 4.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,317.9 | 2,494.3 | 4.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,317.7 | 2,493.8 | 4.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,601.9 | 868.5 | 4.15× faster |
| Output reuse: copysign | 512 × 3, float64 | 943.5 | 227.3 | 4.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,605.3 | 867.8 | 4.15× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 617.2 | 148.5 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 528.5 | 127.1 | 4.16× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 48,389.0 | 11,639.0 | 4.16× faster |
| 2D vector addition | indexed row, tuple as right operand | 523.5 | 125.9 | 4.16× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,578.9 | 379.7 | 4.16× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 676.3 | 162.6 | 4.16× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 692.7 | 166.3 | 4.16× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,308.5 | 1,034.4 | 4.17× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 511.4 | 122.7 | 4.17× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 26,014.0 | 6,236.3 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 687.2 | 164.7 | 4.17× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,357.2 | 10,866.4 | 4.17× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 814.2 | 194.8 | 4.18× faster |
| Arguments: take wrap | 8 × 3, float64 | 724.7 | 173.3 | 4.18× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.4 | 162.4 | 4.18× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 64,089.6 | 15,316.9 | 4.18× faster |
| cumsum | 1,024 elements | 4,473.1 | 1,068.9 | 4.18× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 360,250.0 | 86,028.0 | 4.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,653.5 | 872.4 | 4.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,541.0 | 1,084.1 | 4.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,654.3 | 872.1 | 4.19× faster |
| squared length | 128 values, stepped bool | 204.5 | 48.8 | 4.19× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,303.5 | 549.1 | 4.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,729.0 | 1,124.9 | 4.20× faster |
| around | 1,024 elements | 807.5 | 191.8 | 4.21× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 689.8 | 163.7 | 4.21× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,385.9 | 329.0 | 4.21× faster |
| meshgrid | two 32-element vectors | 6,426.8 | 1,525.2 | 4.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 545.2 | 129.1 | 4.22× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,913.1 | 7,789.8 | 4.23× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,783.7 | 421.7 | 4.23× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,785.4 | 421.7 | 4.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,065.4 | 723.6 | 4.24× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 23,264.0 | 5,486.3 | 4.24× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,124.5 | 264.9 | 4.24× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.1 | 128.6 | 4.25× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 541.2 | 127.4 | 4.25× faster |
| argmax | 1,024 elements | 1,301.1 | 305.5 | 4.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,499.9 | 1,291.0 | 4.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,344.6 | 549.8 | 4.26× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,562.1 | 600.1 | 4.27× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,556.3 | 597.9 | 4.28× faster |
| Arguments: full like dtype | 8 × 3, int64 | 771.0 | 180.2 | 4.28× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,152.8 | 21,939.7 | 4.29× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,008.2 | 21,896.2 | 4.29× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,273.4 | 21,946.7 | 4.30× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.1 | 127.5 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 207.0 | 48.2 | 4.30× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 535.7 | 124.6 | 4.30× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,106.6 | 21,855.1 | 4.31× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,667.0 | 1,083.0 | 4.31× faster |
| 3D vector addition | indexed row, tuple as right operand | 546.6 | 126.8 | 4.31× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 48,389.0 | 11,222.3 | 4.31× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,994.9 | 11,593.2 | 4.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,291.5 | 1,458.0 | 4.32× faster |
| interp | 3 elements | 522.0 | 120.9 | 4.32× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,524.1 | 584.1 | 4.32× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,695.2 | 623.5 | 4.32× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,082.8 | 712.2 | 4.33× faster |
| Array protocol: iter | 1,024 int64 elements | 20,106.0 | 4,631.4 | 4.34× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 699.2 | 160.8 | 4.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,339.0 | 767.4 | 4.35× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,784.6 | 1,326.9 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,542.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 583.0 | 4.36× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 204.4 | 46.9 | 4.36× faster |
| identity | 2 × 2 | 915.0 | 209.8 | 4.36× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,958.8 | 678.0 | 4.36× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,406.3 | 9,020.9 | 4.37× faster |
| floor divide | 1,024 elements | 5,152.0 | 1,178.9 | 4.37× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,788.3 | 1,324.4 | 4.37× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,606.1 | 595.7 | 4.37× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,786.3 | 1,322.1 | 4.38× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,939.6 | 1,584.7 | 4.38× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 179,875.0 | 41,069.3 | 4.38× faster |
| Output reuse: not equal | 512 × 3, float64 | 913.0 | 208.4 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.6 | 332.9 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 675.9 | 154.3 | 4.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 191.4 | 43.6 | 4.39× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 704.6 | 160.5 | 4.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,562.5 | 583.0 | 4.40× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 209.0 | 47.5 | 4.40× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,797.7 | 1,318.1 | 4.40× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,777.9 | 404.2 | 4.40× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,453.1 | 8,963.5 | 4.40× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,595.9 | 362.5 | 4.40× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 206.4 | 46.9 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,389.3 | 2,132.5 | 4.40× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,515.6 | 8,958.4 | 4.41× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 679.2 | 154.0 | 4.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,502.6 | 793.6 | 4.41× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 625.2 | 141.6 | 4.41× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 186.8 | 42.3 | 4.42× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 767.2 | 173.5 | 4.42× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,682.2 | 8,968.7 | 4.42× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,605.8 | 588.9 | 4.43× faster |
| integer operator.true divide | 3 elements, int64 | 547.4 | 123.7 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 179,889.0 | 40,583.4 | 4.43× faster |
| Output reuse: argmax | 8 × 3, float64 | 569.4 | 128.4 | 4.43× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,610.5 | 588.9 | 4.43× faster |
| Array method: mean | 1,024 elements | 1,400.7 | 315.9 | 4.43× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,375.0 | 310.0 | 4.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,346.2 | 754.4 | 4.44× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,371.7 | 309.2 | 4.44× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 326.8 | 73.6 | 4.44× faster |
| Output reuse: var | 512 × 3, float64 | 12,824.1 | 2,889.9 | 4.44× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.7 | 100.8 | 4.44× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,325.8 | 748.6 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 622.7 | 140.0 | 4.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 569.6 | 128.0 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 621.4 | 139.6 | 4.45× faster |
| Arguments: ones like shape | 8 × 3, float64 | 772.6 | 173.5 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 626.1 | 140.6 | 4.45× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,952.8 | 887.7 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 630.5 | 141.6 | 4.45× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,795.4 | 402.5 | 4.46× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,957.2 | 886.4 | 4.46× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,960.1 | 886.9 | 4.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,958.7 | 886.1 | 4.47× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,771.7 | 396.2 | 4.47× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,958.7 | 885.1 | 4.47× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,527.2 | 8,835.9 | 4.47× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,398.4 | 312.6 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 625.0 | 139.6 | 4.48× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,626.2 | 809.1 | 4.48× faster |
| Arguments: searchsorted right | 8 elements | 625.6 | 139.6 | 4.48× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 834.9 | 186.3 | 4.48× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 750.0 | 166.9 | 4.49× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,793.7 | 399.2 | 4.49× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,062.5 | 459.0 | 4.49× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,800.4 | 400.4 | 4.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 541.9 | 4.50× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 672,016.6 | 149,383.2 | 4.50× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 12,062.5 | 2,680.5 | 4.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,656.6 | 589.7 | 4.51× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 332.9 | 4.51× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,716.1 | 602.9 | 4.51× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,656.4 | 589.4 | 4.51× faster |
| Output reuse: std | 512 × 3, float64 | 13,293.2 | 2,946.4 | 4.51× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,795.4 | 397.9 | 4.51× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 452.3 | 100.2 | 4.51× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,785.5 | 838.4 | 4.51× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,349,375.0 | 298,725.0 | 4.52× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,629.9 | 582.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,542.0 | 562.5 | 4.52× faster |
| divmod | 3 elements | 610.4 | 134.7 | 4.53× faster |
| 2D vector addition | existing row, tuple as left operand | 449.8 | 99.2 | 4.53× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,909.7 | 862.0 | 4.54× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,585.2 | 1,671.7 | 4.54× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.5 | 459.0 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 617.8 | 136.1 | 4.54× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,061.6 | 893.9 | 4.54× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,266.6 | 6,000.0 | 4.54× faster |
| indices | 32 × 32 | 2,138.9 | 470.0 | 4.55× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,812.5 | 397.9 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 620.1 | 136.1 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 620.9 | 136.1 | 4.56× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,241.6 | 5,966.6 | 4.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,722.7 | 596.0 | 4.57× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,774.6 | 388.3 | 4.57× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,296.0 | 1,158.7 | 4.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,571.8 | 781.4 | 4.57× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 9,099.0 | 1,989.5 | 4.57× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,002.4 | 3,060.3 | 4.58× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,533.0 | 771.4 | 4.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,716.5 | 592.1 | 4.59× faster |
| Output reuse: amin | 512 × 3, float64 | 6,566.4 | 1,430.6 | 4.59× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 199,138.5 | 43,358.1 | 4.59× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 738.5 | 160.7 | 4.60× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,816.5 | 830.3 | 4.60× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,956.5 | 860.2 | 4.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 798.1 | 173.4 | 4.60× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,342.8 | 1,158.9 | 4.61× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 9,104.1 | 1,973.9 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,966.7 | 1,075.0 | 4.62× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,305.6 | 1,364.6 | 4.62× faster |
| ptp | 1,024 elements | 1,535.8 | 332.3 | 4.62× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,716.6 | 370.8 | 4.63× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 12,062.5 | 2,604.2 | 4.63× faster |
| Arguments: index range | 8 × 3, float64 | 1,247.8 | 269.0 | 4.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.1 | 582.9 | 4.65× faster |
| matmul | 3 elements | 516.6 | 111.0 | 4.66× faster |
| broadcast shapes | 1,024 elements | 760.7 | 163.3 | 4.66× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,775.8 | 381.2 | 4.66× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,054.7 | 5,376.1 | 4.66× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,996.8 | 642.9 | 4.66× faster |
| Arguments: ones dtype | 8 × 3, int64 | 616.0 | 132.1 | 4.66× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.1 | 500.0 | 4.67× faster |
| vecdot | 3 elements | 478.4 | 102.5 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 500.0 | 4.67× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,683.5 | 359.6 | 4.68× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 199,033.2 | 42,498.2 | 4.68× faster |
| Arguments: var correction | 512 × 3, float64 | 13,162.5 | 2,808.4 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,541.1 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,541.5 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.0 | 541.9 | 4.69× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 5,361.3 | 1,142.6 | 4.69× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,477.9 | 527.7 | 4.70× faster |
| 2D vector addition | existing row, tuple as right operand | 449.3 | 95.7 | 4.70× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,932.9 | 411.5 | 4.70× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,211,241.6 | 470,533.4 | 4.70× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,183.3 | 464.5 | 4.70× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,772.5 | 377.1 | 4.70× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,426,141.6 | 941,600.0 | 4.70× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,300.0 | 2,829.2 | 4.70× faster |
| prod | 1,024 elements | 2,167.5 | 460.7 | 4.70× faster |
| bincount | 1,024 elements | 1,556.1 | 330.6 | 4.71× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,043.6 | 2,133.6 | 4.71× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,114.6 | 2,783.3 | 4.71× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,320.5 | 492.2 | 4.71× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,971.0 | 841.8 | 4.72× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,829.1 | 1,445.9 | 4.72× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,562.5 | 542.0 | 4.73× faster |
| Arguments: fromiter count | 512 Python integers | 6,108.3 | 1,291.7 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 729.8 | 154.3 | 4.73× faster |
| broadcast shapes | 3 elements | 762.4 | 161.0 | 4.73× faster |
| Output reuse: greater equal | 512 × 3, float64 | 914.8 | 193.2 | 4.73× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,324.3 | 279.6 | 4.74× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,736.9 | 5,006.9 | 4.74× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.9 | 4.74× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,819.3 | 4,597.3 | 4.75× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 638.3 | 134.5 | 4.75× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,581.2 | 543.7 | 4.75× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,256.2 | 475.0 | 4.75× faster |
| full | 3 elements | 491.5 | 103.4 | 4.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,425.0 | 720.7 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.2 | 91.9 | 4.76× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,523.3 | 739.3 | 4.77× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 730.8 | 153.3 | 4.77× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.0 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 445.3 | 93.3 | 4.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,583.4 | 959.0 | 4.78× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 479.5 | 4.78× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 449.9 | 94.1 | 4.78× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,637.5 | 2,850.0 | 4.79× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 104.5 | 4.79× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 27,890.6 | 5,828.1 | 4.79× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,895.5 | 604.5 | 4.79× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,966.0 | 618.7 | 4.79× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,318.9 | 275.0 | 4.80× faster |
| Arguments: std correction | 512 × 3, float64 | 13,672.9 | 2,850.0 | 4.80× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 309,895.4 | 64,581.5 | 4.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,877.9 | 807.8 | 4.80× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,762.5 | 2,866.7 | 4.80× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,177.8 | 869.7 | 4.80× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 27,859.4 | 5,796.9 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.0 | 666.9 | 4.81× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,610.1 | 8,644.7 | 4.81× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,372.1 | 285.0 | 4.81× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.0 | 91.4 | 4.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,408.9 | 499.2 | 4.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 500.0 | 4.83× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,633.3 | 4,677.5 | 4.84× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,372.9 | 283.3 | 4.85× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,314.2 | 15,316.5 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.5 | 583.9 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| Output reuse: less equal | 512 × 3, float64 | 912.8 | 188.0 | 4.85× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,967.2 | 817.0 | 4.86× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,237.0 | 872.5 | 4.86× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,917.0 | 2,041.9 | 4.86× faster |
| moveaxis | 16 × 64 | 1,562.0 | 321.5 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 583.0 | 4.86× faster |
| mean: empty rows | 10,000 elements | 6,260.2 | 1,288.0 | 4.86× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 28,233.4 | 5,808.4 | 4.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.5 | 625.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| Arguments: isclose atol | 512 × 3, float64 | 10,735.5 | 2,204.2 | 4.87× faster |
| Output reuse: greater | 512 × 3, float64 | 914.3 | 187.7 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 290.9 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 290.9 | 4.87× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.5 | 97.0 | 4.87× faster |
| ones like | 1,024 elements | 898.3 | 184.3 | 4.88× faster |
| Output reuse: equal | 512 × 3, float64 | 913.9 | 187.4 | 4.88× faster |
| Output reuse: less | 512 × 3, float64 | 912.9 | 187.1 | 4.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,969.1 | 608.4 | 4.88× faster |
| moveaxis | 1 × 3 | 1,568.6 | 321.1 | 4.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.1 | 562.5 | 4.89× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,889.6 | 1,000.0 | 4.89× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,966.3 | 606.0 | 4.90× faster |
| where | 3 elements | 521.1 | 106.3 | 4.90× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,838.5 | 2,619.8 | 4.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,250.0 | 459.0 | 4.90× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 10,787.5 | 2,198.0 | 4.91× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,708.3 | 348.0 | 4.91× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,833.3 | 8,722.3 | 4.91× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,179.8 | 1,053.4 | 4.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,666.5 | 542.0 | 4.92× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,172.5 | 1,051.2 | 4.92× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 1,667.0 | 4.92× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,018.3 | 409.8 | 4.93× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 691,238.9 | 140,237.5 | 4.93× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,114.0 | 1,036.5 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 474.2 | 96.1 | 4.93× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,114.8 | 1,036.5 | 4.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,178.4 | 1,046.8 | 4.95× faster |
| Array method: sum | 3 elements | 379.0 | 76.6 | 4.95× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 329.2 | 4.95× faster |
| Output reuse: hypot | 8 × 3, float64 | 393.9 | 79.6 | 4.95× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,552.4 | 717.8 | 4.95× faster |
| 3D vector subtraction | existing row, tuple as right operand | 469.4 | 94.8 | 4.95× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,574.2 | 7,790.0 | 4.95× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,179.8 | 1,046.1 | 4.95× faster |
| fromiter | 1,024 elements | 11,791.7 | 2,380.9 | 4.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,368.2 | 679.7 | 4.96× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,819.3 | 4,402.6 | 4.96× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,021.0 | 2,020.5 | 4.96× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,847.0 | 8,639.0 | 4.96× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 3,390.9 | 683.6 | 4.96× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 461.1 | 92.9 | 4.96× faster |
| 3D vector addition | existing row, tuple as left operand | 474.1 | 95.4 | 4.97× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 434,700.0 | 87,491.8 | 4.97× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 173,200.7 | 34,822.1 | 4.97× faster |
| zeros like: dtype=int | 512 elements | 829.2 | 166.7 | 4.97× faster |
| 3D vector addition | existing row, tuple as right operand | 473.1 | 94.9 | 4.99× faster |
| zeros like | 1,024 elements | 805.3 | 161.5 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.6 | 95.1 | 4.99× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,131.7 | 3,032.7 | 4.99× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,194.4 | 3,845.4 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.6 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 292.1 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.9 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| stack | 3 elements | 1,239.5 | 247.8 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.4 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| all | 1,024 elements | 1,462.0 | 291.9 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,087.5 | 416.7 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.1 | 291.0 | 5.01× faster |
| full like | 3 elements | 610.6 | 121.9 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 463.8 | 92.5 | 5.01× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,922.1 | 582.6 | 5.02× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,276.9 | 254.4 | 5.02× faster |
| mod | 1,024 elements | 5,244.9 | 1,043.4 | 5.03× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,571.1 | 709.2 | 5.04× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 582.6 | 115.6 | 5.04× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,644.2 | 326.3 | 5.04× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 541.0 | 5.05× faster |
| zeros like: dtype=float | 512 elements | 820.8 | 162.5 | 5.05× faster |
| remainder | 1,024 elements | 5,280.8 | 1,043.5 | 5.06× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,478.9 | 291.5 | 5.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,457.9 | 1,666.5 | 5.08× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 4,573.5 | 900.2 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.0 | 500.0 | 5.08× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 541.1 | 5.08× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,322.7 | 5,966.3 | 5.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,144.7 | 1,010.2 | 5.09× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,141.1 | 1,009.5 | 5.09× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,187.0 | 625.0 | 5.10× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 29,608.4 | 5,800.0 | 5.10× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.6 | 542.0 | 5.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,479.5 | 875.0 | 5.12× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,241.9 | 3,754.4 | 5.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.1 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,321.5 | 646.5 | 5.14× faster |
| Output reuse: stack | 8 × 3, float64 | 1,465.6 | 285.0 | 5.14× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,149.1 | 1,000.7 | 5.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| repeat | 3 elements | 573.1 | 111.4 | 5.15× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,153.5 | 1,000.7 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,499.9 | 291.0 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,339.0 | 647.8 | 5.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,328.9 | 644.9 | 5.16× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,331.7 | 645.2 | 5.16× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,328.3 | 643.9 | 5.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 3,781.4 | 731.4 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,331.1 | 644.2 | 5.17× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,650.5 | 898.3 | 5.18× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,471.2 | 3,180.6 | 5.18× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 320.6 | 61.9 | 5.18× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,168.1 | 997.1 | 5.18× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,160.8 | 994.9 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 875.0 | 5.19× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,581.5 | 304.5 | 5.19× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,625.0 | 312.5 | 5.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.1 | 520.5 | 5.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,145.5 | 604.5 | 5.20× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,585.3 | 304.6 | 5.20× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 884,208.4 | 169,716.8 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,562.5 | 875.0 | 5.21× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 542.0 | 5.23× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,584.0 | 302.9 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,395.5 | 458.0 | 5.23× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,587.5 | 303.0 | 5.24× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,687.5 | 5,666.7 | 5.24× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,031.9 | 1,914.4 | 5.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,820.3 | 536.5 | 5.26× faster |
| sum | 1,024 elements | 1,043.8 | 198.5 | 5.26× faster |
| Output reuse: less equal | 8 × 3, float64 | 362.1 | 68.7 | 5.27× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 173,691.6 | 32,972.7 | 5.27× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,293.4 | 625.0 | 5.27× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,825.5 | 536.0 | 5.27× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 696.8 | 132.2 | 5.27× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,490.2 | 472.0 | 5.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 583.5 | 5.28× faster |
| integer operator.matmul | 3 elements, int64 | 494.6 | 93.6 | 5.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 290.9 | 5.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,934.9 | 742.0 | 5.30× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,351.0 | 631.2 | 5.31× faster |
| 2D vector cross product | pre-existing rows | 302.0 | 56.9 | 5.31× faster |
| Output reuse: greater | 8 × 3, float64 | 364.4 | 68.5 | 5.32× faster |
| Output reuse: not equal | 8 × 3, float64 | 362.7 | 68.2 | 5.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,209.8 | 415.4 | 5.32× faster |
| flatnonzero | 1,024 elements | 2,629.8 | 494.3 | 5.32× faster |
| Output reuse: greater equal | 8 × 3, float64 | 364.3 | 68.3 | 5.33× faster |
| Output reuse: less | 8 × 3, float64 | 362.3 | 67.9 | 5.33× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,780.1 | 708.4 | 5.34× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 705.2 | 132.2 | 5.34× faster |
| clip | 1,024 elements | 1,888.8 | 353.9 | 5.34× faster |
| Output reuse: equal | 8 × 3, float64 | 363.6 | 68.1 | 5.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,562.5 | 479.5 | 5.34× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,455.7 | 1,580.1 | 5.35× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,258.6 | 608.9 | 5.35× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 583.5 | 5.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,364.9 | 627.3 | 5.36× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,981.8 | 368.9 | 5.37× faster |
| zeros like: dtype=bool | 8 elements | 716.7 | 133.4 | 5.37× faster |
| integer divide | 1,024 elements, int64 | 1,594.5 | 296.2 | 5.38× faster |
| nonzero | 1,024 elements | 2,381.8 | 442.1 | 5.39× faster |
| integer true divide | 1,024 elements, int64 | 1,597.0 | 296.4 | 5.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.1 | 270.5 | 5.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 541.0 | 5.39× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,295.9 | 5,616.6 | 5.39× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,326.4 | 616.1 | 5.40× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,525.6 | 652.2 | 5.41× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,354.2 | 2,097.2 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.1 | 500.0 | 5.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 499.9 | 5.42× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 555.0 | 102.4 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,937.5 | 541.9 | 5.42× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 1,770.5 | 5.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,166.0 | 583.5 | 5.43× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,644.7 | 1,224.4 | 5.43× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,560.5 | 287.5 | 5.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,340.5 | 247.0 | 5.43× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,646.9 | 1,224.4 | 5.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,242.7 | 228.8 | 5.43× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,685.5 | 6,012.5 | 5.44× faster |
| Arguments: split axis | 512 × 3, float64 | 3,545.9 | 652.1 | 5.44× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,833.3 | 520.8 | 5.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,582.9 | 290.9 | 5.44× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,206.4 | 21,904.3 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,584.1 | 291.0 | 5.44× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 436.2 | 80.1 | 5.45× faster |
| amin | 1,024 elements | 909.6 | 166.7 | 5.46× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,299.2 | 1,703.7 | 5.46× faster |
| Arguments: split axis | 8 × 3, float64 | 3,530.3 | 645.7 | 5.47× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,122.1 | 21,780.2 | 5.47× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,479.5 | 270.5 | 5.47× faster |
| amax | 1,024 elements | 910.3 | 166.1 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.5 | 1,791.0 | 5.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,520.5 | 459.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,604.4 | 292.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 250.1 | 5.50× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,791.7 | 325.8 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.1 | 250.1 | 5.50× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,795.8 | 508.4 | 5.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,795.4 | 326.3 | 5.50× faster |
| meshgrid | two 3-element vectors | 5,839.5 | 1,060.6 | 5.51× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,611.4 | 837.1 | 5.51× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,374.5 | 612.5 | 5.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,387.4 | 977.2 | 5.51× faster |
| random.randint | 1,024 elements | 8,455.6 | 1,533.3 | 5.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,276.0 | 774.4 | 5.52× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,799.6 | 325.4 | 5.53× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,282.4 | 773.4 | 5.54× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 541.5 | 5.54× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,541.5 | 458.6 | 5.54× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,803.7 | 325.4 | 5.54× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 11,760.4 | 2,120.8 | 5.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 270.4 | 5.55× faster |
| Arguments: allclose atol | 512 × 3, float64 | 11,764.6 | 2,120.8 | 5.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 458.0 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,620.5 | 651.6 | 5.56× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,073.0 | 5,950.0 | 5.56× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,400.6 | 970.4 | 5.57× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,878.0 | 695.7 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 291.5 | 5.57× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,777.9 | 318.7 | 5.58× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,492.4 | 267.3 | 5.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 291.0 | 5.58× faster |
| argwhere | 1,024 elements | 3,747.6 | 670.3 | 5.59× faster |
| interp.unordered | 1,024 elements | 52,910.3 | 9,462.1 | 5.59× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,975.3 | 710.5 | 5.59× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,773.3 | 316.7 | 5.60× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,361.0 | 2,027.7 | 5.60× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,149.9 | 27,141.1 | 5.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.5 | 416.1 | 5.61× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,610.2 | 286.8 | 5.61× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 222,570.8 | 39,641.1 | 5.61× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,686.3 | 833.2 | 5.62× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,332.5 | 236.9 | 5.63× faster |
| broadcast to | 3 elements | 1,413.3 | 251.0 | 5.63× faster |
| broadcast to | 1,024 elements | 1,424.2 | 252.7 | 5.64× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 127.0 | 5.64× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 197,540.4 | 35,007.6 | 5.64× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,506.1 | 266.9 | 5.64× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,258.4 | 400.0 | 5.65× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,924.8 | 694.9 | 5.65× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 3,970.1 | 702.6 | 5.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,062.5 | 541.0 | 5.66× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 222,386.5 | 39,283.1 | 5.66× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 250.1 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.4 | 250.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.9 | 250.1 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 249.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.9 | 249.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 249.9 | 5.67× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,673.4 | 824.1 | 5.67× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 690.4 | 121.4 | 5.69× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 9,172.6 | 1,611.1 | 5.69× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,474.2 | 961.5 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 417.0 | 5.70× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,662.7 | 818.6 | 5.70× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 288,383.4 | 50,608.4 | 5.70× faster |
| zeros like: dtype=bool | 512 elements | 760.4 | 133.4 | 5.70× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 198,958.2 | 34,888.4 | 5.70× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.0 | 1,854.0 | 5.71× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,350.6 | 236.5 | 5.71× faster |
| zeros like: dtype=float | 8 elements | 716.7 | 125.0 | 5.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,366.7 | 586.9 | 5.74× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 198,937.3 | 34,654.1 | 5.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 250.1 | 5.75× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 250.1 | 5.75× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,910.1 | 506.1 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,029.7 | 699.7 | 5.76× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,241.7 | 562.5 | 5.76× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,311.4 | 227.2 | 5.77× faster |
| Array method: any | 1,024 elements | 1,118.6 | 193.8 | 5.77× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,170.8 | 548.2 | 5.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,026.5 | 177.4 | 5.79× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 327.8 | 56.6 | 5.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 500.0 | 5.79× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 500.0 | 5.79× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,781.2 | 40,485.0 | 5.80× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 328.8 | 56.6 | 5.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 459.0 | 5.81× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 229.5 | 5.81× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 9,281.8 | 1,597.2 | 5.81× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,897.9 | 40,409.6 | 5.81× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,030.3 | 177.1 | 5.82× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 458.0 | 5.82× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.1 | 458.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 249.9 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 249.9 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,310.6 | 224.7 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 250.1 | 5.83× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 172,967.3 | 29,641.0 | 5.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| tile | 1,024 elements | 1,884.6 | 322.7 | 5.84× faster |
| array split | 1,024 elements | 3,521.0 | 601.7 | 5.85× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,727.7 | 39,938.6 | 5.85× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,583.9 | 270.5 | 5.85× faster |
| split | 1,024 elements | 3,838.5 | 654.9 | 5.86× faster |
| rad2deg | 1,024 elements | 1,271.7 | 216.7 | 5.87× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 173,412.3 | 29,543.9 | 5.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,917.0 | 666.5 | 5.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,346.7 | 228.8 | 5.88× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 57,761.4 | 9,776.1 | 5.91× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,828.0 | 39,889.1 | 5.91× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 250.1 | 5.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.4 | 249.9 | 5.92× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,937.5 | 495.8 | 5.92× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,654.2 | 279.2 | 5.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 418.5 | 70.5 | 5.93× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 417.6 | 70.2 | 5.95× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,760.5 | 464.1 | 5.95× faster |
| in-place floor divide | 3 elements | 500.0 | 84.1 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.1 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.1 | 5.95× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place multiply | 3 elements | 500.0 | 83.9 | 5.96× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,625.8 | 776.0 | 5.96× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,333.2 | 223.6 | 5.96× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,902.5 | 822.0 | 5.96× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,460.5 | 915.1 | 5.97× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,453.8 | 243.4 | 5.97× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,816.7 | 304.2 | 5.97× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 435.5 | 72.9 | 5.97× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,226.9 | 205.1 | 5.98× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 419.0 | 70.0 | 5.99× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,083.3 | 1,183.3 | 5.99× faster |
| in-place bitwise and | 3 elements | 500.0 | 83.5 | 5.99× faster |
| inner | 3 elements | 471.8 | 78.7 | 5.99× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,773.0 | 629.2 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,242.0 | 207.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 350,208.2 | 58,366.6 | 6.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 437.5 | 72.9 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 158.3 | 6.00× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,406.6 | 733.7 | 6.01× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 712.3 | 118.5 | 6.01× faster |
| radians | 1,024 elements | 1,270.9 | 211.3 | 6.02× faster |
| take | 3 elements | 588.1 | 97.7 | 6.02× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,955.5 | 823.1 | 6.02× faster |
| in-place add | 3 elements | 500.0 | 83.0 | 6.02× faster |
| in-place subtract | 3 elements | 500.0 | 83.0 | 6.02× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 435.5 | 72.3 | 6.03× faster |
| searchsorted | 3 elements | 590.8 | 98.0 | 6.03× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 352,033.2 | 58,375.0 | 6.03× faster |
| operator.matmul | 3 elements | 510.2 | 84.5 | 6.04× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,616.2 | 1,094.3 | 6.05× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,254.8 | 1,199.4 | 6.05× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,288.2 | 543.4 | 6.05× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 438.7 | 72.5 | 6.05× faster |
| isneginf | 1,024 elements | 1,154.1 | 190.6 | 6.05× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,077,225.0 | 673,408.4 | 6.05× faster |
| argsort | 3 elements, non-monotonic | 723.4 | 119.5 | 6.06× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 197,420.7 | 32,587.1 | 6.06× faster |
| expand dims | 3 elements | 918.3 | 151.6 | 6.06× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 436.1 | 72.0 | 6.06× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,634.5 | 1,092.8 | 6.07× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 763.7 | 125.7 | 6.07× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 435.5 | 71.6 | 6.08× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,521.0 | 250.1 | 6.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 249.9 | 6.08× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 436.5 | 71.6 | 6.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 437.5 | 6.10× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,686.0 | 2,241.7 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.0 | 395.5 | 6.11× faster |
| deg2rad | 1,024 elements | 1,271.0 | 208.1 | 6.11× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,282.1 | 537.2 | 6.11× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,642.0 | 595.7 | 6.11× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 356,700.0 | 58,333.4 | 6.11× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,045,808.4 | 334,391.6 | 6.12× faster |
| argmax | 3 elements | 611.4 | 99.9 | 6.12× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,679.8 | 600.7 | 6.13× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,221.8 | 199.4 | 6.13× faster |
| expand dims | 1,024 elements | 925.6 | 150.9 | 6.13× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,309.6 | 213.5 | 6.13× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,697.1 | 764.8 | 6.14× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,341.7 | 544.1 | 6.14× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,678.9 | 598.9 | 6.14× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,740.9 | 445.6 | 6.15× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 445.9 | 72.5 | 6.15× faster |
| degrees | 1,024 elements | 1,271.7 | 206.7 | 6.15× faster |
| around | 3 elements | 622.8 | 101.1 | 6.16× faster |
| Arguments: flip axis | 512 × 3, float64 | 950.0 | 154.2 | 6.16× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,055.0 | 982.4 | 6.16× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,055.0 | 982.1 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 250.1 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 250.1 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 249.9 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 249.9 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 249.9 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 249.9 | 6.17× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,766.7 | 610.4 | 6.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.5 | 354.5 | 6.17× faster |
| array split | 3 elements | 3,033.2 | 491.2 | 6.17× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,989.6 | 322.0 | 6.18× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,353.4 | 380.6 | 6.18× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,764.6 | 608.3 | 6.19× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,903.0 | 4,656.8 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 208.0 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.1 | 208.0 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 207.9 | 6.21× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,673.1 | 269.2 | 6.21× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,937.9 | 10,930.4 | 6.22× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.0 | 375.0 | 6.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,416.6 | 387.5 | 6.24× faster |
| split | 3 elements | 3,383.5 | 542.5 | 6.24× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,661.5 | 266.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,562.5 | 250.1 | 6.25× faster |
| Output reuse: left shift | 8 × 3, int64 | 415.9 | 66.6 | 6.25× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 365,133.2 | 58,308.2 | 6.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 625.0 | 6.27× faster |
| Output reuse: stack | 512 × 3, float64 | 6,071.0 | 968.4 | 6.27× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,760.9 | 11,596.7 | 6.27× faster |
| argmin | 3 elements | 613.5 | 97.6 | 6.29× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,591.8 | 570.7 | 6.29× faster |
| Output reuse: right shift | 8 × 3, int64 | 416.5 | 66.1 | 6.30× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 359,041.7 | 57,014.0 | 6.30× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,651.0 | 738.3 | 6.30× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,618.4 | 415.2 | 6.31× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,629.0 | 575.4 | 6.31× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 48,375.0 | 7,666.6 | 6.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,312.5 | 208.0 | 6.31× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 48,388.7 | 7,666.6 | 6.31× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,978.3 | 313.4 | 6.31× faster |
| Arguments: flip axis | 8 × 3, float64 | 929.7 | 147.1 | 6.32× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,428.5 | 5,601.5 | 6.32× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 90,333.3 | 14,277.7 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 250.1 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.5 | 250.1 | 6.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 321.6 | 50.8 | 6.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 249.9 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 249.9 | 6.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 312.5 | 6.33× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 179,916.7 | 28,361.0 | 6.34× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,639.9 | 573.6 | 6.35× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 90,347.3 | 14,236.4 | 6.35× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 23,236.0 | 3,652.7 | 6.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 334.0 | 6.36× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,683.3 | 264.6 | 6.36× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,370.4 | 686.8 | 6.36× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,661.7 | 575.1 | 6.37× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,642.0 | 571.7 | 6.37× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,403.1 | 1,004.9 | 6.37× faster |
| Array method: mean | 3 elements | 1,189.2 | 186.5 | 6.38× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 23,208.4 | 3,639.0 | 6.38× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,711.5 | 424.7 | 6.38× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 337,298.2 | 52,800.1 | 6.39× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 26,000.0 | 4,069.7 | 6.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,470.2 | 699.7 | 6.39× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 208.5 | 6.39× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,058.3 | 1,573.0 | 6.39× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,921.8 | 20,457.9 | 6.40× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 920.9 | 143.9 | 6.40× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,957.0 | 774.4 | 6.40× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,261.4 | 977.3 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 207.9 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 208.0 | 6.41× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,268.9 | 977.3 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.9 | 207.9 | 6.42× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,902.4 | 20,349.6 | 6.43× faster |
| in-place left shift | 3 elements | 541.0 | 84.1 | 6.44× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 26,014.0 | 4,041.7 | 6.44× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,259.6 | 195.6 | 6.44× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,083.0 | 168.1 | 6.44× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,900.2 | 759.5 | 6.45× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,483.1 | 694.0 | 6.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,683.3 | 260.5 | 6.46× faster |
| mean: empty rows | 576 elements | 3,460.3 | 535.2 | 6.47× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,100.0 | 479.2 | 6.47× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 359,986.0 | 55,444.3 | 6.49× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 23,234.4 | 3,578.1 | 6.49× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 5,365.5 | 826.0 | 6.50× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,553.9 | 699.8 | 6.51× faster |
| hstack | 3 elements | 861.2 | 132.1 | 6.52× faster |
| linspace: dtype=int64 | 512 samples | 3,777.0 | 579.1 | 6.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 23,343.8 | 3,578.1 | 6.52× faster |
| in-place true divide | 3 elements | 541.9 | 83.0 | 6.53× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,588.5 | 702.4 | 6.53× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 458.5 | 6.54× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,513.6 | 994.2 | 6.55× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 260,692.4 | 39,785.4 | 6.55× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,511.5 | 993.6 | 6.55× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,629.0 | 553.6 | 6.56× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 292.1 | 6.56× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 260,789.1 | 39,694.5 | 6.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.5 | 459.0 | 6.58× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,091.8 | 621.6 | 6.58× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,484.4 | 985.0 | 6.58× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 196,996.1 | 29,914.8 | 6.59× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,848.0 | 1,185.4 | 6.62× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,398.6 | 29,513.8 | 6.62× faster |
| diagflat | 32 elements | 2,566.4 | 387.5 | 6.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 316.7 | 6.63× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 197,428.6 | 29,706.7 | 6.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.4 | 325.0 | 6.65× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 179,847.4 | 26,958.3 | 6.67× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,781.1 | 716.2 | 6.68× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,390.3 | 957.2 | 6.68× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,790.4 | 717.2 | 6.68× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,983.9 | 745.8 | 6.68× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 883.3 | 132.2 | 6.68× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,627.5 | 1,290.7 | 6.68× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 883.1 | 132.0 | 6.69× faster |
| 3D vector dot product | pre-existing rows | 363.7 | 54.3 | 6.69× faster |
| dot | 3 elements | 363.7 | 54.3 | 6.70× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,542.1 | 976.2 | 6.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,950.2 | 589.0 | 6.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,396.1 | 208.0 | 6.71× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,158.3 | 320.8 | 6.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,980.3 | 740.1 | 6.73× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,579.2 | 977.6 | 6.73× faster |
| mean | 1,024 elements | 1,565.6 | 232.6 | 6.73× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,543,208.4 | 673,375.0 | 6.75× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,195.9 | 325.0 | 6.76× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,564.5 | 379.2 | 6.76× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,831.5 | 861.5 | 6.77× faster |
| 2D vector dot product | pre-existing rows | 363.2 | 53.6 | 6.77× faster |
| Output reuse: round | 8 × 3, float64 | 559.7 | 82.6 | 6.78× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 209.0 | 6.78× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,473.2 | 512.0 | 6.78× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,563.9 | 230.4 | 6.79× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,561.0 | 229.7 | 6.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 902.0 | 132.5 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,472.6 | 509.9 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 902.0 | 132.3 | 6.82× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 3,745.1 | 549.2 | 6.82× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 68,055.7 | 9,958.3 | 6.83× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 198,732.1 | 29,078.9 | 6.83× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 239,444.2 | 34,964.1 | 6.85× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 7,387.1 | 1,077.7 | 6.85× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 68,263.7 | 9,958.3 | 6.85× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 198,752.0 | 28,987.6 | 6.86× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,634.4 | 529.4 | 6.87× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 239,560.5 | 34,889.4 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 291.0 | 6.87× faster |
| ones | 3 elements | 548.3 | 79.8 | 6.87× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,231.1 | 179.0 | 6.88× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,584.0 | 666.0 | 6.88× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 75,224.4 | 10,926.9 | 6.88× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,223.0 | 758.3 | 6.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,583.0 | 375.0 | 6.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 187.5 | 6.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,041.0 | 875.0 | 6.90× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,827.9 | 5,599.2 | 6.93× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,058.9 | 21,892.7 | 6.95× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 7,500.6 | 1,078.1 | 6.96× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 848,725.0 | 121,766.6 | 6.97× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,844.3 | 694.0 | 6.98× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,102.3 | 157.8 | 6.98× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 7,625.8 | 1,091.0 | 6.99× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 283,691.6 | 40,583.4 | 6.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,041.5 | 292.0 | 6.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.5 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,916.0 | 417.0 | 6.99× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 375.1 | 7.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 500.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.0 | 7.01× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 853,300.0 | 121,700.0 | 7.01× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,884.0 | 696.5 | 7.01× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,663.5 | 236.9 | 7.02× faster |
| round | 3 elements | 591.5 | 84.2 | 7.03× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,336.1 | 758.9 | 7.03× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,708,850.0 | 242,516.6 | 7.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,553.7 | 646.2 | 7.05× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 12,041.7 | 1,708.3 | 7.05× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,713,550.0 | 242,450.0 | 7.07× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,079.2 | 293.8 | 7.08× faster |
| Output reuse: radians | 512 × 3, float64 | 1,714.3 | 242.2 | 7.08× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,411.6 | 340.6 | 7.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,541.9 | 500.0 | 7.08× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 7,661.0 | 1,081.5 | 7.08× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 197,704.4 | 27,906.0 | 7.08× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,679.6 | 236.7 | 7.10× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,799.1 | 816.7 | 7.10× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 359,558.2 | 50,625.0 | 7.10× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,056.8 | 992.5 | 7.11× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,479.5 | 208.0 | 7.11× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 849.9 | 119.5 | 7.11× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 12,055.5 | 1,694.5 | 7.11× faster |
| Arguments: take clip | 512 × 3, float64 | 4,464.6 | 625.0 | 7.14× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,815.2 | 673.1 | 7.15× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,085,658.4 | 151,675.0 | 7.16× faster |
| fabs | 1,024 elements | 1,294.5 | 180.7 | 7.16× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,415,908.4 | 337,100.0 | 7.17× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,792.0 | 250.0 | 7.17× faster |
| Arguments: unique options | 512 elements | 20,525.0 | 2,862.5 | 7.17× faster |
| squared length | 3 elements | 380.3 | 53.0 | 7.18× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,177,550.0 | 302,866.6 | 7.19× faster |
| 3D vector squared length | pre-existing rows | 381.0 | 53.0 | 7.19× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 214,493.2 | 29,814.6 | 7.19× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,178,025.0 | 302,716.8 | 7.19× faster |
| ones like | 3 elements | 714.8 | 99.3 | 7.20× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,089,408.2 | 151,291.8 | 7.20× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 416.5 | 7.20× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,408.7 | 473.0 | 7.21× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 213,003.5 | 29,549.5 | 7.21× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 9,088.5 | 1,260.5 | 7.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 207.9 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 207.9 | 7.21× faster |
| linspace: dtype=bool | 512 samples | 3,366.6 | 466.6 | 7.22× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,668.7 | 507.9 | 7.22× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,302.1 | 871.5 | 7.23× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,520.5 | 625.0 | 7.23× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 876.1 | 121.1 | 7.24× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,701.7 | 235.0 | 7.24× faster |
| Output reuse: all | 512 × 3, float64 | 4,421.9 | 610.2 | 7.25× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,714.4 | 236.6 | 7.25× faster |
| 2D vector squared length | pre-existing rows | 379.8 | 52.3 | 7.26× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,565.2 | 4,062.3 | 7.28× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,573.1 | 4,062.5 | 7.28× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,445.1 | 473.1 | 7.28× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,812.3 | 5,050.0 | 7.29× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,808.5 | 5,047.7 | 7.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,562.5 | 625.0 | 7.30× faster |
| Output reuse: sum | 8 × 3, float64 | 1,102.1 | 150.9 | 7.30× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,029.0 | 551.8 | 7.30× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,663.3 | 501.5 | 7.31× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,479.2 | 750.0 | 7.31× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,724.4 | 235.2 | 7.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 187.5 | 7.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,834.0 | 249.9 | 7.34× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,604.5 | 625.0 | 7.37× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,302.1 | 854.2 | 7.38× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 399.1 | 54.0 | 7.39× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 399.1 | 54.0 | 7.39× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 9,093.8 | 1,229.1 | 7.40× faster |
| unique: return index | 8 elements | 2,716.6 | 366.6 | 7.41× faster |
| argmin | 1,024 elements | 1,296.9 | 174.8 | 7.42× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,030.3 | 946.9 | 7.42× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,367.5 | 2,600.2 | 7.45× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,734.0 | 366.8 | 7.45× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,401.7 | 2,599.4 | 7.46× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 364.6 | 48.8 | 7.47× faster |
| outer | 3 elements | 1,095.8 | 146.4 | 7.49× faster |
| outer | 1,024 elements | 7,822.7 | 1,044.3 | 7.49× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 326,352.7 | 43,563.3 | 7.49× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,875.0 | 250.1 | 7.50× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 326,422.3 | 43,506.4 | 7.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,143.2 | 152.2 | 7.51× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 15,820.8 | 2,103.5 | 7.52× faster |
| allclose | 1,024 elements | 10,739.6 | 1,426.1 | 7.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,053.3 | 670.1 | 7.54× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 15,856.2 | 2,102.5 | 7.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,052.2 | 669.9 | 7.54× faster |
| cumsum | 3 elements | 850.5 | 112.7 | 7.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,390.7 | 581.3 | 7.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,452.6 | 457.0 | 7.55× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,710.6 | 226.1 | 7.56× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,497.5 | 986.7 | 7.60× faster |
| linspace: dtype=int64 | 8 samples | 2,993.7 | 393.8 | 7.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,154.2 | 283.3 | 7.60× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,871.4 | 509.1 | 7.60× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 199,940.6 | 26,247.8 | 7.62× faster |
| unique: return index | 512 elements | 13,650.0 | 1,791.6 | 7.62× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 171,162.8 | 22,416.0 | 7.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 458.0 | 7.64× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 200,122.1 | 26,180.3 | 7.64× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,734.2 | 357.6 | 7.65× faster |
| Output reuse: amax | 8 × 3, float64 | 1,157.2 | 151.0 | 7.66× faster |
| vector norm: ord=1, axis=0 | 8 elements | 958.3 | 125.0 | 7.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 564.8 | 73.5 | 7.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,106.3 | 1,575.0 | 7.69× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,208.5 | 417.0 | 7.69× faster |
| Array protocol: contains | 1,024 int64 elements | 1,153.4 | 149.8 | 7.70× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,310.6 | 559.4 | 7.71× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,627.9 | 339.9 | 7.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 375.0 | 7.78× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,470.0 | 4,292.5 | 7.80× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,106.4 | 141.8 | 7.80× faster |
| Output reuse: prod | 8 × 3, float64 | 1,069.0 | 136.4 | 7.84× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,875.8 | 877.0 | 7.84× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,771.0 | 1,500.0 | 7.85× faster |
| isposinf | 1,024 elements | 1,497.0 | 190.7 | 7.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 541.0 | 7.86× faster |
| Arguments: interp period | 8 elements | 5,428.2 | 690.5 | 7.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 166.5 | 7.88× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,397.7 | 810.6 | 7.89× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,111.1 | 140.5 | 7.91× faster |
| coplanar: integer points | 10,000 elements | 90,468.5 | 11,440.7 | 7.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,292.1 | 416.0 | 7.91× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,477.1 | 186.5 | 7.92× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 34,746.2 | 4,385.3 | 7.92× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 307,666.6 | 38,808.4 | 7.93× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,643.3 | 458.9 | 7.94× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 307,958.4 | 38,783.4 | 7.94× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,979.5 | 375.0 | 7.95× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 166.9 | 7.98× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 166.9 | 7.99× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,642.5 | 453.9 | 8.03× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,871.8 | 482.4 | 8.03× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,635.0 | 452.8 | 8.03× faster |
| random.uniform | 3 elements | 1,079.1 | 134.2 | 8.04× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,769.7 | 220.0 | 8.04× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,094.3 | 260.3 | 8.05× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,072.4 | 33,407.5 | 8.05× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,987.5 | 2,600.0 | 8.07× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,645.5 | 451.2 | 8.08× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 270,890.6 | 33,495.8 | 8.09× faster |
| Output reuse: amin | 8 × 3, float64 | 1,153.9 | 142.6 | 8.09× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,359.4 | 1,156.3 | 8.09× faster |
| take | 1,024 elements | 2,907.7 | 358.7 | 8.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,210.1 | 642.6 | 8.11× faster |
| 3D vector squared distance | pre-existing rows | 623.2 | 76.8 | 8.11× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 576,800.9 | 70,984.4 | 8.13× faster |
| var | 1,024 elements | 5,140.9 | 632.5 | 8.13× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,608.2 | 20,097.7 | 8.14× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,808.6 | 590.5 | 8.14× faster |
| squared distance | 3 elements | 624.0 | 76.6 | 8.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,684.3 | 452.0 | 8.15× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,682.7 | 451.3 | 8.16× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,715.9 | 210.2 | 8.16× faster |
| isneginf | 3 elements | 808.7 | 99.1 | 8.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,042.0 | 250.1 | 8.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,707.9 | 208.5 | 8.19× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,458.3 | 300.0 | 8.19× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,812.9 | 587.3 | 8.20× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,656.6 | 202.1 | 8.20× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,774.6 | 216.3 | 8.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.5 | 208.0 | 8.21× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,237.5 | 150.0 | 8.25× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,533.4 | 19,814.3 | 8.25× faster |
| linspace: retstep=True | 512 samples | 2,820.8 | 341.7 | 8.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 332.9 | 8.26× faster |
| linspace: endpoint=False | 512 samples | 2,620.8 | 316.7 | 8.28× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,549.8 | 47,884.4 | 8.28× faster |
| std | 1,024 elements | 5,438.1 | 655.4 | 8.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,801.4 | 458.0 | 8.30× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 396,832.4 | 47,804.4 | 8.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,729.5 | 208.0 | 8.31× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,835.7 | 580.9 | 8.32× faster |
| indices | 2 × 2 | 1,516.7 | 182.0 | 8.33× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,779.2 | 333.3 | 8.34× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,468.7 | 295.8 | 8.35× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,194.0 | 622.0 | 8.35× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,616.7 | 552.3 | 8.36× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,880.7 | 464.2 | 8.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 209.0 | 8.37× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,882.0 | 463.5 | 8.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,187.6 | 500.0 | 8.38× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 294,906.8 | 35,205.0 | 8.38× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 417.0 | 8.39× faster |
| 2D vector squared distance | pre-existing rows | 623.1 | 74.0 | 8.42× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,480.1 | 532.1 | 8.42× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,359.4 | 1,109.4 | 8.44× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,668.6 | 433.8 | 8.46× faster |
| linspace: dtype=bool | 8 samples | 2,735.5 | 322.9 | 8.47× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 167.0 | 8.49× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,321.3 | 509.2 | 8.49× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 166.9 | 8.49× faster |
| cross | 1,024 × 3 | 15,122.5 | 1,771.7 | 8.54× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,115.5 | 597.9 | 8.56× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,771.0 | 1,375.0 | 8.56× faster |
| cumprod | 3 elements | 810.4 | 94.7 | 8.56× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 641.7 | 8.57× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 12,834.5 | 1,491.7 | 8.60× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.61× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,811.0 | 442.1 | 8.62× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 401.0 | 46.5 | 8.63× faster |
| diagflat | 3 elements | 2,277.6 | 262.9 | 8.66× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.1 | 312.5 | 8.67× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,120.8 | 129.2 | 8.68× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,859.9 | 560.2 | 8.68× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,093.1 | 17,521.2 | 8.68× faster |
| logical and: int64 / int scalar first | 576 elements | 1,091.8 | 125.6 | 8.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,270.6 | 375.0 | 8.72× faster |
| linspace: endpoint=False | 8 samples | 2,216.7 | 254.1 | 8.72× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 167.1 | 8.73× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 167.0 | 8.73× faster |
| Arguments: index memoryview | 8 × 3, float64 | 972.8 | 111.2 | 8.74× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 402.7 | 46.0 | 8.75× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 238,370.2 | 27,244.3 | 8.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 375.0 | 8.78× faster |
| logical and: int64 / int scalar | 576 elements | 1,094.2 | 124.6 | 8.78× faster |
| zeros like | 3 elements | 638.2 | 72.5 | 8.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 238,250.6 | 27,042.4 | 8.81× faster |
| Output reuse: any | 8 × 3, float64 | 1,104.2 | 125.3 | 8.81× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,025.6 | 116.1 | 8.83× faster |
| Output reuse: all | 8 × 3, float64 | 1,106.5 | 125.2 | 8.84× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,771.2 | 200.4 | 8.84× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 239,422.7 | 27,064.4 | 8.85× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 803.2 | 90.5 | 8.87× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,101.5 | 236.6 | 8.88× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,684.4 | 302.0 | 8.89× faster |
| linspace: retstep=True | 8 samples | 2,408.3 | 270.9 | 8.89× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,763.8 | 197.9 | 8.91× faster |
| Output reuse: logical xor | 8 × 3, float64 | 880.7 | 98.6 | 8.93× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 239,362.1 | 26,750.1 | 8.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 209.0 | 8.97× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,365.8 | 597.7 | 8.98× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,355.0 | 596.2 | 8.98× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,361.7 | 596.3 | 8.99× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,092.0 | 454.9 | 9.00× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,374.2 | 597.3 | 9.00× faster |
| ptp | 3 elements | 1,345.6 | 149.5 | 9.00× faster |
| Output reuse: any | 512 × 3, float64 | 4,101.2 | 454.8 | 9.02× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,533.3 | 391.6 | 9.02× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,072.9 | 451.4 | 9.02× faster |
| prod | 3 elements | 845.6 | 93.3 | 9.06× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,604.2 | 616.6 | 9.09× faster |
| interp.periodic | 3 elements | 5,292.2 | 582.0 | 9.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 458.0 | 9.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.9 | 332.9 | 9.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,887.8 | 533.6 | 9.16× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,682.6 | 292.8 | 9.16× faster |
| Output reuse: logical and | 8 × 3, float64 | 871.6 | 94.8 | 9.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 308,154.9 | 33,489.3 | 9.20× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,296.6 | 140.8 | 9.21× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,293.7 | 2,204.2 | 9.21× faster |
| 3D vector distance | pre-existing rows | 948.5 | 102.5 | 9.26× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 309,558.2 | 33,424.1 | 9.26× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,398.0 | 29,162.9 | 9.27× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,896.5 | 526.9 | 9.29× faster |
| distance | 3 elements | 953.8 | 102.4 | 9.31× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,028.0 | 29,091.6 | 9.32× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,250.7 | 563.3 | 9.32× faster |
| linspace: dtype=float64 | 512 samples | 3,000.0 | 320.8 | 9.35× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 257,921.5 | 27,461.7 | 9.39× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,089.2 | 115.9 | 9.39× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,306.7 | 139.0 | 9.40× faster |
| any | 3 elements | 1,105.4 | 117.5 | 9.41× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,489.6 | 1,327.0 | 9.41× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,173.1 | 124.5 | 9.42× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 257,560.5 | 27,300.8 | 9.43× faster |
| linspace | 1,024 elements | 2,984.2 | 315.9 | 9.45× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,177.9 | 230.4 | 9.45× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,173.0 | 229.2 | 9.48× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,185.6 | 441.0 | 9.49× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,448.0 | 152.5 | 9.50× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,104.1 | 116.1 | 9.51× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,911.0 | 306.0 | 9.51× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 259,682.2 | 27,277.9 | 9.52× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,187.5 | 229.1 | 9.55× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 129,760.3 | 13,574.7 | 9.56× faster |
| 2D vector distance | pre-existing rows | 944.2 | 98.8 | 9.56× faster |
| nansum | 1,024 elements, finite/NaN | 4,165.6 | 435.6 | 9.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 209.0 | 9.57× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 259,606.1 | 27,031.7 | 9.60× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,617.7 | 27,087.9 | 9.62× faster |
| isclose | 1,024 elements | 9,760.5 | 1,013.9 | 9.63× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 260,427.7 | 26,983.4 | 9.65× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,270.9 | 26,847.4 | 9.66× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,056.4 | 26,824.2 | 9.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,062.5 | 624.9 | 9.70× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 366,722.0 | 37,781.5 | 9.71× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,320.9 | 1,262.5 | 9.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,343.7 | 1,264.5 | 9.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,104.0 | 624.9 | 9.77× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,544.9 | 158.1 | 9.77× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,997.8 | 511.1 | 9.78× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 368,905.9 | 37,724.0 | 9.78× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,538.5 | 157.0 | 9.80× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,571.9 | 1,177.5 | 9.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,533.0 | 155.7 | 9.84× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,162.7 | 117.9 | 9.86× faster |
| Array method: all | 3 elements | 656.2 | 66.2 | 9.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,208.0 | 625.0 | 9.93× faster |
| Output reuse: take | 512 × 3, float64 | 3,846.7 | 387.2 | 9.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,145.5 | 417.0 | 9.94× faster |
| clip | 3 elements | 1,150.0 | 115.6 | 9.95× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 100,919.5 | 10,094.9 | 10.00× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,601.1 | 259.7 | 10.02× faster |
| Output reuse: take | 8 × 3, float64 | 972.7 | 96.8 | 10.05× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,085.5 | 306.2 | 10.08× faster |
| Output reuse: logical or | 8 × 3, float64 | 876.1 | 86.8 | 10.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,145.5 | 604.5 | 10.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,127.7 | 404.0 | 10.22× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,142.9 | 14,788.5 | 10.29× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,130.8 | 400.5 | 10.31× faster |
| roll | 1,024 elements | 3,537.2 | 342.7 | 10.32× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 625.0 | 10.33× faster |
| linspace: dtype=float64 | 8 samples | 2,564.6 | 248.0 | 10.34× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,109.9 | 685.5 | 10.37× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,024.2 | 14,619.7 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,520.5 | 625.0 | 10.43× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,542.1 | 625.0 | 10.47× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,658.7 | 158.3 | 10.48× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,606.1 | 152.7 | 10.52× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,421.9 | 885.4 | 10.64× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,038.0 | 191.3 | 10.66× faster |
| amin | 3 elements | 816.8 | 76.5 | 10.67× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,508.2 | 25,320.2 | 10.68× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,462.8 | 25,314.9 | 10.68× faster |
| isposinf | 3 elements | 1,058.7 | 99.0 | 10.70× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,425.2 | 25,080.0 | 10.78× faster |
| amax | 3 elements | 817.1 | 75.7 | 10.79× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,964.7 | 25,081.6 | 10.80× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,087.1 | 655.4 | 10.81× faster |
| sum | 3 elements | 849.2 | 77.9 | 10.90× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,672.5 | 153.3 | 10.91× faster |
| linalg.norm | 3 elements | 673.5 | 61.7 | 10.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,673.3 | 153.0 | 10.94× faster |
| 3D vector length (norm) | pre-existing rows | 675.5 | 61.7 | 10.95× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,181.4 | 381.0 | 10.97× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,855.4 | 442.2 | 10.98× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,614.2 | 147.0 | 10.98× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 2,975.0 | 270.8 | 10.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,416.9 | 584.0 | 10.99× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 7,542.5 | 680.2 | 11.09× faster |
| 2D vector length (norm) | pre-existing rows | 675.0 | 60.7 | 11.12× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 7,574.8 | 680.4 | 11.13× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 40,986.0 | 3,680.3 | 11.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,334.0 | 209.0 | 11.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,562.4 | 408.3 | 11.17× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 7,696.2 | 687.1 | 11.20× faster |
| squared length | 16,384 values, stepped bool | 5,440.9 | 483.8 | 11.25× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,495.5 | 19,149.1 | 11.25× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,597.8 | 19,152.7 | 11.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,227.1 | 641.7 | 11.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,354.5 | 209.0 | 11.26× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 7,754.4 | 687.1 | 11.29× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,033.4 | 91.0 | 11.35× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 309,025.0 | 27,191.6 | 11.36× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 41,097.0 | 3,611.0 | 11.38× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,519.9 | 18,932.7 | 11.44× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 309,441.8 | 27,025.0 | 11.45× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,785.7 | 18,932.0 | 11.45× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,221.9 | 106.6 | 11.47× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 413,775.0 | 35,766.6 | 11.57× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,752.8 | 410.6 | 11.57× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,421.9 | 812.5 | 11.60× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,593.8 | 136.1 | 11.71× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 438,784.0 | 37,323.4 | 11.76× faster |
| random.randint | 3 elements | 2,201.2 | 187.0 | 11.77× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,020.0 | 86.6 | 11.78× faster |
| Arguments: size axis | 512 × 3, float64 | 1,341.7 | 112.5 | 11.93× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,374.9 | 449.1 | 11.97× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 151,975.8 | 12,625.7 | 12.04× faster |
| mean | 3 elements | 1,369.8 | 113.6 | 12.05× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,418.8 | 283.3 | 12.07× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,120.2 | 340.5 | 12.10× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 366,258.4 | 30,233.4 | 12.11× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,489.6 | 122.9 | 12.12× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,053.9 | 12,531.8 | 12.13× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 369,025.0 | 30,383.4 | 12.15× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,018.1 | 12,507.9 | 12.15× faster |
| interp | 1,024 elements | 4,968.8 | 407.5 | 12.19× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,086.8 | 335.1 | 12.20× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,079.9 | 331.6 | 12.30× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 373,316.8 | 30,333.2 | 12.31× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 377,050.0 | 30,316.6 | 12.44× faster |
| Arguments: size axis | 8 × 3, float64 | 1,281.8 | 102.9 | 12.45× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,708.0 | 458.0 | 12.46× faster |
| any | 1,024 elements | 1,480.0 | 118.5 | 12.48× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,083.0 | 404.7 | 12.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,462.5 | 1,229.2 | 12.58× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,736.1 | 217.2 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,791.0 | 459.0 | 12.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,792.0 | 458.0 | 12.65× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,930.0 | 152.6 | 12.65× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,909.5 | 465.2 | 12.70× faster |
| determinant | 3 × 3 | 1,435.0 | 112.7 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,833.5 | 458.0 | 12.74× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,246.4 | 176.1 | 12.76× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.2 | 176.1 | 12.78× faster |
| all | 3 elements | 1,047.8 | 82.0 | 12.79× faster |
| linalg.det | 3 × 3 | 1,440.7 | 112.6 | 12.79× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 138,725.0 | 10,808.4 | 12.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,229.5 | 249.9 | 12.92× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,523.2 | 425.9 | 12.97× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,120.3 | 316.0 | 13.04× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,969.4 | 16,304.0 | 13.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 249.9 | 13.09× faster |
| Output reuse: mean | 8 × 3, float64 | 1,999.4 | 152.7 | 13.09× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,542.0 | 346.5 | 13.11× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 213,136.4 | 16,206.5 | 13.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 250.1 | 13.16× faster |
| Output reuse: isneginf | 8 × 3, float64 | 765.4 | 57.6 | 13.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,125.0 | 458.0 | 13.37× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,687.5 | 2,287.5 | 13.42× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,610.4 | 418.1 | 13.42× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,251.9 | 2,627.1 | 13.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,167.0 | 458.9 | 13.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,187.5 | 458.0 | 13.51× faster |
| sum | 128 values, packed bool | 1,234.7 | 91.4 | 13.52× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,732.4 | 128.0 | 13.53× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.0 | 458.6 | 13.54× faster |
| Output reuse: clip | 8 × 3, float64 | 1,170.6 | 86.5 | 13.54× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,295.8 | 390.5 | 13.56× faster |
| sum | 16,384 values, packed bool | 4,735.7 | 349.0 | 13.57× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 68,239.6 | 5,014.2 | 13.61× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,460.9 | 107.2 | 13.63× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,039,433.2 | 149,525.0 | 13.64× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,084,458.2 | 299,308.2 | 13.65× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,180.7 | 3,000.0 | 13.73× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,870.9 | 135.4 | 13.81× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,279.1 | 2,262.5 | 13.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.5 | 250.1 | 13.83× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,388.7 | 2,986.0 | 13.86× faster |
| linspace | 3 elements | 2,264.3 | 163.0 | 13.89× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,844.7 | 420.6 | 13.90× faster |
| argwhere | 3 elements | 1,271.2 | 90.9 | 13.98× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 60,533.5 | 4,257.9 | 14.22× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,471.5 | 383.3 | 14.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,374.9 | 375.0 | 14.33× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,669.4 | 186.2 | 14.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.5 | 375.0 | 14.34× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,017.2 | 140.2 | 14.39× faster |
| normalize | 3 elements | 1,073.7 | 74.5 | 14.42× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 267,171.0 | 18,502.7 | 14.44× faster |
| unique: return counts | 8 elements | 4,522.9 | 312.5 | 14.47× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,069.6 | 18,573.4 | 14.49× faster |
| tile | 3 elements | 1,644.5 | 113.3 | 14.51× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.0 | 209.0 | 14.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.5 | 209.0 | 14.55× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,417.2 | 18,430.2 | 14.56× faster |
| roll | 3 elements | 3,303.4 | 226.5 | 14.59× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,687.5 | 525.0 | 14.64× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,190.8 | 18,345.9 | 14.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,632.3 | 18,361.3 | 14.68× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,525.6 | 18,445.0 | 14.72× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,683.3 | 2,287.5 | 14.72× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,494.5 | 18,211.0 | 14.74× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,119.0 | 143.7 | 14.74× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,856.2 | 2,627.3 | 14.79× faster |
| 3D vector normalization | pre-existing rows | 1,098.4 | 74.3 | 14.79× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 272,143.0 | 18,302.7 | 14.87× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 13,370.8 | 891.6 | 15.00× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 75,272.9 | 5,014.8 | 15.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,010.4 | 2,262.5 | 15.03× faster |
| 2D vector normalization | pre-existing rows | 1,096.3 | 72.6 | 15.09× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,272,616.6 | 149,616.8 | 15.19× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,547,500.0 | 299,216.8 | 15.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,207.9 | 208.0 | 15.42× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,413.7 | 91.5 | 15.46× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 13,091.7 | 839.6 | 15.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,337.7 | 148.4 | 15.75× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,459.2 | 156.1 | 15.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,270.5 | 333.5 | 15.80× faster |
| Output reuse: var | 8 × 3, float64 | 4,934.6 | 305.9 | 16.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,729.5 | 354.5 | 16.16× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,237.5 | 756.3 | 16.18× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,836.4 | 422.1 | 16.20× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,151.8 | 317.0 | 16.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,758.4 | 414.6 | 16.30× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,680.5 | 347.2 | 16.36× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,433.3 | 1,670.8 | 16.42× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,560.4 | 1,668.7 | 16.52× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 293,346.6 | 17,741.4 | 16.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.0 | 209.1 | 16.54× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,701.2 | 767.5 | 16.55× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 295,054.7 | 17,791.7 | 16.58× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 294,940.8 | 17,747.2 | 16.62× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 295,633.1 | 17,764.8 | 16.64× faster |
| Arguments: unique options | 8 elements | 7,521.9 | 449.6 | 16.73× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,824.1 | 1,662.5 | 16.74× faster |
| Arguments: unique equal nan | 8 elements | 4,321.8 | 257.9 | 16.76× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,620.8 | 1,641.7 | 16.82× faster |
| random.seed | seed value | 1,520.9 | 90.1 | 16.88× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,879.2 | 1,645.8 | 16.94× faster |
| Output reuse: isposinf | 8 × 3, float64 | 973.7 | 57.4 | 16.97× faster |
| nanmax | 3 elements, finite/NaN | 1,556.1 | 90.8 | 17.13× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 334.0 | 17.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,041.5 | 292.0 | 17.26× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,042.0 | 292.0 | 17.27× faster |
| nanmin | 3 elements, finite/NaN | 1,552.0 | 89.5 | 17.34× faster |
| Output reuse: std | 8 × 3, float64 | 5,269.4 | 303.1 | 17.38× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,875.0 | 162.5 | 17.69× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,909.9 | 11,971.3 | 18.12× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,165.9 | 11,870.3 | 18.21× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,164.2 | 280.7 | 18.40× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,369.9 | 612.5 | 18.56× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,272.9 | 1,404.2 | 18.71× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,545.8 | 1,400.0 | 18.96× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,208.3 | 1,379.2 | 19.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,562.5 | 292.1 | 19.04× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,439.5 | 1,379.1 | 19.17× faster |
| Array protocol: contains | 3 int64 elements | 974.0 | 50.8 | 19.19× faster |
| Arguments: var correction | 8 × 3, float64 | 5,114.0 | 264.4 | 19.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,897.6 | 149.4 | 19.39× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 277,505.0 | 14,060.2 | 19.74× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,771.0 | 292.0 | 19.77× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 277,399.7 | 14,033.7 | 19.77× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 279,963.4 | 14,018.5 | 19.97× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 280,167.6 | 14,018.6 | 19.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,008.5 | 148.4 | 20.27× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,279.7 | 504.7 | 20.37× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,710.4 | 670.8 | 20.44× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,800.3 | 10,905.7 | 20.61× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,999.4 | 10,910.4 | 20.62× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 228,844.6 | 10,930.7 | 20.94× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 229,110.8 | 10,904.8 | 21.01× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 3,435.6 | 163.4 | 21.02× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,307.8 | 10,210.2 | 21.09× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 211,728.0 | 10,011.0 | 21.15× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,045.8 | 236.6 | 21.33× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,314.7 | 9,904.9 | 21.44× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,455.0 | 254.2 | 21.46× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 211,858.1 | 9,844.1 | 21.52× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,405.5 | 9,936.6 | 21.58× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,216.7 | 9,751.7 | 21.76× faster |
| unique: return counts | 512 elements | 7,583.4 | 347.9 | 21.79× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,376.4 | 9,817.2 | 21.84× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,624.9 | 9,750.0 | 21.91× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,269.8 | 101.2 | 22.42× faster |
| unique | 3 elements | 3,603.9 | 160.7 | 22.43× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,371.1 | 238.8 | 22.50× faster |
| nansum | 3 elements, finite/NaN | 2,155.0 | 94.9 | 22.71× faster |
| Arguments: std correction | 8 × 3, float64 | 5,424.6 | 238.3 | 22.76× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,170.6 | 156.8 | 26.60× faster |
| coplanar: integer points | 576 elements | 18,689.3 | 693.2 | 26.96× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 249,445.8 | 9,166.8 | 27.21× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 249,368.6 | 9,070.0 | 27.49× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,173.0 | 151.7 | 27.51× faster |
| unique | 1,024 elements | 13,567.5 | 485.3 | 27.96× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 177,749.9 | 6,279.2 | 28.31× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,944.8 | 1,319.2 | 28.76× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,482.7 | 359.8 | 29.14× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 286,896.0 | 9,568.5 | 29.98× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 286,991.6 | 9,487.1 | 30.25× faster |
| Arguments: isclose atol | 8 × 3, float64 | 7,616.3 | 250.6 | 30.39× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,644.2 | 250.6 | 30.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 333,996.6 | 10,872.2 | 30.72× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 334,963.1 | 10,795.7 | 31.03× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,043.8 | 581.3 | 31.04× faster |
| unique: axis=0, return index | 8 × 2 | 13,004.2 | 412.5 | 31.53× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,837.2 | 492.5 | 32.16× faster |
| unique: axis=0, return counts | 512 × 2 | 126,875.0 | 3,875.0 | 32.74× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,108.3 | 835.8 | 33.63× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,504.2 | 4,068.8 | 35.02× faster |
| unique: axis=0, return counts | 8 × 2 | 14,758.3 | 420.8 | 35.07× faster |
| std | 3 elements | 4,669.9 | 124.1 | 37.64× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 8,587.0 | 227.7 | 37.71× faster |
| isclose | 3 elements | 7,484.8 | 194.8 | 38.42× faster |
| unique: axis=0, return index | 512 × 2 | 134,962.5 | 3,372.9 | 40.01× faster |
| var | 3 elements | 4,406.0 | 99.7 | 44.20× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 61,572.7 | 1,392.3 | 44.22× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 308,608.1 | 6,504.2 | 47.45× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 308,854.6 | 6,430.4 | 48.03× faster |
| Arguments: allclose atol | 8 × 3, float64 | 8,507.4 | 175.6 | 48.44× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 8,553.6 | 176.0 | 48.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 244,888.6 | 4,839.9 | 50.60× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,704.3 | 4,835.4 | 50.81× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 244,882.8 | 4,747.8 | 51.58× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 245,669.7 | 4,709.0 | 52.17× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 279,003.4 | 5,243.8 | 53.21× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 279,065.1 | 5,153.7 | 54.15× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 319,091.5 | 5,796.1 | 55.05× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 319,912.2 | 5,690.9 | 56.21× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 275,338.4 | 4,855.0 | 56.71× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 275,404.3 | 4,745.6 | 58.03× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 9,469.0 | 147.6 | 64.15× faster |
| allclose | 3 elements | 8,400.8 | 124.6 | 67.43× faster |
| cross | 3 elements | 9,510.1 | 79.1 | 120.29× faster |
| 3D vector cross product | pre-existing rows | 9,478.8 | 78.8 | 120.31× faster |
| Array protocol: repr | 3 int64 elements | 9,923.4 | 81.8 | 121.34× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,388.7 | 134.9 | 188.21× faster |
| coplanar | 4 points | 11,754.7 | 49.9 | 235.59× faster |
| coplanar | 1,024 points | 703,620.8 | 1,082.7 | 649.87× faster |
| get vector math | Python setting | — | 41.7 | — |
| set vector math | Python setting | — | 40.8 | — |
| vector math | Python setting | — | 772.0 | — |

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
