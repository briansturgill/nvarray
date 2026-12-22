# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-22 12:50 MST on **imac.local**

Transcendental math: **scalar default**

**9005 benchmark measurements** · **4501 NumPy comparisons**

nvarray faster than NumPy: **4288/4501**
Output reuse at or above 2.0× NumPy: **902/1118**
Median nvarray vs NumPy: **2.92× faster** · Average nvarray vs NumPy: **4.63× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 4,027.7 | 46,222.0 | 11.48× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 1,854.1 | 10,843.8 | 5.85× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 1,738.6 | 6,965.9 | 4.01× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, contiguous, scalar 17 | 2,458.9 | 8,020.6 | 3.26× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,333.3 | 52,944.7 | 3.05× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,347.3 | 52,902.7 | 3.05× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,430.7 | 52,833.3 | 3.03× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,527.6 | 52,944.3 | 3.02× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,180.7 | 51,430.3 | 2.99× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,263.7 | 51,666.7 | 2.99× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,222.3 | 51,430.7 | 2.99× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,291.7 | 51,583.3 | 2.98× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,347.3 | 51,583.3 | 2.97× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,444.6 | 51,652.7 | 2.96× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,035.4 | 8,058.4 | 2.65× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 2,819.5 | 6,825.4 | 2.42× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 2,835.3 | 6,819.5 | 2.41× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 2,922.6 | 6,853.2 | 2.34× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,002.0 | 7,001.9 | 2.33× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 2,934.5 | 6,841.3 | 2.33× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,011.9 | 7,000.0 | 2.32× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 18,097.3 | 41,875.0 | 2.31× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,035.7 | 6,845.2 | 2.25× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,035.7 | 6,819.4 | 2.25× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,117.0 | 6,976.2 | 2.24× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,123.0 | 6,976.2 | 2.23× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 20,597.0 | 41,847.4 | 2.03× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,661.5 | 21,401.1 | 2.01× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,111.0 | 100,055.7 | 2.00× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,291.7 | 100,111.3 | 1.99× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,645.7 | 21,187.5 | 1.99× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,291.7 | 100,055.3 | 1.99× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,388.7 | 100,041.7 | 1.99× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,097.3 | 98,819.3 | 1.97× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 49,986.0 | 98,458.3 | 1.97× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,153.0 | 98,736.3 | 1.97× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,152.7 | 98,722.3 | 1.97× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,041.7 | 98,472.3 | 1.97× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,305.3 | 98,736.0 | 1.96× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,095.3 | 12,726.3 | 1.79× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,107.1 | 12,708.3 | 1.79× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 271.4 | 484.4 | 1.79× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,244.1 | 12,922.6 | 1.78× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,196.4 | 12,791.6 | 1.78× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,220.1 | 12,762.0 | 1.77× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,315.6 | 12,922.6 | 1.77× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,309.6 | 12,756.0 | 1.75× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,392.9 | 12,898.9 | 1.74× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,398.9 | 12,892.9 | 1.74× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,315.6 | 12,726.1 | 1.74× slower |
| arange: integer step **NumPy wins** | 10,000 elements | 1,752.8 | 2,961.7 | 1.69× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 291.6 | 491.7 | 1.69× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,444.3 | 29,375.0 | 1.68× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,444.3 | 29,347.0 | 1.68× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,486.0 | 29,347.3 | 1.68× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,555.7 | 29,305.3 | 1.67× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,361.3 | 28,778.0 | 1.66× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,486.3 | 28,750.0 | 1.64× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,514.0 | 28,750.0 | 1.64× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,653.0 | 28,708.3 | 1.63× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 44.2 | 59.5 | 1.35× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 44.2 | 59.2 | 1.34× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 38,766.7 | 50,747.9 | 1.31× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 1,463.5 | 1,809.2 | 1.24× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,000.0 | 4,712.1 | 1.18× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 4,979.2 | 5,854.1 | 1.18× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 4,018.9 | 4,719.7 | 1.17× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 46,875.0 | 55,014.0 | 1.17× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 4,947.9 | 5,796.9 | 1.17× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 46,958.3 | 55,013.7 | 1.17× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 47,083.3 | 54,916.7 | 1.17× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 47,208.4 | 54,875.0 | 1.16× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 9,416.7 | 10,885.4 | 1.16× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 9,442.7 | 10,880.2 | 1.15× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 41,250.0 | 46,458.3 | 1.13× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 80,833.3 | 90,930.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 80,889.0 | 90,986.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 81,014.0 | 90,986.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,055.7 | 90,972.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 81,097.3 | 90,903.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,125.0 | 90,930.6 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,152.7 | 90,958.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,125.0 | 90,902.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 81,222.3 | 90,986.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,208.3 | 90,944.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,152.7 | 90,875.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,194.7 | 90,875.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,250.0 | 90,916.6 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,278.0 | 90,930.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,222.3 | 90,861.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,291.7 | 90,916.6 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,291.7 | 90,903.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,319.3 | 90,930.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,291.7 | 90,861.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,388.7 | 90,930.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,416.6 | 90,944.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,416.7 | 90,916.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,389.0 | 90,875.0 | 1.12× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,541.7 | 30,736.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,472.3 | 90,875.0 | 1.12× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 576 × 3 | 2,639.6 | 2,943.7 | 1.12× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 470.8 | 525.0 | 1.12× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,555.7 | 30,722.3 | 1.11× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 460.4 | 513.2 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 81,514.0 | 90,847.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,486.0 | 90,805.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,486.0 | 90,777.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,500.0 | 90,791.6 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,527.7 | 90,778.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,555.6 | 90,777.7 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,625.0 | 30,708.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,639.0 | 30,694.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,680.7 | 30,722.4 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,708.3 | 30,750.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,708.4 | 30,750.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,736.3 | 30,764.0 | 1.11× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 576 × 3 | 2,657.2 | 2,946.6 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,694.7 | 30,694.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,708.3 | 30,708.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,708.3 | 30,708.3 | 1.11× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,305.7 | 45,736.4 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,736.3 | 30,708.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,750.0 | 30,694.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,763.7 | 30,708.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,805.3 | 30,708.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,819.3 | 30,722.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,708.3 | 30,597.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,833.3 | 30,722.4 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,722.0 | 30,597.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,736.0 | 30,611.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,819.3 | 30,694.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,819.7 | 30,694.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,736.0 | 30,597.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,791.7 | 30,653.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,750.0 | 30,583.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,763.7 | 30,597.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,833.3 | 30,666.7 | 1.10× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 41,486.0 | 45,666.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,889.0 | 30,694.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,916.7 | 30,722.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,888.6 | 30,666.7 | 1.10× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 46,805.6 | 51,069.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 10,922.7 | 11,892.9 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,880.8 | 11,845.3 | 1.09× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 691.1 | 752.1 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 10,940.4 | 11,904.8 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 10,815.4 | 11,767.9 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,809.6 | 11,744.1 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 10,821.4 | 11,750.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,827.4 | 11,744.0 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,916.6 | 11,833.3 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,821.4 | 11,726.1 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,839.3 | 11,744.0 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,922.7 | 11,833.4 | 1.08× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 47,139.0 | 51,069.3 | 1.08× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 10,041.6 | 10,875.0 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,136.7 | 9,885.6 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,928.6 | 11,821.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,928.6 | 11,815.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 11,006.0 | 11,881.0 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,006.0 | 11,880.8 | 1.08× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 10,045.4 | 10,837.1 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,970.1 | 11,827.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,952.4 | 11,803.6 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,976.2 | 11,827.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 11,006.0 | 11,839.3 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 11,041.7 | 11,857.1 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 11,017.8 | 11,821.4 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,011.9 | 11,809.6 | 1.07× slower |
| stack: rank 3, int64, contiguous, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 18,000.0 | 19,291.7 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,083.3 | 11,875.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 11,029.7 | 11,803.6 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 11,131.0 | 11,857.1 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 11,095.1 | 11,797.6 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,095.3 | 11,797.6 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,154.9 | 11,851.1 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 11,113.0 | 11,797.6 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 11,107.1 | 11,785.7 | 1.06× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,984.9 | 10,541.6 | 1.06× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,019.9 | 4,208.3 | 1.05× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,025.8 | 4,208.3 | 1.05× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,965.9 | 10,412.9 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,025.8 | 4,204.4 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 4,017.9 | 4,194.4 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,017.9 | 4,194.4 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,021.8 | 4,196.4 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 697.6 | 725.3 | 1.04× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,107.1 | 4,230.1 | 1.03× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,041.7 | 42,250.0 | 1.03× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,103.2 | 4,220.2 | 1.03× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 10,060.6 | 10,306.8 | 1.02× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 10,053.0 | 10,287.9 | 1.02× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 41,152.7 | 41,972.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,140.9 | 4,222.2 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,146.8 | 4,226.2 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,146.9 | 4,226.2 | 1.02× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,402.8 | 18,743.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.5 | 60.5 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,154.8 | 4,222.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.6 | 60.5 | 1.02× slower |
| power **NumPy wins** | 1,024 elements | 7,684.2 | 7,783.9 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,684.8 | 7,783.3 | 1.01× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,430.7 | 18,645.8 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 9 | 4,170.7 | 4,210.3 | 1.01× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,176.6 | 4,208.3 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 59.7 | 60.1 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 59.8 | 60.0 | 1.00× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,209.0 | 13,249.9 | 1.00× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 9 | 4,198.4 | 4,208.3 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,214.3 | 4,222.2 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,206.3 | 4,210.3 | 1.00× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 15,433.9 | 15,442.7 | 1.00× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,200.4 | 4,202.4 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,218.3 | 4,218.2 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,228.1 | 4,216.3 | 1.00× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,996.2 | 9,958.3 | 1.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,242.0 | 4,216.2 | 1.01× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 9,996.2 | 9,928.1 | 1.01× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,962.0 | 9,887.1 | 1.01× faster |
| minimum | 512 × 1, float64 | 420.0 | 416.6 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,703.2 | 6,638.2 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,242.1 | 4,200.4 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,104.5 | 21,875.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,375.1 | 13,207.9 | 1.01× faster |
| arctan2 | 1,024 elements | 6,831.6 | 6,740.2 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,615.0 | 10,467.4 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,252.0 | 4,192.5 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 12,104.5 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 11,812.4 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,258.0 | 4,188.5 | 1.02× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 7,890.2 | 7,757.6 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,271.9 | 4,194.4 | 1.02× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,864.3 | 9,684.1 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,312.5 | 21,895.5 | 1.02× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 309,816.6 | 303,841.6 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,041.2 | 11,800.3 | 1.02× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 28,020.6 | 27,439.4 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,609.4 | 6,471.3 | 1.02× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,136.4 | 6,981.1 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,283.7 | 4,190.5 | 1.02× faster |
| arcsinh | 1,024 elements | 7,274.6 | 7,101.7 | 1.02× faster |
| arcsin | 1,024 elements | 4,516.7 | 4,405.5 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,303.6 | 4,190.5 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,167.0 | 9,895.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,167.6 | 6,000.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 13,208.0 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,685.4 | 9,416.4 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,313.5 | 4,192.5 | 1.03× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,117.5 | 6,916.6 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,317.4 | 4,194.4 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,850.0 | 7,624.0 | 1.03× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,389.4 | 5,232.7 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,709.1 | 12,332.9 | 1.03× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,384.8 | 5,221.7 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,500.0 | 13,083.5 | 1.03× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 312,283.4 | 302,641.8 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,125.0 | 11,749.9 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,329.4 | 4,192.5 | 1.03× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,451.3 | 17,861.2 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 218.3 | 211.2 | 1.03× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,151.5 | 6,909.1 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,423.0 | 5,233.4 | 1.04× faster |
| log1p | 1,024 elements | 4,592.2 | 4,428.6 | 1.04× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,465.2 | 17,798.7 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,374.9 | 9,959.0 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 9,958.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 9,208.0 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 202.4 | 193.6 | 1.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 16,458.3 | 15,694.6 | 1.05× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,725.6 | 9,271.9 | 1.05× faster |
| arccos | 1,024 elements | 4,174.5 | 3,976.0 | 1.05× faster |
| Arguments: sort axis | 512 × 3, float64 | 54,268.7 | 51,668.8 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,782.9 | 5,497.8 | 1.05× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,437.5 | 8,958.0 | 1.05× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 8,227.3 | 7,803.0 | 1.05× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,343.8 | 8,854.1 | 1.06× faster |
| Array method: reshape | 1,024 elements | 143.6 | 136.1 | 1.06× faster |
| tan | 1,024 elements | 3,562.9 | 3,374.4 | 1.06× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,610.0 | 6,259.2 | 1.06× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 8,242.4 | 7,803.1 | 1.06× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 8,067.5 | 7,613.3 | 1.06× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 8,242.5 | 7,769.0 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,665.9 | 7,208.5 | 1.06× faster |
| sinh | 1,024 elements | 3,506.9 | 3,285.7 | 1.07× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,753.3 | 6,314.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,187.5 | 8,583.0 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,458.0 | 8,833.0 | 1.07× faster |
| arctan | 1,024 elements | 3,994.9 | 3,726.0 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,917.4 | 3,653.1 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,147.2 | 4,781.4 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,700.1 | 4,335.1 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,657.6 | 4,291.4 | 1.09× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,354.2 | 8,614.6 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,653.2 | 4,269.8 | 1.09× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,089.9 | 996.7 | 1.09× faster |
| log10 | 1,024 elements | 3,584.3 | 3,277.5 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,666.1 | 8,833.0 | 1.09× faster |
| exp | 1,024 elements | 2,761.8 | 2,523.4 | 1.09× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 16,652.7 | 15,194.3 | 1.10× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 5,708.9 | 5,208.1 | 1.10× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 667,408.4 | 607,816.6 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,458.0 | 6,792.0 | 1.10× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 936.8 | 852.7 | 1.10× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 8,155.3 | 7,420.5 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| log2 | 1,024 elements | 3,312.2 | 3,008.6 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.0 | 1.10× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 8,170.5 | 7,416.7 | 1.10× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 323,283.4 | 293,341.6 | 1.10× faster |
| log | 1,024 elements | 3,255.0 | 2,951.5 | 1.10× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,037.9 | 6,378.8 | 1.10× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,093.6 | 990.4 | 1.10× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,384.4 | 1,253.1 | 1.10× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 669,875.0 | 606,300.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,151.7 | 10,990.8 | 1.11× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,476.7 | 4,047.3 | 1.11× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,090.8 | 986.0 | 1.11× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,097.0 | 37,083.3 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,459.0 | 1.11× faster |
| Array method: tolist | 3 elements | 110.7 | 99.8 | 1.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,961.4 | 1,766.9 | 1.11× faster |
| expm1 | 1,024 elements | 3,242.8 | 2,920.6 | 1.11× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,673.1 | 2,403.5 | 1.11× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 670,175.0 | 601,850.0 | 1.11× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,093.4 | 981.5 | 1.11× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,083.1 | 972.0 | 1.11× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,553.9 | 3,188.5 | 1.11× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,506.9 | 8,527.8 | 1.11× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 657,225.0 | 589,300.0 | 1.12× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,080.9 | 968.9 | 1.12× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,472.2 | 8,482.6 | 1.12× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,517.3 | 8,513.9 | 1.12× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,479.2 | 8,475.8 | 1.12× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 669,866.6 | 598,891.8 | 1.12× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,461.8 | 8,458.3 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,255.4 | 9,155.6 | 1.12× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,500.0 | 8,472.2 | 1.12× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,238.5 | 9,115.4 | 1.12× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,517.3 | 8,472.2 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,717.7 | 3,307.2 | 1.12× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,538.2 | 8,482.7 | 1.12× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,319.5 | 16,277.8 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,973.1 | 1,752.1 | 1.13× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 18,347.2 | 16,291.7 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,577.4 | 59,112.2 | 1.13× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 18,333.3 | 16,270.8 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,550.2 | 46,638.2 | 1.13× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,361.2 | 16,277.8 | 1.13× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,275.8 | 5,560.3 | 1.13× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 18,354.2 | 16,256.8 | 1.13× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,389.0 | 16,284.8 | 1.13× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,395.8 | 16,284.8 | 1.13× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,125.0 | 36,402.6 | 1.13× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 18,375.0 | 16,243.0 | 1.13× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,007.5 | 6,185.5 | 1.13× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 41,166.7 | 36,291.7 | 1.13× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,916.8 | 12,265.6 | 1.13× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,916.6 | 12,255.3 | 1.14× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,927.1 | 12,260.4 | 1.14× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,916.6 | 12,250.0 | 1.14× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,927.0 | 12,250.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 60,140.1 | 52,857.0 | 1.14× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,932.4 | 12,244.8 | 1.14× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,932.3 | 12,229.1 | 1.14× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 1,792.0 | 1.14× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,942.8 | 12,234.4 | 1.14× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,954.9 | 8,711.8 | 1.14× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,996.5 | 8,736.1 | 1.14× faster |
| sin | 1,024 elements | 2,774.6 | 2,417.5 | 1.15× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,134.1 | 16,671.2 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 542.0 | 1.15× faster |
| cos | 1,024 elements | 2,851.1 | 2,468.5 | 1.15× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,847.9 | 2,463.7 | 1.16× faster |
| Array method: transpose | 3 elements | 150.6 | 130.0 | 1.16× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 6,500.0 | 1.16× faster |
| 2D reflected subtraction | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 1,792.0 | 1.16× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,937.5 | 8,548.6 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,775.0 | 1,525.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,807.3 | 38,412.4 | 1.17× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,975.7 | 8,541.7 | 1.17× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,319.3 | 50,625.0 | 1.17× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,760.6 | 5,768.6 | 1.17× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,194.3 | 35,139.0 | 1.17× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,291.7 | 50,514.0 | 1.17× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 59,416.7 | 50,555.6 | 1.18× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 59,444.3 | 50,486.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 155.4 | 131.8 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,459.1 | 1.20× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 3,791.6 | 3,153.0 | 1.20× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,802.0 | 2,318.7 | 1.21× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,720.6 | 3,072.0 | 1.21× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 358.4 | 295.8 | 1.21× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 5,458.5 | 4,500.0 | 1.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,187.2 | 89,114.7 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.2 | 82.3 | 1.22× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,986.1 | 4,088.5 | 1.22× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,986.1 | 4,088.5 | 1.22× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,263.1 | 1,034.6 | 1.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,327.1 | 88,725.8 | 1.22× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,605.1 | 4,577.4 | 1.22× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,980.9 | 4,064.3 | 1.23× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,603.2 | 4,571.4 | 1.23× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,603.2 | 4,571.4 | 1.23× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,975.7 | 4,059.0 | 1.23× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,979.2 | 4,060.8 | 1.23× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,619.0 | 4,579.4 | 1.23× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,615.1 | 4,575.4 | 1.23× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,613.1 | 4,573.4 | 1.23× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,987.9 | 4,060.8 | 1.23× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,034.0 | 12,236.1 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.9 | 542.0 | 1.23× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,613.1 | 4,561.5 | 1.23× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,619.0 | 4,565.5 | 1.23× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,987.9 | 4,048.6 | 1.23× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,996.5 | 4,055.6 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: array copy | 8 × 3, float64 | 101.9 | 82.3 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 87.5 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,852.0 | 11,149.9 | 1.24× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 3,972.0 | 3,194.7 | 1.24× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,071.0 | 5,673.1 | 1.25× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,730.2 | 4,587.3 | 1.25× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,086.5 | 5,672.5 | 1.25× faster |
| Array method: reshape | 3 elements | 143.6 | 114.9 | 1.25× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 500.0 | 1.25× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,732.1 | 4,585.3 | 1.25× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,210.4 | 16,160.4 | 1.25× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,732.1 | 4,579.4 | 1.25× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,064.2 | 4,043.4 | 1.25× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,748.0 | 4,585.3 | 1.25× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,081.6 | 4,050.3 | 1.25× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 9,606.1 | 7,644.0 | 1.26× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,105.9 | 4,057.3 | 1.26× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 196.5 | 155.8 | 1.26× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,114.6 | 4,050.4 | 1.26× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,209.6 | 5,707.3 | 1.26× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,014.6 | 11,088.5 | 1.26× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 92,902.6 | 73,486.0 | 1.26× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,551.0 | 2,806.5 | 1.27× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,227.9 | 5,711.5 | 1.27× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,327.4 | 4,198.9 | 1.27× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,575.8 | 7,534.1 | 1.27× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,550.0 | 2,792.7 | 1.27× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 9,609.8 | 7,553.0 | 1.27× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 583.0 | 458.0 | 1.27× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,575.7 | 7,519.0 | 1.27× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 384.7 | 301.8 | 1.27× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,125.0 | 5,587.1 | 1.28× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 380.5 | 298.3 | 1.28× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 47,055.7 | 36,875.0 | 1.28× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,356.0 | 4,178.9 | 1.28× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 47,139.0 | 36,750.0 | 1.28× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,102.3 | 5,534.1 | 1.28× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,866.0 | 8,449.4 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 173.7 | 135.1 | 1.29× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 94,666.7 | 73,597.3 | 1.29× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,094.7 | 5,515.2 | 1.29× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,915.8 | 8,478.7 | 1.29× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 93,958.3 | 72,903.0 | 1.29× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 94,625.0 | 73,361.0 | 1.29× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 47,458.3 | 36,764.0 | 1.29× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,345.8 | 9,552.3 | 1.29× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,433.8 | 9,613.5 | 1.29× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 47,500.0 | 36,708.4 | 1.29× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 712.6 | 550.2 | 1.30× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 402,733.2 | 309,975.0 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.9 | 417.0 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 542.0 | 417.0 | 1.30× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,685.2 | 115,853.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 416.5 | 1.30× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 403,433.4 | 309,825.0 | 1.30× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 542.0 | 416.1 | 1.30× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,923.7 | 18,361.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 131.7 | 101.0 | 1.30× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,112.0 | 115,740.9 | 1.31× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,958.3 | 18,340.2 | 1.31× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,090.9 | 5,397.7 | 1.31× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,104.8 | 114,978.1 | 1.31× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 365.5 | 277.8 | 1.32× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,460.4 | 114,979.8 | 1.32× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,276.0 | 4,760.5 | 1.32× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,581.3 | 1,197.5 | 1.32× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,421.9 | 7,125.0 | 1.32× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 6,369.8 | 4,786.4 | 1.33× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 733,600.0 | 551,091.8 | 1.33× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,401.0 | 7,057.3 | 1.33× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,352.3 | 4,017.5 | 1.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 6,359.4 | 4,770.9 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,979.2 | 20,947.9 | 1.34× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 28,010.5 | 20,958.3 | 1.34× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 762,513.7 | 568,930.6 | 1.34× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,463.6 | 7,057.4 | 1.34× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,791.7 | 2,073.4 | 1.35× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 23,278.0 | 17,278.0 | 1.35× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 94,486.4 | 70,111.3 | 1.35× faster |
| Arguments: astype copy | 8 × 3, float64 | 109.0 | 80.8 | 1.35× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 94,000.0 | 69,722.3 | 1.35× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 94,013.6 | 69,680.7 | 1.35× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 94,625.0 | 70,125.0 | 1.35× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,045.2 | 2,994.8 | 1.35× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,432.4 | 6,979.1 | 1.35× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,930.5 | 17,694.5 | 1.35× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 768,680.7 | 568,319.3 | 1.35× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,060.8 | 3,001.7 | 1.35× faster |
| arange: integer step | 576 elements | 407.4 | 301.0 | 1.35× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,630.1 | 12,286.4 | 1.35× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 6,432.4 | 4,750.0 | 1.35× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,635.5 | 12,281.2 | 1.35× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,347.4 | 34,930.7 | 1.36× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,640.6 | 12,276.1 | 1.36× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 47,528.0 | 35,041.7 | 1.36× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,921.9 | 2,153.6 | 1.36× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,920.1 | 2,151.9 | 1.36× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,923.6 | 2,152.8 | 1.36× faster |
| Array method: ravel | 3 elements | 97.2 | 71.6 | 1.36× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,937.5 | 17,625.0 | 1.36× faster |
| Array method: ravel | 1,024 elements | 97.2 | 71.5 | 1.36× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,924.5 | 2,152.8 | 1.36× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,656.3 | 12,260.4 | 1.36× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,319.3 | 34,805.3 | 1.36× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,922.7 | 2,149.3 | 1.36× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 47,527.7 | 34,944.7 | 1.36× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,038.2 | 2,968.8 | 1.36× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,921.9 | 2,147.6 | 1.36× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,923.6 | 2,148.4 | 1.36× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 380,625.0 | 279,694.7 | 1.36× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,927.1 | 2,150.2 | 1.36× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 381,000.0 | 279,833.3 | 1.36× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,928.0 | 2,150.2 | 1.36× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,934.0 | 2,154.5 | 1.36× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,931.4 | 2,151.9 | 1.36× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,043.4 | 2,965.3 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 458.0 | 1.36× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,937.5 | 2,150.2 | 1.37× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 188,625.0 | 137,819.3 | 1.37× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 190,888.6 | 139,291.7 | 1.37× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 771,041.6 | 561,805.6 | 1.37× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 381,208.3 | 277,430.6 | 1.37× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 6,135.4 | 4,463.5 | 1.37× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,787.7 | 2,027.8 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.1 | 1.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 6,296.9 | 4,578.1 | 1.38× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 773,555.7 | 561,986.0 | 1.38× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 190,986.0 | 138,722.3 | 1.38× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 191,069.3 | 138,777.7 | 1.38× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,546.3 | 2,575.7 | 1.38× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,889.0 | 138,541.7 | 1.38× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 384,625.0 | 278,916.6 | 1.38× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 384,805.3 | 278,930.7 | 1.38× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,916.7 | 138,347.3 | 1.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,371.2 | 993.0 | 1.38× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 382,527.7 | 276,666.7 | 1.38× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,375.0 | 4,609.4 | 1.38× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,361.5 | 984.0 | 1.38× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 6,119.7 | 4,421.9 | 1.38× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 191,069.3 | 138,028.0 | 1.38× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 110,402.7 | 79,611.4 | 1.39× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 110,430.3 | 79,569.4 | 1.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,359.4 | 4,572.9 | 1.39× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 17,250.0 | 12,388.6 | 1.39× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 17,291.7 | 12,416.7 | 1.39× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,378.8 | 989.1 | 1.39× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 360.4 | 258.3 | 1.40× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 110,458.3 | 79,125.0 | 1.40× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,818.8 | 7,747.2 | 1.40× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 110,347.3 | 79,014.0 | 1.40× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 386,236.0 | 276,319.3 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.1 | 833.1 | 1.40× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 387.0 | 276.1 | 1.40× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,902.8 | 2,069.5 | 1.40× faster |
| zeros | 1,024 elements | 243.2 | 173.4 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,489.8 | 1,061.0 | 1.40× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 298.6 | 212.4 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,918.7 | 2,073.4 | 1.41× faster |
| float64 | scalar 3 | 87.0 | 61.8 | 1.41× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 111,875.0 | 79,416.7 | 1.41× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 111,861.0 | 79,389.0 | 1.41× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 308,175.0 | 218,600.0 | 1.41× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,627.2 | 1,863.3 | 1.41× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,805.5 | 7,661.4 | 1.41× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,600.1 | 1,840.6 | 1.41× faster |
| Output reuse: invert **Below 2.0×** | 99 × 331, int64, column-major input and output | 5,929.3 | 4,194.4 | 1.41× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,928.0 | 4,193.1 | 1.41× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,237.5 | 875.0 | 1.41× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 111,847.0 | 79,069.3 | 1.41× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,344.9 | 5,895.2 | 1.42× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 442,866.8 | 312,558.4 | 1.42× faster |
| float64 | scalar 1,024 | 87.7 | 61.9 | 1.42× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,635.4 | 7,500.0 | 1.42× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 112,000.0 | 78,958.3 | 1.42× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 442,858.2 | 312,116.6 | 1.42× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 443,266.8 | 312,108.4 | 1.42× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 442,475.0 | 311,291.8 | 1.42× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,346.4 | 5,866.2 | 1.42× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 198,111.0 | 139,069.7 | 1.42× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 394,944.3 | 276,902.7 | 1.43× faster |
| Output reuse: multiply **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,399.0 | 5,887.3 | 1.43× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,473.9 | 4,536.4 | 1.43× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 312,933.4 | 218,958.2 | 1.43× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,677.1 | 7,468.8 | 1.43× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 10,982.6 | 7,675.0 | 1.43× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,926.4 | 4,138.6 | 1.43× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,150.0 | 3,595.8 | 1.43× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 20,719.6 | 14,450.7 | 1.43× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,955.7 | 4,148.4 | 1.44× faster |
| Arguments: ravel multi index modes | 8 elements | 629.2 | 438.2 | 1.44× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,974.0 | 4,159.8 | 1.44× faster |
| Output reuse: square **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,945.6 | 4,138.6 | 1.44× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,358.3 | 944.9 | 1.44× faster |
| Arguments: ravel multi index modes | 512 elements | 2,145.8 | 1,491.6 | 1.44× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,938.8 | 4,127.3 | 1.44× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,080.9 | 4,226.0 | 1.44× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,152.7 | 32,722.3 | 1.44× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 20,837.1 | 14,458.4 | 1.44× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 47,264.0 | 32,791.7 | 1.44× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,236.0 | 32,764.0 | 1.44× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,981.3 | 7,616.3 | 1.44× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 298,458.4 | 206,966.6 | 1.44× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 20,935.6 | 14,515.2 | 1.44× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 47,333.3 | 32,805.3 | 1.44× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,522.7 | 104,753.9 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,982.1 | 2,061.5 | 1.45× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,471.7 | 5,852.1 | 1.45× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,401.3 | 1,658.3 | 1.45× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 299.1 | 206.5 | 1.45× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,424.4 | 5,119.2 | 1.45× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,105.4 | 4,895.8 | 1.45× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,562.6 | 5,899.6 | 1.45× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,407.0 | 1,658.3 | 1.45× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 5,994.9 | 4,128.8 | 1.45× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,082.3 | 4,188.8 | 1.45× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,431.7 | 5,117.5 | 1.45× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,407.7 | 1,657.7 | 1.45× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,119.2 | 4,211.7 | 1.45× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 451,183.4 | 310,475.0 | 1.45× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 143,680.7 | 98,861.3 | 1.45× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,409.6 | 1,657.7 | 1.45× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 451,750.0 | 310,608.4 | 1.45× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 144,083.3 | 98,875.0 | 1.46× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 454,266.6 | 311,633.4 | 1.46× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 10,011.4 | 6,867.5 | 1.46× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,784.0 | 104,096.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,992.0 | 2,051.6 | 1.46× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,418.6 | 1,658.3 | 1.46× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 21,170.5 | 14,515.2 | 1.46× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 144,333.3 | 98,889.0 | 1.46× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,562.6 | 5,866.4 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,011.9 | 2,061.5 | 1.46× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,424.4 | 1,659.0 | 1.46× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 455,541.6 | 311,583.4 | 1.46× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,426.3 | 1,657.7 | 1.46× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,958.4 | 6,803.0 | 1.46× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,426.9 | 1,657.7 | 1.46× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,428.2 | 1,658.3 | 1.46× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 785,133.4 | 535,991.6 | 1.46× faster |
| Column-major output: square | 99 × 331, float64, transposed | 6,140.6 | 4,191.9 | 1.46× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,427.6 | 1,656.4 | 1.47× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,434.0 | 1,657.7 | 1.47× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 277.0 | 188.5 | 1.47× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 145,291.7 | 98,889.0 | 1.47× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 4,869.9 | 3,312.5 | 1.47× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,437.2 | 1,657.0 | 1.47× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 328.2 | 223.1 | 1.47× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,713.6 | 3,203.1 | 1.47× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,691.8 | 5,905.9 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,008.0 | 2,043.7 | 1.47× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 6,131.9 | 4,161.6 | 1.47× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,693.7 | 5,896.8 | 1.47× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 852,222.3 | 578,041.7 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,442.3 | 977.6 | 1.48× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,687.8 | 5,880.1 | 1.48× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 787,641.6 | 531,800.0 | 1.48× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,700.6 | 5,873.0 | 1.48× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 8,700.9 | 5,871.7 | 1.48× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,097.1 | 4,113.4 | 1.48× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,703.6 | 5,867.9 | 1.48× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,700.1 | 5,855.1 | 1.49× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 852,847.4 | 573,916.7 | 1.49× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 794,391.6 | 534,558.4 | 1.49× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,512.3 | 1,687.5 | 1.49× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 855,194.3 | 574,291.6 | 1.49× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 6,156.3 | 4,133.0 | 1.49× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 6,157.3 | 4,133.4 | 1.49× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,698.6 | 5,838.5 | 1.49× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,733.4 | 5,856.1 | 1.49× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,786.4 | 3,208.4 | 1.49× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,732.5 | 5,853.0 | 1.49× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 861,361.0 | 576,930.7 | 1.49× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 4,854.1 | 3,250.0 | 1.49× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,751.0 | 5,853.2 | 1.50× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 8,843.4 | 5,915.0 | 1.50× faster |
| Column-major output: add | 99 × 331, int64, transposed | 8,817.8 | 5,895.5 | 1.50× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 6,189.0 | 4,134.1 | 1.50× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,116.9 | 4,084.3 | 1.50× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,681.5 | 5,128.3 | 1.50× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 8,859.5 | 5,909.0 | 1.50× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,667.0 | 1.50× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,695.2 | 5,129.2 | 1.50× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 8,838.7 | 5,887.2 | 1.50× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,849.6 | 5,890.9 | 1.50× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 8,838.4 | 5,882.9 | 1.50× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 285.7 | 190.1 | 1.50× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,079.4 | 2,047.6 | 1.50× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 8,862.6 | 5,889.1 | 1.50× faster |
| Column-major output: add | 99 × 331, float64, transposed | 8,861.8 | 5,884.7 | 1.51× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 797,975.0 | 529,741.6 | 1.51× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 8,838.7 | 5,867.0 | 1.51× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,841.0 | 5,866.7 | 1.51× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 324.7 | 215.2 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,473.1 | 976.3 | 1.51× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 96,000.0 | 63,555.7 | 1.51× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 96,027.7 | 63,569.3 | 1.51× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,448.7 | 959.0 | 1.51× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 95,888.7 | 63,472.0 | 1.51× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 95,958.3 | 63,486.0 | 1.51× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,852.6 | 5,853.2 | 1.51× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,860.9 | 5,838.4 | 1.52× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,420.7 | 4,230.0 | 1.52× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,844.4 | 5,825.6 | 1.52× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,847.6 | 5,827.6 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,637.7 | 1,078.1 | 1.52× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,077.4 | 2,025.8 | 1.52× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 441,600.0 | 290,583.4 | 1.52× faster |
| sqrt | 1,024 elements | 598.7 | 393.7 | 1.52× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,435.7 | 4,229.5 | 1.52× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 332.1 | 218.0 | 1.52× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,781.3 | 7,078.1 | 1.52× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,909.4 | 5,847.3 | 1.52× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,546.1 | 1,670.3 | 1.52× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 48,402.7 | 31,736.0 | 1.53× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,874.0 | 5,817.3 | 1.53× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,851.0 | 5,146.0 | 1.53× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,122.1 | 735.4 | 1.53× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 48,375.0 | 31,694.3 | 1.53× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 48,444.3 | 31,708.3 | 1.53× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,864.4 | 5,146.7 | 1.53× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 48,389.0 | 31,666.7 | 1.53× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 48,402.7 | 31,666.7 | 1.53× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 48,430.7 | 31,680.7 | 1.53× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 48,430.7 | 31,666.7 | 1.53× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 4,158.3 | 2,716.6 | 1.53× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 48,472.3 | 31,653.0 | 1.53× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,452.7 | 4,213.2 | 1.53× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,828.1 | 7,067.6 | 1.53× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 48,708.3 | 31,791.7 | 1.53× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,471.8 | 960.3 | 1.53× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,460.8 | 4,211.9 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,631.3 | 1,062.8 | 1.53× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,861.2 | 16,194.5 | 1.54× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 782,725.0 | 509,525.0 | 1.54× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 10,895.9 | 7,088.6 | 1.54× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 48,805.6 | 31,750.0 | 1.54× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,854.2 | 16,166.7 | 1.54× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,868.0 | 16,173.7 | 1.54× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 48,889.0 | 31,791.7 | 1.54× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 48,778.0 | 31,708.4 | 1.54× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,885.4 | 7,073.0 | 1.54× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,875.0 | 16,159.7 | 1.54× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,977.3 | 6,477.3 | 1.54× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 782,291.6 | 507,608.4 | 1.54× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 55,152.7 | 35,750.0 | 1.54× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 55,222.0 | 35,791.7 | 1.54× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 55,208.3 | 35,777.7 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 3,440.4 | 2,229.5 | 1.54× faster |
| nvarray | 1,024 elements | 244.1 | 158.1 | 1.54× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 55,208.3 | 35,764.0 | 1.54× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 3,443.6 | 2,228.8 | 1.55× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 55,264.0 | 35,763.7 | 1.55× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,604.6 | 1,685.4 | 1.55× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 55,250.0 | 35,736.4 | 1.55× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,532.2 | 1,636.7 | 1.55× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 55,333.3 | 35,763.6 | 1.55× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 10,022.7 | 6,477.3 | 1.55× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 55,305.3 | 35,736.0 | 1.55× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 281.0 | 181.4 | 1.55× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,525.2 | 6,145.2 | 1.55× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,803.1 | 9,541.7 | 1.55× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 3,460.9 | 2,229.5 | 1.55× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,803.0 | 9,534.1 | 1.55× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 3,442.3 | 2,216.7 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,468.6 | 2,233.3 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 68,055.3 | 43,805.3 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,464.8 | 2,230.1 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 3,467.3 | 2,231.4 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,467.9 | 2,231.4 | 1.55× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 3,445.5 | 2,216.0 | 1.55× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,101.2 | 5,853.2 | 1.55× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,111.0 | 43,791.6 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 23,307.3 | 14,984.4 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 68,139.0 | 43,805.6 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,470.5 | 2,230.8 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,138.7 | 43,778.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 68,236.0 | 43,833.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,113.1 | 5,853.1 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 68,250.0 | 43,833.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,166.6 | 43,778.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,105.1 | 5,847.2 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 23,317.7 | 14,968.8 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 68,222.0 | 43,791.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 9,103.1 | 5,843.2 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,208.4 | 43,778.0 | 1.56× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,925.4 | 5,086.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 68,278.0 | 43,819.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 9,103.2 | 5,841.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 68,319.3 | 43,819.3 | 1.56× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,765.1 | 9,465.9 | 1.56× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 575,425.0 | 368,808.2 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 68,305.7 | 43,778.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 9,111.1 | 5,839.3 | 1.56× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 64,722.3 | 41,472.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 68,347.0 | 43,791.7 | 1.56× faster |
| Arguments: empty dtype | 8 × 3, int64 | 192.5 | 123.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,375.0 | 43,805.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 23,349.0 | 14,958.2 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 23,156.2 | 14,828.1 | 1.56× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 53,983.4 | 34,566.8 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 3,462.8 | 2,217.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,305.7 | 43,736.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 23,151.0 | 14,822.9 | 1.56× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 53,975.0 | 34,558.4 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,375.0 | 43,778.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 68,375.0 | 43,777.7 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 23,250.0 | 14,885.5 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 23,380.2 | 14,968.8 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 68,375.0 | 43,763.7 | 1.56× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,784.1 | 9,462.2 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 23,161.4 | 14,822.9 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 23,166.6 | 14,822.9 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 68,250.0 | 43,666.6 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 68,402.7 | 43,763.7 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 23,177.1 | 14,828.1 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 23,421.9 | 14,984.4 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 68,458.3 | 43,791.7 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 23,182.4 | 14,828.1 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 68,402.7 | 43,750.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 68,277.7 | 43,666.6 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,236.0 | 43,639.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,430.7 | 43,750.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,291.7 | 43,639.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 68,277.7 | 43,625.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 68,305.4 | 43,638.7 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 9,198.4 | 5,875.0 | 1.57× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 329.6 | 210.4 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 23,328.1 | 14,890.6 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 23,411.5 | 14,942.8 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 23,307.4 | 14,875.0 | 1.57× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 285.7 | 182.3 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 23,348.9 | 14,890.6 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 23,333.4 | 14,880.3 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 23,323.0 | 14,869.8 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 23,328.1 | 14,869.9 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 23,338.6 | 14,875.0 | 1.57× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 64,930.6 | 41,375.0 | 1.57× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 65,166.7 | 41,500.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 9,226.2 | 5,873.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 9,238.1 | 5,877.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 23,468.7 | 14,921.9 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 9,238.1 | 5,873.0 | 1.57× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 65,097.3 | 41,375.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 23,411.4 | 14,875.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 23,526.0 | 14,942.6 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 9,232.1 | 5,863.1 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 23,406.2 | 14,864.6 | 1.57× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 276.4 | 175.4 | 1.58× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,894.8 | 1,201.9 | 1.58× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,882.3 | 1,193.3 | 1.58× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,516.2 | 961.0 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 23,453.1 | 14,859.4 | 1.58× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,886.2 | 1,195.0 | 1.58× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 2,103.9 | 1,333.0 | 1.58× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,884.9 | 1,194.2 | 1.58× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,886.2 | 1,194.2 | 1.58× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,886.6 | 1,193.7 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 23,468.8 | 14,849.0 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 23,484.4 | 14,854.1 | 1.58× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,888.7 | 1,194.6 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 23,453.1 | 14,833.4 | 1.58× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 199.5 | 126.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 9,271.9 | 5,855.2 | 1.58× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,896.5 | 1,196.7 | 1.58× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 9,283.8 | 5,857.1 | 1.59× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,895.2 | 1,195.0 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,543.0 | 2,233.3 | 1.59× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 219.8 | 138.5 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,311.5 | 5,869.0 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 9,313.5 | 5,869.0 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,544.2 | 2,232.7 | 1.59× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,893.5 | 1,192.4 | 1.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 9,301.6 | 5,857.1 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,317.5 | 5,867.1 | 1.59× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,819.6 | 3,664.4 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 9,311.5 | 5,857.1 | 1.59× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,895.6 | 1,190.3 | 1.59× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 9,331.3 | 5,859.1 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,539.1 | 2,221.8 | 1.59× faster |
| sqrt out **Below 2.0×** | 512 elements | 425.0 | 266.7 | 1.59× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 53,222.3 | 33,388.7 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,560.3 | 2,233.3 | 1.59× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,900.3 | 1,192.0 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,542.3 | 2,220.5 | 1.60× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,079.5 | 5,064.5 | 1.60× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 8,151.5 | 5,106.1 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,545.5 | 2,220.5 | 1.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,329.4 | 5,841.3 | 1.60× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 8,151.5 | 5,102.3 | 1.60× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,864.8 | 3,669.0 | 1.60× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 275.5 | 172.3 | 1.60× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 53,333.3 | 33,347.3 | 1.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 9,341.2 | 5,837.3 | 1.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,341.3 | 5,837.3 | 1.60× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 53,416.7 | 33,375.0 | 1.60× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 233.4 | 145.8 | 1.60× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 320.0 | 199.9 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 9,375.0 | 5,845.2 | 1.60× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 269.7 | 168.1 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 9,383.0 | 5,841.3 | 1.61× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,642.4 | 7,868.4 | 1.61× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 269.4 | 167.6 | 1.61× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 261.9 | 162.9 | 1.61× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 53,611.0 | 33,347.4 | 1.61× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,565.4 | 2,216.7 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 9,412.7 | 5,847.2 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,147.7 | 5,060.6 | 1.61× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,575.0 | 2,219.2 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,420.6 | 5,835.3 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,424.6 | 5,837.3 | 1.61× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,550.6 | 960.2 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,424.6 | 5,831.3 | 1.62× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 316.5 | 195.4 | 1.62× faster |
| iterable | 3 elements | 94.5 | 58.3 | 1.62× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 18,925.0 | 11,683.4 | 1.62× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 18,925.0 | 11,683.2 | 1.62× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,537.8 | 6,503.8 | 1.62× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,537.9 | 6,503.8 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,572.4 | 2,200.6 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,571.8 | 2,200.0 | 1.62× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,621.2 | 13,927.7 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,578.2 | 2,201.9 | 1.63× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,685.6 | 6,560.5 | 1.63× faster |
| maximum | 1,024 elements | 499.2 | 306.4 | 1.63× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 299,158.4 | 183,408.2 | 1.63× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,719.7 | 6,545.5 | 1.64× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 452,100.0 | 275,958.2 | 1.64× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,802.1 | 1,099.0 | 1.64× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,576.2 | 5,835.8 | 1.64× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,042.0 | 1.64× faster |
| iterable | 1,024 elements | 96.0 | 58.3 | 1.65× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 208,058.4 | 126,325.0 | 1.65× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,114.5 | 6,737.5 | 1.65× faster |
| Arguments: repeat counts | 8 × 3, float64 | 557.8 | 338.1 | 1.65× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 208,491.6 | 126,366.8 | 1.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,638.5 | 2,205.1 | 1.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,644.2 | 2,207.0 | 1.65× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,878.7 | 2,348.5 | 1.65× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 531,966.6 | 322,041.6 | 1.65× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,643.6 | 2,205.1 | 1.65× faster |
| minimum | 1,024 elements | 498.8 | 301.7 | 1.65× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,765.2 | 2,276.5 | 1.65× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,493.0 | 11,180.5 | 1.65× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 542,025.0 | 327,316.8 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,655.8 | 2,205.8 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,653.8 | 2,203.8 | 1.66× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,514.0 | 11,166.7 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,653.8 | 2,202.6 | 1.66× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,791.7 | 1,079.7 | 1.66× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 1,755.3 | 1,057.3 | 1.66× faster |
| empty | 1,024 elements | 143.7 | 86.5 | 1.66× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,705.4 | 5,839.6 | 1.66× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,378.0 | 828.4 | 1.66× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 630,430.1 | 378,913.3 | 1.66× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,769.0 | 2,265.2 | 1.66× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 458,700.0 | 275,566.8 | 1.66× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 630,804.5 | 378,730.2 | 1.67× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,374,758.4 | 824,841.6 | 1.67× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 289.5 | 173.5 | 1.67× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,297.7 | 1,975.3 | 1.67× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,806.3 | 1,078.9 | 1.67× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 53,875.0 | 32,152.7 | 1.68× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 54,055.6 | 32,180.6 | 1.68× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,297.9 | 1,959.8 | 1.68× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 630,621.2 | 374,668.9 | 1.68× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 630,038.3 | 373,846.6 | 1.69× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,924.3 | 2,325.8 | 1.69× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 8,484.8 | 5,026.5 | 1.69× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,651.0 | 16,364.6 | 1.69× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,041.7 | 37,305.3 | 1.69× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,607.5 | 1,542.7 | 1.69× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,567.3 | 926.9 | 1.69× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 281.6 | 166.5 | 1.69× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,671.9 | 16,354.1 | 1.69× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 27,645.9 | 16,312.5 | 1.69× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 27,630.2 | 16,302.1 | 1.69× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,605.9 | 1,537.5 | 1.69× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,180.3 | 37,264.0 | 1.70× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 63,264.0 | 37,291.7 | 1.70× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 63,305.6 | 37,278.0 | 1.70× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 275,183.2 | 161,791.6 | 1.70× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 275,200.0 | 161,775.0 | 1.70× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,716.7 | 1,008.3 | 1.70× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 275,691.6 | 161,766.6 | 1.70× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 275,741.8 | 161,750.0 | 1.70× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 288.9 | 169.1 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 854.5 | 500.0 | 1.71× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 854.5 | 500.0 | 1.71× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 554,766.6 | 324,608.2 | 1.71× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,507.1 | 4,387.5 | 1.71× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 499.9 | 292.0 | 1.71× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 294.5 | 171.8 | 1.71× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.1 | 437.5 | 1.71× faster |
| empty | 3 elements | 117.6 | 68.6 | 1.71× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,218.8 | 5,955.6 | 1.72× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 247,033.2 | 143,800.0 | 1.72× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 744,641.6 | 433,350.0 | 1.72× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 288.6 | 167.9 | 1.72× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,516.7 | 4,372.1 | 1.72× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 554,475.0 | 322,350.0 | 1.72× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,791.6 | 5,109.8 | 1.72× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,817.1 | 7,438.5 | 1.72× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,473.3 | 1,434.5 | 1.72× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 747,783.2 | 433,641.6 | 1.72× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,784.6 | 7,410.2 | 1.73× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,453.5 | 3,160.6 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,342.9 | 778.1 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,516.5 | 5,511.7 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 458.0 | 1.73× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 278,816.6 | 161,325.0 | 1.73× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 278,933.4 | 161,325.0 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,516.9 | 5,500.9 | 1.73× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,951.2 | 4,017.5 | 1.73× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,966.0 | 4,017.5 | 1.73× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,757.6 | 5,049.3 | 1.73× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,566.8 | 5,513.5 | 1.74× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,505,533.4 | 867,300.0 | 1.74× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,508,400.0 | 867,833.2 | 1.74× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 12,177.0 | 7,005.1 | 1.74× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,458.3 | 10,618.0 | 1.74× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 12,182.4 | 7,005.1 | 1.74× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,119.8 | 6,968.8 | 1.74× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,554.1 | 5,492.5 | 1.74× faster |
| Array method: copy | 1,024 elements | 334.3 | 192.2 | 1.74× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,708.1 | 15,927.7 | 1.74× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 996.4 | 572.7 | 1.74× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,493.0 | 10,604.2 | 1.74× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,295.5 | 5,901.5 | 1.74× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,151.1 | 6,963.5 | 1.74× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,291.7 | 5,890.2 | 1.75× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,708.8 | 112,715.2 | 1.75× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 283,108.4 | 161,350.0 | 1.75× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,829.2 | 112,696.6 | 1.76× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,582.7 | 4,888.3 | 1.76× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 272,141.8 | 154,933.4 | 1.76× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 283,416.8 | 161,316.8 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,635.4 | 112,472.5 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 197,696.8 | 112,423.9 | 1.76× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 293.0 | 165.9 | 1.77× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,538.1 | 3,134.2 | 1.77× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 10,428.0 | 5,901.5 | 1.77× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,740.2 | 4,939.0 | 1.77× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 10,424.3 | 5,878.8 | 1.77× faster |
| Arguments: empty dtype | 512 × 3, int64 | 229.2 | 129.2 | 1.77× faster |
| frombuffer.writable | 3 elements | 148.1 | 83.4 | 1.78× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 441,050.0 | 247,516.6 | 1.78× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,718.8 | 4,892.7 | 1.78× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 63,944.3 | 35,833.3 | 1.78× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 63,944.3 | 35,819.4 | 1.79× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.9 | 583.5 | 1.79× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 391.5 | 219.2 | 1.79× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 64,014.0 | 35,777.6 | 1.79× faster |
| Array method: flatten | 1,024 elements | 348.5 | 194.6 | 1.79× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 64,111.3 | 35,791.7 | 1.79× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,697.0 | 947.0 | 1.79× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,295.4 | 1,837.9 | 1.79× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,123.5 | 2,856.7 | 1.79× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 529.3 | 295.0 | 1.79× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,136.7 | 2,861.1 | 1.80× faster |
| concatenate | 1,024 elements | 688.6 | 383.2 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.1 | 417.0 | 1.80× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 891,791.6 | 494,575.0 | 1.80× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 576 × 3 | 5,182.8 | 2,872.1 | 1.80× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,724.8 | 7,050.0 | 1.80× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 576 × 3 | 5,184.9 | 2,867.7 | 1.81× faster |
| nvarray | 3 elements | 124.2 | 68.7 | 1.81× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 792.1 | 437.5 | 1.81× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 483.4 | 266.6 | 1.81× faster |
| frombuffer.writable | 1,024 elements | 151.6 | 83.5 | 1.81× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,353,366.6 | 745,975.0 | 1.81× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 392.1 | 216.0 | 1.81× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 | 5,103.8 | 2,809.2 | 1.82× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 | 5,108.9 | 2,811.4 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,167.1 | 1.82× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,293.2 | 1,807.5 | 1.82× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,128.8 | 5,007.5 | 1.82× faster |
| bitwise or | 1,024 elements | 450.5 | 246.7 | 1.83× faster |
| sin out **Below 2.0×** | 8 elements | 266.6 | 145.9 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,207.9 | 1,208.0 | 1.83× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,038.5 | 1,115.1 | 1.83× faster |
| bitwise xor | 1,024 elements | 451.6 | 246.8 | 1.83× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 294.2 | 160.3 | 1.83× faster |
| bitwise and | 1,024 elements | 452.2 | 246.4 | 1.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 25,735.8 | 14,012.7 | 1.84× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 290.3 | 158.0 | 1.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 25,753.7 | 14,017.5 | 1.84× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 1,670.5 | 909.1 | 1.84× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 461.7 | 251.1 | 1.84× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,502.1 | 1,360.8 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 292.3 | 159.0 | 1.84× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,170.5 | 4,984.8 | 1.84× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,508.3 | 1,362.7 | 1.84× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 30,281.2 | 16,447.9 | 1.84× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 288.7 | 156.8 | 1.84× faster |
| zeros | 3 elements | 126.7 | 68.8 | 1.84× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,774.0 | 3,130.8 | 1.84× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,484.8 | 2,970.4 | 1.85× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,488.3 | 2,968.5 | 1.85× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.4 | 157.2 | 1.85× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 384.5 | 207.4 | 1.85× faster |
| arange: bool | 1 elements | 192.8 | 103.9 | 1.86× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,555.7 | 22,347.4 | 1.86× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 41,611.3 | 22,375.0 | 1.86× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,597.3 | 22,361.4 | 1.86× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 9,352.3 | 5,026.5 | 1.86× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 7,250.0 | 3,895.8 | 1.86× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 41,666.7 | 22,375.0 | 1.86× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 290.4 | 155.5 | 1.87× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 405.7 | 216.1 | 1.88× faster |
| arange: integer step float dtype | 576 elements | 484.4 | 257.5 | 1.88× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 140,825.0 | 74,775.0 | 1.88× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 141,050.0 | 74,775.0 | 1.89× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,013.5 | 4,776.4 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,015.5 | 4,776.2 | 1.89× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 61,051.6 | 32,299.6 | 1.89× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 387.9 | 205.0 | 1.89× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 591.7 | 312.5 | 1.89× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,348.2 | 1,240.0 | 1.89× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,777.7 | 5,160.2 | 1.89× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 749.9 | 395.5 | 1.90× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 392.7 | 207.0 | 1.90× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 387.3 | 204.0 | 1.90× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 823.0 | 433.4 | 1.90× faster |
| arange: bool | 2 elements | 198.1 | 104.3 | 1.90× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| Arguments: full array fill | 8 × 3, float64 | 479.7 | 251.9 | 1.90× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 380.7 | 199.4 | 1.91× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 277.3 | 145.0 | 1.91× faster |
| add | 1,024 elements | 458.5 | 239.7 | 1.91× faster |
| arcsinh | 3 elements | 258.0 | 134.5 | 1.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 465.8 | 242.1 | 1.92× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 465.7 | 241.8 | 1.93× faster |
| operator.xor | 1,024 elements | 467.0 | 242.4 | 1.93× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 633.2 | 327.4 | 1.93× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 99,232.2 | 51,297.9 | 1.93× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 400,766.8 | 206,958.4 | 1.94× faster |
| right shift | 1,024 elements | 493.0 | 254.6 | 1.94× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 574,533.4 | 296,633.2 | 1.94× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 400,983.2 | 206,966.6 | 1.94× faster |
| divide | 1,024 elements | 489.0 | 252.3 | 1.94× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,047.3 | 5,176.7 | 1.94× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,818.8 | 7,112.7 | 1.94× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,822.3 | 7,112.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,187.6 | 1,124.9 | 1.94× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,722.5 | 1,399.7 | 1.95× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,089.2 | 5,185.8 | 1.95× faster |
| size | 1,024 elements | 145.6 | 74.8 | 1.95× faster |
| size | 3 elements | 145.9 | 74.9 | 1.95× faster |
| true divide | 1,024 elements | 491.6 | 252.3 | 1.95× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 743.5 | 381.3 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.3 | 430.1 | 1.96× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 406.9 | 207.5 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,104.5 | 1.96× faster |
| subtract | 1,024 elements | 462.0 | 235.1 | 1.96× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 108,472.0 | 55,083.3 | 1.97× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 108,694.3 | 55,125.0 | 1.97× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 108,500.0 | 54,986.3 | 1.97× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,710.2 | 12,011.0 | 1.97× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 108,666.6 | 55,041.7 | 1.97× faster |
| left shift | 1,024 elements | 464.0 | 234.7 | 1.98× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 768.8 | 387.9 | 1.98× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 769.0 | 387.8 | 1.98× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,506.3 | 2,776.5 | 1.98× faster |
| arcsin | 3 elements | 246.5 | 124.1 | 1.99× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,625.0 | 4,843.7 | 1.99× faster |
| ndim | 3 elements | 120.3 | 60.5 | 1.99× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 823.9 | 413.8 | 1.99× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,288.3 | 2,153.5 | 1.99× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,294.6 | 2,153.3 | 1.99× faster |
| ndim | 1,024 elements | 120.5 | 60.4 | 1.99× faster |
| operator.right shift | 1,024 elements | 505.0 | 252.9 | 2.00× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,776.0 | 1,390.3 | 2.00× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,725.6 | 1,364.7 | 2.00× faster |
| sqrt out **Below 2.0×** | 8 elements | 245.8 | 122.9 | 2.00× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 318.4 | 159.3 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 749.9 | 375.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 265.1 | 132.3 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 731.9 | 365.2 | 2.00× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,750.0 | 4,859.4 | 2.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,724.1 | 1,357.6 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,725.3 | 1,357.7 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,724.9 | 1,357.1 | 2.01× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 316.5 | 157.6 | 2.01× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,725.4 | 1,356.9 | 2.01× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,317.9 | 8,123.8 | 2.01× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,744.7 | 4,848.9 | 2.01× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,640.6 | 4,786.5 | 2.01× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,612.6 | 1,295.3 | 2.02× faster |
| Output reuse: sign | 512 × 3, float64 | 989.3 | 489.7 | 2.02× faster |
| integer negative | 1,024 elements, int64 | 401.7 | 198.6 | 2.02× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,861.0 | 27,097.3 | 2.02× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,763.7 | 27,041.7 | 2.03× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 322.7 | 159.2 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,433.3 | 2,183.3 | 2.03× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 311,975.0 | 153,608.2 | 2.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 850.3 | 418.4 | 2.03× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 362.2 | 178.2 | 2.03× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,503.6 | 2,708.1 | 2.03× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 5,208.5 | 2,562.5 | 2.03× faster |
| integer abs | 1,024 elements, int64 | 408.1 | 200.7 | 2.03× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,566.4 | 769.6 | 2.04× faster |
| Arguments: empty like shape | 8 × 3, float64 | 267.2 | 131.3 | 2.04× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,888.7 | 26,930.7 | 2.04× faster |
| expm1 | 3 elements | 244.2 | 119.8 | 2.04× faster |
| log1p | 3 elements | 247.3 | 121.1 | 2.04× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 313,358.4 | 153,475.0 | 2.04× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 735.4 | 360.0 | 2.04× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 319.4 | 156.4 | 2.04× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,515.1 | 9,541.6 | 2.05× faster |
| arctan2 | 3 elements | 267.0 | 130.6 | 2.05× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,636.0 | 1,288.0 | 2.05× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,954.5 | 4,375.0 | 2.05× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,332.3 | 1,139.0 | 2.05× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 130,028.0 | 63,472.0 | 2.05× faster |
| divmod | 1,024 elements | 5,209.4 | 2,540.9 | 2.05× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,437.3 | 1,188.4 | 2.05× faster |
| arctan | 3 elements | 247.6 | 120.7 | 2.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,778.0 | 26,708.4 | 2.05× faster |
| operator.left shift | 1,024 elements | 477.7 | 232.9 | 2.05× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 130,347.0 | 63,514.0 | 2.05× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 9,064.5 | 4,416.6 | 2.05× faster |
| log2 | 3 elements | 244.4 | 119.1 | 2.05× faster |
| frombuffer | 3 elements | 166.1 | 80.9 | 2.05× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 854.0 | 416.0 | 2.05× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,556.4 | 2,706.1 | 2.05× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 283,275.0 | 137,900.0 | 2.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 755.7 | 367.2 | 2.06× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 313,133.4 | 152,133.4 | 2.06× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,388.8 | 1,160.0 | 2.06× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,511.4 | 9,473.5 | 2.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,612.1 | 782.7 | 2.06× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,920.5 | 4,329.5 | 2.06× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 319.5 | 155.0 | 2.06× faster |
| frombuffer | 1,024 elements | 165.4 | 80.2 | 2.06× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 10,500.0 | 5,088.5 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 293.6 | 142.1 | 2.07× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 239.7 | 115.8 | 2.07× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 365.3 | 176.5 | 2.07× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 321.2 | 155.0 | 2.07× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 314,100.0 | 151,550.0 | 2.07× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 320.8 | 154.8 | 2.07× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 285.0 | 137.5 | 2.07× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,082.6 | 1,486.9 | 2.07× faster |
| Array method: flatten | 3 elements | 175.1 | 84.4 | 2.07× faster |
| nanmax | 1,024 elements, finite/NaN | 1,634.9 | 787.9 | 2.07× faster |
| Array method: copy | 3 elements | 170.4 | 82.1 | 2.08× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,832.2 | 882.8 | 2.08× faster |
| nanmin | 1,024 elements, finite/NaN | 1,640.1 | 790.2 | 2.08× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 287.8 | 138.6 | 2.08× faster |
| Output reuse: multiply | 512 × 3, float64 | 550.8 | 265.2 | 2.08× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,562.3 | 24,810.4 | 2.08× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 316.8 | 152.2 | 2.08× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 9,087.1 | 4,363.6 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 866.9 | 416.2 | 2.08× faster |
| integer absolute | 1,024 elements, int64 | 403.3 | 193.6 | 2.08× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,829.7 | 876.8 | 2.09× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 106,930.7 | 51,236.0 | 2.09× faster |
| Output reuse: add | 15 × 9, float64, column-major input and output | 326.9 | 156.6 | 2.09× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 318.1 | 152.3 | 2.09× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,593.4 | 762.7 | 2.09× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 458.0 | 2.09× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 490.0 | 234.3 | 2.09× faster |
| multiply | 1,024 elements | 454.9 | 217.4 | 2.09× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 319.0 | 152.4 | 2.09× faster |
| sinh | 3 elements | 245.5 | 117.3 | 2.09× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 106,930.3 | 51,055.6 | 2.09× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,367.7 | 1,129.1 | 2.10× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 875.1 | 417.0 | 2.10× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,804.0 | 24,673.3 | 2.10× faster |
| log | 3 elements | 244.6 | 116.2 | 2.10× faster |
| Arguments: full dtype | 512 × 3, int64 | 841.6 | 400.0 | 2.10× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 322.8 | 153.3 | 2.11× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 192,116.6 | 91,200.0 | 2.11× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,911.0 | 6,126.9 | 2.11× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,667.1 | 790.9 | 2.11× faster |
| log10 | 3 elements | 245.5 | 116.5 | 2.11× faster |
| bitwise invert | 1,024 elements | 403.9 | 191.5 | 2.11× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 573.6 | 271.8 | 2.11× faster |
| integer add | 1,024 elements, int64 | 450.3 | 213.3 | 2.11× faster |
| reshape | 1,024 elements | 411.2 | 194.6 | 2.11× faster |
| arange | 1,024 elements | 425.2 | 201.0 | 2.12× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 47,236.0 | 22,319.3 | 2.12× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 353.4 | 167.0 | 2.12× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 94,000.0 | 44,388.7 | 2.12× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,208.3 | 22,250.0 | 2.12× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,376.1 | 1,119.9 | 2.12× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 192,775.0 | 90,841.8 | 2.12× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 899.9 | 424.0 | 2.12× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 720.0 | 339.2 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 333.5 | 2.12× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 192,141.8 | 90,491.8 | 2.12× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 192,508.4 | 90,641.8 | 2.12× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 94,125.0 | 44,291.7 | 2.13× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,671.8 | 70,897.9 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.0 | 4,624.9 | 2.13× faster |
| invert | 1,024 elements | 405.4 | 190.6 | 2.13× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 9,040.6 | 4,249.6 | 2.13× faster |
| integer positive | 1,024 elements, int64 | 401.2 | 188.6 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 310.5 | 145.9 | 2.13× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 3,751.6 | 1,761.9 | 2.13× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 329.5 | 154.7 | 2.13× faster |
| exp | 3 elements | 243.7 | 114.4 | 2.13× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,236.0 | 53,583.3 | 2.13× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 331.4 | 155.4 | 2.13× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 114,138.7 | 53,472.3 | 2.13× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 50,708.3 | 23,750.0 | 2.14× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,607.5 | 1,220.8 | 2.14× faster |
| Arguments: bincount minlength | 8 elements | 310.2 | 145.2 | 2.14× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 583.7 | 273.1 | 2.14× faster |
| Output reuse: add | 512 × 3, float64 | 552.5 | 258.4 | 2.14× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 292.0 | 2.14× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 320,600.1 | 149,695.1 | 2.14× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,109.4 | 1,918.6 | 2.14× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 50,903.0 | 23,708.3 | 2.15× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,590.7 | 70,135.3 | 2.15× faster |
| trunc | 1,024 elements | 417.7 | 194.5 | 2.15× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,605.3 | 1,212.7 | 2.15× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,128.8 | 1,921.4 | 2.15× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,026.7 | 70,277.9 | 2.15× faster |
| integer subtract | 1,024 elements, int64 | 449.8 | 209.2 | 2.15× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 50,889.0 | 23,666.7 | 2.15× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 50,875.0 | 23,653.0 | 2.15× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,165.7 | 1,936.5 | 2.15× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 96,666.7 | 44,930.6 | 2.15× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,763.7 | 44,972.3 | 2.15× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 16,659.1 | 7,742.4 | 2.15× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 96,694.3 | 44,930.6 | 2.15× faster |
| negative | 1,024 elements | 414.5 | 192.5 | 2.15× faster |
| integer operator.power | 3 elements, int64 | 264.4 | 122.8 | 2.15× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 16,678.0 | 7,742.5 | 2.15× faster |
| Output reuse: subtract | 512 × 3, float64 | 550.0 | 255.2 | 2.16× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,503.3 | 1,161.5 | 2.16× faster |
| bitwise not | 1,024 elements | 412.5 | 191.4 | 2.16× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,471.1 | 1,145.8 | 2.16× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,680.4 | 44,819.4 | 2.16× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 16,678.0 | 7,731.1 | 2.16× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,591.0 | 1,664.6 | 2.16× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 352.4 | 163.3 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 688.0 | 318.8 | 2.16× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,229.2 | 1,033.0 | 2.16× faster |
| Output reuse: degrees | 8 × 3, float64 | 224.4 | 104.0 | 2.16× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,316.0 | 1,072.9 | 2.16× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,791.4 | 11,014.6 | 2.16× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,791.7 | 21,652.7 | 2.16× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 9,116.5 | 4,218.3 | 2.16× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 15,132.6 | 7,000.0 | 2.16× faster |
| Output reuse: multiply | 15 × 9, float64, column-major input and output | 324.2 | 149.9 | 2.16× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,237.9 | 1,034.7 | 2.16× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,243.0 | 1,036.5 | 2.16× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,310.8 | 1,067.7 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 152.1 | 2.16× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,178.0 | 7,011.4 | 2.16× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,777.7 | 21,597.0 | 2.17× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 16,738.6 | 7,727.3 | 2.17× faster |
| Output reuse: subtract | 15 × 9, float64, column-major input and output | 324.2 | 149.6 | 2.17× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 323.4 | 149.2 | 2.17× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 763,152.6 | 351,833.3 | 2.17× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,847.0 | 21,597.3 | 2.17× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,361.9 | 1,088.9 | 2.17× faster |
| floor | 1,024 elements | 410.4 | 189.1 | 2.17× faster |
| Array method: astype | 3 elements | 211.7 | 97.5 | 2.17× faster |
| Output reuse: floor divide | 8 × 3, float64 | 476.5 | 219.4 | 2.17× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 328.4 | 151.1 | 2.17× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 15,079.5 | 6,939.5 | 2.17× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 47,028.0 | 21,638.7 | 2.17× faster |
| concatenate | 3 elements | 386.3 | 177.7 | 2.17× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,960.8 | 69,449.1 | 2.17× faster |
| square | 1,024 elements | 424.6 | 195.3 | 2.17× faster |
| empty like | 3 elements | 186.5 | 85.7 | 2.18× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,329.9 | 1,071.2 | 2.18× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.7 | 363.8 | 2.18× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,417.1 | 7,082.5 | 2.18× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,241.3 | 1,029.5 | 2.18× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,132.5 | 6,950.7 | 2.18× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 324.1 | 148.6 | 2.18× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 359.8 | 165.0 | 2.18× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 191,153.0 | 87,639.0 | 2.18× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 381,514.0 | 174,847.0 | 2.18× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 770,319.3 | 352,972.3 | 2.18× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 381,611.0 | 174,833.3 | 2.18× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 356.4 | 163.0 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,334.0 | 2.19× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,825.1 | 45,185.4 | 2.19× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,321.2 | 1,060.8 | 2.19× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,537.5 | 1,616.6 | 2.19× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,784.3 | 68,864.4 | 2.19× faster |
| Array protocol: unpickle | 3 int64 elements | 1,928.6 | 880.7 | 2.19× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,461.4 | 1,123.7 | 2.19× faster |
| Column-major output: add | 15 × 9, float64, transposed | 358.2 | 163.5 | 2.19× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 729.5 | 332.9 | 2.19× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 191,111.0 | 87,208.3 | 2.19× faster |
| absolute | 1,024 elements | 412.9 | 188.4 | 2.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 351.2 | 160.2 | 2.19× faster |
| Column-major output: add | 15 × 9, int64, transposed | 357.8 | 163.1 | 2.19× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 355.9 | 162.1 | 2.20× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 280.6 | 127.7 | 2.20× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 917.0 | 417.0 | 2.20× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,184.5 | 1,900.6 | 2.20× faster |
| Output reuse: sin | 8 × 3, float64 | 265.1 | 120.3 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 316.8 | 143.7 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 506.9 | 230.0 | 2.20× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 114,236.0 | 51,833.3 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 205.1 | 93.0 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 702.8 | 318.7 | 2.21× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 331.7 | 150.3 | 2.21× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 684.7 | 310.2 | 2.21× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 358.3 | 162.3 | 2.21× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,606.1 | 1,180.0 | 2.21× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,128.6 | 1,868.5 | 2.21× faster |
| Arguments: interp boundaries | 512 elements | 1,860.4 | 841.6 | 2.21× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 357.6 | 161.8 | 2.21× faster |
| Arguments: tile reps | 512 × 3, float64 | 13,891.6 | 6,283.3 | 2.21× faster |
| isinf | 1,024 elements | 386.3 | 174.6 | 2.21× faster |
| integer operator.positive | 1,024 elements, int64 | 415.3 | 187.6 | 2.21× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,457.1 | 2,465.6 | 2.21× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 361.1 | 163.1 | 2.21× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,914.0 | 1,316.0 | 2.21× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,176.5 | 68,275.2 | 2.21× faster |
| Arguments: unravel index order | 8 coordinates, F order | 639.7 | 288.8 | 2.22× faster |
| rint | 1,024 elements | 411.6 | 185.6 | 2.22× faster |
| integer operator.absolute | 1,024 elements, int64 | 418.8 | 188.9 | 2.22× faster |
| abs | 1,024 elements | 420.7 | 189.7 | 2.22× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,069.4 | 51,402.7 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 688.1 | 310.1 | 2.22× faster |
| Output reuse: sum | 512 × 3, float64 | 4,230.4 | 1,904.6 | 2.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 97,903.0 | 44,055.7 | 2.22× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 252,800.2 | 113,736.1 | 2.22× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 359.5 | 161.7 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 798.8 | 359.2 | 2.22× faster |
| integer operator.negative | 1,024 elements, int64 | 418.8 | 188.3 | 2.22× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 361.0 | 162.3 | 2.22× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,852.0 | 1,731.4 | 2.22× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 252,734.1 | 113,545.7 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,833.5 | 4,416.5 | 2.23× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,463.1 | 1,106.1 | 2.23× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,125.0 | 954.2 | 2.23× faster |
| integer less equal | 1,024 elements, int64 | 429.9 | 193.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,083.8 | 1,384.1 | 2.23× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 360.0 | 161.6 | 2.23× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 346.8 | 155.6 | 2.23× faster |
| integer multiply | 1,024 elements, int64 | 741.6 | 332.8 | 2.23× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 97,847.3 | 43,889.0 | 2.23× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 584.3 | 262.0 | 2.23× faster |
| isnan | 1,024 elements | 390.0 | 174.9 | 2.23× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,129.2 | 954.2 | 2.23× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 361.0 | 161.8 | 2.23× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,505.6 | 6,947.1 | 2.23× faster |
| random.rand | 1,024 elements | 3,772.3 | 1,689.5 | 2.23× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,139.0 | 21,111.0 | 2.23× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 828,441.8 | 370,733.4 | 2.23× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 98,000.0 | 43,847.3 | 2.24× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 694.8 | 310.7 | 2.24× faster |
| integer operator.subtract | 1,024 elements, int64 | 461.3 | 206.1 | 2.24× faster |
| integer equal | 1,024 elements, int64 | 430.2 | 192.1 | 2.24× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 359.5 | 160.5 | 2.24× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 94,000.0 | 41,972.3 | 2.24× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 379.0 | 169.2 | 2.24× faster |
| Column-major output: add | 16 × 8, int64, transposed | 361.6 | 161.4 | 2.24× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 94,013.7 | 41,930.7 | 2.24× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 360.4 | 160.7 | 2.24× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 98,000.0 | 43,694.7 | 2.24× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 16,537.8 | 7,371.3 | 2.24× faster |
| fmax | 1,024 elements | 515.4 | 229.7 | 2.24× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,037.3 | 1,798.9 | 2.24× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 16,541.6 | 7,367.4 | 2.25× faster |
| tan | 3 elements | 236.1 | 105.1 | 2.25× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 360.4 | 160.4 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 678.9 | 302.1 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,459.0 | 4,208.5 | 2.25× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 357.3 | 159.0 | 2.25× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,757.0 | 1,671.4 | 2.25× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 364.2 | 162.0 | 2.25× faster |
| integer greater equal | 1,024 elements, int64 | 435.6 | 193.7 | 2.25× faster |
| integer minimum | 1,024 elements, int64 | 509.0 | 226.3 | 2.25× faster |
| integer maximum | 1,024 elements, int64 | 509.0 | 226.3 | 2.25× faster |
| where(condition): 1d | 8 elements | 262.5 | 116.7 | 2.25× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,922.5 | 1,299.0 | 2.25× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 47,347.3 | 21,041.7 | 2.25× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 708.3 | 314.8 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,333.1 | 2.25× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,024.8 | 1,788.3 | 2.25× faster |
| integer operator.add | 1,024 elements, int64 | 465.9 | 207.0 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,995.3 | 886.1 | 2.25× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,437.9 | 4,187.5 | 2.25× faster |
| Column-major output: add | 16 × 8, float64, transposed | 366.3 | 162.5 | 2.25× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,038.3 | 1,790.7 | 2.26× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 359.4 | 159.3 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 4,209.0 | 2.26× faster |
| arange: float stop | 576 elements | 485.5 | 215.0 | 2.26× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,042.5 | 1,789.4 | 2.26× faster |
| ceil | 1,024 elements | 411.6 | 182.1 | 2.26× faster |
| fmin | 1,024 elements | 516.6 | 228.5 | 2.26× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 733.2 | 324.2 | 2.26× faster |
| unravel index | 3 elements | 471.8 | 208.4 | 2.26× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 325.4 | 143.7 | 2.26× faster |
| arccos | 3 elements | 236.6 | 104.5 | 2.26× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 391.3 | 172.8 | 2.26× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 376.2 | 166.0 | 2.27× faster |
| integer greater | 1,024 elements, int64 | 435.5 | 192.1 | 2.27× faster |
| integer less | 1,024 elements, int64 | 435.3 | 192.0 | 2.27× faster |
| sin | 3 elements | 235.4 | 103.8 | 2.27× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 365.6 | 161.3 | 2.27× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,296.6 | 6,304.3 | 2.27× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 369.3 | 162.8 | 2.27× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,167.4 | 1,836.8 | 2.27× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 359.1 | 158.2 | 2.27× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 359.0 | 157.9 | 2.27× faster |
| cos | 3 elements | 236.2 | 103.9 | 2.27× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 405.8 | 178.4 | 2.27× faster |
| Column-major output: square | 15 × 9, float64, transposed | 332.0 | 145.9 | 2.27× faster |
| Output reuse: radians | 8 × 3, float64 | 224.1 | 98.4 | 2.28× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 358.2 | 157.3 | 2.28× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,072.9 | 1,788.2 | 2.28× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 368.0 | 161.4 | 2.28× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 329.1 | 144.3 | 2.28× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 191.7 | 2.28× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 344.9 | 151.0 | 2.28× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,545.9 | 124,095.7 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 731.0 | 319.7 | 2.29× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 726.6 | 317.7 | 2.29× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,492.9 | 123,931.6 | 2.29× faster |
| Arguments: empty like shape | 512 × 3, float64 | 314.5 | 137.5 | 2.29× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 150,743.4 | 65,887.4 | 2.29× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 359.8 | 157.2 | 2.29× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 381,152.7 | 166,486.0 | 2.29× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,782.2 | 65,852.0 | 2.29× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 250,469.6 | 109,373.5 | 2.29× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 250,102.3 | 109,172.3 | 2.29× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 973,033.2 | 424,608.4 | 2.29× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 367.2 | 160.2 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 689.6 | 300.8 | 2.29× faster |
| Output reuse: remainder | 8 × 3, float64 | 476.6 | 207.8 | 2.29× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,796.7 | 1,655.5 | 2.29× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,526.1 | 4,588.5 | 2.29× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 370.1 | 161.3 | 2.30× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,797.8 | 1,654.6 | 2.30× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 11,656.2 | 5,078.1 | 2.30× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 386.9 | 168.5 | 2.30× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 368.0 | 160.3 | 2.30× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 619.3 | 269.7 | 2.30× faster |
| integer not equal | 1,024 elements, int64 | 441.3 | 192.1 | 2.30× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 11,500.0 | 5,005.3 | 2.30× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 369.2 | 160.6 | 2.30× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,953,233.2 | 849,450.0 | 2.30× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,074.6 | 1,770.8 | 2.30× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 771,875.0 | 335,403.0 | 2.30× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,572.9 | 4,593.7 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 978.8 | 425.0 | 2.30× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 191,055.7 | 82,930.7 | 2.30× faster |
| atleast 1d | 1,024 elements | 162.3 | 70.4 | 2.30× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,585.5 | 2,856.7 | 2.31× faster |
| atleast 1d | 3 elements | 162.6 | 70.5 | 2.31× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 11,526.0 | 4,994.9 | 2.31× faster |
| integer operator.multiply | 1,024 elements, int64 | 758.3 | 328.4 | 2.31× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,721.9 | 104,244.7 | 2.31× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 191,153.0 | 82,777.7 | 2.31× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 366.4 | 158.6 | 2.31× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 230,838.0 | 99,934.9 | 2.31× faster |
| shape | 3 elements | 137.4 | 59.5 | 2.31× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 106,430.7 | 46,055.3 | 2.31× faster |
| Column-major output: less | 15 × 9, float64, transposed | 369.1 | 159.7 | 2.31× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 106,250.0 | 45,972.3 | 2.31× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 773,319.7 | 334,569.3 | 2.31× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 367.7 | 159.1 | 2.31× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,654.5 | 2,012.9 | 2.31× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 548.3 | 237.1 | 2.31× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 332.3 | 143.6 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 532.1 | 230.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 692.9 | 299.5 | 2.31× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,176.9 | 40,702.1 | 2.31× faster |
| integer floor divide | 1,024 elements, int64 | 1,591.2 | 687.5 | 2.31× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,998.0 | 2,159.2 | 2.31× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 366.8 | 158.4 | 2.31× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,723.6 | 1,176.5 | 2.32× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,285.7 | 555.2 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,250.1 | 2.32× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 613.8 | 265.0 | 2.32× faster |
| Output reuse: signbit | 512 × 3, float64 | 325.8 | 140.6 | 2.32× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,638.9 | 2,001.7 | 2.32× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 732.3 | 315.9 | 2.32× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,097.8 | 65,181.6 | 2.32× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,346.8 | 103,657.3 | 2.32× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 240,360.5 | 103,658.8 | 2.32× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 366.8 | 158.1 | 2.32× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,151.7 | 40,581.2 | 2.32× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,261.9 | 1,835.8 | 2.32× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,113.9 | 104,274.8 | 2.32× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,192.7 | 65,106.6 | 2.32× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 615.4 | 265.0 | 2.32× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,229.6 | 2,682.3 | 2.32× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 106,361.0 | 45,791.7 | 2.32× faster |
| shape | 1,024 elements | 137.9 | 59.4 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,291.0 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 417.1 | 179.3 | 2.33× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 15,409.1 | 6,621.2 | 2.33× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,923.0 | 222,032.4 | 2.33× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,894.6 | 1,672.7 | 2.33× faster |
| Column-major output: less | 16 × 8, float64, transposed | 367.7 | 157.9 | 2.33× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,093.9 | 40,399.8 | 2.33× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 333.9 | 143.3 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 124.9 | 2.33× faster |
| Arguments: array dtype | 512 × 3, int64 | 81,252.0 | 34,870.8 | 2.33× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,114.6 | 16,354.2 | 2.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 106,458.4 | 45,653.0 | 2.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,022.9 | 438.6 | 2.33× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 233,174.3 | 99,973.5 | 2.33× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,689.4 | 3,723.5 | 2.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 16,185.6 | 6,935.6 | 2.33× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 16,159.1 | 6,924.2 | 2.33× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,894.8 | 1,668.9 | 2.33× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,491.3 | 2,780.8 | 2.33× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,261.4 | 6,537.9 | 2.33× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,076.6 | 40,296.5 | 2.33× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,073.0 | 16,307.3 | 2.33× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,784.1 | 3,761.4 | 2.34× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 8,784.1 | 3,761.4 | 2.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 369.9 | 158.3 | 2.34× faster |
| Output reuse: isinf | 512 × 3, float64 | 370.7 | 158.6 | 2.34× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,687.5 | 4,572.9 | 2.34× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,614.6 | 4,541.6 | 2.34× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 328.4 | 140.5 | 2.34× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 243,739.0 | 104,263.4 | 2.34× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 330.1 | 141.1 | 2.34× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,568.7 | 2,808.5 | 2.34× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,603.0 | 4,960.9 | 2.34× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,752.5 | 1,604.2 | 2.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 16,261.4 | 6,950.7 | 2.34× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 15,272.7 | 6,526.5 | 2.34× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 368.9 | 157.6 | 2.34× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,510.4 | 2,781.0 | 2.34× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 370.3 | 158.1 | 2.34× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,632.0 | 1,977.4 | 2.34× faster |
| Column-major output: square | 16 × 8, float64, transposed | 334.8 | 142.7 | 2.35× faster |
| Arguments: eye dtype | 512 × 3, int64 | 889.6 | 379.2 | 2.35× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 8,712.1 | 3,712.2 | 2.35× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,450.3 | 617.7 | 2.35× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 395.0 | 168.2 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 780.4 | 332.4 | 2.35× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 243,379.8 | 103,629.5 | 2.35× faster |
| isfinite | 1,024 elements | 371.9 | 158.3 | 2.35× faster |
| operator.divmod | 1,024 elements | 2,238.8 | 953.2 | 2.35× faster |
| integer operator.equal | 1,024 elements, int64 | 447.1 | 190.3 | 2.35× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,597.0 | 4,932.2 | 2.35× faster |
| operator.floordiv | 1,024 elements | 1,599.4 | 680.0 | 2.35× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 11,629.8 | 4,942.8 | 2.35× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 11,612.2 | 4,934.9 | 2.35× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 11,590.1 | 4,925.2 | 2.35× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,016.4 | 2,131.4 | 2.35× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 11,594.5 | 4,925.5 | 2.35× faster |
| Array method: min | 1,024 elements | 470.1 | 199.7 | 2.35× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,630.4 | 4,938.1 | 2.36× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,603.9 | 4,924.7 | 2.36× faster |
| integer operator.greater equal | 1,024 elements, int64 | 449.5 | 190.7 | 2.36× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 601.7 | 255.2 | 2.36× faster |
| Array method: max | 1,024 elements | 469.2 | 198.9 | 2.36× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,578.1 | 1,941.0 | 2.36× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 946.4 | 400.9 | 2.36× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,405.4 | 6,526.5 | 2.36× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 11,625.5 | 4,924.3 | 2.36× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,582.6 | 4,905.6 | 2.36× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,579.6 | 4,903.6 | 2.36× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,549.2 | 2,772.9 | 2.36× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 336.1 | 142.2 | 2.36× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 16,246.2 | 6,871.2 | 2.36× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.8 | 190.2 | 2.37× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 246,471.6 | 104,189.5 | 2.37× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,603.9 | 4,905.1 | 2.37× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 516,345.5 | 218,237.5 | 2.37× faster |
| integer divmod | 1,024 elements, int64 | 2,221.6 | 938.8 | 2.37× faster |
| count nonzero | 16,384 values, packed bool | 755.5 | 319.3 | 2.37× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,652.3 | 4,923.5 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 715.3 | 302.2 | 2.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 632.2 | 267.1 | 2.37× faster |
| Arguments: tobytes order | 8 × 3, float64 | 237.0 | 100.1 | 2.37× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,559.0 | 1,925.3 | 2.37× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 627.3 | 264.8 | 2.37× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 11,652.9 | 4,918.0 | 2.37× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,990.0 | 2,104.4 | 2.37× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 320.6 | 135.2 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 734.2 | 309.6 | 2.37× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,303.7 | 1,392.7 | 2.37× faster |
| Arguments: reshape copy | 512 × 3, float64 | 929.1 | 391.6 | 2.37× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,538.6 | 217,665.2 | 2.37× faster |
| fmin.different | 1,024 elements | 496.9 | 209.4 | 2.37× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,625.0 | 4,896.8 | 2.37× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,629.0 | 4,898.1 | 2.37× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 246,119.1 | 103,629.8 | 2.37× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 405.5 | 170.6 | 2.38× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,007.0 | 2,106.6 | 2.38× faster |
| integer operator.less | 1,024 elements, int64 | 452.0 | 190.1 | 2.38× faster |
| squared length | 16,384 values, packed bool | 755.1 | 317.5 | 2.38× faster |
| Output reuse: divmod | 8 × 3, float64 | 775.8 | 326.0 | 2.38× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,738.7 | 6,614.1 | 2.38× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,634.7 | 4,888.6 | 2.38× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 395,000.0 | 165,916.7 | 2.38× faster |
| interp.periodic | 1,024 elements | 22,036.9 | 9,249.9 | 2.38× faster |
| Arguments: bincount weights | 8 elements | 339.1 | 142.3 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 724.0 | 303.7 | 2.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 785.3 | 329.4 | 2.38× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,439.4 | 3,117.5 | 2.39× faster |
| isnan | 3 elements | 240.2 | 100.6 | 2.39× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,424.2 | 3,109.8 | 2.39× faster |
| integer remainder | 3 elements, int64 | 253.6 | 106.2 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,217.5 | 928.5 | 2.39× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 619.6 | 259.4 | 2.39× faster |
| array | 3 elements | 222.2 | 93.0 | 2.39× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 517,061.6 | 216,385.5 | 2.39× faster |
| isclose | 128 × 128, strided float64, broadcast column | 51,768.5 | 21,660.3 | 2.39× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,315.2 | 1,386.7 | 2.39× faster |
| integer operator.greater | 1,024 elements, int64 | 454.7 | 190.1 | 2.39× faster |
| integer mod | 3 elements, int64 | 253.5 | 105.9 | 2.39× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,646.0 | 4,865.2 | 2.39× faster |
| copysign | 3 elements | 267.8 | 111.9 | 2.39× faster |
| Arguments: interp period | 512 elements | 9,406.3 | 3,929.2 | 2.39× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 573.1 | 239.3 | 2.40× faster |
| signbit | 3 elements | 232.8 | 97.2 | 2.40× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,656.2 | 1,942.6 | 2.40× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 338.1 | 141.0 | 2.40× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,647.5 | 2,772.7 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 784.3 | 327.1 | 2.40× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,249.8 | 1,771.7 | 2.40× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 11,807.9 | 4,921.6 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 486.6 | 202.7 | 2.40× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 574.5 | 239.3 | 2.40× faster |
| isinf | 3 elements | 240.2 | 100.0 | 2.40× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 920.8 | 383.3 | 2.40× faster |
| arange: fractional step | 576 elements | 527.1 | 219.3 | 2.40× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 300,680.6 | 125,079.7 | 2.40× faster |
| arange: descending float | 576 elements | 527.3 | 219.3 | 2.40× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 11,828.6 | 4,918.8 | 2.40× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,399.7 | 3,908.5 | 2.40× faster |
| Arguments: fromiter count | 8 Python integers | 425.6 | 176.9 | 2.41× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 599.3 | 249.0 | 2.41× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 11,781.9 | 4,892.8 | 2.41× faster |
| fromiter | 3 elements | 363.5 | 150.9 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,025.6 | 425.8 | 2.41× faster |
| integer floor divide | 3 elements, int64 | 253.8 | 105.3 | 2.41× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 15,746.1 | 6,531.1 | 2.41× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 291.7 | 120.9 | 2.41× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.3 | 190.2 | 2.41× faster |
| Column-major output: less | 99 × 331, float64, transposed | 11,825.7 | 4,896.3 | 2.42× faster |
| isfinite | 3 elements | 240.8 | 99.7 | 2.42× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 11,831.0 | 4,896.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 483.0 | 199.8 | 2.42× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 727.2 | 300.8 | 2.42× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 11,824.1 | 4,888.4 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 727.2 | 300.6 | 2.42× faster |
| pow | 3 elements | 272.1 | 112.5 | 2.42× faster |
| power | 3 elements | 272.2 | 112.5 | 2.42× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,325.7 | 3,022.7 | 2.42× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 21,881.0 | 9,027.0 | 2.42× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 303,231.0 | 125,076.7 | 2.42× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,345.5 | 1,791.7 | 2.43× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 303,412.7 | 125,069.4 | 2.43× faster |
| allclose | 128 × 128, strided float64, broadcast column | 53,023.4 | 21,853.1 | 2.43× faster |
| degrees | 3 elements | 229.3 | 94.5 | 2.43× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 303,644.3 | 125,081.7 | 2.43× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,945.1 | 801.2 | 2.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,337.2 | 3,018.9 | 2.43× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 399.6 | 164.3 | 2.43× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,910.1 | 1,606.9 | 2.43× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,335.1 | 1,781.3 | 2.43× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 362,800.4 | 149,015.4 | 2.43× faster |
| rad2deg | 3 elements | 230.0 | 94.5 | 2.43× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,608.6 | 1,892.5 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 995.9 | 408.9 | 2.44× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 668.9 | 274.4 | 2.44× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,749.2 | 717.5 | 2.44× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 15,902.8 | 6,522.7 | 2.44× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,064.3 | 1,664.9 | 2.44× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,779.2 | 13,835.0 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 361.7 | 148.1 | 2.44× faster |
| deg2rad | 3 elements | 228.4 | 93.4 | 2.44× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,528.6 | 5,126.5 | 2.44× faster |
| copy | 1,024 elements | 450.6 | 184.4 | 2.44× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,766.3 | 2,764.4 | 2.45× faster |
| reshape | 3 elements | 426.6 | 174.3 | 2.45× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 364,605.7 | 148,956.9 | 2.45× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 401.8 | 164.1 | 2.45× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,756.2 | 717.1 | 2.45× faster |
| normalize | 1,024 elements | 1,472.6 | 601.3 | 2.45× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,760.3 | 1,535.2 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,125.1 | 9,025.4 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 363.3 | 148.1 | 2.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,740.0 | 1,524.8 | 2.45× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 669.9 | 273.1 | 2.45× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,900.2 | 95,350.6 | 2.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,721.7 | 1,516.9 | 2.45× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,787.9 | 2,764.8 | 2.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 790.2 | 321.8 | 2.46× faster |
| radians | 3 elements | 229.6 | 93.5 | 2.46× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,137.2 | 2,090.2 | 2.46× faster |
| hypot | 3 elements | 258.2 | 105.1 | 2.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 408.4 | 2.46× faster |
| signbit | 1,024 elements | 367.3 | 149.4 | 2.46× faster |
| operator.divmod | 3 elements | 609.1 | 247.5 | 2.46× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,058.7 | 6,523.0 | 2.46× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 441.6 | 2.46× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 362,955.4 | 147,393.5 | 2.46× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,709.6 | 95,285.2 | 2.46× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,612.6 | 1,059.9 | 2.46× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 363,323.3 | 147,339.2 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,729.5 | 1,917.0 | 2.47× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 354.5 | 2.47× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 357.7 | 144.9 | 2.47× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,117.5 | 6,523.1 | 2.47× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 703.6 | 284.7 | 2.47× faster |
| transpose | 1 × 3 | 243.3 | 98.4 | 2.47× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,583.5 | 3,875.0 | 2.47× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,623.5 | 1,059.9 | 2.48× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,071.2 | 1,644.1 | 2.48× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,827.3 | 2,757.1 | 2.48× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,428.4 | 576.8 | 2.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,765.1 | 1,520.1 | 2.48× faster |
| Arguments: full like dtype | 512 × 3, int64 | 970.9 | 391.6 | 2.48× faster |
| transpose | 16 × 64 | 243.0 | 98.0 | 2.48× faster |
| arange: integer step float dtype | 10,000 elements | 3,542.6 | 1,428.9 | 2.48× faster |
| empty like | 1,024 elements | 213.3 | 85.9 | 2.48× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 731.8 | 294.8 | 2.48× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 611.2 | 246.1 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,437.6 | 4,604.5 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 704.4 | 283.5 | 2.48× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 793.0 | 319.0 | 2.49× faster |
| count nonzero | 3 elements | 167.8 | 67.5 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 511.9 | 205.8 | 2.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,417.0 | 4,583.0 | 2.49× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,185.8 | 2,079.8 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.0 | 1,854.5 | 2.49× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,669.8 | 1,871.6 | 2.50× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,813.2 | 726.6 | 2.50× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 6,020.4 | 2,410.4 | 2.50× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,367.5 | 6,149.8 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 795.2 | 318.2 | 2.50× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.5 | 3,833.5 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 697.4 | 279.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 677.6 | 271.0 | 2.50× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,891.7 | 2,756.0 | 2.50× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 249.9 | 2.50× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,604.2 | 1,840.3 | 2.50× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,603.2 | 1,838.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 516.8 | 206.3 | 2.51× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 6,040.2 | 2,410.4 | 2.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,046.9 | 1,215.8 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 679.5 | 271.2 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 738.3 | 294.4 | 2.51× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 394.6 | 157.1 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 691.2 | 275.1 | 2.51× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,813.9 | 6,688.6 | 2.51× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,099.5 | 834.8 | 2.51× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,393.2 | 553.9 | 2.52× faster |
| Arguments: full like array fill | 8 × 3, float64 | 577.7 | 229.6 | 2.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,078.1 | 1,220.5 | 2.52× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 595.2 | 236.0 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 534.6 | 211.7 | 2.53× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 674.8 | 266.9 | 2.53× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 255.2 | 100.9 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 623.0 | 246.3 | 2.53× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 588.4 | 232.4 | 2.53× faster |
| integer divmod | 3 elements, int64 | 596.6 | 235.6 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 747.2 | 294.9 | 2.53× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,441.6 | 2,934.6 | 2.54× faster |
| round.decimals | 1,024 elements | 1,984.6 | 781.3 | 2.54× faster |
| around.decimals | 1,024 elements | 1,989.7 | 782.6 | 2.54× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,959.0 | 3,916.9 | 2.54× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 225,354.4 | 88,627.9 | 2.54× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,826.3 | 718.1 | 2.54× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,827.0 | 718.1 | 2.54× faster |
| integer abs | 3 elements, int64 | 230.4 | 90.5 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 4,124.9 | 2.55× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,661.6 | 6,152.1 | 2.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 224,867.4 | 88,323.3 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,457.9 | 4,499.9 | 2.55× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 27,599.0 | 10,838.5 | 2.55× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,761.2 | 691.7 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 676.4 | 265.6 | 2.55× faster |
| minimum | 3 elements | 261.5 | 102.6 | 2.55× faster |
| maximum | 3 elements | 261.5 | 102.6 | 2.55× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 592.0 | 232.3 | 2.55× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 106,833.3 | 41,902.7 | 2.55× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,625.0 | 10,833.2 | 2.55× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,760.8 | 690.4 | 2.55× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 106,805.7 | 41,875.0 | 2.55× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,254.2 | 491.7 | 2.55× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 603.0 | 236.3 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,003.4 | 785.0 | 2.55× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,401.9 | 549.2 | 2.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 675.8 | 264.6 | 2.55× faster |
| rint | 3 elements | 238.9 | 93.5 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 535.2 | 209.6 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,479.2 | 579.2 | 2.55× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 9,664.2 | 3,782.7 | 2.55× faster |
| squared length | 128 values, packed bool | 154.9 | 60.6 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 4,500.0 | 2.56× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 9,667.6 | 3,782.1 | 2.56× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 27,682.2 | 10,828.1 | 2.56× faster |
| integer absolute | 3 elements, int64 | 230.6 | 90.2 | 2.56× faster |
| square | 3 elements | 243.0 | 95.0 | 2.56× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,814.4 | 709.2 | 2.56× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,093.7 | 6,672.9 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 709.6 | 277.0 | 2.56× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 303,099.7 | 118,307.6 | 2.56× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,097.3 | 818.2 | 2.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,089.2 | 1,204.8 | 2.56× faster |
| 2D vector component-wise division | pre-existing rows | 265.1 | 103.4 | 2.56× faster |
| bitwise not | 3 elements | 232.2 | 90.5 | 2.56× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 8,066.0 | 3,142.9 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 678.9 | 264.3 | 2.57× faster |
| Array protocol: pickle | 3 int64 elements | 2,859.9 | 1,113.4 | 2.57× faster |
| bitwise invert | 3 elements | 232.0 | 90.3 | 2.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 591.3 | 230.1 | 2.57× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 586.6 | 228.2 | 2.57× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,862.2 | 88,598.3 | 2.57× faster |
| invert | 3 elements | 232.2 | 90.2 | 2.57× faster |
| squared distance | 1,024 elements | 986.5 | 383.3 | 2.57× faster |
| unravel index | 1,024 elements | 1,887.5 | 732.6 | 2.58× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 8,048.3 | 3,123.5 | 2.58× faster |
| copysign | 1,024 elements | 712.4 | 276.4 | 2.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,041.9 | 792.0 | 2.58× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,806.3 | 88,325.2 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,875.0 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.8 | 223.5 | 2.58× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,768.8 | 88,589.8 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 586.9 | 227.2 | 2.58× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,678.0 | 117,557.6 | 2.58× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 595.4 | 230.5 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 704.8 | 272.8 | 2.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.8 | 223.6 | 2.58× faster |
| arange: fractional step | 10,000 elements | 3,598.0 | 1,392.5 | 2.58× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 578.0 | 223.6 | 2.58× faster |
| arange: descending float | 10,000 elements | 3,596.9 | 1,391.7 | 2.58× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,144.1 | 88,654.5 | 2.58× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 581.9 | 225.1 | 2.58× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,209.4 | 6,655.2 | 2.59× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,238.0 | 88,262.4 | 2.59× faster |
| logical and | 3 elements | 261.0 | 100.9 | 2.59× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 397,831.8 | 153,707.5 | 2.59× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 97,170,874.8 | 37,542,194.3 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 587.2 | 226.7 | 2.59× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,482.2 | 88,191.5 | 2.59× faster |
| atleast 2d | 1,024 elements | 311.3 | 120.1 | 2.59× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,255.0 | 7,041.7 | 2.59× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,065.7 | 411.0 | 2.59× faster |
| integer negative | 3 elements, int64 | 228.3 | 88.0 | 2.59× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 697.9 | 269.0 | 2.59× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,729.5 | 4,521.0 | 2.59× faster |
| isscalar | 3 elements | 473.4 | 182.4 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 602.5 | 232.1 | 2.60× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 657,407.9 | 253,195.5 | 2.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 573.9 | 220.7 | 2.60× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 344.1 | 132.3 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,709.1 | 4,500.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,105.8 | 809.2 | 2.60× faster |
| sign | 3 elements | 236.7 | 90.9 | 2.60× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 691.2 | 265.6 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 527.4 | 202.6 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,145.5 | 3,896.0 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 699.9 | 268.6 | 2.61× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.4 | 220.4 | 2.61× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 684.1 | 262.4 | 2.61× faster |
| atleast 2d | 3 elements | 311.6 | 119.5 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.2 | 220.5 | 2.61× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,501.8 | 1,342.3 | 2.61× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 782.1 | 299.7 | 2.61× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 303,341.4 | 116,223.4 | 2.61× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,390,425.0 | 532,433.4 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 527.8 | 202.1 | 2.61× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 10,274.7 | 3,933.8 | 2.61× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,355.9 | 1,666.7 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 699.4 | 267.6 | 2.61× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 579.8 | 221.7 | 2.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,667.0 | 4,458.0 | 2.62× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 700.4 | 267.6 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 574.5 | 219.4 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,959.1 | 3,417.0 | 2.62× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,390,391.6 | 530,291.8 | 2.62× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 582.7 | 222.0 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 585.8 | 223.0 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 576.5 | 219.4 | 2.63× faster |
| linalg.norm | 1,024 elements | 816.1 | 310.1 | 2.63× faster |
| sign | 1,024 elements | 981.2 | 372.9 | 2.63× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,635.6 | 621.1 | 2.63× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 303,432.7 | 115,222.5 | 2.63× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.3 | 220.3 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 686.8 | 260.7 | 2.63× faster |
| Output reuse: sqrt | 8 × 3, float64 | 203.8 | 77.3 | 2.64× faster |
| vstack | 1,024 elements | 1,473.4 | 558.9 | 2.64× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 703.9 | 266.9 | 2.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,539.5 | 5,891.7 | 2.64× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,209.2 | 1,974.8 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.5 | 916.0 | 2.64× faster |
| bincount | 3 elements | 244.0 | 92.4 | 2.64× faster |
| Arguments: diag offset | 512 × 3, float64 | 583.3 | 220.8 | 2.64× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,587.5 | 5,900.0 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,041.6 | 3,417.0 | 2.65× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 283,139.0 | 106,978.9 | 2.65× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 253.8 | 95.8 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 584.5 | 220.7 | 2.65× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.5 | 86.6 | 2.65× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 592.3 | 223.6 | 2.65× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,194,600.0 | 828,583.4 | 2.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,766.6 | 5,950.0 | 2.65× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 586.6 | 221.4 | 2.65× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 745.8 | 281.2 | 2.65× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,195,333.4 | 827,791.6 | 2.65× faster |
| result type | 3 elements | 134.3 | 50.6 | 2.65× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 253.0 | 95.2 | 2.66× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,593.6 | 975.9 | 2.66× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,331,576.5 | 10,280,298.7 | 2.66× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 806.6 | 303.3 | 2.66× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 707.4 | 266.0 | 2.66× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,041.7 | 391.7 | 2.66× faster |
| result type | 1,024 elements | 134.7 | 50.6 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,645.5 | 3,250.0 | 2.66× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 283,179.9 | 106,448.5 | 2.66× faster |
| arange | 3 elements | 258.5 | 97.1 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,071.9 | 1,154.0 | 2.66× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,600.2 | 976.6 | 2.66× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.5 | 234.0 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,771.0 | 4,417.0 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,640.1 | 615.2 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,666.5 | 3,250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.1 | 250.1 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 623.9 | 233.7 | 2.67× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,959.3 | 107,101.7 | 2.67× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,435.8 | 7,274.1 | 2.67× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,425.4 | 1,656.3 | 2.67× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,853.5 | 693.5 | 2.67× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,187.5 | 1,941.0 | 2.67× faster |
| searchsorted | 1,024 elements | 8,119.9 | 3,034.6 | 2.68× faster |
| integer operator.power | 1,024 elements, int64 | 1,829.6 | 683.4 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 725.6 | 270.8 | 2.68× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 285,232.7 | 106,454.7 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.9 | 237.6 | 2.68× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,197.9 | 1,939.2 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 591.6 | 220.7 | 2.68× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 629.4 | 234.7 | 2.68× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 745.0 | 277.7 | 2.68× faster |
| isscalar | 1,024 elements | 480.7 | 179.2 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 792.0 | 2.68× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 701.7 | 261.5 | 2.68× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 653.3 | 243.3 | 2.68× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 244.8 | 91.1 | 2.69× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,445.5 | 6,113.3 | 2.69× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 395.1 | 146.7 | 2.69× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,909.0 | 1,079.6 | 2.69× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,445.4 | 2,391.0 | 2.70× faster |
| trunc | 3 elements | 244.7 | 90.6 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 729.0 | 269.9 | 2.70× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,872.3 | 692.7 | 2.70× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 629.2 | 232.7 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 605.1 | 223.8 | 2.70× faster |
| sqrt | 3 elements | 227.6 | 84.1 | 2.71× faster |
| Arguments: diag offset | 8 × 3, float64 | 571.1 | 211.0 | 2.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 632.8 | 233.7 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 746.9 | 275.7 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 632.3 | 233.2 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 630.2 | 232.4 | 2.71× faster |
| integer mod | 1,024 elements, int64 | 1,834.1 | 676.2 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.2 | 213.9 | 2.71× faster |
| integer maximum | 3 elements, int64 | 254.7 | 93.8 | 2.71× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,283.4 | 34,708.3 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,097.7 | 1,139.6 | 2.72× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,641.1 | 971.5 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,083.5 | 3,709.0 | 2.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,962.9 | 721.7 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 592.0 | 217.6 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 598.8 | 220.1 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 572.3 | 210.3 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,833.8 | 673.5 | 2.72× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,240.3 | 34,610.1 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 634.8 | 232.8 | 2.73× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,549.0 | 934.2 | 2.73× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,687.5 | 2,083.3 | 2.73× faster |
| diag | 32 elements | 901.4 | 329.7 | 2.73× faster |
| integer minimum | 3 elements, int64 | 255.7 | 93.5 | 2.73× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,562.9 | 937.1 | 2.73× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,766.1 | 645.5 | 2.74× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,067.5 | 755.4 | 2.74× faster |
| Output reuse: mean | 512 × 3, float64 | 5,217.4 | 1,905.5 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 3,834.0 | 2.74× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 395.8 | 144.5 | 2.74× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 12,156.3 | 4,436.8 | 2.74× faster |
| column stack | 3 elements | 1,072.6 | 391.5 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 636.1 | 232.1 | 2.74× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,905.0 | 13,462.7 | 2.74× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,769.7 | 645.5 | 2.74× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,905.6 | 13,455.0 | 2.74× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 633.1 | 230.8 | 2.74× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,659.4 | 969.3 | 2.74× faster |
| Output reuse: concatenate | 8 × 3, float64 | 524.6 | 191.1 | 2.74× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 637.0 | 232.1 | 2.74× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 719.4 | 262.0 | 2.75× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 917.0 | 334.0 | 2.75× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.6 | 231.6 | 2.75× faster |
| absolute | 3 elements | 235.8 | 85.8 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 604.5 | 219.9 | 2.75× faster |
| fabs | 3 elements | 242.3 | 88.1 | 2.75× faster |
| Output reuse: square | 8 × 3, float64 | 209.5 | 76.1 | 2.75× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 12,215.7 | 4,436.5 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 604.2 | 219.4 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 635.7 | 230.8 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 264.1 | 95.9 | 2.75× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,852.7 | 8,276.2 | 2.76× faster |
| 3D vector absolute value | pre-existing rows | 235.8 | 85.3 | 2.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 604.8 | 218.8 | 2.76× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 166.0 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,622.6 | 586.6 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 708.5 | 256.0 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 721.7 | 260.7 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.0 | 210.3 | 2.77× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,882.0 | 1,401.1 | 2.77× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,859.4 | 8,238.8 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.1 | 209.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,962.1 | 706.5 | 2.78× faster |
| flip | 1,024 elements | 268.9 | 96.7 | 2.78× faster |
| abs | 3 elements | 238.1 | 85.6 | 2.78× faster |
| 2D vector absolute value | pre-existing rows | 235.9 | 84.8 | 2.78× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,095.8 | 1,112.3 | 2.78× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,844.9 | 662.8 | 2.78× faster |
| Arguments: reshape copy | 8 × 3, float64 | 677.8 | 243.4 | 2.78× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 584.0 | 209.6 | 2.79× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 610.7 | 219.1 | 2.79× faster |
| Output reuse: floor | 8 × 3, float64 | 209.8 | 75.2 | 2.79× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,547.9 | 554.2 | 2.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,029.8 | 726.2 | 2.79× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,717.8 | 972.2 | 2.80× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,864.4 | 3,169.0 | 2.80× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,721.5 | 972.2 | 2.80× faster |
| nonzero | 3 elements | 338.9 | 121.0 | 2.80× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 429.7 | 153.5 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 641.8 | 229.2 | 2.80× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 660.0 | 235.4 | 2.80× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 464,916.6 | 165,791.8 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 710.6 | 253.3 | 2.81× faster |
| flip | 3 elements | 271.4 | 96.7 | 2.81× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 565.4 | 201.4 | 2.81× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 579.6 | 206.4 | 2.81× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 607.1 | 216.1 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.2 | 888.3 | 2.81× faster |
| operator.floordiv | 3 elements | 270.7 | 96.2 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,493.8 | 886.7 | 2.81× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.1 | 887.9 | 2.81× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 8,045.5 | 2,859.8 | 2.81× faster |
| negative | 3 elements | 234.2 | 83.2 | 2.81× faster |
| Arguments: tobytes order | 512 × 3, float64 | 891.7 | 316.6 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.8 | 887.7 | 2.82× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,699.0 | 3,797.2 | 2.82× faster |
| 3D vector component-wise division | pre-existing rows | 264.8 | 93.9 | 2.82× faster |
| integer pow | 1,024 elements, int64 | 1,816.8 | 644.3 | 2.82× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,724.4 | 1,320.6 | 2.82× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 464,875.0 | 164,725.0 | 2.82× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,738.7 | 1,324.8 | 2.82× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 592.7 | 210.0 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,504.2 | 887.0 | 2.82× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 756.0 | 267.6 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 592.8 | 209.6 | 2.83× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,225.2 | 81,063.0 | 2.83× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 8,132.5 | 2,875.0 | 2.83× faster |
| diagonal | 32 × 32 | 404.1 | 142.8 | 2.83× faster |
| in-place multiply | 1,024 elements | 708.0 | 250.1 | 2.83× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,174.8 | 80,922.0 | 2.83× faster |
| Arguments: astype dtype | 8 × 3, float64 | 240.7 | 85.0 | 2.83× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 8,068.2 | 2,848.5 | 2.83× faster |
| Arguments: sort axis | 8 × 3, float64 | 785.1 | 277.2 | 2.83× faster |
| Output reuse: rint | 8 × 3, float64 | 203.3 | 71.8 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 594.4 | 209.6 | 2.84× faster |
| Output reuse: right shift | 512 × 3, int64 | 592.9 | 209.0 | 2.84× faster |
| integer power | 1,024 elements, int64 | 1,814.9 | 639.5 | 2.84× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 593.2 | 209.0 | 2.84× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 706.7 | 248.9 | 2.84× faster |
| Output reuse: negative | 8 × 3, float64 | 207.7 | 73.1 | 2.84× faster |
| ix | 1,024 elements | 1,305.2 | 459.2 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 791.5 | 2.84× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,106.7 | 1,795.3 | 2.84× faster |
| Output reuse: abs | 8 × 3, float64 | 207.7 | 73.0 | 2.84× faster |
| Output reuse: ceil | 8 × 3, float64 | 210.4 | 74.0 | 2.85× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 594.4 | 208.9 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 597.2 | 209.8 | 2.85× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 704.8 | 247.6 | 2.85× faster |
| Output reuse: left shift | 512 × 3, int64 | 594.8 | 208.8 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 735.5 | 258.1 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 628.9 | 220.7 | 2.85× faster |
| fmax | 3 elements | 277.4 | 97.3 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.7 | 238.6 | 2.85× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 869.0 | 304.6 | 2.85× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 629.6 | 220.4 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 714.7 | 250.0 | 2.86× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,562.3 | 2,992.3 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 738.4 | 258.0 | 2.86× faster |
| diagonal | 1 × 3 | 407.1 | 142.2 | 2.86× faster |
| column stack | 1,024 elements | 1,859.7 | 649.2 | 2.86× faster |
| integer positive | 3 elements, int64 | 230.4 | 80.4 | 2.86× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,092.2 | 3,522.1 | 2.87× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,562.9 | 6,819.0 | 2.87× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,557.3 | 6,814.6 | 2.87× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 5,079.7 | 1,769.7 | 2.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,729.5 | 949.5 | 2.87× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,144.0 | 1,788.0 | 2.88× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,104.6 | 3,511.6 | 2.88× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,761.0 | 611.1 | 2.88× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,580.1 | 2,977.0 | 2.88× faster |
| fmin | 3 elements | 277.2 | 96.1 | 2.88× faster |
| logical not | 3 elements | 233.7 | 81.1 | 2.88× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 8,257.6 | 2,863.6 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 715.8 | 248.0 | 2.89× faster |
| Output reuse: positive | 8 × 3, float64 | 215.3 | 74.6 | 2.89× faster |
| squeeze | 1 × 3 | 199.9 | 69.2 | 2.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 692.5 | 239.6 | 2.89× faster |
| round.decimals | 3 elements | 1,442.6 | 499.0 | 2.89× faster |
| Arguments: interp boundaries | 8 elements | 916.9 | 317.1 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,500.0 | 4,667.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,781.1 | 961.4 | 2.89× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,033.2 | 357.0 | 2.89× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 757.6 | 261.7 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,291.0 | 790.9 | 2.90× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,173.6 | 405.1 | 2.90× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,763.2 | 608.2 | 2.90× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 694.3 | 239.3 | 2.90× faster |
| Array method: astype | 1,024 elements | 655.7 | 225.9 | 2.90× faster |
| around.decimals | 3 elements | 1,438.0 | 494.9 | 2.91× faster |
| Output reuse: minimum | 512 × 3, float64 | 920.1 | 316.4 | 2.91× faster |
| Output reuse: maximum | 512 × 3, float64 | 920.7 | 316.5 | 2.91× faster |
| positive | 3 elements | 234.2 | 80.4 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,541.0 | 4,645.6 | 2.91× faster |
| Arguments: eye dtype | 8 × 3, int64 | 729.5 | 250.2 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,437.6 | 1,178.0 | 2.92× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,042.5 | 357.2 | 2.92× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,592.1 | 2,943.1 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 720.5 | 246.7 | 2.92× faster |
| bool | scalar 1,024 | 165.3 | 56.6 | 2.92× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,892.6 | 1,331.4 | 2.92× faster |
| bool | scalar 3 | 165.2 | 56.5 | 2.93× faster |
| Array method: sum | 1,024 elements | 576.3 | 196.9 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,125.0 | 4,479.5 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.5 | 887.9 | 2.93× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 240.3 | 81.9 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,601.4 | 885.9 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,601.1 | 885.7 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.3 | 783.2 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,950.5 | 663.7 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,166.0 | 4,479.5 | 2.94× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,621.4 | 891.8 | 2.94× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 688.0 | 234.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,605.3 | 884.8 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.0 | 883.8 | 2.95× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,108.8 | 715.6 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 721.4 | 244.8 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,334.0 | 792.0 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.3 | 231.1 | 2.95× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 364,591.8 | 123,616.6 | 2.95× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.7 | 230.3 | 2.95× faster |
| integer operator.negative | 3 elements, int64 | 240.4 | 81.4 | 2.95× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 740.0 | 250.2 | 2.96× faster |
| random.uniform | 1,024 elements | 5,100.0 | 1,724.4 | 2.96× faster |
| logical and: int64 / float scalar | 576 elements | 1,018.5 | 344.3 | 2.96× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,633.1 | 889.6 | 2.96× faster |
| Output reuse: clip | 512 × 3, float64 | 2,168.7 | 732.7 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,046.4 | 2,716.9 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,026.7 | 683.9 | 2.96× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,648.4 | 893.3 | 2.96× faster |
| logical xor | 3 elements | 256.9 | 86.6 | 2.97× faster |
| logical and: int64 / float scalar first | 576 elements | 1,024.5 | 345.1 | 2.97× faster |
| Output reuse: vecdot | 8 × 3, float64 | 540.6 | 182.1 | 2.97× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,655.0 | 893.3 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 792.0 | 2.97× faster |
| floor | 3 elements | 235.3 | 79.1 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.3 | 228.8 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,277.8 | 764.6 | 2.98× faster |
| matmul | 1,024 elements | 658.8 | 221.0 | 2.98× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,287.9 | 1,102.3 | 2.98× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 688.8 | 230.8 | 2.98× faster |
| ix | 3 elements | 1,308.7 | 438.0 | 2.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,837.7 | 949.5 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 695.6 | 232.8 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 691.6 | 231.1 | 2.99× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,979.5 | 3,000.0 | 2.99× faster |
| diff | 1,024 elements | 1,341.5 | 448.0 | 2.99× faster |
| fliplr | 3 elements | 237.4 | 79.3 | 2.99× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| fliplr | 1,024 elements | 237.9 | 79.4 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,834.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 695.6 | 231.9 | 3.00× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 750.1 | 250.1 | 3.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 749.9 | 249.9 | 3.00× faster |
| in-place true divide | 1,024 elements | 749.9 | 249.9 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 697.4 | 232.4 | 3.00× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,395,741.8 | 465,066.6 | 3.00× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,396,266.6 | 465,233.2 | 3.00× faster |
| dot | 1,024 elements | 506.1 | 168.6 | 3.00× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 624.9 | 208.0 | 3.00× faster |
| determinant | 32 × 32 | 4,787.7 | 1,593.5 | 3.00× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,246,033.4 | 414,633.4 | 3.01× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,991.5 | 1,660.7 | 3.01× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 614.4 | 204.4 | 3.01× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 690.8 | 229.8 | 3.01× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,247,975.0 | 414,716.6 | 3.01× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 627.3 | 208.4 | 3.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,959.3 | 651.0 | 3.01× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,996.3 | 1,659.5 | 3.01× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| linalg.det | 32 × 32 | 4,800.8 | 1,593.8 | 3.01× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,042.0 | 3,000.0 | 3.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,666.5 | 2,875.0 | 3.01× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,666.5 | 2,875.0 | 3.01× faster |
| arange: float dtype | 576 elements | 474.9 | 157.5 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 727.6 | 241.2 | 3.02× faster |
| broadcast arrays | 1,024 elements | 745.8 | 247.3 | 3.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,204.9 | 730.5 | 3.02× faster |
| Arguments: searchsorted right | 512 elements | 666.7 | 220.9 | 3.02× faster |
| broadcast arrays | 3 elements | 748.7 | 247.9 | 3.02× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,812,641.6 | 930,058.4 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 243.5 | 80.5 | 3.02× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 466.8 | 154.3 | 3.03× faster |
| add | 3 elements | 258.9 | 85.6 | 3.03× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,814,475.0 | 930,025.0 | 3.03× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 467.1 | 154.3 | 3.03× faster |
| integer operator.invert | 3 elements, int64 | 244.7 | 80.7 | 3.03× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 4,987.5 | 1,643.1 | 3.04× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,808.6 | 923.8 | 3.04× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,816.5 | 4,871.0 | 3.04× faster |
| multiply | 3 elements | 256.2 | 84.2 | 3.04× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,811.2 | 923.8 | 3.04× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,000.9 | 1,643.0 | 3.04× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,330.2 | 1,421.4 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 699.2 | 229.2 | 3.05× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 612.2 | 200.5 | 3.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 791.5 | 3.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.0 | 3,708.5 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 749.9 | 3.06× faster |
| divide | 3 elements | 256.4 | 83.9 | 3.06× faster |
| logical or | 3 elements | 260.8 | 85.3 | 3.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,416.5 | 3,729.5 | 3.06× faster |
| Output reuse: sign | 8 × 3, float64 | 218.5 | 71.3 | 3.07× faster |
| ceil | 3 elements | 233.8 | 76.2 | 3.07× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,791.5 | 3.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,396.0 | 3,707.9 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,211.6 | 718.9 | 3.08× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,877.2 | 5,485.1 | 3.08× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,211.3 | 718.4 | 3.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,417.1 | 3,709.0 | 3.08× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,773.0 | 575.8 | 3.08× faster |
| true divide | 3 elements | 258.3 | 83.9 | 3.08× faster |
| diag | 3 elements | 648.1 | 210.4 | 3.08× faster |
| Output reuse: logical not | 8 × 3, float64 | 215.7 | 70.0 | 3.08× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,109.6 | 684.4 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 746.7 | 242.0 | 3.09× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,862.5 | 922.9 | 3.10× faster |
| in-place bitwise or | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| in-place subtract | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 792.0 | 3.10× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 792.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 792.0 | 3.10× faster |
| integer pow | 3 elements, int64 | 253.1 | 81.5 | 3.11× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,433.5 | 1,105.5 | 3.11× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 22,173.8 | 7,138.5 | 3.11× faster |
| floor divide | 3 elements | 267.5 | 86.1 | 3.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,458.0 | 791.0 | 3.11× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 42,861.0 | 13,791.7 | 3.11× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 729.0 | 234.5 | 3.11× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,274.6 | 1,052.9 | 3.11× faster |
| integer power | 3 elements, int64 | 253.5 | 81.5 | 3.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 726.7 | 233.4 | 3.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,542.0 | 1,458.0 | 3.12× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 47,044.2 | 15,097.7 | 3.12× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,765.3 | 566.5 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,250.0 | 4,250.0 | 3.12× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 47,071.7 | 15,096.0 | 3.12× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,853.0 | 1,874.5 | 3.12× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,181.5 | 7,101.8 | 3.12× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 950.0 | 304.1 | 3.12× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,876.3 | 5,397.2 | 3.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 226.9 | 72.5 | 3.13× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,865.1 | 3,151.6 | 3.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,500.0 | 4,312.5 | 3.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,188.0 | 4,207.9 | 3.13× faster |
| subtract | 3 elements | 263.4 | 84.0 | 3.14× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,183.9 | 2,921.9 | 3.14× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 4,204.8 | 1,333.5 | 3.15× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,777.7 | 6,902.7 | 3.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 792.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 734.4 | 232.4 | 3.16× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,105.0 | 2,248.4 | 3.16× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,770.6 | 559.8 | 3.16× faster |
| random.rand | 3 elements | 357.2 | 112.9 | 3.16× faster |
| Output reuse: amax | 512 × 3, float64 | 6,586.9 | 2,081.0 | 3.17× faster |
| hypot | 1,024 elements | 2,276.4 | 719.1 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,521.0 | 4,270.5 | 3.17× faster |
| Arguments: ones dtype | 512 × 3, int64 | 831.3 | 262.5 | 3.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,802.1 | 568.8 | 3.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,750.0 | 3,708.1 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,208.0 | 4,166.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,417.0 | 3.18× faster |
| inner | 1,024 elements | 614.1 | 193.2 | 3.18× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,204.9 | 1,322.9 | 3.18× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,769.0 | 556.4 | 3.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,791.9 | 3,708.5 | 3.18× faster |
| integer operator.positive | 3 elements, int64 | 242.8 | 76.4 | 3.18× faster |
| integer add | 3 elements, int64 | 255.6 | 80.4 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,854.5 | 4,041.5 | 3.18× faster |
| distance | 1,024 elements | 1,312.1 | 412.5 | 3.18× faster |
| eye | 32 × 32 | 989.3 | 310.9 | 3.18× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,448.8 | 1,397.1 | 3.18× faster |
| Arguments: argsort axis | 8 × 3, float64 | 891.7 | 279.8 | 3.19× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,400.0 | 2,320.8 | 3.19× faster |
| integer greater equal | 3 elements, int64 | 255.9 | 80.2 | 3.19× faster |
| 2D vector unary plus | pre-existing rows | 243.5 | 76.3 | 3.19× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 943.8 | 295.8 | 3.19× faster |
| sort | 3 elements, non-monotonic | 525.1 | 164.6 | 3.19× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 42,861.3 | 13,430.7 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,917.0 | 4,041.0 | 3.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,545.6 | 796.2 | 3.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,729.4 | 3,667.0 | 3.20× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,260.4 | 1,331.6 | 3.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,316.6 | 724.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 736.2 | 230.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place add | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,549.8 | 796.1 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| 3D vector unary plus | pre-existing rows | 244.8 | 76.4 | 3.20× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,812.9 | 565.6 | 3.21× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,269.1 | 1,331.6 | 3.21× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,265.6 | 1,329.9 | 3.21× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,853.8 | 3,383.5 | 3.21× faster |
| integer less equal | 3 elements, int64 | 255.0 | 79.5 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 332.3 | 103.5 | 3.21× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 10,869.5 | 3,385.5 | 3.21× faster |
| frombuffer.offset | 3 elements | 332.3 | 103.4 | 3.21× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 173,100.0 | 53,866.6 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,010.4 | 2,801.1 | 3.22× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,277.8 | 1,328.1 | 3.22× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,833.3 | 6,777.7 | 3.22× faster |
| Arguments: ones like shape | 512 × 3, float64 | 966.6 | 300.0 | 3.22× faster |
| integer equal | 3 elements, int64 | 255.0 | 79.1 | 3.22× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 283,100.0 | 87,858.4 | 3.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,159.4 | 33,555.8 | 3.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,706.3 | 529.1 | 3.22× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,817.2 | 563.5 | 3.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,316.1 | 33,577.6 | 3.23× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,554.6 | 791.5 | 3.23× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,921.7 | 3,380.3 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,056.8 | 2,802.7 | 3.23× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 608.3 | 188.1 | 3.23× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,791.5 | 3,646.0 | 3.23× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,450.0 | 1,066.7 | 3.23× faster |
| bitwise xor | 3 elements | 255.6 | 79.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,208.0 | 4,083.0 | 3.23× faster |
| hstack | 1,024 elements | 1,142.1 | 352.8 | 3.24× faster |
| integer greater | 3 elements, int64 | 255.4 | 78.9 | 3.24× faster |
| integer not equal | 3 elements, int64 | 256.6 | 79.2 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,085.8 | 33,359.0 | 3.24× faster |
| copy | 3 elements | 280.8 | 86.7 | 3.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,689.5 | 829.9 | 3.24× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 541.0 | 166.9 | 3.24× faster |
| Arguments: unique equal nan | 512 elements | 7,556.3 | 2,331.3 | 3.24× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,683.4 | 827.8 | 3.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,729.2 | 533.3 | 3.24× faster |
| bitwise and | 3 elements | 255.4 | 78.8 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,311.7 | 33,396.4 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,689.1 | 828.3 | 3.25× faster |
| bitwise or | 3 elements | 255.4 | 78.7 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,686.9 | 827.5 | 3.25× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 307,650.0 | 94,733.4 | 3.25× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 307,908.4 | 94,791.6 | 3.25× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,809.2 | 864.8 | 3.25× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,255.8 | 1,925.2 | 3.25× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,808.3 | 556.2 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,681.6 | 824.9 | 3.25× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,194.4 | 1,289.9 | 3.25× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,844.0 | 7,639.0 | 3.25× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,859.4 | 1,801.5 | 3.25× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 21,354.5 | 6,565.3 | 3.25× faster |
| integer less | 3 elements, int64 | 259.6 | 79.8 | 3.25× faster |
| array | 1,024 elements | 20,037.7 | 6,156.7 | 3.25× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 24,866.5 | 7,639.0 | 3.26× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,335.1 | 6,552.1 | 3.26× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 389.0 | 119.5 | 3.26× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,387.2 | 6,562.2 | 3.26× faster |
| less | 3 elements | 261.7 | 80.3 | 3.26× faster |
| greater equal | 3 elements | 262.8 | 80.6 | 3.26× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 11,041.1 | 3,385.3 | 3.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 357.7 | 109.6 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,717.3 | 831.4 | 3.27× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.1 | 229.5 | 3.27× faster |
| Arguments: full dtype | 8 × 3, int64 | 612.9 | 187.5 | 3.27× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,092.0 | 1,251.8 | 3.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 389.6 | 119.1 | 3.27× faster |
| Arguments: full like shape | 512 × 3, float64 | 981.2 | 300.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,999.9 | 916.9 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 916.0 | 3.28× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 316.6 | 3.28× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 983.3 | 300.0 | 3.28× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 21,515.7 | 6,561.7 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,683.9 | 818.4 | 3.28× faster |
| stack | 1,024 elements | 1,594.1 | 486.0 | 3.28× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,735,266.6 | 528,991.6 | 3.28× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,368.0 | 3,465.2 | 3.28× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,720.1 | 829.1 | 3.28× faster |
| 3D vector negation | pre-existing rows | 244.9 | 74.6 | 3.28× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,085.1 | 1,244.8 | 3.28× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 868,791.6 | 264,708.4 | 3.28× faster |
| Array protocol: repr | 1,024 int64 elements | 13,992.9 | 4,261.3 | 3.28× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,568.8 | 2,000.0 | 3.28× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 870,291.6 | 264,883.4 | 3.29× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,739,683.2 | 529,141.6 | 3.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 958.4 | 291.5 | 3.29× faster |
| equal | 3 elements | 261.9 | 79.5 | 3.29× faster |
| 2D vector negation | pre-existing rows | 244.9 | 74.4 | 3.29× faster |
| less equal | 3 elements | 261.9 | 79.5 | 3.29× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,006.8 | 912.6 | 3.29× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 603.0 | 183.0 | 3.29× faster |
| cumprod | 1,024 elements | 4,424.7 | 1,342.5 | 3.30× faster |
| not equal | 3 elements | 262.8 | 79.6 | 3.30× faster |
| logical and | 1,024 elements | 1,055.6 | 319.7 | 3.30× faster |
| integer multiply | 3 elements, int64 | 255.4 | 77.3 | 3.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,163.1 | 653.0 | 3.31× faster |
| squared length | 1,024 elements | 526.8 | 158.8 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 917.0 | 3.32× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 595.1 | 179.0 | 3.32× faster |
| count nonzero | 1,024 elements | 512.4 | 154.2 | 3.32× faster |
| greater | 3 elements | 263.3 | 79.2 | 3.32× faster |
| positive | 1,024 elements | 634.5 | 190.8 | 3.33× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,534.8 | 81,042.0 | 3.33× faster |
| integer subtract | 3 elements, int64 | 253.8 | 76.2 | 3.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,471.9 | 80,920.7 | 3.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 385.9 | 115.9 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,115.9 | 935.2 | 3.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,441.7 | 1,333.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 875.0 | 3.33× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,833.4 | 1,748.6 | 3.34× faster |
| 3D vector subtraction | pre-existing rows | 269.7 | 80.8 | 3.34× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,120.8 | 934.6 | 3.34× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,244.8 | 970.4 | 3.34× faster |
| Output reuse: invert | 8 × 3, int64 | 206.0 | 61.6 | 3.35× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,845.4 | 1,746.0 | 3.35× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,766.5 | 527.6 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.1 | 958.0 | 3.35× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,124.9 | 10,188.4 | 3.35× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 173,575.0 | 51,808.2 | 3.35× faster |
| fmin.different | 3 elements | 258.7 | 77.2 | 3.35× faster |
| right shift | 3 elements | 255.1 | 76.1 | 3.35× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,292.0 | 3.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,831.2 | 2,628.3 | 3.36× faster |
| Output reuse: round | 512 × 3, float64 | 750.6 | 223.3 | 3.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,383.0 | 411.2 | 3.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,832.5 | 2,624.7 | 3.37× faster |
| Arguments: bincount minlength | 512 elements | 975.0 | 289.5 | 3.37× faster |
| 2D vector subtraction | pre-existing rows | 268.2 | 79.6 | 3.37× faster |
| left shift | 3 elements | 255.5 | 75.8 | 3.37× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,859.9 | 2,627.9 | 3.37× faster |
| vecdot | 1,024 elements | 621.8 | 184.4 | 3.37× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,120.1 | 332.1 | 3.37× faster |
| vstack | 3 elements | 1,146.6 | 339.8 | 3.37× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,828.7 | 1,726.4 | 3.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,386.3 | 410.4 | 3.38× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 57,516.8 | 17,016.6 | 3.38× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,415.4 | 1,601.9 | 3.38× faster |
| Output reuse: fmin | 8 × 3, float64 | 357.3 | 105.6 | 3.38× faster |
| Output reuse: signbit | 8 × 3, float64 | 205.5 | 60.7 | 3.38× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 363,995.8 | 107,541.6 | 3.38× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,850.3 | 1,728.4 | 3.38× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,522.6 | 449.7 | 3.39× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 363,963.1 | 107,428.0 | 3.39× faster |
| Output reuse: divide | 8 × 3, float64 | 345.5 | 102.0 | 3.39× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,893.9 | 2,625.0 | 3.39× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,524.3 | 449.7 | 3.39× faster |
| flatnonzero | 3 elements | 583.1 | 171.6 | 3.40× faster |
| mod | 3 elements | 269.0 | 79.1 | 3.40× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 580.1 | 170.6 | 3.40× faster |
| Output reuse: positive | 512 × 3, float64 | 747.6 | 219.8 | 3.40× faster |
| Array method: prod | 3 elements | 446.8 | 131.3 | 3.40× faster |
| remainder | 3 elements | 269.3 | 79.1 | 3.41× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,105.4 | 2,086.7 | 3.41× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,683.4 | 91,200.0 | 3.41× faster |
| operator.matmul | 1,024 elements | 667.6 | 195.9 | 3.41× faster |
| Array method: min | 3 elements | 377.0 | 110.5 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 701.7 | 205.7 | 3.41× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,535.2 | 8,649.2 | 3.41× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,261.4 | 1,833.4 | 3.42× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,543.1 | 8,647.7 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,792.0 | 3.42× faster |
| eye | 2 × 2 | 679.7 | 198.9 | 3.42× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,579.3 | 462.0 | 3.42× faster |
| Array method: max | 3 elements | 376.0 | 109.9 | 3.42× faster |
| 3D vector component-wise multiplication | pre-existing rows | 273.9 | 80.0 | 3.42× faster |
| diff | 3 elements | 1,145.7 | 334.7 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.43× faster |
| Output reuse: logical not | 512 × 3, float64 | 750.0 | 219.0 | 3.43× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.4 | 637.5 | 3.43× faster |
| Output reuse: isnan | 8 × 3, float64 | 211.8 | 61.8 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,000.0 | 1,750.0 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,292.0 | 959.0 | 3.43× faster |
| Output reuse: isinf | 8 × 3, float64 | 211.6 | 61.6 | 3.44× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,625.0 | 1,053.6 | 3.44× faster |
| rollaxis | 16 × 64 | 395.9 | 114.9 | 3.45× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,116.8 | 1,484.6 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.5 | 604.5 | 3.45× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,286.5 | 953.1 | 3.45× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 572.6 | 166.0 | 3.45× faster |
| less equal | 1,024 elements | 668.4 | 193.8 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,666.4 | 3.45× faster |
| greater equal | 1,024 elements | 670.3 | 194.2 | 3.45× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,767.6 | 512.1 | 3.45× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 311,100.0 | 90,050.0 | 3.45× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,780.4 | 515.0 | 3.46× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,461.8 | 422.7 | 3.46× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,788.3 | 517.1 | 3.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,592.1 | 2,484.4 | 3.46× faster |
| logical not | 1,024 elements | 634.6 | 183.4 | 3.46× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,468.8 | 2,158.3 | 3.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,208.0 | 1,792.0 | 3.46× faster |
| int64 | scalar 3 | 190.9 | 55.1 | 3.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,193.2 | 921.1 | 3.47× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,191.6 | 920.6 | 3.47× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,615.4 | 2,484.4 | 3.47× faster |
| less | 1,024 elements | 667.6 | 192.5 | 3.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,959.8 | 564.5 | 3.47× faster |
| int64 | scalar 1,024 | 193.5 | 55.7 | 3.47× faster |
| greater | 1,024 elements | 670.1 | 192.9 | 3.47× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,796.2 | 517.1 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,792.0 | 1,666.5 | 3.48× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,797.5 | 517.1 | 3.48× faster |
| not equal | 1,024 elements | 669.2 | 192.5 | 3.48× faster |
| intp | scalar 1,024 | 192.0 | 55.2 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.0 | 2,809.6 | 3.48× faster |
| 2D vector component-wise multiplication | pre-existing rows | 272.0 | 78.2 | 3.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,333.5 | 3,833.0 | 3.48× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 20,166.6 | 5,791.6 | 3.48× faster |
| equal | 1,024 elements | 670.4 | 192.5 | 3.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,290.9 | 3.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,415.5 | 39,125.5 | 3.49× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,565.9 | 735.8 | 3.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,693.1 | 2,492.7 | 3.49× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,340.3 | 3,250.0 | 3.49× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,800.8 | 515.8 | 3.49× faster |
| 3D vector addition | pre-existing rows | 276.3 | 79.1 | 3.49× faster |
| integer operator.equal | 3 elements, int64 | 270.6 | 77.4 | 3.49× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,562.4 | 1,019.0 | 3.50× faster |
| Output reuse: isfinite | 8 × 3, float64 | 212.7 | 60.8 | 3.50× faster |
| intp | scalar 3 | 192.7 | 55.1 | 3.50× faster |
| full | 1,024 elements | 652.8 | 186.7 | 3.50× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,428.3 | 39,003.6 | 3.50× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 250.1 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.1 | 250.1 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,750.1 | 3.50× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 875.0 | 250.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,833.5 | 1,665.9 | 3.50× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 16,424.3 | 4,689.4 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,209.0 | 916.0 | 3.50× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 16,435.6 | 4,689.4 | 3.50× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,291.5 | 3,792.0 | 3.51× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,966.6 | 844.9 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,145.6 | 1,750.0 | 3.51× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,810.4 | 515.4 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,708.0 | 1,624.9 | 3.51× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,937.5 | 7,953.1 | 3.51× faster |
| integer operator.less equal | 3 elements, int64 | 273.2 | 77.8 | 3.51× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 28,020.9 | 7,963.5 | 3.52× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 28,015.6 | 7,958.3 | 3.52× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,253.7 | 1,776.5 | 3.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,715.2 | 487.0 | 3.52× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,386.4 | 1,529.1 | 3.52× faster |
| integer operator.greater equal | 3 elements, int64 | 272.8 | 77.4 | 3.52× faster |
| integer operator.not equal | 3 elements, int64 | 273.3 | 77.5 | 3.53× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,494.8 | 423.6 | 3.53× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,634.4 | 2,163.1 | 3.53× faster |
| integer operator.less | 3 elements, int64 | 275.7 | 78.1 | 3.53× faster |
| 2D vector addition | pre-existing rows | 273.2 | 77.3 | 3.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,490.4 | 704.8 | 3.53× faster |
| Array method: prod | 1,024 elements | 1,755.9 | 496.0 | 3.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,979.5 | 3,666.5 | 3.54× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,917.0 | 3,645.5 | 3.54× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,634.5 | 743.4 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 917.0 | 3.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 879.2 | 247.9 | 3.55× faster |
| Output reuse: multiply | 8 × 3, float64 | 352.8 | 99.5 | 3.55× faster |
| integer operator.greater | 3 elements, int64 | 273.8 | 77.1 | 3.55× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,264.5 | 637.5 | 3.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,963.4 | 834.0 | 3.55× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,764.3 | 496.5 | 3.55× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,641.1 | 741.9 | 3.56× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 266.7 | 3.56× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,769.7 | 496.8 | 3.56× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,799.0 | 504.7 | 3.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,954.9 | 828.9 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,951.7 | 827.8 | 3.57× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,505.2 | 421.9 | 3.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 594.1 | 166.3 | 3.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,950.5 | 825.9 | 3.57× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,322.9 | 1,208.3 | 3.58× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,971.3 | 26,262.3 | 3.58× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,142.4 | 26,306.7 | 3.58× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,081.3 | 26,283.5 | 3.58× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,331.6 | 1,210.1 | 3.58× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,958.3 | 826.3 | 3.58× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,059.9 | 26,272.3 | 3.58× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,013.2 | 26,254.1 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,496.9 | 697.3 | 3.58× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,960.9 | 826.8 | 3.58× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,064.6 | 1,134.6 | 3.58× faster |
| operator.right shift | 3 elements | 267.5 | 74.7 | 3.58× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,088.5 | 26,256.5 | 3.58× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.1 | 209.1 | 3.59× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,492.1 | 415.8 | 3.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.5 | 1,625.0 | 3.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,967.1 | 826.5 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,586.3 | 719.7 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,586.9 | 719.9 | 3.59× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,970.2 | 548.2 | 3.59× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 2,998.0 | 834.1 | 3.59× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,350.7 | 1,210.0 | 3.60× faster |
| integer operator.subtract | 3 elements, int64 | 267.9 | 74.4 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,458.5 | 1,791.5 | 3.61× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,492.5 | 413.7 | 3.61× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,492.1 | 413.3 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,548.2 | 705.4 | 3.61× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,347.2 | 1,203.1 | 3.61× faster |
| Array protocol: iter | 3 int64 elements | 426.3 | 117.9 | 3.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,164.6 | 598.6 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,479.4 | 1,791.0 | 3.62× faster |
| trace | 32 × 32 | 692.3 | 191.3 | 3.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.2 | 161.0 | 3.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,204.2 | 608.4 | 3.62× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 600.4 | 165.7 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,904.2 | 6,589.5 | 3.63× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 229.5 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.0 | 1,583.5 | 3.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,582.9 | 3.63× faster |
| arange: float stop | 10,000 elements | 3,547.6 | 976.4 | 3.63× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 61,808.2 | 17,008.2 | 3.63× faster |
| Output reuse: add | 8 × 3, float64 | 352.1 | 96.9 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,562.5 | 704.9 | 3.64× faster |
| rollaxis | 1 × 3 | 418.6 | 115.1 | 3.64× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,505.0 | 413.7 | 3.64× faster |
| integer operator.add | 3 elements, int64 | 270.8 | 74.4 | 3.64× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 28,932.2 | 7,947.9 | 3.64× faster |
| integer operator.bitwise and | 3 elements, int64 | 271.4 | 74.3 | 3.65× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,126.0 | 4,411.5 | 3.66× faster |
| operator.left shift | 3 elements | 270.7 | 74.0 | 3.66× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,147.7 | 4,411.3 | 3.66× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 591.1 | 161.5 | 3.66× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,651.7 | 997.1 | 3.66× faster |
| logical xor | 1,024 elements | 968.5 | 264.4 | 3.66× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,162.6 | 590.3 | 3.66× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,114.5 | 304.2 | 3.66× faster |
| operator.xor | 3 elements | 274.2 | 74.8 | 3.66× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,891.6 | 1,334.3 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.1 | 500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,416.5 | 1,750.1 | 3.67× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 3,865.2 | 1,054.2 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,417.0 | 1,750.1 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.5 | 500.0 | 3.67× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.1 | 74.5 | 3.67× faster |
| Arguments: index tuple | 8 × 3, float64 | 934.0 | 254.6 | 3.67× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 916.9 | 249.9 | 3.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,165.4 | 590.0 | 3.67× faster |
| where | 1,024 elements | 1,052.1 | 286.2 | 3.68× faster |
| full like | 1,024 elements | 757.2 | 205.8 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,750.0 | 1,562.5 | 3.68× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 3,871.5 | 1,051.5 | 3.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,229.6 | 604.5 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 812.5 | 3.69× faster |
| integer operator.multiply | 3 elements, int64 | 273.8 | 74.1 | 3.69× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,054.2 | 6,508.3 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,396.0 | 1,458.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,396.0 | 1,458.0 | 3.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,361.5 | 1,177.8 | 3.70× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,854.1 | 3,462.4 | 3.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,175.3 | 585.1 | 3.72× faster |
| array equiv | 3 elements | 931.6 | 250.4 | 3.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,700.8 | 724.9 | 3.73× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 21,583.4 | 5,791.8 | 3.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,702.5 | 725.1 | 3.73× faster |
| Output reuse: trunc | 8 × 3, float64 | 210.2 | 56.4 | 3.73× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,501.5 | 2,815.1 | 3.73× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 792.0 | 3.74× faster |
| count nonzero | 128 values, packed bool | 155.0 | 41.5 | 3.74× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,703.1 | 990.4 | 3.74× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 27,937.5 | 7,458.4 | 3.75× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 563,120.4 | 150,312.7 | 3.75× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,466.6 | 6,529.2 | 3.75× faster |
| Array method: any | 3 elements | 721.5 | 192.5 | 3.75× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 27,958.4 | 7,458.4 | 3.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.2 | 694.7 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 216.6 | 3.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,479.6 | 1,459.0 | 3.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,560.2 | 947.6 | 3.76× faster |
| identity | 32 × 32 | 1,227.7 | 326.7 | 3.76× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,254.1 | 333.4 | 3.76× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 987.5 | 262.5 | 3.76× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,614.0 | 694.4 | 3.76× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,041.9 | 542.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,458.5 | 3.77× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,593.8 | 6,506.3 | 3.78× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,972.2 | 3,959.1 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.3 | 885.7 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,833.5 | 1,541.0 | 3.79× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,626.5 | 693.7 | 3.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 792.1 | 3.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.0 | 885.3 | 3.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 583.0 | 3.79× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,351.9 | 884.4 | 3.79× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 209.0 | 3.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,357.6 | 885.7 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 500.0 | 3.79× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,273.5 | 335.8 | 3.79× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 587,600.0 | 154,941.6 | 3.79× faster |
| Output reuse: subtract | 8 × 3, float64 | 352.7 | 92.8 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,358.6 | 882.5 | 3.81× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,500.0 | 393.7 | 3.81× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 684.9 | 179.7 | 3.81× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 336,945.6 | 88,304.9 | 3.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,049.9 | 6,564.6 | 3.82× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,488.7 | 390.0 | 3.82× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,840.5 | 88,414.8 | 3.82× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,487.1 | 389.2 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,493.7 | 1,437.5 | 3.82× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 657.2 | 171.9 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,512.5 | 1,441.6 | 3.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,338.4 | 872.7 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,765.0 | 722.7 | 3.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,337.4 | 871.9 | 3.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,233.4 | 583.4 | 3.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,145.5 | 1,604.5 | 3.83× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,201.8 | 7,359.4 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,346.4 | 872.4 | 3.84× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 794.2 | 207.0 | 3.84× faster |
| array equal | 3 elements | 790.3 | 205.9 | 3.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 792.0 | 3.84× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,288.1 | 335.4 | 3.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,042.0 | 791.0 | 3.85× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 661.1 | 171.9 | 3.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,179.1 | 6,541.7 | 3.85× faster |
| Arguments: take clip | 8 × 3, float64 | 708.5 | 183.9 | 3.85× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 207,766.8 | 53,891.6 | 3.86× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,502.5 | 389.6 | 3.86× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 208,233.4 | 53,991.6 | 3.86× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 6,009.7 | 1,557.7 | 3.86× faster |
| array equiv | 1,024 elements | 1,396.7 | 362.0 | 3.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,792.0 | 1,500.0 | 3.86× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,652.0 | 2,498.4 | 3.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,766.7 | 1,233.3 | 3.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,656.3 | 2,497.9 | 3.87× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,229.6 | 576.5 | 3.87× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,667.6 | 947.9 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,583.0 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,125.1 | 1,583.0 | 3.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,347.3 | 864.9 | 3.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,346.4 | 864.6 | 3.87× faster |
| logical or | 1,024 elements | 1,055.1 | 272.6 | 3.87× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,196.4 | 825.3 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,362.5 | 6,541.7 | 3.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,380.5 | 355.9 | 3.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 350.5 | 90.2 | 3.89× faster |
| Array method: all | 1,024 elements | 1,051.2 | 270.4 | 3.89× faster |
| isclose | 128 × 128, strided int64, broadcast column | 54,217.0 | 13,937.3 | 3.89× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 246,952.2 | 63,438.4 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,167.0 | 1,584.0 | 3.89× faster |
| Output reuse: maximum | 8 × 3, float64 | 360.5 | 92.5 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,886.6 | 740.6 | 3.90× faster |
| arange: float dtype | 10,000 elements | 3,542.4 | 907.9 | 3.90× faster |
| Output reuse: minimum | 8 × 3, float64 | 361.0 | 92.5 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 459.0 | 3.90× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 751.0 | 192.3 | 3.91× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,750.0 | 958.9 | 3.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,548.0 | 6,520.9 | 3.92× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 500.0 | 3.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,039.4 | 775.7 | 3.92× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,014.1 | 258.7 | 3.92× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 455.6 | 116.3 | 3.92× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,864.7 | 730.1 | 3.92× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 562.5 | 3.93× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,953.1 | 7,114.6 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,685.2 | 682.1 | 3.94× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.0 | 128.5 | 3.94× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 755.5 | 191.9 | 3.94× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,638.5 | 416.0 | 3.94× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 249,988.9 | 63,450.7 | 3.94× faster |
| ones | 1,024 elements | 707.7 | 179.5 | 3.94× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 519.6 | 131.7 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,124.9 | 792.1 | 3.95× faster |
| integer true divide | 3 elements, int64 | 535.9 | 135.8 | 3.95× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 670.1 | 169.6 | 3.95× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 28,114.6 | 7,114.6 | 3.95× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,983.5 | 3,032.3 | 3.95× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 28,036.5 | 7,093.8 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.5 | 875.0 | 3.95× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,968.8 | 7,073.0 | 3.95× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 246,693.6 | 62,367.2 | 3.96× faster |
| integer divide | 3 elements, int64 | 534.4 | 135.0 | 3.96× faster |
| 2D vector cross product | pre-existing rows | 302.6 | 76.4 | 3.96× faster |
| interp.unordered | 3 elements | 520.6 | 131.5 | 3.96× faster |
| trace | 1 × 3 | 690.4 | 174.3 | 3.96× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,652.5 | 1,173.7 | 3.96× faster |
| Arguments: full like dtype | 8 × 3, int64 | 749.7 | 189.1 | 3.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,079.7 | 1,028.8 | 3.97× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,284.8 | 828.1 | 3.97× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,854.2 | 466.7 | 3.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,089.4 | 1,029.1 | 3.97× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,479.5 | 875.0 | 3.98× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,146.0 | 791.0 | 3.98× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,075.4 | 1,024.4 | 3.98× faster |
| Arguments: index range | 512 × 3, float64 | 16,816.7 | 4,225.0 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 574.1 | 144.2 | 3.98× faster |
| array equal | 1,024 elements | 1,261.2 | 316.8 | 3.98× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 580.1 | 145.5 | 3.99× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,658.3 | 666.7 | 3.99× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,774.6 | 444.6 | 3.99× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,782.5 | 446.2 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,916.0 | 479.5 | 4.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 542.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.1 | 542.0 | 4.00× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,648.5 | 1,162.6 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,305.8 | 326.5 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 249,591.3 | 62,367.1 | 4.00× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,787.9 | 446.7 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 124.9 | 4.00× faster |
| Output reuse: prod | 512 × 3, float64 | 3,779.6 | 944.1 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 143.6 | 4.01× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,863.8 | 3,455.7 | 4.01× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 679.4 | 169.3 | 4.01× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 582.8 | 145.2 | 4.01× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,789.6 | 445.4 | 4.02× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,795.0 | 446.7 | 4.02× faster |
| repeat | 1,024 elements | 1,263.2 | 314.3 | 4.02× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 582.5 | 144.9 | 4.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,051.6 | 758.5 | 4.02× faster |
| ravel multi index | 3 elements | 612.9 | 152.2 | 4.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.2 | 130.3 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 465.5 | 115.4 | 4.03× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 620.5 | 153.9 | 4.03× faster |
| round | 1,024 elements | 768.0 | 190.3 | 4.04× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,797.5 | 445.0 | 4.04× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 7,850.4 | 1,942.0 | 4.04× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 26,014.0 | 6,430.3 | 4.05× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,541.5 | 875.0 | 4.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.9 | 875.0 | 4.05× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.7 | 130.1 | 4.05× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,571.6 | 634.5 | 4.05× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,414.6 | 1,582.3 | 4.05× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,749.0 | 1,417.0 | 4.06× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,549.0 | 627.2 | 4.06× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,576.0 | 633.8 | 4.06× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 444.4 | 109.3 | 4.07× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,172.9 | 2,499.1 | 4.07× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 443.7 | 109.0 | 4.07× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 23,250.0 | 5,708.3 | 4.07× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,229.5 | 792.1 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 589.4 | 144.5 | 4.08× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 90,333.4 | 22,152.7 | 4.08× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 707.7 | 173.5 | 4.08× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,437.5 | 1,333.1 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,209.0 | 541.5 | 4.08× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,341.5 | 15,518.0 | 4.08× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.9 | 127.5 | 4.09× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,613.0 | 394.5 | 4.09× faster |
| Output reuse: copysign | 512 × 3, float64 | 943.0 | 230.5 | 4.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.9 | 1,333.1 | 4.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 673.3 | 164.4 | 4.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,265.5 | 2,504.7 | 4.10× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,022.1 | 737.3 | 4.10× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,545.8 | 377.1 | 4.10× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,918.6 | 711.9 | 4.10× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,020.7 | 736.7 | 4.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 711.6 | 173.5 | 4.10× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 90,403.0 | 22,027.7 | 4.10× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 666.7 | 162.4 | 4.10× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,302.1 | 1,534.8 | 4.11× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,251.6 | 1,035.3 | 4.11× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,597.8 | 876.0 | 4.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,624.9 | 1,125.0 | 4.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,294.8 | 2,503.3 | 4.11× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 162.1 | 4.11× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,281.6 | 1,040.2 | 4.12× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,874,908.4 | 941,275.0 | 4.12× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,942,116.6 | 470,533.2 | 4.13× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 434.3 | 105.0 | 4.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,597.2 | 867.8 | 4.14× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 526.2 | 126.9 | 4.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,600.4 | 867.8 | 4.15× faster |
| Arguments: take wrap | 8 × 3, float64 | 722.7 | 174.2 | 4.15× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 683.3 | 164.4 | 4.16× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 48,389.0 | 11,639.0 | 4.16× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 681.3 | 163.7 | 4.16× faster |
| 2D vector addition | indexed row, tuple as right operand | 526.4 | 126.5 | 4.16× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.9 | 123.7 | 4.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,643.4 | 874.7 | 4.17× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,647.6 | 875.0 | 4.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,379.8 | 330.7 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 686.0 | 164.4 | 4.17× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,358.2 | 10,850.0 | 4.18× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 615.8 | 147.3 | 4.18× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 811.0 | 193.9 | 4.18× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 26,041.7 | 6,222.3 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.3 | 129.8 | 4.19× faster |
| around | 1,024 elements | 801.1 | 191.4 | 4.19× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.7 | 127.0 | 4.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,541.5 | 1,084.0 | 4.19× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 64,221.5 | 15,314.8 | 4.19× faster |
| cumsum | 1,024 elements | 4,473.3 | 1,066.2 | 4.20× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,767.1 | 420.8 | 4.20× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 359,139.0 | 85,500.0 | 4.20× faster |
| meshgrid | two 32-element vectors | 6,431.8 | 1,530.9 | 4.20× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 23,236.0 | 5,514.0 | 4.21× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,123.9 | 266.4 | 4.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.1 | 1,125.0 | 4.22× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,305.5 | 546.0 | 4.22× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 32,938.5 | 7,789.2 | 4.23× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,167.0 | 1,458.0 | 4.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,329.9 | 550.5 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 545.2 | 128.8 | 4.23× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,623.0 | 855.1 | 4.24× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,069.2 | 724.3 | 4.24× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,783.8 | 420.8 | 4.24× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,864.2 | 4,685.8 | 4.24× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 359,708.3 | 84,764.0 | 4.24× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.6 | 129.2 | 4.25× faster |
| squared length | 128 values, stepped bool | 204.9 | 48.2 | 4.25× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 12,004.0 | 2,825.1 | 4.25× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 179,916.7 | 42,333.3 | 4.25× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,601.0 | 376.7 | 4.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 206.4 | 48.5 | 4.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 550.2 | 129.3 | 4.25× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,973.1 | 463.5 | 4.26× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 539.3 | 126.6 | 4.26× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,625.0 | 1,084.0 | 4.27× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,552.6 | 597.9 | 4.27× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.9 | 128.8 | 4.27× faster |
| integer operator.true divide | 3 elements, int64 | 544.4 | 127.4 | 4.27× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,556.3 | 595.8 | 4.29× faster |
| 3D vector addition | indexed row, tuple as right operand | 550.4 | 128.3 | 4.29× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 691.2 | 160.8 | 4.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 691.9 | 160.8 | 4.30× faster |
| identity | 2 × 2 | 917.4 | 213.1 | 4.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,068.2 | 712.6 | 4.31× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,524.8 | 586.3 | 4.31× faster |
| argmax | 1,024 elements | 1,301.8 | 302.2 | 4.31× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,459.6 | 802.6 | 4.31× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,858.8 | 895.0 | 4.31× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,918.8 | 11,574.8 | 4.31× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,181.1 | 21,828.6 | 4.31× faster |
| interp | 3 elements | 520.8 | 120.6 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 208.3 | 48.2 | 4.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 204.4 | 47.2 | 4.33× faster |
| Array protocol: iter | 1,024 int64 elements | 20,101.0 | 4,639.6 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 500.0 | 4.33× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,001.6 | 21,689.6 | 4.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,596.0 | 599.0 | 4.33× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 48,389.0 | 11,153.0 | 4.34× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,259.9 | 21,712.4 | 4.34× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 189.5 | 43.6 | 4.34× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,104.5 | 21,664.1 | 4.34× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,541.5 | 583.5 | 4.36× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,768.3 | 1,323.7 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,542.0 | 583.0 | 4.36× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,956.7 | 678.0 | 4.36× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,769.8 | 1,321.9 | 4.36× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 206.4 | 47.2 | 4.37× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 674.8 | 154.3 | 4.37× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,782.1 | 1,321.9 | 4.37× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 763.0 | 174.4 | 4.38× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,723.1 | 622.3 | 4.38× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 179,861.0 | 41,083.4 | 4.38× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,421.9 | 9,000.0 | 4.38× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,799.2 | 1,323.1 | 4.38× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 321.9 | 73.4 | 4.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 566.5 | 129.2 | 4.39× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 678.4 | 154.6 | 4.39× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,591.7 | 362.5 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,378.7 | 2,132.5 | 4.40× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,333.4 | 8,942.7 | 4.40× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,359.4 | 8,947.9 | 4.40× faster |
| Output reuse: not equal | 512 × 3, float64 | 914.1 | 207.7 | 4.40× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,541.6 | 8,984.4 | 4.40× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,593.9 | 589.2 | 4.40× faster |
| Output reuse: argmin | 8 × 3, float64 | 567.4 | 128.9 | 4.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,593.8 | 588.5 | 4.41× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,777.5 | 403.3 | 4.41× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,362.9 | 308.8 | 4.41× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,593.2 | 812.8 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.0 | 584.0 | 4.42× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,365.0 | 308.3 | 4.43× faster |
| indices | 32 × 32 | 2,112.3 | 476.9 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,020.7 | 1,583.9 | 4.43× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,946.9 | 888.4 | 4.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,945.3 | 887.9 | 4.44× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,797.1 | 404.2 | 4.45× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,327.6 | 748.0 | 4.45× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 459.0 | 4.45× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 459.0 | 4.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,939.1 | 885.1 | 4.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,947.4 | 886.9 | 4.45× faster |
| Arguments: searchsorted right | 8 elements | 630.2 | 141.6 | 4.45× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,946.9 | 885.7 | 4.46× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 623.0 | 139.6 | 4.46× faster |
| floor divide | 1,024 elements | 5,181.3 | 1,161.0 | 4.46× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,768.8 | 396.2 | 4.46× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 5,094.3 | 1,141.2 | 4.46× faster |
| Array method: mean | 1,024 elements | 1,392.8 | 311.7 | 4.47× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,476.5 | 1,671.7 | 4.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,641.6 | 590.5 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 629.2 | 140.6 | 4.47× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 630.0 | 140.8 | 4.48× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,509.0 | 8,828.1 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,642.6 | 590.2 | 4.48× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,770.8 | 395.4 | 4.48× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 12,048.7 | 2,687.5 | 4.48× faster |
| Output reuse: var | 512 × 3, float64 | 12,952.1 | 2,889.0 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,611.2 | 582.4 | 4.48× faster |
| divmod | 3 elements | 607.8 | 135.3 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 633.3 | 141.0 | 4.49× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,791.2 | 398.3 | 4.50× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,568.6 | 793.6 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 626.6 | 139.3 | 4.50× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,717.4 | 603.8 | 4.50× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,622.2 | 360.2 | 4.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 541.0 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 629.2 | 139.3 | 4.52× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,675.0 | 370.8 | 4.52× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,413.0 | 312.7 | 4.52× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,794.1 | 839.6 | 4.52× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 834.1 | 184.4 | 4.52× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,804.6 | 398.8 | 4.53× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,795.4 | 396.7 | 4.53× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 676,183.2 | 149,383.4 | 4.53× faster |
| Arguments: ones like shape | 8 × 3, float64 | 797.2 | 176.0 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 620.9 | 137.0 | 4.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.0 | 542.0 | 4.54× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,909.7 | 860.8 | 4.54× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,360,491.8 | 299,116.8 | 4.55× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,191.6 | 5,975.0 | 4.55× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,241.6 | 5,983.2 | 4.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,708.7 | 594.7 | 4.55× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 624.3 | 137.0 | 4.56× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 190.1 | 41.7 | 4.56× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,922.3 | 859.8 | 4.56× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 9,104.1 | 1,994.7 | 4.56× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,810.8 | 396.7 | 4.57× faster |
| Arguments: ones dtype | 8 × 3, int64 | 603.8 | 131.9 | 4.58× faster |
| ptp | 1,024 elements | 1,517.8 | 331.5 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,292.0 | 500.0 | 4.58× faster |
| Output reuse: std | 512 × 3, float64 | 13,522.0 | 2,949.8 | 4.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,716.1 | 592.5 | 4.58× faster |
| Arguments: index range | 8 × 3, float64 | 1,238.7 | 269.9 | 4.59× faster |
| sort | 16 × 64, bool, strided axis 0 | 14,127.6 | 3,076.5 | 4.59× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,685.4 | 366.7 | 4.60× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,960.4 | 1,079.1 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 624.4 | 135.7 | 4.60× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,330.9 | 1,158.0 | 4.60× faster |
| Output reuse: amin | 512 × 3, float64 | 6,587.2 | 1,430.8 | 4.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 799.8 | 173.4 | 4.61× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,343.2 | 1,158.6 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 743.9 | 161.2 | 4.61× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,298.6 | 1,364.6 | 4.62× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,116.7 | 2,841.6 | 4.62× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 24,813.0 | 5,373.3 | 4.62× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 541.0 | 4.62× faster |
| Arguments: var correction | 512 × 3, float64 | 13,014.6 | 2,814.6 | 4.62× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 12,041.7 | 2,604.2 | 4.62× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.2 | 97.8 | 4.63× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,141.7 | 894.0 | 4.63× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,937.5 | 2,787.5 | 4.64× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 9,114.5 | 1,963.5 | 4.64× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 296,105.5 | 63,737.1 | 4.65× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 197,644.4 | 42,492.1 | 4.65× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 199,167.3 | 42,815.6 | 4.65× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,301.9 | 709.8 | 4.65× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 12,478.5 | 2,682.1 | 4.65× faster |
| vecdot | 3 elements | 477.4 | 102.6 | 4.65× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 634.3 | 136.0 | 4.66× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 625.0 | 4.67× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,923.3 | 411.9 | 4.67× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,770.0 | 378.8 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,791.6 | 1,450.0 | 4.68× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,541.9 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| full | 3 elements | 487.7 | 104.0 | 4.69× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,794.6 | 382.1 | 4.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,031.6 | 2,134.1 | 4.70× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,316.5 | 492.7 | 4.70× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,801.5 | 807.6 | 4.71× faster |
| prod | 1,024 elements | 2,166.5 | 460.1 | 4.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,354.5 | 500.0 | 4.71× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,634.5 | 771.8 | 4.71× faster |
| broadcast shapes | 1,024 elements | 760.5 | 161.2 | 4.72× faster |
| bincount | 1,024 elements | 1,558.7 | 330.4 | 4.72× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,631.3 | 2,887.5 | 4.72× faster |
| Arguments: std correction | 512 × 3, float64 | 13,495.9 | 2,858.4 | 4.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,404.6 | 720.7 | 4.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 687.5 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 625.0 | 4.73× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,489.5 | 2,850.0 | 4.73× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,311.9 | 277.1 | 4.73× faster |
| Arguments: fromiter count | 512 Python integers | 6,116.7 | 1,291.7 | 4.74× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,230,008.4 | 470,916.6 | 4.74× faster |
| broadcast shapes | 3 elements | 765.9 | 161.7 | 4.74× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,566.6 | 541.7 | 4.74× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,462,550.0 | 941,158.2 | 4.74× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.9 | 4.74× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,478.4 | 522.4 | 4.74× faster |
| moveaxis | 16 × 64 | 1,560.4 | 328.9 | 4.75× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 455.6 | 96.0 | 4.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 583.0 | 4.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,513.8 | 739.4 | 4.75× faster |
| 2D vector addition | existing row, tuple as left operand | 456.8 | 96.1 | 4.76× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.5 | 4.76× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.5 | 4.76× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,260.4 | 475.0 | 4.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,562.5 | 958.5 | 4.76× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 728.8 | 152.8 | 4.77× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,639.8 | 343.6 | 4.77× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,892.7 | 5,006.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 541.0 | 4.77× faster |
| moveaxis | 1 × 3 | 1,566.7 | 327.8 | 4.78× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 731.3 | 153.0 | 4.78× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,166.3 | 871.6 | 4.78× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,221.7 | 464.7 | 4.78× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,304.9 | 272.9 | 4.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,392.9 | 500.2 | 4.78× faster |
| in-place multiply | 3 elements | 500.0 | 104.5 | 4.79× faster |
| in-place bitwise or | 3 elements | 500.0 | 104.5 | 4.79× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.7 | 94.0 | 4.79× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 27,843.8 | 5,812.5 | 4.79× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,833.3 | 4,555.3 | 4.79× faster |
| 2D vector addition | existing row, tuple as right operand | 455.1 | 94.8 | 4.80× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 27,895.8 | 5,802.1 | 4.81× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,636.0 | 8,651.5 | 4.81× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 442.1 | 91.8 | 4.81× faster |
| ones like | 1,024 elements | 882.7 | 183.3 | 4.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,417.0 | 917.0 | 4.82× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,199.9 | 871.7 | 4.82× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,416.0 | 500.0 | 4.83× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,981.3 | 616.9 | 4.83× faster |
| zeros like | 1,024 elements | 793.2 | 163.9 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 453.4 | 93.6 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,866.6 | 1,004.2 | 4.85× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 10,697.9 | 2,204.1 | 4.85× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,088.4 | 3,107.3 | 4.86× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,411.5 | 15,317.1 | 4.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 445.5 | 91.6 | 4.86× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,375.4 | 282.9 | 4.86× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,229.5 | 458.5 | 4.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.0 | 624.9 | 4.87× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,791.7 | 8,791.7 | 4.87× faster |
| Arguments: isclose atol | 512 × 3, float64 | 10,750.0 | 2,208.4 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 290.9 | 4.87× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 290.9 | 4.87× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 28,216.8 | 5,791.6 | 4.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,056.5 | 627.3 | 4.87× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,062.5 | 2,062.5 | 4.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,007.1 | 411.2 | 4.88× faster |
| matmul | 3 elements | 516.5 | 105.8 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,541.5 | 520.5 | 4.88× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,380.4 | 282.5 | 4.89× faster |
| Output reuse: greater | 512 × 3, float64 | 915.1 | 187.1 | 4.89× faster |
| mean: empty rows | 10,000 elements | 6,297.6 | 1,287.4 | 4.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,854.5 | 583.5 | 4.89× faster |
| Output reuse: equal | 512 × 3, float64 | 914.9 | 187.0 | 4.89× faster |
| Output reuse: greater equal | 512 × 3, float64 | 914.7 | 186.9 | 4.89× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,978.8 | 608.4 | 4.90× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,158.6 | 1,053.4 | 4.90× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,156.4 | 1,052.6 | 4.90× faster |
| Output reuse: less equal | 512 × 3, float64 | 914.2 | 186.6 | 4.90× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,108.2 | 1,041.7 | 4.90× faster |
| where | 3 elements | 522.7 | 106.6 | 4.90× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,978.8 | 606.6 | 4.91× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 331.3 | 4.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,937.5 | 2,020.5 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,875.0 | 8,708.3 | 4.92× faster |
| Output reuse: less | 512 × 3, float64 | 920.1 | 186.7 | 4.93× faster |
| all | 1,024 elements | 1,446.6 | 293.5 | 4.93× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 690,124.9 | 139,991.4 | 4.93× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,923.1 | 2,620.4 | 4.93× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,122.1 | 1,038.0 | 4.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,542.0 | 717.5 | 4.94× faster |
| full like | 3 elements | 600.3 | 121.6 | 4.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,368.2 | 679.7 | 4.96× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,541.0 | 916.0 | 4.96× faster |
| fromiter | 1,024 elements | 11,792.2 | 2,377.6 | 4.96× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,651.7 | 7,790.0 | 4.96× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,270.5 | 1,666.5 | 4.96× faster |
| stack | 3 elements | 1,237.6 | 249.1 | 4.97× faster |
| Output reuse: hypot | 8 × 3, float64 | 394.4 | 79.4 | 4.97× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,272.8 | 255.9 | 4.97× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,190.8 | 1,042.4 | 4.98× faster |
| Array method: sum | 3 elements | 382.2 | 76.6 | 4.99× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,200.3 | 1,041.7 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.1 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.1 | 292.0 | 4.99× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 162.5 | 5.00× faster |
| zeros like: dtype=float | 512 elements | 812.5 | 162.5 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,792.0 | 958.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 290.9 | 5.01× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.5 | 290.9 | 5.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,078.6 | 613.6 | 5.02× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 466.1 | 92.9 | 5.02× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 579.0 | 115.3 | 5.02× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.7 | 94.3 | 5.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 478.0 | 94.9 | 5.04× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 562.5 | 5.04× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 438,741.8 | 87,008.4 | 5.04× faster |
| remainder | 1,024 elements | 5,208.0 | 1,031.8 | 5.05× faster |
| 3D vector subtraction | existing row, tuple as left operand | 477.0 | 94.3 | 5.06× faster |
| mod | 1,024 elements | 5,193.9 | 1,027.0 | 5.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 584.0 | 5.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.1 | 5.07× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 1,666.5 | 5.08× faster |
| Output reuse: stack | 8 × 3, float64 | 1,456.5 | 286.9 | 5.08× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,300.4 | 5,967.9 | 5.08× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 541.0 | 5.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,129.2 | 418.7 | 5.08× faster |
| 3D vector addition | existing row, tuple as right operand | 478.4 | 94.1 | 5.09× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,142.5 | 1,010.2 | 5.09× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,141.1 | 1,009.5 | 5.09× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,581.1 | 3,844.2 | 5.09× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 470.4 | 92.3 | 5.10× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,187.5 | 625.0 | 5.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 584.1 | 5.10× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,833.3 | 4,277.7 | 5.10× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 542.0 | 5.11× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 29,608.4 | 5,791.6 | 5.11× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,133.1 | 1,003.6 | 5.11× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,315.3 | 843.0 | 5.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,312.7 | 646.6 | 5.12× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,312.2 | 646.2 | 5.13× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,244.8 | 3,746.8 | 5.14× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,147.7 | 1,002.2 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,499.9 | 875.0 | 5.14× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,317.7 | 645.0 | 5.14× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,314.3 | 644.2 | 5.14× faster |
| 3D vector addition | existing row, tuple as left operand | 479.8 | 93.2 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 542.0 | 5.15× faster |
| repeat | 3 elements | 566.1 | 109.9 | 5.15× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,318.0 | 643.9 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 480.1 | 93.1 | 5.16× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 290.9 | 5.16× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 290.9 | 5.16× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 290.9 | 5.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 3,775.4 | 732.1 | 5.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 319.2 | 61.9 | 5.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,321.9 | 643.9 | 5.16× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,791.1 | 541.0 | 5.16× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,155.0 | 994.9 | 5.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 685.2 | 131.8 | 5.20× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,171.8 | 994.2 | 5.20× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,963.0 | 1,914.1 | 5.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.1 | 5.21× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,604.6 | 500.0 | 5.21× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 891,441.6 | 171,000.0 | 5.21× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,642.3 | 3,180.0 | 5.23× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 270.5 | 5.24× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,691.6 | 5,664.5 | 5.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,818.4 | 537.1 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 692.5 | 131.8 | 5.25× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,820.6 | 536.8 | 5.25× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,767.1 | 905.8 | 5.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,182.1 | 414.2 | 5.27× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,732.8 | 708.4 | 5.27× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 458.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.5 | 292.1 | 5.28× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,361.2 | 2,152.7 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,211.8 | 229.5 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,917.8 | 741.9 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,541.9 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,488.0 | 470.8 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.9 | 291.5 | 5.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| sum | 1,024 elements | 1,051.9 | 198.7 | 5.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.29× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 185,227.5 | 34,980.1 | 5.30× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,977.4 | 373.3 | 5.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| integer operator.matmul | 3 elements, int64 | 495.4 | 93.4 | 5.30× faster |
| clip | 1,024 elements | 1,881.4 | 354.4 | 5.31× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 133.3 | 5.31× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,441.5 | 1,585.4 | 5.32× faster |
| nonzero | 1,024 elements | 2,383.3 | 447.4 | 5.33× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,635.0 | 306.7 | 5.33× faster |
| integer true divide | 1,024 elements, int64 | 1,588.9 | 297.8 | 5.33× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,368.1 | 818.5 | 5.34× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,229.0 | 604.5 | 5.34× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,615.0 | 302.3 | 5.34× faster |
| integer divide | 1,024 elements, int64 | 1,591.6 | 297.8 | 5.34× faster |
| flatnonzero | 1,024 elements | 2,633.2 | 492.5 | 5.35× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,615.1 | 300.9 | 5.37× faster |
| Output reuse: greater equal | 8 × 3, float64 | 364.0 | 67.8 | 5.37× faster |
| Output reuse: greater | 8 × 3, float64 | 364.6 | 67.9 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,791.0 | 5.37× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,612.8 | 300.1 | 5.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,687.5 | 500.0 | 5.37× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,300.0 | 5,629.2 | 5.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,584.0 | 479.5 | 5.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 541.0 | 5.39× faster |
| Output reuse: less | 8 × 3, float64 | 363.3 | 67.3 | 5.40× faster |
| Output reuse: not equal | 8 × 3, float64 | 364.0 | 67.4 | 5.40× faster |
| Output reuse: less equal | 8 × 3, float64 | 362.4 | 67.1 | 5.40× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,410.9 | 630.8 | 5.41× faster |
| Arguments: split axis | 8 × 3, float64 | 3,541.3 | 654.3 | 5.41× faster |
| Output reuse: equal | 8 × 3, float64 | 364.3 | 67.3 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 500.0 | 5.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 500.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,354.5 | 249.9 | 5.42× faster |
| Arguments: full array fill | 512 × 3, float64 | 2,822.9 | 520.8 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,583.0 | 292.0 | 5.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,341.3 | 247.1 | 5.43× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,220.2 | 776.0 | 5.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,710.4 | 6,012.5 | 5.44× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,151.1 | 21,896.9 | 5.44× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,631.6 | 1,218.6 | 5.44× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 552.7 | 101.4 | 5.45× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,623.5 | 1,214.2 | 5.46× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,795.8 | 512.5 | 5.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,729.5 | 500.0 | 5.46× faster |
| Arguments: split axis | 512 × 3, float64 | 3,593.8 | 658.3 | 5.46× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,133.2 | 21,782.8 | 5.47× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,300.6 | 237.7 | 5.47× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,220.4 | 771.3 | 5.47× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,776.2 | 324.6 | 5.47× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,471.4 | 268.8 | 5.47× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,787.5 | 326.2 | 5.48× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,796.2 | 327.5 | 5.48× faster |
| random.randint | 1,024 elements | 8,420.7 | 1,535.1 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 292.0 | 5.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.0 | 542.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.1 | 5.50× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,790.0 | 325.4 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,347.2 | 2,062.5 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,520.5 | 458.0 | 5.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,874.9 | 1,791.5 | 5.51× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 32,937.5 | 5,975.0 | 5.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,385.6 | 976.9 | 5.51× faster |
| amin | 1,024 elements | 916.7 | 166.2 | 5.51× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,384.5 | 976.4 | 5.51× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,603.6 | 653.4 | 5.51× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,589.6 | 287.5 | 5.53× faster |
| amax | 1,024 elements | 915.0 | 165.5 | 5.53× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,427.3 | 1,704.0 | 5.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.0 | 458.0 | 5.55× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 11,791.6 | 2,125.0 | 5.55× faster |
| broadcast to | 3 elements | 1,394.4 | 251.3 | 5.55× faster |
| Arguments: allclose atol | 512 × 3, float64 | 11,804.2 | 2,125.0 | 5.55× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,657.3 | 838.0 | 5.56× faster |
| broadcast to | 1,024 elements | 1,394.4 | 250.8 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,371.0 | 964.4 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,625.7 | 650.9 | 5.57× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,871.8 | 695.1 | 5.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,485.3 | 266.5 | 5.57× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,319.2 | 236.5 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,885.4 | 695.9 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,395.5 | 249.9 | 5.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,597.6 | 286.0 | 5.59× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,779.2 | 317.9 | 5.60× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 679.0 | 121.3 | 5.60× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 222,274.0 | 39,649.6 | 5.61× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,785.0 | 318.3 | 5.61× faster |
| argwhere | 1,024 elements | 3,758.3 | 669.9 | 5.61× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,670.8 | 832.3 | 5.61× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 270.5 | 5.62× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 133.4 | 5.62× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,494.3 | 621.3 | 5.62× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,685.8 | 832.7 | 5.63× faster |
| interp.unordered | 1,024 elements | 52,926.7 | 9,390.3 | 5.64× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,611.2 | 817.8 | 5.64× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,194.1 | 26,985.0 | 5.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,354.0 | 417.0 | 5.65× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,262.5 | 400.0 | 5.66× faster |
| meshgrid | two 3-element vectors | 5,956.6 | 1,053.0 | 5.66× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 222,346.3 | 39,285.8 | 5.66× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.1 | 250.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.4 | 250.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 250.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 249.9 | 5.67× faster |
| zeros like: dtype=float | 8 elements | 708.3 | 125.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.5 | 500.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,007.5 | 177.7 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 9,206.3 | 1,623.1 | 5.67× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 185,195.8 | 32,604.0 | 5.68× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 197,992.4 | 34,821.5 | 5.69× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,245.1 | 569.9 | 5.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 417.0 | 5.70× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 270.5 | 5.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 541.0 | 5.70× faster |
| zeros like: dtype=int | 8 elements | 712.5 | 125.0 | 5.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 270.5 | 5.70× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,009.8 | 177.1 | 5.70× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,656.5 | 640.6 | 5.71× faster |
| Output reuse: stack | 512 × 3, float64 | 6,052.8 | 1,060.3 | 5.71× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 416.0 | 5.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,357.4 | 587.2 | 5.72× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 290,575.0 | 50,575.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 250.1 | 5.75× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 250.1 | 5.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 250.1 | 5.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 250.1 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 500.0 | 5.75× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,911.5 | 506.0 | 5.75× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 9,303.6 | 1,615.1 | 5.76× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,264.6 | 566.6 | 5.76× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,337.6 | 578.8 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,584.0 | 1,833.1 | 5.77× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,645.5 | 458.0 | 5.78× faster |
| array split | 1,024 elements | 3,518.3 | 609.1 | 5.78× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 328.4 | 56.6 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,329.6 | 229.2 | 5.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 459.0 | 5.81× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 459.0 | 5.81× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 432.5 | 74.4 | 5.82× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,281.3 | 564.2 | 5.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,190.9 | 204.8 | 5.82× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 198,892.2 | 34,182.6 | 5.82× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,211.6 | 208.2 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 250.1 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 250.1 | 5.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.5 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 249.9 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.1 | 5.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.9 | 249.9 | 5.84× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,623.0 | 619.0 | 5.85× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,307.6 | 223.4 | 5.85× faster |
| Array method: any | 1,024 elements | 1,131.9 | 193.3 | 5.85× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,610.1 | 40,025.6 | 5.86× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,487.9 | 39,959.3 | 5.87× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,306.3 | 222.5 | 5.87× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,223.3 | 548.9 | 5.87× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,783.5 | 9,667.2 | 5.87× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 198,524.7 | 33,769.0 | 5.88× faster |
| tile | 1,024 elements | 1,892.8 | 321.9 | 5.88× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,385.2 | 914.9 | 5.89× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 375.0 | 5.89× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,708.4 | 629.2 | 5.89× faster |
| split | 1,024 elements | 3,894.6 | 660.0 | 5.90× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 328.8 | 55.7 | 5.91× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.1 | 458.0 | 5.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 500.0 | 5.92× faster |
| operator.matmul | 3 elements | 512.1 | 86.6 | 5.92× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 198,749.5 | 33,593.3 | 5.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 250.1 | 5.92× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,253.8 | 1,056.8 | 5.92× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,448.2 | 244.5 | 5.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,959.1 | 667.1 | 5.94× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,327.6 | 223.6 | 5.94× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 420.8 | 70.8 | 5.94× faster |
| rad2deg | 1,024 elements | 1,271.6 | 214.0 | 5.94× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 420.9 | 70.8 | 5.94× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 346,900.0 | 58,350.0 | 5.95× faster |
| Arguments: full like array fill | 512 × 3, float64 | 2,925.0 | 491.7 | 5.95× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.1 | 5.95× faster |
| in-place floor divide | 3 elements | 500.0 | 84.1 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.1 | 5.95× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,685.4 | 283.3 | 5.95× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 347,100.0 | 58,291.6 | 5.95× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,632.6 | 777.9 | 5.96× faster |
| in-place add | 3 elements | 500.0 | 83.9 | 5.96× faster |
| in-place subtract | 3 elements | 500.0 | 83.9 | 5.96× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 420.6 | 70.4 | 5.97× faster |
| searchsorted | 3 elements | 588.7 | 98.5 | 5.97× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,253.8 | 1,045.5 | 5.98× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,621.0 | 605.1 | 5.98× faster |
| in-place bitwise xor | 3 elements | 500.0 | 83.5 | 5.99× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,427.5 | 38,933.6 | 6.00× faster |
| inner | 3 elements | 470.4 | 78.4 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,850.0 | 308.3 | 6.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 158.3 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| take | 3 elements | 583.5 | 97.2 | 6.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 332.9 | 6.01× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,764.0 | 460.1 | 6.01× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,624.9 | 270.5 | 6.01× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,625.0 | 270.5 | 6.01× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.1 | 208.0 | 6.01× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 438.5 | 72.9 | 6.01× faster |
| isneginf | 1,024 elements | 1,161.7 | 193.1 | 6.02× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 433.0 | 72.0 | 6.02× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 438.8 | 72.9 | 6.02× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,231.0 | 1,201.3 | 6.02× faster |
| degrees | 1,024 elements | 1,274.3 | 211.6 | 6.02× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,314.4 | 38,903.3 | 6.02× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,093.8 | 1,177.1 | 6.03× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,283.7 | 544.2 | 6.03× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,614.8 | 1,095.8 | 6.04× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 352,550.0 | 58,383.4 | 6.04× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,209.8 | 200.2 | 6.04× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 352,850.0 | 58,375.0 | 6.04× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,627.9 | 1,096.5 | 6.04× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,966.1 | 821.2 | 6.05× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 443.0 | 73.2 | 6.05× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 437.5 | 72.3 | 6.05× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 438.1 | 72.3 | 6.06× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 438.2 | 72.3 | 6.06× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,302.7 | 214.8 | 6.06× faster |
| Arguments: flip axis | 512 × 3, float64 | 935.4 | 154.2 | 6.07× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,352.4 | 717.3 | 6.07× faster |
| around | 3 elements | 613.3 | 101.0 | 6.07× faster |
| expand dims | 1,024 elements | 919.5 | 151.5 | 6.07× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 765.6 | 126.0 | 6.07× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,133.2 | 680.3 | 6.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,520.5 | 250.1 | 6.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,521.0 | 250.1 | 6.08× faster |
| expand dims | 3 elements | 921.2 | 151.5 | 6.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,520.5 | 249.9 | 6.08× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 711.0 | 116.9 | 6.08× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,674.2 | 2,245.7 | 6.09× faster |
| array split | 3 elements | 3,055.7 | 501.5 | 6.09× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,097,825.0 | 672,083.2 | 6.10× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,366.6 | 387.5 | 6.11× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 437.5 | 71.6 | 6.11× faster |
| split | 3 elements | 3,389.1 | 554.8 | 6.11× faster |
| deg2rad | 1,024 elements | 1,273.7 | 208.2 | 6.12× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,683.3 | 601.5 | 6.12× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,643.4 | 594.6 | 6.13× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 323,655.3 | 52,767.3 | 6.13× faster |
| argsort | 3 elements, non-monotonic | 732.4 | 119.4 | 6.14× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,685.8 | 600.5 | 6.14× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,346.8 | 707.7 | 6.14× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,062,475.0 | 335,275.0 | 6.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 250.1 | 6.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.0 | 250.1 | 6.16× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 250.1 | 6.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 250.1 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 250.1 | 6.17× faster |
| Arguments: flip axis | 8 × 3, float64 | 911.0 | 147.7 | 6.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,133.4 | 345.8 | 6.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,038.7 | 978.5 | 6.17× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,038.7 | 978.2 | 6.17× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,646.8 | 266.7 | 6.18× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,973.1 | 319.5 | 6.18× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,765.6 | 447.5 | 6.18× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,760.5 | 608.3 | 6.18× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,654.5 | 267.3 | 6.19× faster |
| Output reuse: right shift | 8 × 3, int64 | 417.8 | 67.5 | 6.19× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,699.0 | 759.0 | 6.19× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,770.8 | 608.3 | 6.20× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,779.5 | 609.4 | 6.20× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,757.5 | 10,921.5 | 6.20× faster |
| radians | 1,024 elements | 1,274.6 | 205.4 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 208.0 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 208.0 | 6.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 207.9 | 6.21× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 207.9 | 6.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.0 | 375.0 | 6.22× faster |
| hstack | 3 elements | 818.9 | 131.6 | 6.22× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 359,611.4 | 57,764.0 | 6.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,660.5 | 266.7 | 6.23× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,374.9 | 381.0 | 6.23× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,354.6 | 537.9 | 6.24× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,562.5 | 250.1 | 6.25× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,947.8 | 4,627.2 | 6.26× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 185,134.0 | 29,592.7 | 6.26× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,468.3 | 11,581.4 | 6.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,916.0 | 625.0 | 6.27× faster |
| Array method: mean | 3 elements | 1,193.1 | 190.4 | 6.27× faster |
| argmax | 3 elements | 608.6 | 97.1 | 6.27× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,229.2 | 196.0 | 6.27× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,058.4 | 487.5 | 6.27× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 48,361.4 | 7,694.4 | 6.29× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,410.4 | 700.6 | 6.29× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,614.0 | 415.2 | 6.30× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,979.2 | 314.2 | 6.30× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 90,347.0 | 14,319.7 | 6.31× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 48,403.0 | 7,666.7 | 6.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,657.4 | 737.6 | 6.31× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,367.7 | 5,601.2 | 6.31× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,351.4 | 1,004.2 | 6.33× faster |
| Output reuse: left shift | 8 × 3, int64 | 418.4 | 66.1 | 6.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 321.3 | 50.8 | 6.33× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 90,375.0 | 14,278.0 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 250.1 | 6.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 250.1 | 6.33× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,641.1 | 575.1 | 6.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.5 | 250.1 | 6.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 909.2 | 143.6 | 6.33× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,350.3 | 686.8 | 6.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,650.0 | 260.4 | 6.34× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 23,236.3 | 3,666.7 | 6.34× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 179,916.7 | 28,347.3 | 6.35× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 229.5 | 6.35× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,644.2 | 572.9 | 6.36× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 23,236.3 | 3,652.6 | 6.36× faster |
| argmin | 3 elements | 615.9 | 96.8 | 6.36× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,661.6 | 575.2 | 6.37× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,033.3 | 1,575.0 | 6.37× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 209.0 | 6.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.1 | 209.0 | 6.38× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.1 | 209.0 | 6.38× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,710.8 | 424.6 | 6.38× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 26,014.0 | 4,069.3 | 6.39× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 26,014.0 | 4,069.3 | 6.39× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,873.1 | 20,464.2 | 6.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 208.0 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 208.0 | 6.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 208.0 | 6.41× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,604.5 | 250.1 | 6.42× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,317.2 | 828.5 | 6.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,209.0 | 500.0 | 6.42× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,827.1 | 20,351.1 | 6.43× faster |
| in-place true divide | 3 elements | 541.0 | 83.9 | 6.45× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,978.8 | 771.5 | 6.45× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,289.9 | 508.7 | 6.47× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 23,255.3 | 3,593.8 | 6.47× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,554.1 | 703.0 | 6.48× faster |
| in-place bitwise and | 3 elements | 541.0 | 83.5 | 6.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,595.5 | 708.4 | 6.49× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 255,240.3 | 39,295.8 | 6.50× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 360,389.0 | 55,458.3 | 6.50× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,085.3 | 166.9 | 6.50× faster |
| linspace: dtype=int64 | 512 samples | 3,768.8 | 579.2 | 6.51× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.5 | 208.0 | 6.51× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,354.5 | 208.0 | 6.51× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 23,359.4 | 3,583.4 | 6.52× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 255,575.7 | 39,189.8 | 6.52× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,484.9 | 993.7 | 6.53× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,496.9 | 993.7 | 6.54× faster |
| mean: empty rows | 576 elements | 3,478.0 | 531.9 | 6.54× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 868.3 | 132.2 | 6.57× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,605.4 | 700.9 | 6.57× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 870.3 | 132.0 | 6.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,538.3 | 985.0 | 6.64× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,354.3 | 956.7 | 6.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,144.5 | 472.8 | 6.65× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 179,861.0 | 27,000.0 | 6.66× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,068.8 | 310.4 | 6.66× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 198,322.7 | 29,745.8 | 6.67× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,852.1 | 1,177.1 | 6.67× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,512.7 | 976.0 | 6.67× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,518.3 | 976.9 | 6.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,940.8 | 589.4 | 6.69× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,628.9 | 1,290.0 | 6.69× faster |
| diagflat | 32 elements | 2,483.2 | 371.0 | 6.69× faster |
| 3D vector dot product | pre-existing rows | 363.7 | 54.3 | 6.69× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 5,513.8 | 823.2 | 6.70× faster |
| dot | 3 elements | 364.0 | 54.3 | 6.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 292.1 | 6.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,993.6 | 744.1 | 6.71× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,516.6 | 375.0 | 6.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,203.9 | 179.4 | 6.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 459.0 | 6.72× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,141.8 | 764.9 | 6.72× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,455.0 | 29,065.3 | 6.72× faster |
| ones | 3 elements | 537.1 | 79.8 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,250.0 | 334.0 | 6.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,995.4 | 741.1 | 6.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,197.3 | 474.3 | 6.74× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 889.8 | 131.8 | 6.75× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 197,767.2 | 29,287.5 | 6.75× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,222.9 | 329.2 | 6.75× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 7,285.0 | 1,078.5 | 6.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,541.0 | 375.0 | 6.78× faster |
| 2D vector dot product | pre-existing rows | 363.4 | 53.6 | 6.78× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 202,382.2 | 29,857.4 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 894.4 | 131.8 | 6.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,468.5 | 510.9 | 6.79× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,179.2 | 320.9 | 6.79× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 197,289.0 | 28,984.8 | 6.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 3,736.0 | 548.8 | 6.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,958.0 | 875.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,464.5 | 508.6 | 6.81× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,848.5 | 858.4 | 6.81× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,169.9 | 758.8 | 6.81× faster |
| mean | 1,024 elements | 1,590.7 | 233.3 | 6.82× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 198,422.2 | 29,092.1 | 6.82× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,120.1 | 604.1 | 6.82× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 198,750.0 | 29,086.6 | 6.83× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 68,347.3 | 10,000.0 | 6.83× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,558,891.6 | 667,008.2 | 6.83× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 68,208.3 | 9,972.3 | 6.84× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 75,071.9 | 10,927.7 | 6.87× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,635.8 | 529.2 | 6.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 291.0 | 6.87× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,584.0 | 666.9 | 6.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 209.0 | 6.88× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 209.0 | 6.88× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,437.5 | 209.0 | 6.88× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.6 | 758.3 | 6.88× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 500.0 | 6.92× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 7,481.3 | 1,080.0 | 6.93× faster |
| Output reuse: radians | 512 × 3, float64 | 1,715.4 | 247.5 | 6.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,896.0 | 417.0 | 6.94× faster |
| Output reuse: round | 8 × 3, float64 | 568.6 | 81.9 | 6.95× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,598.2 | 230.1 | 6.95× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,933.8 | 5,604.2 | 6.95× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,599.9 | 229.9 | 6.96× faster |
| round | 3 elements | 591.7 | 84.9 | 6.97× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,138.4 | 21,839.9 | 6.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 209.0 | 6.98× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 834.3 | 119.5 | 6.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,217.1 | 460.1 | 6.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 249.9 | 7.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.1 | 249.9 | 7.00× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,664.4 | 237.5 | 7.01× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 12,027.8 | 1,715.2 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 291.0 | 7.01× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 856,408.2 | 121,966.6 | 7.02× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,151.6 | 733.4 | 7.02× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 7,603.7 | 1,081.5 | 7.03× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 856,408.4 | 121,725.0 | 7.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,541.5 | 645.5 | 7.04× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,541.2 | 645.2 | 7.04× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 856.4 | 121.4 | 7.05× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 2,402.6 | 340.6 | 7.05× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 12,055.7 | 1,708.3 | 7.06× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 286,533.2 | 40,541.6 | 7.07× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,683.1 | 237.9 | 7.07× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 197,557.0 | 27,910.5 | 7.08× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,668.4 | 517.0 | 7.10× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,479.5 | 208.5 | 7.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,667.1 | 375.1 | 7.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 187.5 | 7.12× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,091.7 | 293.8 | 7.12× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 7,703.5 | 1,081.0 | 7.13× faster |
| Arguments: unique options | 512 elements | 20,260.4 | 2,839.6 | 7.14× faster |
| Arguments: take clip | 512 × 3, float64 | 4,466.7 | 625.0 | 7.15× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,716.0 | 240.1 | 7.15× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 361,933.4 | 50,625.0 | 7.15× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,736,350.0 | 242,658.2 | 7.16× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,026.5 | 981.0 | 7.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.5 | 500.0 | 7.17× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,698.5 | 236.5 | 7.18× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 212,645.9 | 29,595.3 | 7.19× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,817.8 | 809.0 | 7.19× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,131.6 | 157.3 | 7.19× faster |
| squared length | 3 elements | 381.0 | 53.0 | 7.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 625.0 | 7.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 208.0 | 7.21× faster |
| 3D vector squared length | pre-existing rows | 382.1 | 53.0 | 7.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 207.9 | 7.21× faster |
| fabs | 1,024 elements | 1,297.4 | 179.6 | 7.22× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,754,566.8 | 242,475.0 | 7.24× faster |
| unique: return index | 8 elements | 2,625.0 | 362.5 | 7.24× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,099,400.0 | 151,783.2 | 7.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,020.5 | 417.0 | 7.24× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,098,925.0 | 151,591.8 | 7.25× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,204.4 | 717.9 | 7.25× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,426,825.0 | 334,741.8 | 7.25× faster |
| linspace: dtype=bool | 512 samples | 3,402.1 | 468.8 | 7.26× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,202.1 | 715.9 | 7.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,541.9 | 625.0 | 7.27× faster |
| ones like | 3 elements | 716.1 | 98.5 | 7.27× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,202,083.2 | 302,966.8 | 7.27× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,203,483.2 | 302,891.6 | 7.27× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 254,655.6 | 34,988.1 | 7.28× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,668.4 | 502.9 | 7.29× faster |
| Output reuse: all | 512 × 3, float64 | 4,452.5 | 610.3 | 7.30× faster |
| 2D vector squared length | pre-existing rows | 381.8 | 52.3 | 7.30× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 254,807.6 | 34,888.1 | 7.30× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 198,383.4 | 27,155.6 | 7.31× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,722.5 | 235.6 | 7.31× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,543.7 | 758.3 | 7.31× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,309.0 | 861.1 | 7.33× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 200,989.3 | 27,385.2 | 7.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 399.1 | 54.4 | 7.34× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 37,077.3 | 5,046.7 | 7.35× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 37,081.9 | 5,045.8 | 7.35× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 9,119.9 | 1,239.5 | 7.36× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,887.5 | 4,061.5 | 7.36× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,907.5 | 4,062.1 | 7.36× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 209.0 | 7.38× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,019.0 | 950.7 | 7.38× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 9,125.0 | 1,234.4 | 7.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 416.0 | 7.41× faster |
| outer | 3 elements | 1,082.7 | 145.4 | 7.45× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,288.3 | 843.7 | 7.45× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,212.1 | 698.9 | 7.46× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,250.1 | 167.0 | 7.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.1 | 417.0 | 7.49× faster |
| Output reuse: sum | 8 × 3, float64 | 1,143.0 | 152.4 | 7.50× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,734.8 | 364.4 | 7.51× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 327,426.1 | 43,582.1 | 7.51× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,138.9 | 151.4 | 7.52× faster |
| outer | 1,024 elements | 7,832.2 | 1,040.2 | 7.53× faster |
| argmin | 1,024 elements | 1,302.9 | 172.8 | 7.54× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,605.8 | 2,600.0 | 7.54× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 328,175.2 | 43,503.0 | 7.54× faster |
| vector norm: ord=1, axis=0 | 8 elements | 975.0 | 129.2 | 7.55× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,624.6 | 2,599.0 | 7.55× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,291.1 | 700.4 | 7.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,048.1 | 668.2 | 7.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,052.8 | 668.4 | 7.56× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,867.5 | 509.6 | 7.59× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,278.5 | 694.7 | 7.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 371.1 | 48.8 | 7.60× faster |
| linspace: dtype=int64 | 8 samples | 3,012.5 | 395.9 | 7.61× faster |
| unique: return index | 512 elements | 13,733.4 | 1,804.1 | 7.61× faster |
| allclose | 1,024 elements | 10,855.3 | 1,425.0 | 7.62× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 407.2 | 53.4 | 7.63× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,064.0 | 2,102.9 | 7.64× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,603.1 | 340.6 | 7.64× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,104.0 | 2,103.5 | 7.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 375.0 | 7.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 249.9 | 7.67× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 171,377.0 | 22,350.3 | 7.67× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 566.1 | 73.7 | 7.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,091.7 | 1,575.0 | 7.68× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,573.5 | 985.8 | 7.68× faster |
| Array protocol: contains | 1,024 int64 elements | 1,155.5 | 149.7 | 7.72× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,545.9 | 459.0 | 7.73× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,158.4 | 279.2 | 7.73× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.1 | 458.0 | 7.73× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 167.0 | 7.74× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 166.9 | 7.74× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,743.4 | 225.0 | 7.75× faster |
| Output reuse: amax | 8 × 3, float64 | 1,180.5 | 151.9 | 7.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,207.9 | 541.0 | 7.78× faster |
| cumsum | 3 elements | 857.4 | 110.1 | 7.79× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,109.2 | 141.9 | 7.82× faster |
| isposinf | 1,024 elements | 1,490.5 | 190.4 | 7.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 250.1 | 7.83× faster |
| Arguments: interp period | 8 elements | 5,402.6 | 689.5 | 7.84× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,922.0 | 882.4 | 7.84× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,730.3 | 4,286.6 | 7.87× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,265.2 | 668.3 | 7.88× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,482.6 | 188.1 | 7.88× faster |
| coplanar: integer points | 10,000 elements | 90,234.4 | 11,448.4 | 7.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 375.1 | 7.89× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,109.1 | 140.5 | 7.89× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,642.8 | 461.3 | 7.90× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,874.9 | 1,500.0 | 7.92× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 307,658.4 | 38,775.0 | 7.93× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 308,083.4 | 38,808.4 | 7.94× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,444.4 | 810.8 | 7.95× faster |
| Output reuse: prod | 8 × 3, float64 | 1,089.0 | 136.8 | 7.96× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,640.6 | 456.4 | 7.98× faster |
| isneginf | 3 elements | 809.0 | 101.4 | 7.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 249.9 | 8.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,634.0 | 454.0 | 8.01× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,666.0 | 208.0 | 8.01× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,437.5 | 304.2 | 8.01× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,733.4 | 340.7 | 8.02× faster |
| random.uniform | 3 elements | 1,071.9 | 133.5 | 8.03× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,869.4 | 482.0 | 8.03× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,642.6 | 453.3 | 8.04× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 268,434.4 | 33,402.4 | 8.04× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,458.0 | 33,492.0 | 8.05× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,774.9 | 220.2 | 8.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,574.4 | 443.4 | 8.06× faster |
| take | 1,024 elements | 2,904.0 | 358.9 | 8.09× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,109.7 | 260.6 | 8.09× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,210.1 | 642.4 | 8.11× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,481.6 | 552.5 | 8.11× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,767.7 | 217.6 | 8.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,175.0 | 2,606.3 | 8.12× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,218.8 | 150.0 | 8.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 332.9 | 8.13× faster |
| 3D vector squared distance | pre-existing rows | 623.8 | 76.6 | 8.14× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,797.3 | 20,105.4 | 8.15× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,683.1 | 451.5 | 8.16× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,686.0 | 451.3 | 8.17× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 581,599.7 | 70,980.6 | 8.19× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,354.2 | 1,140.6 | 8.20× faster |
| Output reuse: amin | 8 × 3, float64 | 1,172.2 | 142.8 | 8.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 208.0 | 8.21× faster |
| squared distance | 3 elements | 630.7 | 76.7 | 8.22× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,874.0 | 470.6 | 8.23× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,666.5 | 202.0 | 8.25× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,586.1 | 19,804.2 | 8.26× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,876.4 | 469.3 | 8.26× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,717.8 | 207.8 | 8.27× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,454.2 | 295.8 | 8.30× faster |
| var | 1,024 elements | 5,207.2 | 627.4 | 8.30× faster |
| indices | 2 × 2 | 1,536.5 | 184.7 | 8.32× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 398,755.8 | 47,919.2 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 500.0 | 8.33× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 398,578.4 | 47,781.3 | 8.34× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.0 | 417.0 | 8.34× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 294,616.1 | 35,202.8 | 8.37× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,825.0 | 337.5 | 8.37× faster |
| std | 1,024 elements | 5,507.6 | 657.6 | 8.38× faster |
| linspace: retstep=True | 512 samples | 2,864.6 | 341.6 | 8.38× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,651.8 | 554.8 | 8.38× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,333.4 | 1,109.4 | 8.41× faster |
| 2D vector squared distance | pre-existing rows | 622.1 | 73.9 | 8.42× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,427.0 | 641.7 | 8.46× faster |
| diagflat | 3 elements | 2,187.7 | 258.5 | 8.46× faster |
| cross | 1,024 × 3 | 14,996.5 | 1,771.7 | 8.46× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,673.0 | 433.6 | 8.47× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 166.9 | 8.49× faster |
| linspace: dtype=bool | 8 samples | 2,775.0 | 325.0 | 8.54× faster |
| cumprod | 3 elements | 808.3 | 94.7 | 8.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.5 | 375.0 | 8.56× faster |
| Arguments: index memoryview | 8 × 3, float64 | 961.6 | 111.9 | 8.59× faster |
| linspace: endpoint=False | 512 samples | 2,633.3 | 306.2 | 8.60× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 399.1 | 46.4 | 8.61× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,979.0 | 229.5 | 8.62× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 12,896.2 | 1,495.2 | 8.63× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,114.6 | 129.2 | 8.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 375.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,895.5 | 334.0 | 8.67× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,798.1 | 552.8 | 8.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,143.0 | 591.6 | 8.69× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 401.6 | 46.1 | 8.70× faster |
| logical and: int64 / int scalar first | 576 elements | 1,092.0 | 125.3 | 8.71× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,151.0 | 17,436.0 | 8.73× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 166.9 | 8.73× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 167.0 | 8.73× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,227.1 | 598.2 | 8.74× faster |
| zeros like | 3 elements | 634.3 | 72.5 | 8.75× faster |
| Output reuse: any | 8 × 3, float64 | 1,101.9 | 125.8 | 8.76× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 166.5 | 8.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,140.9 | 586.8 | 8.76× faster |
| logical and: int64 / int scalar | 576 elements | 1,092.7 | 124.5 | 8.78× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,771.0 | 1,333.1 | 8.83× faster |
| Output reuse: all | 8 × 3, float64 | 1,112.1 | 125.9 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 334.0 | 8.86× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,765.0 | 198.8 | 8.88× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,682.8 | 301.9 | 8.89× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,032.3 | 115.9 | 8.90× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,712.1 | 528.3 | 8.92× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,769.6 | 198.3 | 8.92× faster |
| Output reuse: logical xor | 8 × 3, float64 | 884.9 | 99.2 | 8.92× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,212.2 | 583.1 | 8.94× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 808.5 | 90.4 | 8.94× faster |
| ptp | 3 elements | 1,332.4 | 148.7 | 8.96× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,059.0 | 453.1 | 8.96× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,353.3 | 597.5 | 8.96× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,350.0 | 596.9 | 8.96× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,067.7 | 453.1 | 8.98× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,084.6 | 232.1 | 8.98× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,369.0 | 597.7 | 8.98× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,363.3 | 596.9 | 8.99× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,119.1 | 235.6 | 8.99× faster |
| linspace: retstep=True | 8 samples | 2,418.7 | 268.8 | 9.00× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,650.1 | 516.5 | 9.00× faster |
| interp.periodic | 3 elements | 5,264.0 | 583.9 | 9.02× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,608.3 | 620.8 | 9.03× faster |
| Output reuse: any | 512 × 3, float64 | 4,114.6 | 455.4 | 9.03× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,682.6 | 295.7 | 9.07× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,658.6 | 622.8 | 9.09× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,708.5 | 187.5 | 9.11× faster |
| 3D vector distance | pre-existing rows | 952.1 | 104.3 | 9.13× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,268.0 | 138.9 | 9.13× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,170.8 | 2,204.1 | 9.15× faster |
| distance | 3 elements | 956.0 | 104.4 | 9.16× faster |
| linspace: endpoint=False | 8 samples | 2,214.6 | 241.7 | 9.16× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,711.5 | 514.1 | 9.17× faster |
| linspace: subnormal scalar endpoints, retstep=True | 512 samples | 3,550.0 | 385.5 | 9.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 253,990.7 | 27,565.8 | 9.21× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 208.0 | 9.21× faster |
| prod | 3 elements | 853.5 | 92.6 | 9.22× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 253,593.1 | 27,510.5 | 9.22× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 308,557.7 | 33,419.9 | 9.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 254,691.6 | 27,578.2 | 9.24× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 309,384.3 | 33,485.2 | 9.24× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 254,014.7 | 27,385.3 | 9.28× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,311.0 | 29,092.7 | 9.29× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,087.6 | 117.0 | 9.30× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,521.0 | 29,172.2 | 9.31× faster |
| any | 3 elements | 1,100.1 | 117.9 | 9.33× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,283.4 | 137.3 | 9.35× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,094.7 | 116.8 | 9.37× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 258,536.1 | 27,558.2 | 9.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 292.0 | 9.42× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.6 | 307.9 | 9.42× faster |
| 2D vector distance | pre-existing rows | 949.7 | 100.8 | 9.42× faster |
| Output reuse: logical and | 8 × 3, float64 | 892.2 | 94.4 | 9.45× faster |
| linspace: dtype=float64 | 512 samples | 3,014.6 | 318.7 | 9.46× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,901.0 | 27,447.3 | 9.47× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 258,530.8 | 27,290.6 | 9.47× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 258,643.3 | 27,288.7 | 9.48× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,439.0 | 151.7 | 9.49× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 254,598.3 | 26,829.5 | 9.49× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,182.7 | 124.6 | 9.49× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 254,509.7 | 26,801.0 | 9.50× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,179.0 | 439.2 | 9.52× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 41,836.2 | 4,383.5 | 9.54× faster |
| linspace | 1,024 elements | 2,969.2 | 310.9 | 9.55× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,195.8 | 229.1 | 9.58× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,722.1 | 595.9 | 9.60× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,742.9 | 27,032.6 | 9.61× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,718.7 | 1,322.9 | 9.61× faster |
| nansum | 1,024 elements, finite/NaN | 4,174.9 | 433.8 | 9.63× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 131,274.7 | 13,596.9 | 9.65× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,416.0 | 249.9 | 9.67× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 259,646.1 | 26,826.4 | 9.68× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,179.1 | 225.0 | 9.69× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,534.7 | 158.4 | 9.69× faster |
| isclose | 1,024 elements | 9,822.7 | 1,012.6 | 9.70× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,777.2 | 37,787.3 | 9.73× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,001.0 | 37,704.0 | 9.73× faster |
| Array method: all | 3 elements | 644.8 | 66.2 | 9.75× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,206.9 | 532.4 | 9.78× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,083.0 | 417.0 | 9.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.9 | 1,266.7 | 9.83× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,462.5 | 1,266.7 | 9.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,165.9 | 625.0 | 9.86× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,618.2 | 569.2 | 9.87× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,652.3 | 1,177.5 | 9.90× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,594.1 | 261.4 | 9.93× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,169.0 | 117.7 | 9.93× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 100,511.0 | 10,119.0 | 9.93× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,290.4 | 532.6 | 9.93× faster |
| Output reuse: take | 512 × 3, float64 | 3,843.6 | 386.9 | 9.94× faster |
| clip | 3 elements | 1,159.1 | 115.7 | 10.02× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,091.7 | 308.3 | 10.03× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,735.2 | 571.5 | 10.04× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,586.5 | 157.7 | 10.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.1 | 417.0 | 10.09× faster |
| Output reuse: take | 8 × 3, float64 | 972.9 | 96.1 | 10.12× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,581.6 | 156.3 | 10.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.0 | 604.5 | 10.13× faster |
| Output reuse: logical or | 8 × 3, float64 | 883.3 | 86.9 | 10.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,416.0 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,416.5 | 625.0 | 10.27× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,128.4 | 401.5 | 10.28× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,129.3 | 400.4 | 10.31× faster |
| linspace: dtype=float64 | 8 samples | 2,600.0 | 252.1 | 10.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,458.0 | 625.0 | 10.33× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,121.2 | 14,715.5 | 10.34× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,632.5 | 157.9 | 10.34× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,016.3 | 14,617.0 | 10.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,520.5 | 625.0 | 10.43× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,102.3 | 678.0 | 10.48× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,617.6 | 152.8 | 10.59× faster |
| isposinf | 3 elements | 1,046.7 | 98.5 | 10.62× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 4,729.9 | 443.3 | 10.67× faster |
| roll | 1,024 elements | 3,491.3 | 325.1 | 10.74× faster |
| amin | 3 elements | 823.1 | 76.5 | 10.75× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 7,349.2 | 681.7 | 10.78× faster |
| amax | 3 elements | 821.6 | 76.0 | 10.81× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,437.5 | 869.7 | 10.85× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,085.0 | 191.7 | 10.88× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,445.2 | 24,946.5 | 10.88× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,090.9 | 651.5 | 10.88× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 7,476.5 | 686.9 | 10.88× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,482.0 | 24,936.5 | 10.89× faster |
| sum | 3 elements | 851.1 | 78.2 | 10.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,614.9 | 147.9 | 10.92× faster |
| linalg.norm | 3 elements | 674.2 | 61.7 | 10.93× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 270,207.4 | 24,701.1 | 10.94× faster |
| 3D vector length (norm) | pre-existing rows | 675.6 | 61.7 | 10.95× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,674.3 | 152.7 | 10.97× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,675.5 | 152.7 | 10.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,376.7 | 24,699.8 | 10.99× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 7,476.0 | 680.2 | 10.99× faster |
| 2D vector length (norm) | pre-existing rows | 674.3 | 60.7 | 11.10× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,175.8 | 376.0 | 11.10× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,460.5 | 19,136.8 | 11.21× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,733.7 | 19,139.7 | 11.22× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 3,004.1 | 266.7 | 11.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,245.8 | 641.7 | 11.29× faster |
| squared length | 16,384 values, stepped bool | 5,470.8 | 484.1 | 11.30× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 308,041.6 | 27,191.8 | 11.33× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,530.3 | 18,921.4 | 11.34× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,770.9 | 18,914.9 | 11.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 209.0 | 11.36× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,030.2 | 90.4 | 11.39× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 308,358.4 | 26,966.6 | 11.43× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 40,986.3 | 3,583.3 | 11.44× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,755.1 | 414.5 | 11.47× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 348,491.6 | 30,366.6 | 11.48× faster |
| Arguments: size axis | 512 × 3, float64 | 1,291.7 | 112.5 | 11.48× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 7,900.2 | 687.9 | 11.48× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 414,108.4 | 35,833.2 | 11.56× faster |
| random.randint | 3 elements | 2,192.4 | 189.6 | 11.56× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,231.5 | 106.0 | 11.61× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 437,648.4 | 37,507.2 | 11.67× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 354,283.4 | 30,325.0 | 11.68× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,588.4 | 135.7 | 11.70× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 41,125.0 | 3,513.7 | 11.70× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 355,816.6 | 30,325.0 | 11.73× faster |
| interp | 1,024 elements | 4,956.6 | 421.1 | 11.77× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,406.3 | 796.9 | 11.80× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 360,325.0 | 30,350.0 | 11.87× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,500.0 | 125.0 | 12.00× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,077.3 | 12,626.3 | 12.04× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,395.5 | 447.3 | 12.06× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,048.0 | 86.7 | 12.09× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,870.9 | 1,229.2 | 12.10× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,007.6 | 12,547.1 | 12.11× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,055.6 | 333.3 | 12.17× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,065.8 | 12,495.6 | 12.17× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,118.6 | 338.1 | 12.18× faster |
| linspace: subnormal scalar endpoints | 512 samples | 3,456.3 | 281.3 | 12.29× faster |
| mean | 3 elements | 1,386.0 | 112.6 | 12.31× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,064.2 | 329.8 | 12.32× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,031.9 | 407.9 | 12.34× faster |
| Arguments: size axis | 8 × 3, float64 | 1,276.5 | 103.3 | 12.35× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,708.0 | 458.0 | 12.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,750.0 | 458.0 | 12.56× faster |
| all | 3 elements | 1,044.0 | 83.0 | 12.59× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,792.0 | 458.5 | 12.63× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.5 | 458.0 | 12.74× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,775.5 | 217.3 | 12.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,245.9 | 175.8 | 12.78× faster |
| linalg.det | 3 × 3 | 1,410.7 | 110.4 | 12.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,244.8 | 175.6 | 12.78× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,929.3 | 150.7 | 12.80× faster |
| any | 1,024 elements | 1,505.6 | 117.5 | 12.81× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 139,016.6 | 10,808.4 | 12.86× faster |
| determinant | 3 × 3 | 1,422.6 | 110.4 | 12.88× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,248.9 | 401.5 | 13.07× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,941.0 | 16,282.5 | 13.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,270.5 | 249.9 | 13.09× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,124.6 | 313.7 | 13.15× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,914.0 | 16,179.2 | 13.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,290.9 | 249.9 | 13.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,062.5 | 458.0 | 13.24× faster |
| Output reuse: mean | 8 × 3, float64 | 2,034.4 | 153.2 | 13.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,125.0 | 458.0 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,145.6 | 458.0 | 13.42× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,716.7 | 2,283.4 | 13.45× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,259.3 | 465.1 | 13.46× faster |
| sum | 128 values, packed bool | 1,229.5 | 91.4 | 13.46× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,166.5 | 458.0 | 13.46× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,386.3 | 2,627.1 | 13.47× faster |
| Output reuse: clip | 8 × 3, float64 | 1,166.4 | 86.3 | 13.52× faster |
| Output reuse: isneginf | 8 × 3, float64 | 764.8 | 56.5 | 13.55× faster |
| sum | 16,384 values, packed bool | 4,769.2 | 349.9 | 13.63× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 68,343.3 | 5,012.9 | 13.63× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,089,258.2 | 299,400.0 | 13.66× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,043,050.0 | 149,375.0 | 13.68× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,759.7 | 128.6 | 13.68× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,458.5 | 106.0 | 13.75× faster |
| argwhere | 3 elements | 1,256.8 | 91.2 | 13.79× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,325.0 | 385.9 | 13.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 229.5 | 13.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.0 | 250.1 | 13.83× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,891.9 | 425.8 | 13.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.5 | 249.9 | 13.84× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,291.6 | 2,258.4 | 13.86× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,194.3 | 2,972.3 | 13.86× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,879.1 | 135.4 | 13.87× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,180.3 | 2,944.6 | 13.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,865.5 | 345.1 | 14.10× faster |
| unique: return counts | 8 elements | 4,472.9 | 316.6 | 14.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 2,958.0 | 209.0 | 14.16× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,403.7 | 4,181.8 | 14.21× faster |
| tile | 3 elements | 1,632.2 | 114.2 | 14.30× faster |
| linspace | 3 elements | 2,290.1 | 159.4 | 14.37× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 267,605.9 | 18,576.4 | 14.41× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 266,845.0 | 18,493.4 | 14.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,416.5 | 375.0 | 14.45× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,647.9 | 529.2 | 14.45× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,019.2 | 139.4 | 14.48× faster |
| normalize | 3 elements | 1,082.0 | 74.5 | 14.53× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,050.8 | 416.5 | 14.53× faster |
| roll | 3 elements | 3,277.2 | 225.5 | 14.53× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 209.0 | 14.55× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,766.5 | 18,475.0 | 14.60× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,677.6 | 18,451.5 | 14.62× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,415.0 | 18,354.5 | 14.62× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,737.4 | 187.0 | 14.64× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,460.8 | 18,331.5 | 14.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,636.0 | 18,320.5 | 14.72× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,766.6 | 2,291.6 | 14.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,116.2 | 143.6 | 14.74× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,617.7 | 18,210.5 | 14.81× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,907.5 | 2,626.2 | 14.81× faster |
| 3D vector normalization | pre-existing rows | 1,105.0 | 74.5 | 14.83× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 75,111.7 | 5,013.8 | 14.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,972.9 | 2,262.5 | 15.02× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,263.5 | 416.9 | 15.02× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 13,370.8 | 889.6 | 15.03× faster |
| 2D vector normalization | pre-existing rows | 1,102.7 | 73.0 | 15.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.5 | 208.0 | 15.22× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,568,475.0 | 299,258.2 | 15.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,729.5 | 375.0 | 15.28× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,289,433.4 | 149,375.0 | 15.33× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,409.9 | 91.5 | 15.42× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,882.7 | 377.4 | 15.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,315.8 | 147.5 | 15.70× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 13,183.3 | 837.5 | 15.74× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,725.5 | 424.3 | 15.85× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,021.0 | 315.1 | 15.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 333.5 | 16.12× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,802.0 | 420.8 | 16.16× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,206.3 | 754.2 | 16.18× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,534.7 | 156.5 | 16.20× faster |
| Output reuse: var | 8 × 3, float64 | 4,980.0 | 304.1 | 16.38× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,383.4 | 1,670.9 | 16.39× faster |
| Arguments: unique equal nan | 8 elements | 4,295.0 | 261.8 | 16.41× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,443.8 | 1,670.9 | 16.42× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 291,464.9 | 17,729.9 | 16.44× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 293,824.5 | 17,742.8 | 16.56× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,727.6 | 767.4 | 16.59× faster |
| nanmin | 3 elements, finite/NaN | 1,550.1 | 93.2 | 16.63× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 295,305.6 | 17,730.7 | 16.66× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 296,031.4 | 17,764.6 | 16.66× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,778.9 | 1,664.9 | 16.69× faster |
| Arguments: unique options | 8 elements | 7,477.6 | 448.0 | 16.69× faster |
| random.seed | seed value | 1,520.9 | 90.2 | 16.86× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,945.9 | 1,647.9 | 16.96× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,958.0 | 292.0 | 16.98× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,010.4 | 1,645.8 | 17.02× faster |
| nanmax | 3 elements, finite/NaN | 1,539.9 | 89.8 | 17.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.0 | 334.0 | 17.22× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,042.1 | 292.0 | 17.27× faster |
| Output reuse: isposinf | 8 × 3, float64 | 983.6 | 56.4 | 17.46× faster |
| Output reuse: std | 8 × 3, float64 | 5,306.7 | 303.5 | 17.48× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,047.2 | 343.3 | 17.61× faster |
| linspace: subnormal scalar endpoints | 8 samples | 2,895.8 | 162.5 | 17.82× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,711.4 | 11,978.5 | 17.92× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,633.4 | 11,864.7 | 18.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,700.0 | 1,404.2 | 18.30× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,183.2 | 281.7 | 18.40× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,993.8 | 1,410.4 | 18.43× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,370.8 | 613.1 | 18.55× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,417.0 | 292.0 | 18.55× faster |
| Array protocol: contains | 3 int64 elements | 965.5 | 50.8 | 19.02× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,379.2 | 1,381.3 | 19.10× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,583.0 | 292.0 | 19.12× faster |
| Arguments: var correction | 8 × 3, float64 | 5,078.5 | 264.3 | 19.22× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,585.4 | 1,375.0 | 19.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,882.2 | 147.5 | 19.55× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 278,085.7 | 14,032.6 | 19.82× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 278,302.7 | 14,027.3 | 19.84× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 280,093.0 | 14,011.2 | 19.99× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 280,368.9 | 13,993.6 | 20.04× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,978.7 | 148.3 | 20.09× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,294.5 | 503.8 | 20.44× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,702.1 | 666.7 | 20.55× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,788.0 | 10,895.6 | 20.63× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,852.6 | 10,887.7 | 20.65× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 226,999.2 | 10,910.0 | 20.81× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 226,981.8 | 10,899.7 | 20.82× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,822.7 | 10,126.6 | 21.12× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 3,420.1 | 161.8 | 21.14× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,298.1 | 10,000.8 | 21.23× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,538.0 | 10,057.5 | 21.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,534.3 | 10,056.3 | 21.23× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,906.7 | 10,066.4 | 21.25× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,904.7 | 10,028.1 | 21.33× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,050.4 | 236.0 | 21.40× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 213,771.1 | 9,971.8 | 21.44× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,488.0 | 255.0 | 21.52× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,300.3 | 9,843.3 | 21.57× faster |
| unique: return counts | 512 elements | 7,568.8 | 347.9 | 21.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,278.1 | 101.1 | 22.52× faster |
| Arguments: std correction | 8 × 3, float64 | 5,374.6 | 238.1 | 22.57× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,393.3 | 235.3 | 22.92× faster |
| nansum | 3 elements, finite/NaN | 2,149.7 | 93.6 | 22.96× faster |
| unique | 3 elements | 3,604.5 | 156.5 | 23.03× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,025.4 | 155.8 | 25.83× faster |
| coplanar: integer points | 576 elements | 18,608.9 | 694.2 | 26.81× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,250.1 | 9,115.1 | 27.13× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,181.7 | 9,015.1 | 27.42× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,202.4 | 150.8 | 27.86× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 175,920.9 | 6,283.3 | 28.00× faster |
| unique | 1,024 elements | 13,657.9 | 487.7 | 28.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,936.0 | 1,323.3 | 28.67× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,445.8 | 359.4 | 29.07× faster |
| Arguments: isclose atol | 8 × 3, float64 | 7,560.8 | 251.7 | 30.04× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,611.9 | 251.4 | 30.28× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,945.8 | 583.3 | 30.77× faster |
| unique: axis=0, return index | 8 × 2 | 12,841.7 | 412.5 | 31.13× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 336,203.8 | 10,773.1 | 31.21× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 335,525.5 | 10,696.6 | 31.37× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 302,910.1 | 9,513.4 | 31.84× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,772.4 | 494.8 | 31.88× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 302,971.4 | 9,409.2 | 32.20× faster |
| unique: axis=0, return counts | 512 × 2 | 129,662.5 | 3,868.7 | 33.52× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,189.1 | 840.7 | 33.53× faster |
| unique: axis=0, return counts | 8 × 2 | 14,650.0 | 425.0 | 34.47× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 144,914.6 | 4,066.7 | 35.63× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 8,575.3 | 228.5 | 37.52× faster |
| std | 3 elements | 4,722.7 | 125.3 | 37.69× faster |
| isclose | 3 elements | 7,515.2 | 192.4 | 39.06× faster |
| unique: axis=0, return index | 512 × 2 | 137,425.0 | 3,379.2 | 40.67× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 62,191.9 | 1,392.3 | 44.67× faster |
| var | 3 elements | 4,475.5 | 95.8 | 46.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 308,386.8 | 6,500.7 | 47.44× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 8,471.1 | 175.8 | 48.18× faster |
| Arguments: allclose atol | 8 × 3, float64 | 8,461.6 | 175.6 | 48.18× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 310,120.0 | 6,418.5 | 48.32× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,144.1 | 4,831.9 | 50.32× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,304.7 | 4,826.0 | 50.41× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,130.0 | 4,735.0 | 51.35× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,087.3 | 4,705.9 | 51.66× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 320,757.1 | 5,786.9 | 55.43× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 293,477.0 | 5,241.9 | 55.99× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 320,637.0 | 5,674.8 | 56.50× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 293,391.6 | 5,136.6 | 57.12× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 291,818.6 | 4,846.4 | 60.21× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 291,833.4 | 4,720.3 | 61.83× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 9,468.3 | 148.1 | 63.92× faster |
| allclose | 3 elements | 8,402.5 | 122.9 | 68.36× faster |
| 3D vector cross product | pre-existing rows | 9,517.5 | 79.0 | 120.40× faster |
| Array protocol: repr | 3 int64 elements | 9,924.8 | 81.8 | 121.34× faster |
| cross | 3 elements | 9,612.3 | 79.0 | 121.61× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,431.6 | 132.4 | 192.09× faster |
| coplanar | 4 points | 11,696.1 | 50.0 | 233.92× faster |
| coplanar | 1,024 points | 703,569.0 | 1,083.5 | 649.32× faster |
| get vector math | Python setting | — | 41.7 | — |
| set vector math | Python setting | — | 40.7 | — |
| vector math | Python setting | — | 753.1 | — |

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
