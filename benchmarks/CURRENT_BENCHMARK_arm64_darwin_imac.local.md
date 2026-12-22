# nvarray full benchmark (arm64, darwin)

**Run started** 2026-12-22 06:18 MST on **imac.local**

Transcendental math: **scalar default**

**8637 benchmark measurements** · **4317 NumPy comparisons**

nvarray faster than NumPy: **4114/4317**
Output reuse at or above 2.0× NumPy: **874/1070**
Median nvarray vs NumPy: **2.98× faster** · Average nvarray vs NumPy: **4.70× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 4,055.6 | 45,486.3 | 11.22× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 1,869.7 | 10,859.4 | 5.81× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 1,769.0 | 6,837.1 | 3.86× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,333.3 | 52,958.3 | 3.06× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,319.7 | 52,861.0 | 3.05× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,444.3 | 52,944.7 | 3.04× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,472.3 | 52,805.6 | 3.02× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,291.7 | 51,653.0 | 2.99× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,291.7 | 51,569.3 | 2.98× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,236.3 | 51,402.7 | 2.98× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,250.0 | 51,416.7 | 2.98× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 3 | 17,389.0 | 51,528.0 | 2.96× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 3 | 17,444.3 | 51,611.0 | 2.96× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 2,831.4 | 6,813.5 | 2.41× slower |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 2,837.3 | 6,819.5 | 2.40× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 2,932.6 | 6,837.3 | 2.33× slower |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 2,938.5 | 6,843.2 | 2.33× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,009.9 | 6,998.0 | 2.32× slower |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,008.0 | 6,986.1 | 2.32× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 18,069.6 | 41,875.0 | 2.32× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 18,291.7 | 41,875.0 | 2.29× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,029.8 | 6,823.4 | 2.25× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 3 | 3,101.2 | 6,976.2 | 2.25× slower |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,037.7 | 6,801.6 | 2.24× slower |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 3 | 3,119.0 | 6,968.3 | 2.23× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,614.6 | 21,161.5 | 1.99× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,264.0 | 100,166.7 | 1.99× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,277.6 | 100,111.0 | 1.99× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,333.4 | 100,153.0 | 1.99× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,458.3 | 100,055.3 | 1.98× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,305.7 | 99,305.3 | 1.97× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 4,097 × 3 | 10,651.1 | 21,005.1 | 1.97× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 49,930.6 | 98,458.3 | 1.97× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,180.7 | 98,763.7 | 1.97× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,041.7 | 98,486.0 | 1.97× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 3 × 9 | 50,458.3 | 99,055.7 | 1.96× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 3 × 9 | 50,403.0 | 98,888.7 | 1.96× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,113.1 | 12,696.4 | 1.78× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,130.9 | 12,708.3 | 1.78× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,256.0 | 12,910.7 | 1.78× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,279.7 | 12,904.7 | 1.77× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,208.3 | 12,761.8 | 1.77× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,226.1 | 12,756.0 | 1.77× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,351.1 | 12,886.9 | 1.75× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,387.0 | 12,898.7 | 1.75× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first **NumPy wins** | 512 × 3 × 9 | 7,297.6 | 12,732.1 | 1.74× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,389.0 | 30,208.3 | 1.74× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first **NumPy wins** | 512 × 3 × 9 | 7,327.4 | 12,714.3 | 1.74× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,514.0 | 30,139.0 | 1.72× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,403.0 | 29,875.0 | 1.72× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,541.7 | 29,847.3 | 1.70× slower |
| arange: integer step **NumPy wins** | 10,000 elements | 1,749.6 | 2,962.6 | 1.69× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,528.0 | 29,319.7 | 1.67× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 17,611.3 | 29,305.7 | 1.66× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,458.3 | 28,763.7 | 1.65× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 17,639.0 | 28,708.4 | 1.63× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 576 × 3 | 1,499.3 | 1,814.3 | 1.21× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 3,981.1 | 4,712.2 | 1.18× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 576 × 3 × 5 | 3,992.4 | 4,719.7 | 1.18× slower |
| stack: rank 2, int64, column, axis=0 **NumPy wins** | 4,097 × 3 | 4,958.2 | 5,823.0 | 1.17× slower |
| stack: rank 3, int64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 46,833.3 | 54,875.0 | 1.17× slower |
| stack: rank 2, float64, column, axis=0 **NumPy wins** | 4,097 × 3 | 5,020.9 | 5,880.3 | 1.17× slower |
| stack: rank 3, int64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 46,889.0 | 54,861.0 | 1.17× slower |
| stack: rank 3, float64, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 46,944.3 | 54,916.7 | 1.17× slower |
| stack: rank 3, float64, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 46,930.7 | 54,819.4 | 1.17× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 9,484.4 | 10,906.3 | 1.15× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 9,463.6 | 10,880.2 | 1.15× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 80,930.7 | 90,944.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 81,055.7 | 91,013.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 81,027.7 | 90,944.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,000.0 | 90,903.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,041.7 | 90,944.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,069.3 | 90,930.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,236.0 | 91,000.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,236.3 | 90,916.6 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,222.3 | 90,889.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,250.0 | 90,888.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 81,319.7 | 90,958.4 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,291.7 | 90,916.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,278.0 | 90,889.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,319.3 | 90,888.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,333.3 | 90,902.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,361.0 | 90,916.6 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,319.3 | 90,861.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,389.0 | 90,902.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,361.0 | 90,861.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,361.3 | 90,847.3 | 1.12× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,416.6 | 90,902.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,514.0 | 90,902.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,486.3 | 90,861.0 | 1.12× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,430.7 | 90,791.6 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 81,458.3 | 90,819.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,541.7 | 90,903.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,458.4 | 90,778.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 81,541.7 | 90,819.3 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,513.7 | 90,777.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 81,528.0 | 90,778.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,638.7 | 30,736.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,652.7 | 30,750.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,625.0 | 30,708.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,680.7 | 30,722.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,694.3 | 30,736.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,694.3 | 30,736.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,736.3 | 30,777.6 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,680.7 | 30,708.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,722.3 | 30,722.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,736.3 | 30,722.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,750.0 | 30,722.4 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,736.3 | 30,694.7 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,763.7 | 30,722.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,764.0 | 30,694.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,777.7 | 30,694.7 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,777.7 | 30,694.3 | 1.11× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 41,291.7 | 45,625.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,833.4 | 30,722.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,708.3 | 30,569.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,750.0 | 30,611.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,819.3 | 30,680.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,722.3 | 30,569.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,736.0 | 30,583.3 | 1.10× slower |
| stack: rank 2, int64, column, axis=2 **NumPy wins** | 576 × 3 | 2,678.4 | 2,951.0 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 4,097 × 9 | 27,861.0 | 30,694.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 27,875.0 | 30,708.3 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,750.0 | 30,569.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,778.0 | 30,597.4 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 27,847.3 | 30,666.7 | 1.10× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 41,291.7 | 45,430.7 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first **NumPy wins** | 4,097 × 9 | 27,889.0 | 30,680.6 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 27,888.7 | 30,666.6 | 1.10× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 27,903.0 | 30,666.7 | 1.10× slower |
| stack: rank 2, float64, column, axis=2 **NumPy wins** | 576 × 3 | 2,687.1 | 2,950.3 | 1.10× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 41,264.0 | 45,027.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 10,761.9 | 11,738.1 | 1.09× slower |
| stack: rank 3, float64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 46,833.3 | 51,027.7 | 1.09× slower |
| stack: rank 3, int64, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 46,861.0 | 50,986.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,898.7 | 11,851.3 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 10,928.6 | 11,881.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 10,803.6 | 11,744.1 | 1.09× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 10,015.1 | 10,886.4 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,880.9 | 11,821.4 | 1.09× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 10,940.4 | 11,881.0 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,815.4 | 11,732.1 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,827.4 | 11,738.1 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,130.5 | 9,893.7 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,904.7 | 11,803.6 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,833.3 | 11,726.1 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,922.6 | 11,821.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,833.3 | 11,720.3 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,934.6 | 11,827.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,970.3 | 11,827.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 10,976.2 | 11,833.3 | 1.08× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 10,049.2 | 10,833.4 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,006.0 | 11,863.1 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 10,952.4 | 11,803.6 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 11,023.9 | 11,869.0 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 10,976.3 | 11,809.6 | 1.08× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,065.4 | 11,875.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 11,065.4 | 11,869.0 | 1.07× slower |
| hstack: rank 3, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 | 299,091.6 | 320,625.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,012.0 | 11,803.6 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 11,029.7 | 11,815.6 | 1.07× slower |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 11,017.9 | 11,785.7 | 1.07× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 686.7 | 733.4 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 11,065.6 | 11,791.6 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 11,142.8 | 11,863.1 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 11,142.9 | 11,857.1 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first **NumPy wins** | 512 × 3 × 9 | 11,101.1 | 11,809.6 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 11,125.0 | 11,785.7 | 1.06× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first **NumPy wins** | 512 × 3 × 9 | 11,119.0 | 11,773.7 | 1.06× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,996.2 | 10,553.1 | 1.06× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,969.6 | 10,428.0 | 1.05× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,029.8 | 4,204.4 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,029.8 | 4,202.4 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,029.8 | 4,200.4 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,027.8 | 4,190.5 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first **NumPy wins** | 512 × 9 | 4,029.8 | 4,190.5 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,031.8 | 4,188.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 60.0 | 62.3 | 1.04× slower |
| Array method: reshape **NumPy wins** | 1,024 elements | 141.6 | 146.4 | 1.03× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 10,022.7 | 10,310.5 | 1.03× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,395.8 | 18,868.0 | 1.03× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 10,026.5 | 10,280.3 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 698.9 | 715.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first **NumPy wins** | 512 × 9 | 4,119.0 | 4,212.3 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 59.9 | 61.2 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,117.1 | 4,208.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first **NumPy wins** | 512 × 9 | 4,144.9 | 4,232.1 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first **NumPy wins** | 512 × 9 | 4,138.9 | 4,218.2 | 1.02× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,395.8 | 18,729.2 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first **NumPy wins** | 512 × 9 | 4,148.8 | 4,212.3 | 1.02× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 4,150.8 | 4,214.3 | 1.02× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 41,097.4 | 41,694.3 | 1.01× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,041.7 | 41,611.0 | 1.01× slower |
| power **NumPy wins** | 1,024 elements | 7,681.6 | 7,785.5 | 1.01× slower |
| pow **NumPy wins** | 1,024 elements | 7,680.5 | 7,783.3 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 59.5 | 59.7 | 1.00× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 414.9 | 416.3 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first **NumPy wins** | 512 × 9 | 4,186.5 | 4,198.4 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 9 | 4,188.5 | 4,198.4 | 1.00× slower |
| asarray **NumPy wins** | 3 elements | 60.1 | 60.2 | 1.00× slower |
| 2D arcsin finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 13,229.4 | 13,249.9 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 38.0 | 38.0 | 1.00× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 4,212.3 | 4,212.3 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 4,220.2 | 4,214.3 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 4,214.3 | 4,208.3 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 4,216.3 | 4,208.3 | 1.00× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 10,000.0 | 9,973.5 | 1.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 4,214.3 | 4,202.4 | 1.00× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 15,452.8 | 15,399.4 | 1.00× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 4,216.2 | 4,198.4 | 1.00× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,964.6 | 9,888.1 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,062.4 | 21,875.0 | 1.01× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 512 × 17 | 10,011.4 | 9,920.5 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 12,166.0 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 4,246.0 | 4,200.4 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,334.0 | 13,187.5 | 1.01× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 307,766.6 | 304,350.0 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 4,244.0 | 4,188.5 | 1.01× faster |
| arctan2 | 1,024 elements | 6,875.0 | 6,783.6 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,616.8 | 10,468.0 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 4,246.0 | 4,186.5 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,874.9 | 11,708.0 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,703.1 | 6,605.6 | 1.01× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 27,889.2 | 27,440.4 | 1.02× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 4,252.0 | 4,182.5 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 9,958.1 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,291.0 | 21,916.0 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 6,610.2 | 6,471.3 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 12,058.1 | 11,800.9 | 1.02× faster |
| arcsinh | 1,024 elements | 7,272.0 | 7,106.4 | 1.02× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 310,758.4 | 303,325.0 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 4,287.7 | 4,180.5 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 4,293.6 | 4,182.5 | 1.03× faster |
| arcsin | 1,024 elements | 4,528.2 | 4,407.4 | 1.03× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 7,943.2 | 7,731.1 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,167.3 | 5,999.8 | 1.03× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 7,909.1 | 7,693.2 | 1.03× faster |
| concatenate: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,390.2 | 5,242.3 | 1.03× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,423.5 | 17,916.7 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,084.0 | 11,750.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.5 | 13,083.0 | 1.03× faster |
| minimum | 35,937 × 1, float64 | 9,695.3 | 9,424.3 | 1.03× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 7,839.6 | 7,619.0 | 1.03× faster |
| concatenate: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,393.5 | 5,240.6 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 4,313.5 | 4,188.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,562.5 | 13,167.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 4,319.5 | 4,190.5 | 1.03× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 18,437.5 | 17,875.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 4,313.5 | 4,178.6 | 1.03× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 7,996.2 | 7,731.0 | 1.03× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 4,329.4 | 4,176.6 | 1.04× faster |
| log1p | 1,024 elements | 4,589.6 | 4,427.5 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 12,291.0 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 5,431.1 | 5,232.9 | 1.04× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 7,988.6 | 7,689.5 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 9,677.3 | 9,310.8 | 1.04× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,197.0 | 6,924.3 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.4 | 9,957.9 | 1.04× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,143.9 | 6,859.9 | 1.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,375.0 | 9,958.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 216.5 | 207.4 | 1.04× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 8,979.0 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,584.0 | 9,167.0 | 1.05× faster |
| stack: rank 2, bool, inner step, axis=0 | 4,097 × 3 | 9,401.0 | 8,989.6 | 1.05× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,170.5 | 6,844.7 | 1.05× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,380.1 | 8,942.7 | 1.05× faster |
| arccos | 1,024 elements | 4,174.2 | 3,976.2 | 1.05× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 5,785.3 | 5,499.6 | 1.05× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 8,020.0 | 7,616.9 | 1.05× faster |
| tan | 1,024 elements | 3,561.8 | 3,375.5 | 1.06× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,645.5 | 7,209.0 | 1.06× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 6,610.6 | 6,227.3 | 1.06× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 18,416.7 | 17,319.3 | 1.06× faster |
| Array protocol: reversed | 3 int64 elements | 202.7 | 190.3 | 1.07× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 8,833.0 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,358.6 | 9,694.0 | 1.07× faster |
| sinh | 1,024 elements | 3,511.0 | 3,283.2 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,166.0 | 8,562.6 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 3,917.2 | 3,654.6 | 1.07× faster |
| arctan | 1,024 elements | 3,991.9 | 3,724.2 | 1.07× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 6,778.1 | 6,312.9 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 5,146.5 | 4,782.0 | 1.08× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 17,125.0 | 15,875.0 | 1.08× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 7,924.3 | 7,337.1 | 1.08× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 16,597.3 | 15,305.7 | 1.08× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 4,701.7 | 4,335.2 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,656.8 | 4,291.7 | 1.09× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,791.9 | 5,335.0 | 1.09× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 659,466.6 | 607,408.4 | 1.09× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 7,984.8 | 7,344.7 | 1.09× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.5 | 6,812.5 | 1.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 8,833.0 | 1.09× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 929.4 | 852.7 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 4,656.8 | 4,270.9 | 1.09× faster |
| log10 | 1,024 elements | 3,579.4 | 3,278.1 | 1.09× faster |
| exp | 1,024 elements | 2,757.9 | 2,524.1 | 1.09× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 664,275.0 | 605,416.6 | 1.10× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 322,125.0 | 293,475.0 | 1.10× faster |
| log2 | 1,024 elements | 3,309.0 | 3,008.3 | 1.10× faster |
| Array method: tobytes | 3 elements | 83.6 | 76.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 833.1 | 1.10× faster |
| log | 1,024 elements | 3,253.4 | 2,951.6 | 1.10× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 4,475.9 | 4,045.8 | 1.11× faster |
| Array method: tolist | 1,024 elements | 12,061.7 | 10,899.2 | 1.11× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,103.3 | 995.8 | 1.11× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 8,458.6 | 1.11× faster |
| Array method: tolist | 3 elements | 110.3 | 99.5 | 1.11× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,056.8 | 6,363.6 | 1.11× faster |
| expm1 | 1,024 elements | 3,239.5 | 2,921.3 | 1.11× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,138.7 | 37,097.3 | 1.11× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 670,433.2 | 603,258.4 | 1.11× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,965.7 | 1,767.6 | 1.11× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 41,236.0 | 37,055.3 | 1.11× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 2,682.9 | 2,410.8 | 1.11× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,099.2 | 987.3 | 1.11× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 1,393.8 | 1,251.9 | 1.11× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 19,140.9 | 17,175.2 | 1.11× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 7,083.3 | 6,337.1 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,281.5 | 9,195.4 | 1.12× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,569.1 | 3,189.3 | 1.12× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 660,108.2 | 589,491.8 | 1.12× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,111.3 | 992.2 | 1.12× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,250.2 | 9,134.4 | 1.12× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,326.3 | 16,319.3 | 1.12× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 3,716.8 | 3,306.9 | 1.12× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,104.2 | 982.0 | 1.12× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,461.8 | 8,409.8 | 1.13× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,087.7 | 966.7 | 1.13× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,368.0 | 16,305.5 | 1.13× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 18,305.7 | 16,250.0 | 1.13× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,092.9 | 970.0 | 1.13× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 4,097 × 4 | 18,333.3 | 16,270.8 | 1.13× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 4,097 × 4 | 18,347.2 | 16,277.8 | 1.13× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,475.7 | 8,406.3 | 1.13× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 18,319.3 | 16,250.0 | 1.13× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 4,097 × 4 | 18,340.3 | 16,263.8 | 1.13× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 4,097 × 4 | 18,361.0 | 16,277.8 | 1.13× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 4,097 × 2 | 9,493.1 | 8,409.8 | 1.13× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 4,097 × 2 | 9,489.6 | 8,406.2 | 1.13× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,503.5 | 8,416.7 | 1.13× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 95.9 | 1.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,979.0 | 1,751.1 | 1.13× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 4,097 × 2 | 9,527.8 | 8,430.6 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,662.8 | 46,586.8 | 1.13× faster |
| Array method: reshape | 3 elements | 141.6 | 125.2 | 1.13× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 41,222.3 | 36,402.7 | 1.13× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,875.0 | 12,234.4 | 1.13× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,869.9 | 12,229.1 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,716.7 | 58,822.6 | 1.13× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,524.3 | 8,388.9 | 1.14× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 4,097 × 3 | 13,890.6 | 12,224.0 | 1.14× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 4,097 × 3 | 13,890.6 | 12,224.0 | 1.14× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 4,097 × 2 | 9,520.8 | 8,378.4 | 1.14× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 674,300.0 | 592,933.4 | 1.14× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,906.2 | 12,224.0 | 1.14× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,242.7 | 5,487.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 60,277.4 | 52,977.9 | 1.14× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 4,097 × 3 | 13,906.2 | 12,218.7 | 1.14× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,921.9 | 12,223.9 | 1.14× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 4,097 × 3 | 13,932.3 | 12,229.1 | 1.14× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 41,430.7 | 36,264.0 | 1.14× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,972.3 | 8,711.8 | 1.14× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,958.3 | 8,697.9 | 1.14× faster |
| sin | 1,024 elements | 2,771.6 | 2,417.4 | 1.15× faster |
| Array method: transpose | 1,024 elements | 156.9 | 136.3 | 1.15× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,520.5 | 6,520.5 | 1.15× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 541.9 | 1.15× faster |
| cos | 1,024 elements | 2,850.4 | 2,459.2 | 1.16× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 2,854.4 | 2,459.4 | 1.16× faster |
| sin out **Below 2.0×** | 512 elements | 1,770.9 | 1,525.0 | 1.16× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 4,097 × 2 | 9,923.6 | 8,520.8 | 1.16× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.9 | 500.0 | 1.17× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,716.1 | 5,746.4 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,689.3 | 38,234.3 | 1.17× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 4,097 × 2 | 9,972.3 | 8,510.4 | 1.17× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 17,680.7 | 15,083.4 | 1.17× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,305.7 | 50,541.7 | 1.17× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 59,430.3 | 50,638.7 | 1.17× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 59,319.3 | 50,444.3 | 1.18× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 59,416.7 | 50,333.3 | 1.18× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 458.0 | 1.18× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 194.2 | 162.2 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 417.0 | 1.20× faster |
| Array method: transpose | 3 elements | 163.6 | 136.3 | 1.20× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 416.1 | 1.20× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 3,805.7 | 3,166.7 | 1.20× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,437.5 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,248.1 | 1,035.7 | 1.21× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,994.8 | 4,126.7 | 1.21× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,000.0 | 4,130.2 | 1.21× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 358.3 | 295.8 | 1.21× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,998.2 | 4,125.0 | 1.21× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,003.5 | 4,123.2 | 1.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,113.2 | 89,078.6 | 1.21× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 4,998.3 | 4,118.1 | 1.21× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 5,012.1 | 4,126.7 | 1.21× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.2 | 82.5 | 1.21× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 3,731.9 | 3,072.1 | 1.21× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,017.4 | 4,128.5 | 1.22× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 5,010.4 | 4,121.5 | 1.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 108,256.5 | 88,766.8 | 1.22× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,609.1 | 4,581.4 | 1.22× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,609.1 | 4,579.4 | 1.22× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,607.1 | 4,577.4 | 1.22× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,607.1 | 4,575.4 | 1.23× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,607.1 | 4,571.4 | 1.23× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,621.0 | 4,581.3 | 1.23× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,617.0 | 4,577.4 | 1.23× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 2,850.0 | 2,320.8 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 542.0 | 1.23× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,062.5 | 4,118.0 | 1.23× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,621.0 | 4,571.4 | 1.23× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,078.1 | 4,125.0 | 1.23× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,066.0 | 4,111.1 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 101.7 | 82.5 | 1.23× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,076.4 | 4,114.6 | 1.23× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 15,020.8 | 12,153.8 | 1.24× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 87.5 | 1.24× faster |
| Arguments: identity dtype | 512 × 512, int64 | 20,220.8 | 16,322.9 | 1.24× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 9,484.4 | 7,640.6 | 1.24× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,458.4 | 7,609.4 | 1.24× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 13,860.7 | 11,141.8 | 1.24× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,447.9 | 7,593.8 | 1.24× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,716.3 | 4,585.3 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 520.6 | 417.0 | 1.25× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,726.2 | 4,585.3 | 1.25× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,730.2 | 4,583.3 | 1.25× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,732.1 | 4,579.4 | 1.25× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 9,644.0 | 7,659.1 | 1.26× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,210.4 | 5,712.1 | 1.26× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 173,641.6 | 137,550.0 | 1.26× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 4,000.0 | 3,166.7 | 1.26× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 14,020.3 | 11,090.9 | 1.26× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 9,458.4 | 7,473.9 | 1.27× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,162.1 | 5,657.3 | 1.27× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,168.1 | 5,659.6 | 1.27× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,261.5 | 5,726.9 | 1.27× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,563.6 | 2,803.6 | 1.27× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 47,027.7 | 36,847.4 | 1.28× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,632.5 | 7,541.7 | 1.28× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 94,027.6 | 73,527.6 | 1.28× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 9,655.3 | 7,541.6 | 1.28× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 47,041.6 | 36,722.3 | 1.28× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 9,617.5 | 7,503.8 | 1.28× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,888.7 | 8,487.9 | 1.28× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,572.8 | 2,783.3 | 1.28× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 364.6 | 283.5 | 1.29× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,140.2 | 5,553.0 | 1.29× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 94,625.0 | 73,569.3 | 1.29× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 94,500.0 | 73,305.3 | 1.29× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,125.0 | 5,522.7 | 1.29× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 94,125.0 | 72,944.3 | 1.29× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,914.0 | 8,456.9 | 1.29× faster |
| Array method: tolist.rows | 3 × 3 float64 | 172.7 | 133.6 | 1.29× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,363.5 | 9,556.2 | 1.29× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 47,444.7 | 36,638.7 | 1.29× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 47,500.0 | 36,666.7 | 1.30× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 541.0 | 417.0 | 1.30× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 12,487.3 | 9,611.9 | 1.30× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 403,416.6 | 309,925.0 | 1.30× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 404,400.0 | 310,016.6 | 1.30× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,930.5 | 18,333.3 | 1.31× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,140.2 | 5,469.7 | 1.31× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,956.5 | 115,512.2 | 1.31× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 23,958.3 | 18,319.5 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 130.4 | 99.7 | 1.31× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,370.7 | 115,503.3 | 1.31× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,136.4 | 5,443.2 | 1.31× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 1,590.9 | 1,212.0 | 1.31× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,557.4 | 2,700.2 | 1.32× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 6,270.7 | 4,755.2 | 1.32× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,514.4 | 4,179.6 | 1.32× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,316.2 | 114,673.2 | 1.32× faster |
| Arguments: astype copy | 8 × 3, float64 | 108.7 | 82.3 | 1.32× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 727.7 | 550.6 | 1.32× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,812.5 | 114,666.8 | 1.32× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,092.0 | 3,083.3 | 1.33× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 733,708.2 | 550,983.4 | 1.33× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,989.6 | 21,005.3 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 499.9 | 375.1 | 1.33× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 | 27,989.6 | 20,994.9 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 5,364.0 | 4,017.1 | 1.34× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 6,348.9 | 4,729.1 | 1.34× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 392.5 | 292.1 | 1.34× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 6,369.8 | 4,734.4 | 1.35× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 93,986.0 | 69,722.3 | 1.35× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 94,541.7 | 70,111.0 | 1.35× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 94,000.0 | 69,708.4 | 1.35× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 395.9 | 293.3 | 1.35× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 94,541.7 | 70,027.7 | 1.35× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,854.2 | 17,666.7 | 1.35× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,277.7 | 34,944.3 | 1.35× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,609.4 | 12,276.1 | 1.35× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,619.7 | 12,270.7 | 1.35× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 16,614.6 | 12,265.6 | 1.35× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 768,944.7 | 567,583.3 | 1.35× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 773,916.7 | 571,027.7 | 1.36× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 47,319.3 | 34,875.0 | 1.36× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 47,514.0 | 35,014.0 | 1.36× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 16,640.6 | 12,260.4 | 1.36× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 23,882.0 | 17,590.2 | 1.36× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 2,805.6 | 2,063.5 | 1.36× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 380,472.0 | 279,722.3 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 624.9 | 459.0 | 1.36× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 381,138.7 | 279,833.3 | 1.36× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 47,555.7 | 34,902.7 | 1.36× faster |
| Array method: ravel | 3 elements | 97.5 | 71.5 | 1.36× faster |
| Array method: ravel | 1,024 elements | 97.5 | 71.5 | 1.36× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 772,750.0 | 565,972.3 | 1.37× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,100.7 | 3,001.7 | 1.37× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 769,111.3 | 562,402.7 | 1.37× faster |
| arange: integer step | 576 elements | 413.4 | 302.3 | 1.37× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 6,437.5 | 4,703.1 | 1.37× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 190,875.0 | 139,083.4 | 1.37× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 190,889.0 | 139,000.0 | 1.37× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,950.5 | 2,146.7 | 1.37× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 6,302.1 | 4,583.4 | 1.37× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 380,569.3 | 276,708.3 | 1.38× faster |
| zeros | 1,024 elements | 240.7 | 175.0 | 1.38× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 190,958.3 | 138,819.3 | 1.38× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,947.0 | 2,142.4 | 1.38× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,951.4 | 2,145.0 | 1.38× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,954.9 | 2,146.7 | 1.38× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 381,291.7 | 276,888.7 | 1.38× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,950.5 | 2,142.4 | 1.38× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 2,949.7 | 2,141.5 | 1.38× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 6,119.7 | 4,442.8 | 1.38× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,090.3 | 2,968.7 | 1.38× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,083.3 | 2,963.5 | 1.38× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,952.3 | 2,142.4 | 1.38× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,953.1 | 2,142.4 | 1.38× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 191,069.7 | 138,611.0 | 1.38× faster |
| argmax: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 384,194.3 | 278,666.7 | 1.38× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,952.2 | 2,140.6 | 1.38× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,902.7 | 138,416.7 | 1.38× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 2,956.6 | 2,143.2 | 1.38× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,953.1 | 2,140.6 | 1.38× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 2,797.6 | 2,027.8 | 1.38× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,954.9 | 2,141.5 | 1.38× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 190,889.0 | 138,291.7 | 1.38× faster |
| argmax: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 381,958.4 | 276,583.4 | 1.38× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 6,385.4 | 4,614.6 | 1.38× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 360.4 | 260.5 | 1.38× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,820.3 | 4,204.3 | 1.38× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 191,347.0 | 138,138.7 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 110,347.0 | 79,625.0 | 1.39× faster |
| argmax: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 110,486.0 | 79,639.0 | 1.39× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 191,430.6 | 137,833.3 | 1.39× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 6,130.2 | 4,411.5 | 1.39× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 387,569.3 | 278,722.3 | 1.39× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 17,250.0 | 12,402.7 | 1.39× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 17,291.7 | 12,430.7 | 1.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 6,364.5 | 4,572.9 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,478.7 | 1,061.3 | 1.39× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 110,375.0 | 79,194.7 | 1.39× faster |
| argmax: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 110,375.0 | 79,125.0 | 1.39× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,862.3 | 4,200.7 | 1.40× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,810.5 | 7,745.1 | 1.40× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,229.5 | 5,893.8 | 1.40× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 1,367.3 | 978.2 | 1.40× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 385,805.7 | 275,930.3 | 1.40× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 298.4 | 213.1 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.9 | 833.0 | 1.40× faster |
| float64 | scalar 1,024 | 86.8 | 61.9 | 1.40× faster |
| float64 | scalar 3 | 87.0 | 62.0 | 1.40× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 1,384.0 | 985.9 | 1.40× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 46,944.7 | 33,430.7 | 1.40× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 2,904.8 | 2,067.5 | 1.40× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,249.0 | 5,866.4 | 1.41× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 307,758.4 | 218,691.8 | 1.41× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 438,966.8 | 311,841.6 | 1.41× faster |
| argmax: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 111,777.7 | 79,375.0 | 1.41× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 111,903.0 | 79,458.3 | 1.41× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,911.4 | 4,188.5 | 1.41× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,344.7 | 5,903.3 | 1.41× faster |
| argmax: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 111,889.0 | 79,139.0 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 2,920.7 | 2,065.5 | 1.41× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 111,819.7 | 79,000.0 | 1.42× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 391.7 | 276.4 | 1.42× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 441,225.0 | 311,275.0 | 1.42× faster |
| Output reuse: multiply **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,342.8 | 5,885.6 | 1.42× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 2,646.9 | 1,866.2 | 1.42× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 2,622.8 | 1,848.7 | 1.42× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 441,425.0 | 310,950.0 | 1.42× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 10,640.6 | 7,494.7 | 1.42× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 444,150.0 | 312,191.8 | 1.42× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 6,453.1 | 4,526.1 | 1.43× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 312,575.0 | 218,941.8 | 1.43× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 512 × 17 | 9,992.5 | 6,984.8 | 1.43× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,979.5 | 7,673.0 | 1.43× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 10,682.2 | 7,463.6 | 1.43× faster |
| Output reuse: square **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,911.9 | 4,128.1 | 1.43× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,054.8 | 4,227.7 | 1.43× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,960.0 | 4,161.0 | 1.43× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 20,708.4 | 14,446.9 | 1.43× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,458.4 | 5,890.2 | 1.44× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,509.3 | 5,923.9 | 1.44× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 1,381.4 | 960.9 | 1.44× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,166.7 | 32,750.0 | 1.44× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 20,806.8 | 14,447.0 | 1.44× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 298,466.8 | 206,966.6 | 1.44× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 47,250.0 | 32,763.7 | 1.44× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,928.0 | 6,875.0 | 1.44× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 47,153.0 | 32,597.3 | 1.45× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 299.1 | 206.7 | 1.45× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 6,475.0 | 4,473.0 | 1.45× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 47,597.3 | 32,875.0 | 1.45× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 21,071.9 | 14,522.7 | 1.45× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,435.4 | 5,120.8 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 2,980.1 | 2,051.6 | 1.45× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 451,666.6 | 310,783.4 | 1.45× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 786,425.0 | 540,983.2 | 1.45× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,450.4 | 5,121.3 | 1.45× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 452,258.4 | 310,425.0 | 1.46× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 7,134.6 | 4,895.4 | 1.46× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 21,147.7 | 14,507.6 | 1.46× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,749.4 | 104,000.5 | 1.46× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 144,486.3 | 98,861.3 | 1.46× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,724.0 | 3,229.2 | 1.46× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 6,474.3 | 4,425.5 | 1.46× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 144,597.3 | 98,819.3 | 1.46× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 786,608.2 | 537,558.2 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 2,984.1 | 2,037.7 | 1.46× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 144,889.0 | 98,805.3 | 1.47× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 145,013.7 | 98,875.0 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 3,015.9 | 2,053.6 | 1.47× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,428.8 | 1,653.8 | 1.47× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 457,800.0 | 311,458.4 | 1.47× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 458,125.0 | 311,541.6 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 3,002.0 | 2,039.7 | 1.47× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,117.4 | 4,154.4 | 1.47× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 4,823.0 | 3,270.9 | 1.47× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 4,724.0 | 3,203.1 | 1.47× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,446.2 | 1,656.4 | 1.48× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,448.7 | 1,657.7 | 1.48× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 1,387.2 | 938.5 | 1.48× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,453.8 | 1,657.7 | 1.48× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,447.4 | 1,653.2 | 1.48× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 779,908.4 | 526,641.6 | 1.48× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 4,895.9 | 3,302.1 | 1.48× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,453.8 | 1,654.5 | 1.48× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,453.2 | 1,653.8 | 1.48× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,112.7 | 4,119.4 | 1.48× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,455.1 | 1,654.5 | 1.48× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,691.6 | 5,856.1 | 1.48× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,457.7 | 1,655.8 | 1.48× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,459.6 | 1,657.0 | 1.48× faster |
| Output reuse: add **Below 2.0×** | 32,768 elements, packed float64 | 8,697.0 | 5,858.9 | 1.48× faster |
| logical and: int64 / float scalar | 10,000 elements | 6,490.7 | 4,372.2 | 1.48× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,455.8 | 1,653.8 | 1.48× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,455.1 | 1,653.2 | 1.49× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,837.6 | 5,928.5 | 1.49× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 8,684.0 | 5,822.3 | 1.49× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 335.4 | 224.6 | 1.49× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 2,527.2 | 1,691.9 | 1.49× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 5,139.6 | 3,437.5 | 1.50× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 152,143.6 | 101,722.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 1,444.2 | 965.4 | 1.50× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,171.7 | 4,124.0 | 1.50× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 870,541.7 | 581,250.0 | 1.50× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,688.8 | 5,130.4 | 1.50× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 858,625.0 | 572,763.7 | 1.50× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,849.0 | 5,896.9 | 1.50× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,697.5 | 5,128.3 | 1.50× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 787,791.6 | 524,633.2 | 1.50× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 8,873.7 | 5,886.6 | 1.51× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,871.3 | 5,884.4 | 1.51× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 285.2 | 189.2 | 1.51× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 3,081.4 | 2,041.7 | 1.51× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,888.6 | 5,888.5 | 1.51× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,859.8 | 5,868.4 | 1.51× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 96,000.0 | 63,555.7 | 1.51× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 95,902.7 | 63,472.3 | 1.51× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 95,903.0 | 63,472.0 | 1.51× faster |
| sqrt | 1,024 elements | 595.6 | 394.1 | 1.51× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,846.8 | 5,853.6 | 1.51× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 96,014.0 | 63,527.7 | 1.51× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,755.2 | 7,109.4 | 1.51× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 512 × 17 | 9,965.9 | 6,579.6 | 1.51× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 288.2 | 190.1 | 1.52× faster |
| nvarray | 1,024 elements | 240.5 | 158.5 | 1.52× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 512 × 17 | 10,003.8 | 6,587.1 | 1.52× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 8,854.8 | 5,828.2 | 1.52× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 48,278.0 | 31,750.0 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,638.8 | 1,077.6 | 1.52× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 48,361.0 | 31,791.7 | 1.52× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 10,786.5 | 7,088.6 | 1.52× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,838.3 | 5,148.5 | 1.52× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 48,375.0 | 31,750.0 | 1.52× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,846.3 | 5,149.2 | 1.52× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 1,475.6 | 968.0 | 1.52× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 48,416.7 | 31,750.0 | 1.52× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 48,403.0 | 31,722.3 | 1.53× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 10,880.2 | 7,130.1 | 1.53× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 48,389.0 | 31,694.3 | 1.53× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 191.9 | 125.6 | 1.53× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 48,416.7 | 31,694.7 | 1.53× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 341.6 | 223.5 | 1.53× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 48,375.0 | 31,653.0 | 1.53× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 1,456.4 | 951.3 | 1.53× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,819.3 | 16,201.3 | 1.53× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,812.5 | 16,173.7 | 1.53× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 24,819.5 | 16,173.7 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,627.6 | 1,059.9 | 1.54× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 48,750.0 | 31,736.0 | 1.54× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 10,895.9 | 7,088.5 | 1.54× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 2,576.0 | 1,675.4 | 1.54× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 24,847.2 | 16,152.7 | 1.54× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 48,819.3 | 31,736.3 | 1.54× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 48,805.6 | 31,708.4 | 1.54× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 48,805.6 | 31,708.3 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 3,091.3 | 2,008.0 | 1.54× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 55,125.0 | 35,778.0 | 1.54× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 9,446.9 | 6,130.2 | 1.54× faster |
| logical and: int64 / float scalar first | 10,000 elements | 6,509.0 | 4,222.2 | 1.54× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 55,208.3 | 35,777.7 | 1.54× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 55,166.7 | 35,736.0 | 1.54× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 55,236.0 | 35,764.0 | 1.54× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 55,208.3 | 35,736.0 | 1.54× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 55,291.7 | 35,763.6 | 1.55× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 786,025.0 | 508,375.0 | 1.55× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 55,278.0 | 35,750.0 | 1.55× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 55,305.7 | 35,764.0 | 1.55× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,619.4 | 1,691.4 | 1.55× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 781,875.0 | 504,716.6 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 1,480.8 | 951.9 | 1.56× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 14,840.9 | 9,537.9 | 1.56× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 574,666.6 | 369,300.0 | 1.56× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 14,837.1 | 9,534.1 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 68,166.7 | 43,763.7 | 1.56× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 65,250.0 | 41,889.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,236.0 | 43,805.7 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,222.0 | 43,791.6 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 3,465.4 | 2,223.7 | 1.56× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 65,069.3 | 41,750.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 68,347.0 | 43,805.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 3,473.1 | 2,225.6 | 1.56× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 7,935.0 | 5,084.4 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 3,469.2 | 2,222.4 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 68,389.0 | 43,805.6 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 23,385.5 | 14,979.1 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 3,473.7 | 2,225.0 | 1.56× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 54,016.6 | 34,591.8 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 3,477.6 | 2,226.9 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,347.4 | 43,764.0 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,416.7 | 43,805.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 68,430.7 | 43,805.6 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 3,477.6 | 2,225.6 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 3,480.1 | 2,226.9 | 1.56× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 54,075.0 | 34,583.4 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 3,483.3 | 2,227.6 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 68,486.0 | 43,791.6 | 1.56× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 257.0 | 164.3 | 1.56× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,814.4 | 9,469.7 | 1.56× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 14,814.5 | 9,469.7 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 23,427.1 | 14,974.0 | 1.56× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 64,875.0 | 41,458.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 3,457.7 | 2,209.6 | 1.56× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 23,416.8 | 14,963.5 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 68,555.4 | 43,791.7 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,513.7 | 43,763.7 | 1.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,305.7 | 43,625.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 68,611.0 | 43,805.3 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 68,597.3 | 43,791.7 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 68,555.7 | 43,764.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,156.8 | 5,845.2 | 1.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 68,416.7 | 43,666.6 | 1.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 68,347.3 | 43,611.0 | 1.57× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 65,041.7 | 41,500.0 | 1.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,160.7 | 5,843.3 | 1.57× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 2,567.2 | 1,637.4 | 1.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 3,466.0 | 2,210.3 | 1.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 9,150.8 | 5,835.3 | 1.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 9,154.8 | 5,837.3 | 1.57× faster |
| Arguments: empty dtype | 8 × 3, int64 | 192.8 | 122.9 | 1.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 68,486.3 | 43,652.6 | 1.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,172.6 | 5,845.2 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 68,722.3 | 43,791.7 | 1.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 3,468.6 | 2,209.6 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 23,385.4 | 14,895.9 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 68,708.4 | 43,763.7 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.6 | 292.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 23,468.7 | 14,942.7 | 1.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 23,276.1 | 14,817.6 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 68,777.7 | 43,777.7 | 1.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 68,541.7 | 43,625.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 23,281.2 | 14,817.7 | 1.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 23,281.2 | 14,817.7 | 1.57× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 9,168.7 | 5,835.3 | 1.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 23,291.6 | 14,817.6 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 459.0 | 292.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 23,520.9 | 14,953.1 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 68,861.3 | 43,764.0 | 1.57× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,728.1 | 2,369.2 | 1.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 23,302.1 | 14,807.2 | 1.57× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 23,312.5 | 14,812.5 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 68,902.7 | 43,777.7 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,916.7 | 43,777.7 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 23,526.0 | 14,942.8 | 1.57× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 68,902.7 | 43,764.0 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 23,442.8 | 14,885.4 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 9,236.1 | 5,861.1 | 1.58× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 276.8 | 175.6 | 1.58× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 23,442.8 | 14,875.0 | 1.58× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 23,447.9 | 14,875.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 68,791.7 | 43,611.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 69,083.3 | 43,778.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 9,261.9 | 5,865.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 9,271.8 | 5,871.0 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 23,494.8 | 14,875.0 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 23,494.9 | 14,875.0 | 1.58× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 273.4 | 173.0 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 23,599.0 | 14,932.2 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 9,259.9 | 5,859.1 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 23,510.5 | 14,875.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 9,263.9 | 5,861.1 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 23,500.0 | 14,864.6 | 1.58× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 346.1 | 218.7 | 1.58× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 1,522.5 | 961.9 | 1.58× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 23,677.0 | 14,942.6 | 1.58× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 23,531.2 | 14,843.7 | 1.59× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 23,572.9 | 14,854.1 | 1.59× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,072.0 | 5,083.3 | 1.59× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 5,829.0 | 3,667.5 | 1.59× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 53,139.0 | 33,416.7 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 23,609.4 | 14,833.3 | 1.59× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,064.4 | 5,064.4 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 9,313.5 | 5,847.2 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 9,315.5 | 5,847.2 | 1.59× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 23,651.1 | 14,843.8 | 1.59× faster |
| sqrt out **Below 2.0×** | 512 elements | 425.0 | 266.7 | 1.59× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,351.2 | 5,865.0 | 1.59× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 221.0 | 138.5 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 3,553.2 | 2,226.3 | 1.60× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 5,854.8 | 3,668.1 | 1.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 9,337.3 | 5,849.2 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 9,347.2 | 5,855.1 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 23,692.8 | 14,838.6 | 1.60× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 53,250.0 | 33,347.3 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 23,713.5 | 14,849.0 | 1.60× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 8,162.9 | 5,109.8 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 9,359.1 | 5,857.1 | 1.60× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,365.1 | 5,859.1 | 1.60× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 269.6 | 168.6 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 3,561.5 | 2,226.3 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 3,559.6 | 2,225.0 | 1.60× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 8,162.9 | 5,102.3 | 1.60× faster |
| iterable | 3 elements | 93.5 | 58.4 | 1.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 9,369.0 | 5,851.2 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 3,544.2 | 2,212.8 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 3,547.4 | 2,214.7 | 1.60× faster |
| iterable | 1,024 elements | 93.4 | 58.3 | 1.60× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 269.5 | 168.2 | 1.60× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 53,458.3 | 33,333.4 | 1.60× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 3,550.0 | 2,212.8 | 1.60× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,365.6 | 5,834.2 | 1.61× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 9,375.0 | 5,837.3 | 1.61× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,643.1 | 7,867.9 | 1.61× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 931,138.7 | 578,805.3 | 1.61× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 445,925.0 | 277,150.0 | 1.61× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 9,388.9 | 5,835.3 | 1.61× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 9,379.0 | 5,825.4 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,473.5 | 6,500.0 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 9,410.7 | 5,833.3 | 1.61× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,914.5 | 1,186.4 | 1.61× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 542.0 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 9,416.7 | 5,833.3 | 1.61× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,913.2 | 1,185.1 | 1.61× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 291.8 | 180.7 | 1.61× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 18,850.0 | 11,675.0 | 1.61× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 541.9 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 9,428.6 | 5,839.3 | 1.61× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,503.7 | 6,503.7 | 1.62× faster |
| maximum | 1,024 elements | 497.3 | 307.4 | 1.62× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 10,613.6 | 6,556.8 | 1.62× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,910.2 | 1,180.0 | 1.62× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,912.4 | 1,181.3 | 1.62× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 534,875.0 | 330,383.2 | 1.62× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 10,609.8 | 6,549.3 | 1.62× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,916.2 | 1,182.6 | 1.62× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 341.0 | 210.4 | 1.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 9,448.4 | 5,829.3 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 3,582.7 | 2,210.3 | 1.62× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,911.9 | 1,179.1 | 1.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 9,452.4 | 5,827.4 | 1.62× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 18,941.8 | 11,675.0 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 3,586.5 | 2,209.6 | 1.62× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 9,468.2 | 5,831.4 | 1.62× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 445,608.4 | 274,433.4 | 1.62× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,912.4 | 1,177.0 | 1.62× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,633.7 | 13,924.4 | 1.63× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,918.4 | 1,180.0 | 1.63× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,915.4 | 1,177.8 | 1.63× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,920.5 | 1,180.8 | 1.63× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 949,652.7 | 583,722.3 | 1.63× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 9,487.1 | 5,828.3 | 1.63× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 237.5 | 145.8 | 1.63× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,919.7 | 1,177.8 | 1.63× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 532,700.0 | 326,808.4 | 1.63× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,921.8 | 1,178.3 | 1.63× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 295.9 | 181.4 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 3,589.1 | 2,196.8 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 3,589.1 | 2,196.2 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 3,595.5 | 2,196.2 | 1.64× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 207,766.6 | 126,758.4 | 1.64× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,196.9 | 4,996.2 | 1.64× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 1,561.5 | 949.4 | 1.64× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 1,817.8 | 1,104.2 | 1.65× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 329.5 | 200.0 | 1.65× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 208,483.2 | 126,358.4 | 1.65× faster |
| Output reuse: sum Boolean rows **Below 2.0×** | 512 × 64, bool | 11,113.9 | 6,735.8 | 1.65× faster |
| minimum | 1,024 elements | 497.9 | 301.1 | 1.65× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,493.0 | 11,173.5 | 1.66× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,486.2 | 11,166.7 | 1.66× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 3,882.5 | 2,340.9 | 1.66× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,761.4 | 2,265.2 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 3,656.4 | 2,198.7 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 3,659.0 | 2,200.0 | 1.66× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 458,691.6 | 275,525.0 | 1.66× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 3,655.8 | 2,194.9 | 1.67× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 326.4 | 195.9 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 500.0 | 1.67× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,383.9 | 830.4 | 1.67× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,374,716.8 | 824,816.8 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 3,661.5 | 2,196.8 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 3,658.3 | 2,194.2 | 1.67× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 632,329.8 | 379,189.0 | 1.67× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 500.0 | 1.67× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 3,663.5 | 2,195.5 | 1.67× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 633,050.1 | 379,215.2 | 1.67× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,765.2 | 2,253.8 | 1.67× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 630,720.7 | 375,940.7 | 1.68× faster |
| Arguments: unravel index order | 512 coordinates, F order | 1,716.7 | 1,020.8 | 1.68× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 631,130.6 | 374,848.4 | 1.68× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,584.0 | 5,687.0 | 1.69× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 54,222.3 | 32,166.7 | 1.69× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,618.2 | 1,552.5 | 1.69× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 3,886.4 | 2,303.1 | 1.69× faster |
| stack: rank 3, bool, contiguous, axis=1 | 4,097 × 3 × 5 | 54,333.3 | 32,194.7 | 1.69× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,612.9 | 1,548.1 | 1.69× faster |
| empty | 1,024 elements | 146.8 | 86.9 | 1.69× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 3,338.9 | 1,975.3 | 1.69× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,111.0 | 37,333.3 | 1.69× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 27,692.7 | 16,364.6 | 1.69× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 63,180.7 | 37,333.3 | 1.69× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 27,708.4 | 16,364.5 | 1.69× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 1,835.5 | 1,083.3 | 1.69× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 1,829.7 | 1,079.7 | 1.69× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 27,671.9 | 16,317.6 | 1.70× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,895.5 | 5,833.5 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,321.5 | 778.9 | 1.70× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 63,388.7 | 37,347.0 | 1.70× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 540,791.6 | 318,516.6 | 1.70× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 1,564.1 | 921.2 | 1.70× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 27,692.6 | 16,302.1 | 1.70× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 63,375.0 | 37,305.7 | 1.70× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 538,775.0 | 316,633.4 | 1.70× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 416.0 | 1.70× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,342.7 | 1,960.5 | 1.71× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 275,900.0 | 161,775.0 | 1.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 275,925.0 | 161,766.6 | 1.71× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,496.1 | 3,216.4 | 1.71× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,407.2 | 3,157.0 | 1.71× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 749.9 | 437.5 | 1.71× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.1 | 437.5 | 1.71× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 277,408.2 | 161,766.6 | 1.71× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 10,225.6 | 5,956.9 | 1.72× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 277,758.4 | 161,766.6 | 1.72× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,539.0 | 4,388.3 | 1.72× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,363.5 | 4,865.6 | 1.72× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,509.2 | 4,367.3 | 1.72× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.1 | 167.8 | 1.72× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 746,475.0 | 433,350.0 | 1.72× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 1,812.5 | 1,052.1 | 1.72× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 247,591.6 | 143,691.8 | 1.72× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,197.0 | 5,916.6 | 1.72× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,514.7 | 5,516.1 | 1.72× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,819.2 | 7,430.0 | 1.73× faster |
| stack: rank 3, bool, contiguous, axis=1 | 576 × 3 × 5 | 8,810.6 | 5,106.1 | 1.73× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 747,575.0 | 433,166.8 | 1.73× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 290.3 | 168.1 | 1.73× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 10,185.5 | 5,897.7 | 1.73× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 458.0 | 1.73× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 390.5 | 226.0 | 1.73× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 2,473.3 | 1,431.4 | 1.73× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 12,797.5 | 7,399.2 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 512 × 17, float64/float64, strided output | 9,538.0 | 5,514.3 | 1.73× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 512 × 32 | 18,437.5 | 10,652.7 | 1.73× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 279,400.0 | 161,350.0 | 1.73× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 12,197.9 | 7,041.6 | 1.73× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,093.7 | 6,979.1 | 1.73× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,503,841.6 | 867,683.4 | 1.73× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 512 × 32 | 18,465.3 | 10,652.8 | 1.73× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,546.2 | 5,505.7 | 1.73× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 280,025.0 | 161,333.4 | 1.74× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 8,460.8 | 4,871.9 | 1.74× faster |
| empty | 3 elements | 119.4 | 68.7 | 1.74× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 12,229.1 | 7,036.5 | 1.74× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,507,783.4 | 867,450.0 | 1.74× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 10,310.6 | 5,928.0 | 1.74× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 12,140.6 | 6,979.3 | 1.74× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,784.1 | 5,049.3 | 1.74× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 512 × 17 by 17, float64/float64, strided output | 9,579.0 | 5,503.4 | 1.74× faster |
| Arguments: empty dtype | 512 × 3, int64 | 225.0 | 129.2 | 1.74× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,008.3 | 4,019.6 | 1.74× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 35,937 × 3, float64, matrix/matrix | 27,684.6 | 15,873.1 | 1.74× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,017.1 | 4,018.5 | 1.75× faster |
| Array method: flatten | 1,024 elements | 337.8 | 193.3 | 1.75× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 10,321.9 | 5,890.1 | 1.75× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 197,904.8 | 112,911.8 | 1.75× faster |
| Array method: copy | 1,024 elements | 337.4 | 192.3 | 1.75× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 198,090.3 | 112,877.5 | 1.75× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,692.1 | 4,946.1 | 1.76× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 283,550.0 | 161,350.0 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 198,218.3 | 112,699.4 | 1.76× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 198,322.4 | 112,659.6 | 1.76× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 272,883.4 | 154,941.6 | 1.76× faster |
| concatenate | 1,024 elements | 690.5 | 391.2 | 1.76× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 436,775.0 | 247,450.0 | 1.77× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 284,891.8 | 161,325.0 | 1.77× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 293.2 | 166.0 | 1.77× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,006.6 | 569.7 | 1.77× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 295.1 | 166.6 | 1.77× faster |
| frombuffer.writable | 3 elements | 148.1 | 83.4 | 1.78× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 881,933.4 | 494,833.2 | 1.78× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 63,916.7 | 35,805.7 | 1.79× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 63,972.4 | 35,819.3 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,083.0 | 1,166.0 | 1.79× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 64,000.0 | 35,819.7 | 1.79× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 63,986.0 | 35,791.7 | 1.79× faster |
| frombuffer.writable | 1,024 elements | 149.7 | 83.6 | 1.79× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 749.9 | 417.0 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 5,157.2 | 2,861.8 | 1.80× faster |
| sin out **Below 2.0×** | 8 elements | 266.7 | 147.9 | 1.80× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 5,156.4 | 2,860.4 | 1.80× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 12,721.8 | 7,042.6 | 1.81× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,041.7 | 5,000.0 | 1.81× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 1,734.9 | 958.3 | 1.81× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 3,331.5 | 1,839.1 | 1.81× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 9,128.7 | 5,037.9 | 1.81× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 **Below 2.0×** | 576 × 3 | 5,206.1 | 2,870.6 | 1.81× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 **Below 2.0×** | 576 × 3 | 5,211.2 | 2,869.9 | 1.82× faster |
| nvarray | 3 elements | 126.2 | 69.5 | 1.82× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 9,166.6 | 5,045.5 | 1.82× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,351,591.6 | 743,858.2 | 1.82× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 389.8 | 213.6 | 1.82× faster |
| bitwise or | 1,024 elements | 450.2 | 246.6 | 1.83× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 | 5,138.9 | 2,811.4 | 1.83× faster |
| bitwise and | 1,024 elements | 450.6 | 246.5 | 1.83× faster |
| zeros | 3 elements | 126.0 | 68.8 | 1.83× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 | 5,141.8 | 2,804.8 | 1.83× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 25,670.0 | 14,001.5 | 1.83× faster |
| bitwise xor | 1,024 elements | 452.1 | 246.5 | 1.83× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 25,682.5 | 13,999.6 | 1.83× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 391.7 | 213.2 | 1.84× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 542.5 | 295.3 | 1.84× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 5,494.4 | 2,983.5 | 1.84× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,053.7 | 1,114.1 | 1.84× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 3,330.6 | 1,805.4 | 1.84× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,521.7 | 1,366.4 | 1.85× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 2,525.3 | 1,366.3 | 1.85× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 291.5 | 157.5 | 1.85× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.8 | 156.6 | 1.85× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 5,492.5 | 2,965.2 | 1.85× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 385.3 | 207.9 | 1.85× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 41,680.7 | 22,486.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.0 | 584.1 | 1.85× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,583.1 | 5,167.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.1 | 1,166.9 | 1.86× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 387.5 | 208.6 | 1.86× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,625.0 | 22,402.7 | 1.86× faster |
| Output reuse: invert **Below 2.0×** | 512 × 3, int64 | 378.4 | 203.6 | 1.86× faster |
| Arguments: fmax zero out **Below 2.0×** | 512 × 3, float64 | 829.2 | 445.9 | 1.86× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 41,639.0 | 22,361.0 | 1.86× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,306.4 | 1,236.8 | 1.86× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 41,652.7 | 22,333.3 | 1.87× faster |
| arange: bool | 1 elements | 192.7 | 103.2 | 1.87× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 1,719.6 | 920.5 | 1.87× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,016.9 | 4,824.1 | 1.87× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,015.6 | 4,823.2 | 1.87× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 292.7 | 155.7 | 1.88× faster |
| arange: integer step float dtype | 576 elements | 488.0 | 259.4 | 1.88× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 140,775.0 | 74,816.6 | 1.88× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 140,883.4 | 74,850.0 | 1.88× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 2,638.2 | 1,399.1 | 1.89× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 391.9 | 207.6 | 1.89× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 9,789.4 | 5,176.0 | 1.89× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 60,942.5 | 32,124.3 | 1.90× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 389.7 | 204.9 | 1.90× faster |
| arcsinh | 3 elements | 257.6 | 135.2 | 1.91× faster |
| add | 1,024 elements | 458.4 | 240.4 | 1.91× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 827.0 | 433.3 | 1.91× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,895.5 | 5,167.0 | 1.92× faster |
| operator.xor | 1,024 elements | 464.8 | 242.5 | 1.92× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.3 | 242.1 | 1.92× faster |
| divide | 1,024 elements | 483.8 | 252.2 | 1.92× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,655.0 | 1,382.3 | 1.92× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,763.4 | 51,319.0 | 1.92× faster |
| true divide | 1,024 elements | 485.6 | 252.2 | 1.93× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 466.5 | 242.1 | 1.93× faster |
| right shift | 1,024 elements | 492.0 | 255.0 | 1.93× faster |
| arange: bool | 2 elements | 199.8 | 103.3 | 1.93× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 632.8 | 327.1 | 1.93× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,039.8 | 5,189.2 | 1.93× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 574,258.2 | 296,708.4 | 1.94× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 13,808.1 | 7,111.5 | 1.94× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 13,809.2 | 7,111.9 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,145.5 | 1,104.5 | 1.94× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 10,059.8 | 5,178.3 | 1.94× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 402,500.0 | 206,975.0 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 744.1 | 382.2 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.3 | 158.3 | 1.95× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 403,583.4 | 207,008.4 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.4 | 431.6 | 1.95× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,791.7 | 23,458.3 | 1.95× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 602.0 | 308.4 | 1.95× faster |
| size | 1,024 elements | 144.9 | 74.2 | 1.95× faster |
| subtract | 1,024 elements | 457.4 | 234.1 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 1,024 elements, packed float64 | 407.8 | 208.3 | 1.96× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,930.7 | 23,458.3 | 1.96× faster |
| size | 3 elements | 145.0 | 74.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,083.0 | 1.96× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 108,736.3 | 55,305.7 | 1.97× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 108,472.0 | 55,166.7 | 1.97× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 5,486.0 | 2,786.5 | 1.97× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,683.1 | 12,007.5 | 1.97× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,728.5 | 1,383.1 | 1.97× faster |
| left shift | 1,024 elements | 463.1 | 234.7 | 1.97× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 108,500.0 | 54,847.3 | 1.98× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 108,555.3 | 54,861.3 | 1.98× faster |
| Output reuse: fmin **Below 2.0×** | 512 × 3, float64 | 770.2 | 388.0 | 1.98× faster |
| arcsin | 3 elements | 246.1 | 124.0 | 1.99× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 2,631.6 | 1,323.8 | 1.99× faster |
| Output reuse: fmax **Below 2.0×** | 512 × 3, float64 | 771.7 | 387.9 | 1.99× faster |
| Arguments: array dtype | 8 × 3, int64 | 1,553.6 | 779.8 | 1.99× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,497.8 | 2,755.4 | 2.00× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 4,304.4 | 2,155.2 | 2.00× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 9,656.3 | 4,833.4 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 749.9 | 375.0 | 2.00× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 4,314.6 | 2,155.4 | 2.00× faster |
| operator.right shift | 1,024 elements | 506.4 | 253.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,724.6 | 1,361.0 | 2.00× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,739.6 | 4,859.4 | 2.00× faster |
| ndim | 1,024 elements | 122.0 | 60.8 | 2.01× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,458.4 | 27,139.0 | 2.01× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,299.0 | 8,120.6 | 2.01× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,724.6 | 1,357.3 | 2.01× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,725.4 | 1,356.3 | 2.01× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 9,671.9 | 4,812.5 | 2.01× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,724.4 | 1,355.5 | 2.01× faster |
| ndim | 3 elements | 122.0 | 60.6 | 2.01× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,793.8 | 1,388.4 | 2.01× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 732.7 | 363.9 | 2.01× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,787.9 | 4,363.6 | 2.01× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,731.0 | 1,355.8 | 2.01× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,506.6 | 2,733.3 | 2.01× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,708.3 | 27,153.0 | 2.01× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 319.1 | 158.3 | 2.02× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 54,750.0 | 27,125.0 | 2.02× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 9,802.0 | 4,854.1 | 2.02× faster |
| Output reuse: tan | 8 × 3, float64 | 276.6 | 136.8 | 2.02× faster |
| Output reuse: cos | 8 × 3, float64 | 266.5 | 131.8 | 2.02× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,947.0 | 4,420.4 | 2.02× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 2,641.1 | 1,304.1 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 730.5 | 360.0 | 2.03× faster |
| Output reuse: sign | 512 × 3, float64 | 987.6 | 486.1 | 2.03× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 55,041.7 | 27,083.4 | 2.03× faster |
| sqrt out | 8 elements | 245.8 | 120.9 | 2.03× faster |
| integer absolute | 1,024 elements, int64 | 404.5 | 199.0 | 2.03× faster |
| Arguments: empty like shape | 8 × 3, float64 | 267.9 | 131.5 | 2.04× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 313,600.0 | 153,766.6 | 2.04× faster |
| frombuffer | 1,024 elements | 165.9 | 81.4 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,601.1 | 784.8 | 2.04× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 937.5 | 459.0 | 2.04× faster |
| log1p | 3 elements | 247.3 | 120.8 | 2.05× faster |
| Array method: flatten | 3 elements | 172.8 | 84.4 | 2.05× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 130,055.7 | 63,472.0 | 2.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 8,829.5 | 4,306.8 | 2.05× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,572.0 | 9,545.5 | 2.05× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 130,236.3 | 63,514.0 | 2.05× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 314,691.8 | 153,341.8 | 2.05× faster |
| invert | 1,024 elements | 405.7 | 197.6 | 2.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,582.5 | 770.8 | 2.05× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,338.7 | 1,139.0 | 2.05× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,475.0 | 25,067.3 | 2.05× faster |
| operator.left shift | 1,024 elements | 477.9 | 232.7 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 863.3 | 420.2 | 2.05× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,391.9 | 1,162.7 | 2.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 754.9 | 366.9 | 2.06× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 283,858.2 | 137,875.0 | 2.06× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 852.8 | 413.8 | 2.06× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,507.5 | 9,462.1 | 2.06× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 8,988.6 | 4,359.8 | 2.06× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 293.2 | 142.2 | 2.06× faster |
| Array method: copy | 3 elements | 169.4 | 82.1 | 2.06× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 313,383.2 | 151,900.0 | 2.06× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 324.4 | 157.2 | 2.06× faster |
| expm1 | 3 elements | 244.8 | 118.5 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.1 | 431.0 | 2.07× faster |
| reshape | 1,024 elements | 414.4 | 200.4 | 2.07× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 314,583.2 | 152,033.2 | 2.07× faster |
| frombuffer | 3 elements | 167.1 | 80.7 | 2.07× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 320.4 | 154.8 | 2.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 878.5 | 424.0 | 2.07× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 284.8 | 137.2 | 2.08× faster |
| integer negative | 1,024 elements, int64 | 409.4 | 197.1 | 2.08× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 51,686.0 | 24,877.5 | 2.08× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 240.7 | 115.8 | 2.08× faster |
| arctan2 | 3 elements | 269.2 | 129.5 | 2.08× faster |
| square | 1,024 elements | 412.0 | 197.8 | 2.08× faster |
| nanmax | 1,024 elements, finite/NaN | 1,640.5 | 787.6 | 2.08× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,481.6 | 1,191.2 | 2.08× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 106,944.3 | 51,333.3 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 492.7 | 236.4 | 2.08× faster |
| log2 | 3 elements | 244.8 | 117.4 | 2.09× faster |
| nanmin | 1,024 elements, finite/NaN | 1,641.4 | 787.1 | 2.09× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 367.6 | 176.2 | 2.09× faster |
| divmod | 1,024 elements | 5,273.9 | 2,528.1 | 2.09× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 317.6 | 152.1 | 2.09× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 318.2 | 152.2 | 2.09× faster |
| multiply | 1,024 elements | 455.9 | 217.9 | 2.09× faster |
| log | 3 elements | 244.5 | 116.9 | 2.09× faster |
| Output reuse: subtract | 512 × 3, float64 | 553.2 | 264.3 | 2.09× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,840.8 | 879.0 | 2.09× faster |
| arange | 1,024 elements | 426.6 | 203.7 | 2.09× faster |
| log10 | 3 elements | 244.6 | 116.8 | 2.09× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 318.8 | 152.1 | 2.10× faster |
| Arguments: full dtype | 512 × 3, int64 | 820.9 | 391.6 | 2.10× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,843.9 | 879.2 | 2.10× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 106,986.0 | 50,986.0 | 2.10× faster |
| integer add | 1,024 elements, int64 | 451.5 | 215.0 | 2.10× faster |
| Output reuse: multiply | 512 × 3, float64 | 557.7 | 265.1 | 2.10× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 191,866.6 | 91,158.4 | 2.10× faster |
| arctan | 3 elements | 248.6 | 118.1 | 2.10× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,108.0 | 1,476.0 | 2.11× faster |
| exp | 3 elements | 242.7 | 115.0 | 2.11× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,392.9 | 1,133.2 | 2.11× faster |
| integer abs | 1,024 elements, int64 | 404.7 | 191.6 | 2.11× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,950.8 | 6,125.6 | 2.11× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,106.6 | 1,942.0 | 2.11× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 94,014.0 | 44,403.0 | 2.12× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 114,222.4 | 53,930.3 | 2.12× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 93,986.0 | 44,361.0 | 2.12× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 47,180.6 | 22,250.0 | 2.12× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 9,014.4 | 4,250.4 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 553.0 | 260.6 | 2.12× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 193,041.6 | 90,958.4 | 2.12× faster |
| where(condition): 2d | 512 × 2 | 4,441.6 | 2,091.6 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 333.1 | 2.13× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,277.7 | 22,236.0 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 332.9 | 2.13× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 724.0 | 340.2 | 2.13× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 321,070.7 | 150,637.2 | 2.13× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 192,416.6 | 90,275.0 | 2.13× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 9,069.2 | 4,252.3 | 2.13× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 192,450.0 | 90,225.0 | 2.13× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 7,992.4 | 3,746.2 | 2.13× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.1 | 154.2 | 2.13× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 579.1 | 271.3 | 2.13× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 96,763.7 | 45,319.7 | 2.14× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,208.3 | 53,472.3 | 2.14× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,964.7 | 70,672.5 | 2.14× faster |
| integer positive | 1,024 elements, int64 | 406.6 | 190.3 | 2.14× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 3,535.5 | 1,654.2 | 2.14× faster |
| trunc | 1,024 elements | 414.1 | 193.5 | 2.14× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,639.0 | 45,166.7 | 2.14× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,120.0 | 1,924.8 | 2.14× faster |
| Arguments: transpose axes | 8 × 3, float64 | 315.8 | 147.5 | 2.14× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,411.9 | 1,123.8 | 2.15× faster |
| bitwise not | 1,024 elements | 409.3 | 190.4 | 2.15× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 96,777.7 | 45,013.7 | 2.15× faster |
| sinh | 3 elements | 253.5 | 117.9 | 2.15× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,579.8 | 1,663.2 | 2.15× faster |
| bitwise invert | 1,024 elements | 408.3 | 189.7 | 2.15× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 583.0 | 270.7 | 2.15× faster |
| negative | 1,024 elements | 413.0 | 191.7 | 2.15× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 96,708.3 | 44,875.0 | 2.16× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 353.4 | 164.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.0 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 1,333.0 | 2.16× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 150,847.6 | 69,919.9 | 2.16× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 783.2 | 363.0 | 2.16× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,488.4 | 1,152.2 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 512.8 | 237.4 | 2.16× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 50,902.7 | 23,555.7 | 2.16× faster |
| floor | 1,024 elements | 403.8 | 186.7 | 2.16× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,708.3 | 21,583.3 | 2.16× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,469.8 | 7,147.5 | 2.16× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 23,823.6 | 11,006.4 | 2.16× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,666.7 | 21,541.7 | 2.17× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,528.3 | 1,167.1 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 916.8 | 423.2 | 2.17× faster |
| integer subtract | 1,024 elements, int64 | 450.9 | 208.1 | 2.17× faster |
| concatenate | 3 elements | 387.9 | 179.0 | 2.17× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,791.7 | 21,583.3 | 2.17× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 46,833.3 | 21,597.3 | 2.17× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,212.1 | 7,011.4 | 2.17× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 323.1 | 148.8 | 2.17× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,274.3 | 1,046.9 | 2.17× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 15,208.3 | 7,000.0 | 2.17× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 16,678.0 | 7,674.2 | 2.17× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 364.5 | 167.7 | 2.17× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 328.7 | 151.3 | 2.17× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 15,075.7 | 6,935.5 | 2.17× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 191,125.0 | 87,902.7 | 2.17× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 15,075.7 | 6,931.8 | 2.17× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 98,244.6 | 45,171.6 | 2.17× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 16,685.6 | 7,670.5 | 2.18× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,180.5 | 1,921.6 | 2.18× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 380,666.7 | 174,861.0 | 2.18× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 16,674.3 | 7,655.3 | 2.18× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 380,722.0 | 174,791.7 | 2.18× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 50,916.7 | 23,375.0 | 2.18× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,349.0 | 1,078.1 | 2.18× faster |
| integer multiply | 1,024 elements, int64 | 725.7 | 332.8 | 2.18× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 16,697.0 | 7,655.3 | 2.18× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 249,844.0 | 114,520.5 | 2.18× faster |
| Arguments: empty like shape | 512 × 3, float64 | 300.0 | 137.5 | 2.18× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 324.9 | 148.8 | 2.18× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 191,069.3 | 87,472.0 | 2.18× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 689.8 | 315.8 | 2.18× faster |
| empty like | 3 elements | 187.5 | 85.8 | 2.18× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,265.6 | 1,036.5 | 2.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 956.1 | 437.3 | 2.19× faster |
| isnan | 1,024 elements | 387.8 | 177.3 | 2.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 351.1 | 160.4 | 2.19× faster |
| Output reuse: floor divide | 8 × 3, float64 | 479.0 | 218.7 | 2.19× faster |
| ceil | 1,024 elements | 401.2 | 183.1 | 2.19× faster |
| integer operator.power | 3 elements, int64 | 266.6 | 121.7 | 2.19× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,368.0 | 1,079.9 | 2.19× faster |
| Output reuse: sum | 512 × 3, float64 | 4,178.5 | 1,904.8 | 2.19× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 2,373.2 | 1,081.6 | 2.19× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 250,693.4 | 114,194.0 | 2.20× faster |
| Array method: astype | 3 elements | 214.2 | 97.5 | 2.20× faster |
| Array protocol: unpickle | 3 int64 elements | 1,908.4 | 868.5 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,708.0 | 4,416.0 | 2.20× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 775,347.0 | 352,527.6 | 2.20× faster |
| absolute | 1,024 elements | 407.5 | 185.2 | 2.20× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 275.0 | 125.0 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,583.0 | 2,083.0 | 2.20× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 2,277.8 | 1,034.7 | 2.20× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 775,361.3 | 352,180.6 | 2.20× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,408.4 | 1,093.7 | 2.20× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,246.1 | 68,570.2 | 2.21× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 2,921.5 | 1,324.4 | 2.21× faster |
| abs | 1,024 elements | 408.2 | 184.9 | 2.21× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 678.5 | 307.5 | 2.21× faster |
| argmax: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 114,153.0 | 51,708.3 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 793.1 | 359.2 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,097.9 | 950.0 | 2.21× faster |
| Output reuse: sin | 8 × 3, float64 | 266.0 | 120.4 | 2.21× faster |
| isinf | 1,024 elements | 386.7 | 175.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,604.5 | 2,084.0 | 2.21× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 2,492.0 | 1,126.8 | 2.21× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 826,758.4 | 373,683.4 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,770.5 | 4,416.0 | 2.21× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 2,934.0 | 1,326.0 | 2.21× faster |
| rint | 1,024 elements | 412.0 | 186.1 | 2.21× faster |
| where(condition): 1d | 8 elements | 258.4 | 116.7 | 2.21× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 2,108.4 | 952.1 | 2.21× faster |
| argmax: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 114,250.0 | 51,583.3 | 2.21× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 2,373.2 | 1,071.2 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 205.9 | 92.9 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 703.9 | 317.4 | 2.22× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,615.1 | 1,179.1 | 2.22× faster |
| Arguments: unravel index order | 8 coordinates, F order | 642.5 | 289.2 | 2.22× faster |
| Output reuse: degrees | 8 × 3, float64 | 223.1 | 100.4 | 2.22× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 602.5 | 271.2 | 2.22× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 97,944.4 | 44,041.7 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 1,291.0 | 2.23× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 98,194.7 | 44,083.3 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,375.0 | 4,207.9 | 2.23× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,732.8 | 1,673.4 | 2.23× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 97,930.3 | 43,889.0 | 2.23× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 15,639.2 | 7,002.7 | 2.23× faster |
| fmax | 1,024 elements | 513.9 | 230.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,086.1 | 1,380.5 | 2.24× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 5,510.4 | 2,464.2 | 2.24× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 2,314.2 | 1,034.7 | 2.24× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 98,055.3 | 43,833.4 | 2.24× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 512 × 128 | 93,986.0 | 42,014.0 | 2.24× faster |
| Column-major output: add | 16 × 8, float64, transposed | 368.4 | 164.7 | 2.24× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 512 × 64 | 47,222.3 | 21,097.0 | 2.24× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 512 × 128 | 94,125.0 | 42,027.6 | 2.24× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 512 × 64 | 47,250.0 | 21,097.0 | 2.24× faster |
| random.rand | 1,024 elements | 3,772.5 | 1,683.6 | 2.24× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,230.9 | 1,887.8 | 2.24× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,330.8 | 67,510.7 | 2.24× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,202.7 | 1,874.1 | 2.24× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,292.5 | 6,372.5 | 2.24× faster |
| fmin | 1,024 elements | 513.8 | 229.1 | 2.24× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 346.8 | 154.5 | 2.24× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,872.0 | 1,724.8 | 2.24× faster |
| arange: float stop | 576 elements | 489.1 | 217.7 | 2.25× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,182.2 | 67,292.2 | 2.25× faster |
| integer less | 1,024 elements, int64 | 432.5 | 192.4 | 2.25× faster |
| integer operator.add | 1,024 elements, int64 | 465.3 | 207.0 | 2.25× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 2,499.6 | 1,111.8 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,416.5 | 4,187.5 | 2.25× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 1,268.4 | 564.1 | 2.25× faster |
| integer less equal | 1,024 elements, int64 | 432.3 | 192.1 | 2.25× faster |
| arccos | 3 elements | 236.6 | 105.1 | 2.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,993.5 | 885.4 | 2.25× faster |
| integer equal | 1,024 elements, int64 | 433.1 | 192.2 | 2.25× faster |
| integer maximum | 1,024 elements, int64 | 509.9 | 226.3 | 2.25× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.3 | 328.4 | 2.25× faster |
| integer operator.subtract | 1,024 elements, int64 | 461.7 | 204.7 | 2.26× faster |
| integer minimum | 1,024 elements, int64 | 510.4 | 226.3 | 2.26× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 364.7 | 161.6 | 2.26× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 591.8 | 262.0 | 2.26× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,034.8 | 1,786.3 | 2.26× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,659.9 | 67,101.6 | 2.26× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,744.8 | 1,656.3 | 2.26× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,061.6 | 1,796.2 | 2.26× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,459.8 | 4,183.1 | 2.26× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,654.0 | 109,895.4 | 2.26× faster |
| Column-major output: add | 16 × 8, int64, transposed | 365.6 | 161.6 | 2.26× faster |
| Arguments: eye dtype | 512 × 3, int64 | 877.0 | 387.5 | 2.26× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 16,515.2 | 7,291.6 | 2.26× faster |
| integer operator.absolute | 1,024 elements, int64 | 420.2 | 185.4 | 2.27× faster |
| integer floor divide | 1,024 elements, int64 | 1,609.1 | 710.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.1 | 1,250.0 | 2.27× faster |
| integer greater equal | 1,024 elements, int64 | 436.6 | 192.6 | 2.27× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,751.4 | 1,654.7 | 2.27× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 16,526.5 | 7,287.9 | 2.27× faster |
| Arguments: array dtype | 512 × 3, int64 | 80,691.7 | 35,583.4 | 2.27× faster |
| integer operator.negative | 1,024 elements, int64 | 421.1 | 185.5 | 2.27× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 360.0 | 158.4 | 2.27× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,954.0 | 109,496.7 | 2.27× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 368.2 | 161.9 | 2.27× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 342.0 | 150.3 | 2.28× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 360.1 | 158.2 | 2.28× faster |
| sin | 3 elements | 236.6 | 104.0 | 2.28× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 359.5 | 157.9 | 2.28× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,505.2 | 4,614.5 | 2.28× faster |
| integer greater | 1,024 elements, int64 | 437.3 | 192.0 | 2.28× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 769,958.3 | 337,722.4 | 2.28× faster |
| tan | 3 elements | 237.5 | 104.2 | 2.28× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 360.3 | 158.0 | 2.28× faster |
| cos | 3 elements | 237.5 | 104.2 | 2.28× faster |
| operator.floordiv | 1,024 elements | 1,612.3 | 707.0 | 2.28× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 365.1 | 160.1 | 2.28× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 290.3 | 127.3 | 2.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 736.0 | 322.6 | 2.28× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,617.6 | 124,295.5 | 2.28× faster |
| where(condition): 2d | 8 × 2 | 437.5 | 191.7 | 2.28× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,079.3 | 1,786.1 | 2.28× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 283,541.9 | 124,141.7 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 928.9 | 406.6 | 2.28× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 361.6 | 158.1 | 2.29× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 693.0 | 303.1 | 2.29× faster |
| integer not equal | 1,024 elements, int64 | 442.5 | 193.4 | 2.29× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 366.4 | 160.1 | 2.29× faster |
| Arguments: reshape copy | 512 × 3, float64 | 925.0 | 404.2 | 2.29× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,086.2 | 1,784.8 | 2.29× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 359.2 | 156.9 | 2.29× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 380,638.6 | 166,236.3 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 692.7 | 302.4 | 2.29× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 771,166.7 | 336,639.0 | 2.29× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 973,100.0 | 424,591.8 | 2.29× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 380,583.3 | 165,847.4 | 2.29× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 368.0 | 160.2 | 2.30× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,505.3 | 4,573.0 | 2.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 150,981.3 | 65,688.3 | 2.30× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 716.9 | 311.8 | 2.30× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,198.8 | 1,826.0 | 2.30× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 191,152.7 | 83,097.3 | 2.30× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 368.5 | 160.2 | 2.30× faster |
| shape | 3 elements | 136.4 | 59.3 | 2.30× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,956,016.6 | 849,808.2 | 2.30× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 191,097.3 | 83,013.7 | 2.30× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 8,545.5 | 3,712.1 | 2.30× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,116.3 | 1,786.5 | 2.30× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,236.1 | 65,630.9 | 2.30× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 389.7 | 169.1 | 2.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 971.4 | 421.4 | 2.31× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 11,625.0 | 5,041.6 | 2.31× faster |
| shape | 1,024 elements | 136.7 | 59.3 | 2.31× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 680.3 | 294.8 | 2.31× faster |
| logical and | 3 elements | 261.0 | 113.1 | 2.31× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 11,630.1 | 5,036.5 | 2.31× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 11,510.4 | 4,984.4 | 2.31× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,564.4 | 3,708.4 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 682.0 | 295.3 | 2.31× faster |
| unravel index | 3 elements | 477.2 | 206.5 | 2.31× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 551.0 | 238.3 | 2.31× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,083.8 | 40,685.9 | 2.31× faster |
| reshape | 3 elements | 423.5 | 183.1 | 2.31× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,075.2 | 40,674.7 | 2.31× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,132.7 | 104,671.0 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 541.0 | 233.8 | 2.31× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,170.5 | 6,553.0 | 2.32× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,627.2 | 2,862.6 | 2.32× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 231,892.7 | 100,100.3 | 2.32× faster |
| atleast 1d | 3 elements | 164.0 | 70.7 | 2.32× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 232,260.9 | 100,173.3 | 2.32× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 11,500.0 | 4,958.4 | 2.32× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 691.2 | 297.9 | 2.32× faster |
| atleast 1d | 1,024 elements | 163.7 | 70.5 | 2.32× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 371.0 | 159.8 | 2.32× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 369.2 | 159.0 | 2.32× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,983.3 | 40,463.3 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 730.6 | 314.5 | 2.32× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,012.2 | 40,460.9 | 2.32× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 369.3 | 158.9 | 2.32× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 15,287.9 | 6,575.8 | 2.32× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,118.1 | 1,770.8 | 2.33× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 242,589.2 | 104,289.7 | 2.33× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 2,743.3 | 1,179.2 | 2.33× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,026.2 | 2,160.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 15,147.7 | 6,503.8 | 2.33× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,630.1 | 6,710.7 | 2.33× faster |
| Column-major output: less | 16 × 8, float64, transposed | 369.2 | 158.4 | 2.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 244,046.8 | 104,737.7 | 2.33× faster |
| Output reuse: isinf | 512 × 3, float64 | 368.8 | 158.2 | 2.33× faster |
| Output reuse: divmod | 8 × 3, float64 | 771.0 | 330.8 | 2.33× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,693.6 | 2,012.8 | 2.33× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,151.0 | 16,359.4 | 2.33× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,876.4 | 1,660.9 | 2.33× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 8,681.8 | 3,719.7 | 2.33× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,880.8 | 1,662.6 | 2.33× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 15,287.8 | 6,545.5 | 2.34× faster |
| Array method: max | 1,024 elements | 463.5 | 198.4 | 2.34× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,752.1 | 1,605.9 | 2.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 370.0 | 158.3 | 2.34× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 38,119.7 | 16,302.0 | 2.34× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,689.2 | 2,005.2 | 2.34× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 6,278.8 | 2,684.0 | 2.34× faster |
| integer operator.positive | 1,024 elements, int64 | 418.7 | 178.9 | 2.34× faster |
| Output reuse: signbit | 512 × 3, float64 | 326.4 | 139.5 | 2.34× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 597.3 | 255.2 | 2.34× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 244,948.1 | 104,637.4 | 2.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 106,416.7 | 45,458.3 | 2.34× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 333.1 | 142.3 | 2.34× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 391.8 | 167.3 | 2.34× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 11,629.6 | 4,962.5 | 2.34× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 244,731.5 | 104,410.7 | 2.34× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 106,236.3 | 45,319.3 | 2.34× faster |
| operator.divmod | 1,024 elements | 2,237.9 | 954.6 | 2.34× faster |
| integer operator.less equal | 1,024 elements, int64 | 446.3 | 190.3 | 2.35× faster |
| Array method: min | 1,024 elements | 463.9 | 197.8 | 2.35× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 244,571.2 | 104,252.3 | 2.35× faster |
| Output reuse: radians | 8 × 3, float64 | 223.6 | 95.3 | 2.35× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 6,522.9 | 2,779.0 | 2.35× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 618.2 | 263.3 | 2.35× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 618.7 | 263.4 | 2.35× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,678.6 | 219,877.6 | 2.35× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 6,533.3 | 2,779.6 | 2.35× faster |
| isfinite | 1,024 elements | 376.4 | 160.1 | 2.35× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 516,994.1 | 219,856.8 | 2.35× faster |
| integer operator.equal | 1,024 elements, int64 | 447.8 | 190.4 | 2.35× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 245,086.4 | 104,209.2 | 2.35× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 398.5 | 169.4 | 2.35× faster |
| fmin.different | 1,024 elements | 493.6 | 209.7 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 735.4 | 312.3 | 2.35× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 6,612.6 | 2,808.5 | 2.35× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 11,634.2 | 4,938.5 | 2.36× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 10,703.1 | 4,541.6 | 2.36× faster |
| integer operator.less | 1,024 elements, int64 | 448.4 | 190.3 | 2.36× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 5,028.6 | 2,132.4 | 2.36× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 245,161.9 | 103,946.7 | 2.36× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 106,430.7 | 45,125.0 | 2.36× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 11,656.1 | 4,941.7 | 2.36× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 106,416.6 | 45,111.0 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 737.3 | 312.5 | 2.36× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 371.9 | 157.6 | 2.36× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 11,591.8 | 4,912.3 | 2.36× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 10,718.8 | 4,541.6 | 2.36× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 11,637.8 | 4,929.1 | 2.36× faster |
| isnan | 3 elements | 241.5 | 102.2 | 2.36× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 11,597.2 | 4,906.5 | 2.36× faster |
| isfinite | 3 elements | 240.3 | 101.7 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 716.5 | 303.1 | 2.36× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 6,555.8 | 2,772.1 | 2.36× faster |
| Column-major output: square | 16 × 8, float64, transposed | 339.2 | 143.3 | 2.37× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 11,617.7 | 4,909.3 | 2.37× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 517,407.0 | 218,564.7 | 2.37× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,316.5 | 1,399.8 | 2.37× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,315.6 | 1,398.7 | 2.37× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 11,617.1 | 4,899.5 | 2.37× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,572.9 | 1,927.1 | 2.37× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.9 | 190.9 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 733.4 | 308.9 | 2.37× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 11,581.5 | 4,877.2 | 2.37× faster |
| Arguments: bincount weights | 8 elements | 339.2 | 142.8 | 2.37× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,998.1 | 2,102.0 | 2.38× faster |
| Column-major output: less | 128 × 256, float64, transposed | 11,664.0 | 4,900.9 | 2.38× faster |
| integer operator.greater | 1,024 elements, int64 | 452.8 | 190.3 | 2.38× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,998.6 | 2,100.0 | 2.38× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 4,348.3 | 1,826.6 | 2.38× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 4,675.4 | 1,963.5 | 2.38× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 11,613.2 | 4,877.0 | 2.38× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,474.4 | 619.1 | 2.38× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 11,637.5 | 4,885.6 | 2.38× faster |
| signbit | 3 elements | 237.3 | 99.6 | 2.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 634.1 | 266.1 | 2.38× faster |
| isinf | 3 elements | 240.6 | 100.9 | 2.38× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 16,231.0 | 6,806.8 | 2.38× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 16,291.7 | 6,829.5 | 2.39× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 16,265.2 | 6,818.2 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 779.1 | 326.5 | 2.39× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,175.8 | 911.1 | 2.39× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 339.9 | 142.3 | 2.39× faster |
| copysign | 3 elements | 265.5 | 111.1 | 2.39× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 964.3 | 403.5 | 2.39× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 16,200.7 | 6,776.5 | 2.39× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 488.1 | 204.2 | 2.39× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,428.0 | 3,106.1 | 2.39× faster |
| fromiter | 3 elements | 358.7 | 150.0 | 2.39× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 6,628.3 | 2,771.2 | 2.39× faster |
| Arguments: interp period | 512 elements | 9,404.2 | 3,931.2 | 2.39× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 633.5 | 264.5 | 2.40× faster |
| integer divmod | 1,024 elements, int64 | 2,240.6 | 935.3 | 2.40× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 516,563.0 | 215,505.9 | 2.40× faster |
| count nonzero | 16,384 values, packed bool | 763.3 | 318.3 | 2.40× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 4,585.0 | 1,909.7 | 2.40× faster |
| array | 3 elements | 223.3 | 93.0 | 2.40× faster |
| squared length | 16,384 values, packed bool | 762.7 | 317.4 | 2.40× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,446.9 | 3,098.5 | 2.40× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 151,385.0 | 62,985.0 | 2.40× faster |
| interp.periodic | 1,024 elements | 22,220.1 | 9,240.8 | 2.40× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 725.3 | 301.4 | 2.41× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 12,506.4 | 5,194.8 | 2.41× faster |
| power | 3 elements | 274.1 | 113.8 | 2.41× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 854.5 | 354.5 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 781.4 | 324.2 | 2.41× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 151,635.2 | 62,904.6 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 505.8 | 209.8 | 2.41× faster |
| pow | 3 elements | 274.2 | 113.7 | 2.41× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.1 | 190.4 | 2.41× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,000.0 | 414.5 | 2.41× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 781.7 | 323.9 | 2.41× faster |
| Arguments: fromiter count | 8 Python integers | 428.1 | 177.3 | 2.41× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 7,318.2 | 3,030.3 | 2.42× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,099.0 | 2,111.1 | 2.42× faster |
| integer operator.invert | 1,024 elements, int64 | 426.2 | 176.3 | 2.42× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,945.2 | 804.3 | 2.42× faster |
| copy | 1,024 elements | 448.9 | 185.5 | 2.42× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,696.5 | 1,940.8 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 624.7 | 258.1 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 575.5 | 237.6 | 2.42× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 338.6 | 139.8 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 498.0 | 205.4 | 2.42× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 7,310.6 | 3,015.2 | 2.42× faster |
| normalize | 1,024 elements | 1,459.7 | 601.9 | 2.43× faster |
| isclose | 128 × 128, strided float64, broadcast column | 52,035.4 | 21,451.3 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.8 | 237.6 | 2.43× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,880.7 | 1,598.3 | 2.43× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 341.7 | 140.6 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 601.9 | 247.7 | 2.43× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,345.5 | 1,788.2 | 2.43× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,349.0 | 1,788.2 | 2.43× faster |
| Output reuse: remainder | 8 × 3, float64 | 479.5 | 197.0 | 2.43× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,609.8 | 1,893.0 | 2.44× faster |
| arange: descending float | 576 elements | 533.5 | 219.1 | 2.44× faster |
| arange: fractional step | 576 elements | 534.2 | 219.3 | 2.44× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,735.4 | 1,532.6 | 2.44× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,298.6 | 1,762.6 | 2.44× faster |
| degrees | 3 elements | 229.0 | 93.8 | 2.44× faster |
| integer floor divide | 3 elements, int64 | 258.1 | 105.7 | 2.44× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 721.5 | 295.4 | 2.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 328.7 | 134.6 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 398.0 | 162.9 | 2.44× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 305,688.1 | 125,098.5 | 2.44× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 305,679.4 | 125,062.3 | 2.44× faster |
| integer remainder | 3 elements, int64 | 258.2 | 105.5 | 2.45× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 33,844.4 | 13,829.8 | 2.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 3,722.9 | 1,521.1 | 2.45× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,729.3 | 1,523.6 | 2.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,724.5 | 1,520.2 | 2.45× faster |
| integer mod | 3 elements, int64 | 258.3 | 105.4 | 2.45× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,333.0 | 4,625.1 | 2.45× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 1,359.1 | 554.5 | 2.45× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 22,140.0 | 9,027.1 | 2.45× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 364,057.1 | 148,369.1 | 2.45× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 732.6 | 298.5 | 2.45× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,351.9 | 550.6 | 2.46× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 307,275.8 | 125,059.4 | 2.46× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,604.7 | 95,474.2 | 2.46× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 307,422.9 | 125,070.8 | 2.46× faster |
| rad2deg | 3 elements | 230.7 | 93.8 | 2.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,374.9 | 4,625.1 | 2.46× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 698.6 | 284.1 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 733.6 | 298.2 | 2.46× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 690.1 | 280.4 | 2.46× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 6,801.7 | 2,763.3 | 2.46× faster |
| hypot | 3 elements | 258.8 | 105.1 | 2.46× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 405.5 | 164.7 | 2.46× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 16,073.6 | 6,526.0 | 2.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 790.0 | 320.6 | 2.46× faster |
| deg2rad | 3 elements | 229.2 | 93.0 | 2.46× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 398,124.2 | 161,541.9 | 2.46× faster |
| signbit | 1,024 elements | 371.9 | 150.8 | 2.47× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,667.8 | 95,173.8 | 2.47× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,111.1 | 1,666.7 | 2.47× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,606.8 | 1,866.9 | 2.47× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,159.7 | 2,090.3 | 2.47× faster |
| empty like | 1,024 elements | 214.4 | 86.8 | 2.47× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 672.2 | 272.0 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 680.8 | 275.4 | 2.47× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 6,828.7 | 2,762.1 | 2.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.4 | 271.5 | 2.47× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 363,031.1 | 146,767.7 | 2.47× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 16,142.2 | 6,522.7 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 732.4 | 295.9 | 2.48× faster |
| Array protocol: pickle | 3 int64 elements | 2,775.4 | 1,120.6 | 2.48× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 6,825.0 | 2,755.4 | 2.48× faster |
| radians | 3 elements | 230.5 | 93.0 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 361.3 | 145.8 | 2.48× faster |
| operator.divmod | 3 elements | 611.0 | 246.4 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 591.6 | 238.6 | 2.48× faster |
| arange: integer step float dtype | 10,000 elements | 3,546.0 | 1,429.2 | 2.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,374.9 | 4,583.5 | 2.48× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64, strided output | 365,592.3 | 147,312.4 | 2.48× faster |
| allclose | 128 × 128, strided float64, broadcast column | 53,573.7 | 21,567.4 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 361.7 | 145.5 | 2.49× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64, strided output | 363,470.3 | 146,170.1 | 2.49× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 6,001.0 | 2,412.1 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 674.5 | 271.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 358.2 | 143.9 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 675.3 | 271.2 | 2.49× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,800.0 | 722.5 | 2.49× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,123.3 | 1,654.5 | 2.49× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 2,655.0 | 1,064.3 | 2.49× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,726.1 | 6,704.2 | 2.49× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 437.5 | 2.50× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,437.5 | 4,583.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 614.6 | 246.3 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 704.6 | 282.2 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 535.7 | 214.6 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,046.5 | 1,220.1 | 2.50× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,804.2 | 722.5 | 2.50× faster |
| Arguments: tobytes order | 8 × 3, float64 | 249.5 | 99.9 | 2.50× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 6,023.3 | 2,409.0 | 2.50× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 15,357.4 | 6,138.6 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 795.1 | 317.7 | 2.50× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 4,412.9 | 1,763.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 794.4 | 317.2 | 2.50× faster |
| square | 3 elements | 242.1 | 96.7 | 2.50× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 6,910.4 | 2,755.8 | 2.51× faster |
| round.decimals | 1,024 elements | 1,979.8 | 789.3 | 2.51× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 2,666.7 | 1,062.1 | 2.51× faster |
| transpose | 1 × 3 | 246.1 | 98.0 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 524.5 | 208.8 | 2.51× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,823.2 | 725.3 | 2.51× faster |
| transpose | 16 × 64 | 246.1 | 97.9 | 2.51× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 4,615.9 | 1,835.9 | 2.51× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,612.9 | 1,833.6 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 582.2 | 231.3 | 2.52× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,106.0 | 836.4 | 2.52× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 537.8 | 213.5 | 2.52× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 1,462.7 | 579.7 | 2.52× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 597.5 | 236.2 | 2.53× faster |
| count nonzero | 3 elements | 167.9 | 66.4 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 709.8 | 280.3 | 2.53× faster |
| Arguments: full like dtype | 512 × 3, int64 | 970.8 | 383.3 | 2.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 9,914.4 | 3,913.4 | 2.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,666.5 | 4,604.5 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 521.7 | 205.8 | 2.53× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 522.5 | 205.8 | 2.54× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 747.2 | 294.3 | 2.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 4,625.1 | 2.54× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 396.6 | 156.0 | 2.54× faster |
| copysign | 1,024 elements | 710.0 | 279.2 | 2.54× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.7 | 228.5 | 2.55× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,832.0 | 719.4 | 2.55× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 15,628.1 | 6,135.3 | 2.55× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 27,625.0 | 10,833.4 | 2.55× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 106,902.7 | 41,902.7 | 2.55× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 27,645.9 | 10,828.1 | 2.55× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 259.1 | 101.5 | 2.55× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 678.7 | 265.8 | 2.55× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,479.2 | 579.1 | 2.55× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 106,972.3 | 41,875.0 | 2.55× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 17,034.0 | 6,668.0 | 2.55× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,107.1 | 824.8 | 2.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,001.8 | 783.2 | 2.56× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,835.8 | 717.9 | 2.56× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 27,708.4 | 10,828.1 | 2.56× faster |
| minimum | 3 elements | 261.3 | 102.1 | 2.56× faster |
| squared distance | 1,024 elements | 977.0 | 381.7 | 2.56× faster |
| unravel index | 1,024 elements | 1,878.0 | 733.4 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 684.6 | 267.3 | 2.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 225,581.2 | 88,056.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 638.1 | 249.0 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 680.2 | 265.3 | 2.56× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 593.7 | 231.4 | 2.57× faster |
| around.decimals | 1,024 elements | 2,006.1 | 781.7 | 2.57× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 304,833.5 | 118,753.6 | 2.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 598.3 | 233.1 | 2.57× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 17,113.6 | 6,665.7 | 2.57× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 583.5 | 227.2 | 2.57× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 226,003.4 | 87,964.6 | 2.57× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,557.8 | 2,941.6 | 2.57× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 8,060.2 | 3,134.6 | 2.57× faster |
| maximum | 3 elements | 261.2 | 101.5 | 2.57× faster |
| integer divmod | 3 elements, int64 | 607.7 | 236.2 | 2.57× faster |
| 2D vector component-wise division | pre-existing rows | 265.9 | 103.3 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 676.4 | 262.5 | 2.58× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,256.2 | 487.5 | 2.58× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,708.0 | 4,541.5 | 2.58× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 8,079.0 | 3,133.5 | 2.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,042.0 | 792.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 695.0 | 269.5 | 2.58× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,832.0 | 710.3 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 703.8 | 272.8 | 2.58× faster |
| squared length | 128 values, packed bool | 154.6 | 59.9 | 2.58× faster |
| integer abs | 3 elements, int64 | 232.3 | 90.0 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 579.8 | 224.6 | 2.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,042.0 | 791.0 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 589.5 | 228.4 | 2.58× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,436.7 | 1,330.7 | 2.58× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 10,187.6 | 3,944.7 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 677.7 | 262.4 | 2.58× faster |
| arange: fractional step | 10,000 elements | 3,597.6 | 1,391.7 | 2.59× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 595.1 | 230.1 | 2.59× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 694.7 | 268.6 | 2.59× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 584.8 | 226.1 | 2.59× faster |
| arange: descending float | 10,000 elements | 3,600.4 | 1,391.4 | 2.59× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 227,950.6 | 88,073.1 | 2.59× faster |
| isscalar | 3 elements | 469.4 | 181.3 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,957.9 | 3,458.5 | 2.59× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 97,296,798.7 | 37,560,388.8 | 2.59× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 304,711.4 | 117,612.0 | 2.59× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,362.5 | 5,929.2 | 2.59× faster |
| bitwise not | 3 elements | 235.9 | 90.9 | 2.59× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 1,800.0 | 693.8 | 2.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,094.2 | 1,192.2 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 599.6 | 231.0 | 2.60× faster |
| rint | 3 elements | 238.5 | 91.9 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,979.5 | 3,458.0 | 2.60× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,509.9 | 87,975.8 | 2.60× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 18,277.7 | 7,035.8 | 2.60× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,420.8 | 5,935.4 | 2.60× faster |
| integer absolute | 3 elements, int64 | 233.2 | 89.8 | 2.60× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,797.7 | 88,041.9 | 2.60× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 304,631.0 | 117,220.9 | 2.60× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,884.8 | 1,109.9 | 2.60× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 228,704.9 | 87,962.0 | 2.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 696.6 | 267.9 | 2.60× faster |
| invert | 3 elements | 236.0 | 90.7 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.3 | 221.4 | 2.60× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,604.2 | 5,991.7 | 2.60× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 783.3 | 300.7 | 2.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,832.9 | 4,541.9 | 2.61× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 577.6 | 221.7 | 2.61× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,478.2 | 87,970.0 | 2.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 229,660.6 | 87,947.1 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 579.1 | 221.6 | 2.61× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 305,360.3 | 116,765.5 | 2.62× faster |
| bitwise invert | 3 elements | 236.8 | 90.5 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 587.1 | 224.3 | 2.62× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 1,815.4 | 693.3 | 2.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,102.7 | 801.1 | 2.62× faster |
| linalg.norm | 1,024 elements | 814.4 | 310.1 | 2.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 227.4 | 86.6 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 698.2 | 265.8 | 2.63× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 584.1 | 222.3 | 2.63× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,391,158.4 | 529,475.0 | 2.63× faster |
| sign | 1,024 elements | 979.5 | 372.7 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 579.4 | 220.4 | 2.63× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 666,788.3 | 253,591.9 | 2.63× faster |
| Output reuse: sqrt | 8 × 3, float64 | 203.0 | 77.2 | 2.63× faster |
| sign | 3 elements | 236.7 | 90.0 | 2.63× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.7 | 218.7 | 2.63× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.5 | 219.4 | 2.63× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,390,941.8 | 528,333.2 | 2.63× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 685.7 | 260.4 | 2.63× faster |
| bincount | 3 elements | 243.3 | 92.4 | 2.63× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 686.7 | 260.7 | 2.63× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 579.8 | 220.1 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 580.0 | 220.0 | 2.64× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 280,782.7 | 106,486.1 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 579.4 | 219.7 | 2.64× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 585.4 | 222.0 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 916.0 | 2.64× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 280,849.2 | 106,456.1 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 742.3 | 281.2 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.7 | 218.1 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 582.4 | 220.5 | 2.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,583.0 | 3,250.0 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,105.3 | 1,175.3 | 2.64× faster |
| vstack | 1,024 elements | 1,499.8 | 567.5 | 2.64× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 5,227.1 | 1,976.2 | 2.64× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 586.9 | 221.8 | 2.65× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 27,204,590.3 | 10,282,611.2 | 2.65× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 706.1 | 266.6 | 2.65× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,193,308.4 | 828,133.2 | 2.65× faster |
| Arguments: reshape copy | 8 × 3, float64 | 678.9 | 256.2 | 2.65× faster |
| isscalar | 1,024 elements | 471.4 | 177.9 | 2.65× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,625.0 | 990.5 | 2.65× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,196,291.8 | 828,191.8 | 2.65× faster |
| integer operator.power | 1,024 elements, int64 | 1,826.7 | 688.1 | 2.65× faster |
| result type | 3 elements | 134.2 | 50.6 | 2.66× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 255.2 | 96.0 | 2.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,072.8 | 1,156.1 | 2.66× faster |
| result type | 1,024 elements | 134.4 | 50.5 | 2.66× faster |
| integer negative | 3 elements, int64 | 235.1 | 88.3 | 2.66× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 1,849.6 | 694.6 | 2.66× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 283,781.1 | 106,535.4 | 2.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 10,087.7 | 3,786.8 | 2.66× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 713.6 | 267.7 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 745.9 | 279.8 | 2.67× faster |
| in-place power | 1,024 elements | 667.1 | 249.9 | 2.67× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,550.8 | 1,329.9 | 2.67× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 4,437.5 | 1,661.5 | 2.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 352.3 | 131.9 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 722.0 | 270.2 | 2.67× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 284,586.5 | 106,489.5 | 2.67× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 5,166.7 | 1,932.3 | 2.67× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 812.6 | 303.9 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 594.7 | 222.3 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 705.4 | 263.7 | 2.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,375.0 | 3,875.5 | 2.68× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 387.5 | 2.68× faster |
| searchsorted | 1,024 elements | 8,128.5 | 3,034.7 | 2.68× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 256.8 | 95.8 | 2.68× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 724.9 | 270.5 | 2.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 10,155.4 | 3,786.5 | 2.68× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 4,475.7 | 1,668.4 | 2.68× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,669.3 | 621.8 | 2.68× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 636.9 | 237.0 | 2.69× faster |
| atleast 2d | 1,024 elements | 322.1 | 119.8 | 2.69× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 16,431.3 | 6,110.9 | 2.69× faster |
| arange | 3 elements | 258.3 | 96.0 | 2.69× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 631.5 | 234.5 | 2.69× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 659.5 | 244.9 | 2.69× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 19,524.5 | 7,247.3 | 2.69× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 5,681.2 | 2,108.3 | 2.69× faster |
| sqrt | 3 elements | 227.6 | 84.4 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 630.9 | 234.1 | 2.70× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.1 | 232.6 | 2.70× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 6,454.2 | 2,393.1 | 2.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 627.0 | 232.4 | 2.70× faster |
| atleast 2d | 3 elements | 322.7 | 119.6 | 2.70× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,630.8 | 974.4 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,625.8 | 601.9 | 2.70× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 5,199.7 | 1,923.6 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 746.4 | 276.0 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,625.0 | 3,187.5 | 2.71× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 247.0 | 91.2 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 714.2 | 263.8 | 2.71× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 627.4 | 231.6 | 2.71× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 631.5 | 233.1 | 2.71× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,117.4 | 34,690.8 | 2.71× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,195.8 | 34,697.5 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 633.5 | 233.2 | 2.72× faster |
| column stack | 3 elements | 1,087.3 | 400.3 | 2.72× faster |
| 3D vector absolute value | pre-existing rows | 235.9 | 86.9 | 2.72× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 7,738.6 | 2,848.5 | 2.72× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 1,885.0 | 693.7 | 2.72× faster |
| Output reuse: square | 8 × 3, float64 | 208.6 | 76.8 | 2.72× faster |
| fabs | 3 elements | 244.1 | 89.8 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,099.1 | 1,139.5 | 2.72× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 635.4 | 233.4 | 2.72× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,070.4 | 1,127.7 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 594.9 | 218.4 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,839.5 | 675.1 | 2.73× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 585.3 | 214.5 | 2.73× faster |
| ix | 1,024 elements | 1,286.4 | 471.3 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,839.1 | 673.4 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,021.0 | 3,667.1 | 2.73× faster |
| trunc | 3 elements | 243.8 | 89.2 | 2.73× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 637.4 | 232.9 | 2.74× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 599.0 | 218.7 | 2.74× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.2 | 210.3 | 2.74× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 36,921.9 | 13,457.7 | 2.74× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 724.8 | 264.2 | 2.74× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 7,795.5 | 2,840.9 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,292.0 | 3,750.0 | 2.74× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 12,134.2 | 4,420.4 | 2.75× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 12,141.1 | 4,421.2 | 2.75× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,010.3 | 3,280.9 | 2.75× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 36,957.1 | 13,451.2 | 2.75× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 638.7 | 232.4 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,458.0 | 4,896.0 | 2.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 638.0 | 232.1 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 600.3 | 218.3 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 605.5 | 220.1 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,791.0 | 3,916.9 | 2.75× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,852.7 | 8,287.9 | 2.76× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,055.5 | 3,283.0 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 637.0 | 230.8 | 2.76× faster |
| integer maximum | 3 elements, int64 | 258.9 | 93.8 | 2.76× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 22,855.0 | 8,278.3 | 2.76× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.3 | 668.7 | 2.76× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 608.7 | 220.2 | 2.76× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 8,000.0 | 2,894.0 | 2.76× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 609.2 | 220.4 | 2.76× faster |
| Output reuse: mean | 512 × 3, float64 | 5,272.9 | 1,906.4 | 2.77× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,009.3 | 726.4 | 2.77× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 639.0 | 230.8 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,621.3 | 584.8 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,458.5 | 4,854.5 | 2.77× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,038.4 | 1,095.4 | 2.77× faster |
| Output reuse: floor | 8 × 3, float64 | 209.0 | 75.3 | 2.77× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 2,612.6 | 941.5 | 2.77× faster |
| integer operator.remainder | 3 elements, int64 | 266.9 | 96.2 | 2.78× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 8,944.8 | 3,220.9 | 2.78× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,812.9 | 652.8 | 2.78× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 2,598.7 | 935.7 | 2.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 885.4 | 318.7 | 2.78× faster |
| absolute | 3 elements | 236.8 | 85.2 | 2.78× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,685.7 | 966.4 | 2.78× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 397.2 | 142.9 | 2.78× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,693.0 | 967.8 | 2.78× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 562.2 | 201.7 | 2.79× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 206.4 | 2.79× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,039.4 | 731.4 | 2.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 533.3 | 191.3 | 2.79× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 209.0 | 2.79× faster |
| abs | 3 elements | 237.7 | 85.2 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 584.6 | 209.5 | 2.79× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,558.3 | 558.3 | 2.79× faster |
| diag | 32 elements | 910.4 | 325.9 | 2.79× faster |
| diagonal | 1 × 3 | 400.0 | 143.1 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,042.0 | 4,666.0 | 2.80× faster |
| integer minimum | 3 elements, int64 | 260.5 | 93.2 | 2.80× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,916.6 | 1,400.7 | 2.80× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,811.4 | 647.7 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,062.5 | 4,667.0 | 2.80× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 8,015.2 | 2,863.6 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,956.5 | 698.9 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 643.6 | 229.8 | 2.80× faster |
| Arguments: eye dtype | 8 × 3, int64 | 700.4 | 249.9 | 2.80× faster |
| diagonal | 32 × 32 | 401.8 | 143.3 | 2.80× faster |
| fmax | 3 elements | 274.0 | 97.7 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 584.3 | 208.3 | 2.80× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 464,025.0 | 165,391.6 | 2.81× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 585.4 | 208.7 | 2.81× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 463,625.0 | 165,191.6 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.5 | 207.8 | 2.81× faster |
| nonzero | 3 elements | 343.5 | 122.3 | 2.81× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,496.7 | 887.5 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 238.4 | 84.7 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,495.6 | 887.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,500.2 | 888.0 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 583.8 | 207.4 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,497.4 | 886.7 | 2.82× faster |
| negative | 3 elements | 235.4 | 83.6 | 2.82× faster |
| integer power | 1,024 elements, int64 | 1,817.4 | 645.1 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,498.9 | 886.7 | 2.82× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,138.6 | 404.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 812.5 | 2.82× faster |
| integer pow | 1,024 elements, int64 | 1,816.7 | 644.0 | 2.82× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,043.1 | 81,064.7 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 585.4 | 207.2 | 2.83× faster |
| Arguments: astype dtype | 8 × 3, float64 | 239.6 | 84.8 | 2.83× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 3,744.0 | 1,324.2 | 2.83× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 593.8 | 209.9 | 2.83× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 3,731.7 | 1,319.0 | 2.83× faster |
| Output reuse: rint | 8 × 3, float64 | 203.1 | 71.8 | 2.83× faster |
| Output reuse: ceil | 8 × 3, float64 | 209.1 | 73.9 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 710.4 | 251.0 | 2.83× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 229,149.4 | 80,940.3 | 2.83× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,052.6 | 3,550.2 | 2.83× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 613.9 | 216.8 | 2.83× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,054.9 | 3,549.2 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 712.2 | 251.0 | 2.84× faster |
| operator.floordiv | 3 elements | 271.2 | 95.6 | 2.84× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 754.2 | 265.5 | 2.84× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 669.7 | 235.6 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 711.3 | 250.0 | 2.85× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 429.0 | 150.7 | 2.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,734.7 | 960.3 | 2.85× faster |
| Output reuse: negative | 8 × 3, float64 | 208.1 | 73.0 | 2.85× faster |
| Output reuse: abs | 8 × 3, float64 | 207.2 | 72.6 | 2.85× faster |
| ix | 3 elements | 1,286.8 | 450.7 | 2.85× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 875.9 | 306.5 | 2.86× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 706.9 | 247.2 | 2.86× faster |
| 3D vector component-wise division | pre-existing rows | 267.3 | 93.4 | 2.86× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,774.1 | 969.3 | 2.86× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 632.8 | 221.0 | 2.86× faster |
| fmin | 3 elements | 274.2 | 95.7 | 2.86× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 706.9 | 246.7 | 2.86× faster |
| variable-count repeat | 8 elements, int64, reversed | 834.0 | 291.0 | 2.87× faster |
| column stack | 1,024 elements | 1,878.9 | 655.2 | 2.87× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 5,138.2 | 1,791.7 | 2.87× faster |
| Output reuse: right shift | 512 × 3, int64 | 595.4 | 207.6 | 2.87× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 234.9 | 81.9 | 2.87× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,917.0 | 2.87× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 594.9 | 207.3 | 2.87× faster |
| Array method: astype | 1,024 elements | 650.5 | 226.4 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,966.5 | 684.2 | 2.87× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,594.2 | 6,814.4 | 2.88× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,603.7 | 6,815.0 | 2.88× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,796.8 | 972.2 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 714.2 | 248.2 | 2.88× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.0 | 236.7 | 2.88× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 631.8 | 219.6 | 2.88× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 736.8 | 256.0 | 2.88× faster |
| squeeze | 1 × 3 | 199.1 | 69.2 | 2.88× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 595.7 | 206.8 | 2.88× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 5,106.0 | 1,771.2 | 2.88× faster |
| Output reuse: left shift | 512 × 3, int64 | 599.0 | 207.7 | 2.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,736.5 | 948.9 | 2.88× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 10,711.0 | 3,712.5 | 2.89× faster |
| Array method: sum | 1,024 elements | 568.2 | 196.9 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,291.5 | 792.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,291.5 | 792.0 | 2.89× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,034.0 | 357.3 | 2.89× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 5,182.8 | 1,790.2 | 2.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 717.4 | 247.7 | 2.90× faster |
| round.decimals | 3 elements | 1,457.3 | 503.0 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 739.3 | 254.6 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 692.4 | 238.3 | 2.91× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,042.2 | 358.1 | 2.91× faster |
| positive | 3 elements | 234.0 | 80.4 | 2.91× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 693.5 | 238.0 | 2.91× faster |
| logical not | 3 elements | 236.1 | 81.0 | 2.91× faster |
| flip | 1,024 elements | 282.7 | 97.0 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 683.3 | 234.0 | 2.92× faster |
| flip | 3 elements | 282.5 | 96.7 | 2.92× faster |
| bool | scalar 1,024 | 166.1 | 56.8 | 2.93× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 761.2 | 260.1 | 2.93× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 3,891.2 | 1,329.1 | 2.93× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,463.3 | 1,182.3 | 2.93× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,532.7 | 2,909.7 | 2.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,306.6 | 786.5 | 2.93× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,499.9 | 1,875.0 | 2.93× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,610.3 | 2,933.7 | 2.93× faster |
| bool | scalar 3 | 165.8 | 56.5 | 2.94× faster |
| Output reuse: positive | 8 × 3, float64 | 214.4 | 72.9 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,603.4 | 885.4 | 2.94× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 8,584.1 | 2,919.4 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 722.7 | 245.8 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,604.2 | 885.4 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,603.5 | 884.3 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,607.4 | 884.9 | 2.95× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 1,784.4 | 605.3 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,606.4 | 884.1 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.0 | 791.0 | 2.95× faster |
| random.uniform | 1,024 elements | 5,102.7 | 1,729.6 | 2.95× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 2,119.1 | 718.0 | 2.95× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 364,725.0 | 123,566.8 | 2.95× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 5,013.8 | 1,695.6 | 2.96× faster |
| integer positive | 3 elements, int64 | 236.9 | 80.1 | 2.96× faster |
| Output reuse: clip | 512 × 3, float64 | 2,170.3 | 733.4 | 2.96× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,053.1 | 2,721.5 | 2.96× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,018.1 | 681.8 | 2.96× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 937.5 | 316.6 | 2.96× faster |
| logical and: int64 / float scalar first | 576 elements | 1,025.6 | 346.0 | 2.96× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 1,795.3 | 605.3 | 2.97× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,009.9 | 1,687.8 | 2.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,292.0 | 772.1 | 2.97× faster |
| around.decimals | 3 elements | 1,425.5 | 480.1 | 2.97× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 681.6 | 229.5 | 2.97× faster |
| logical and: int64 / float scalar | 576 elements | 1,025.3 | 345.1 | 2.97× faster |
| floor | 3 elements | 232.7 | 78.3 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,354.0 | 792.0 | 2.97× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,916.9 | 3,000.0 | 2.97× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 16,797.9 | 5,644.0 | 2.98× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 684.1 | 229.8 | 2.98× faster |
| matmul | 1,024 elements | 659.5 | 221.5 | 2.98× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 685.1 | 229.8 | 2.98× faster |
| logical xor | 3 elements | 258.2 | 86.5 | 2.98× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,958.0 | 3,000.0 | 2.99× faster |
| Output reuse: maximum | 512 × 3, float64 | 923.6 | 309.3 | 2.99× faster |
| Output reuse: minimum | 512 × 3, float64 | 924.7 | 309.6 | 2.99× faster |
| dot | 1,024 elements | 505.6 | 169.1 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 693.0 | 231.8 | 2.99× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 618.2 | 206.7 | 2.99× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 690.1 | 230.6 | 2.99× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 16,878.1 | 5,640.6 | 2.99× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,842.6 | 948.9 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.1 | 231.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.1 | 750.1 | 3.00× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,625.0 | 2,875.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.1 | 750.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 749.9 | 249.9 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.1 | 249.9 | 3.00× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,396,250.0 | 465,175.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 685.4 | 228.2 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,396,850.0 | 464,916.6 | 3.00× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 2,666.7 | 887.4 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,190.3 | 728.8 | 3.01× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,246,533.2 | 414,800.0 | 3.01× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 291.0 | 3.01× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 4,985.6 | 1,657.4 | 3.01× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 2,689.3 | 894.0 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 695.8 | 231.3 | 3.01× faster |
| Output reuse: vecdot | 8 × 3, float64 | 542.5 | 180.3 | 3.01× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 2,668.9 | 886.7 | 3.01× faster |
| broadcast arrays | 1,024 elements | 747.7 | 248.3 | 3.01× faster |
| add | 3 elements | 261.1 | 86.7 | 3.01× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,248,800.0 | 414,416.6 | 3.01× faster |
| true divide | 3 elements | 253.2 | 83.9 | 3.02× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 2,691.5 | 891.8 | 3.02× faster |
| broadcast arrays | 3 elements | 750.6 | 248.6 | 3.02× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,811,575.0 | 930,683.2 | 3.02× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,812,933.4 | 930,991.6 | 3.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,333.0 | 3,750.0 | 3.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,333.5 | 3,750.0 | 3.02× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 8,544.1 | 2,826.6 | 3.02× faster |
| determinant | 32 × 32 | 4,840.6 | 1,601.3 | 3.02× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 695.5 | 230.0 | 3.02× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 694.0 | 229.5 | 3.02× faster |
| divide | 3 elements | 252.6 | 83.4 | 3.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,354.5 | 3,750.0 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,500.0 | 4,458.0 | 3.03× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 632.3 | 208.5 | 3.03× faster |
| integer operator.negative | 3 elements, int64 | 245.9 | 81.0 | 3.03× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 14,836.7 | 4,888.0 | 3.04× faster |
| integer operator.absolute | 3 elements, int64 | 244.1 | 80.4 | 3.04× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,362.8 | 1,107.7 | 3.04× faster |
| linalg.det | 32 × 32 | 4,867.5 | 1,601.5 | 3.04× faster |
| logical or | 3 elements | 261.3 | 85.9 | 3.04× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 4,335.9 | 1,424.9 | 3.04× faster |
| Output reuse: sign | 8 × 3, float64 | 217.9 | 71.6 | 3.05× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,960.9 | 643.7 | 3.05× faster |
| fliplr | 1,024 elements | 243.4 | 79.9 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,416.0 | 792.0 | 3.05× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,583.0 | 2,812.5 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 792.0 | 3.05× faster |
| arange: float dtype | 576 elements | 478.7 | 156.8 | 3.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,416.0 | 791.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,458.0 | 1,458.0 | 3.06× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,019.9 | 1,641.7 | 3.06× faster |
| Output reuse: logical not | 8 × 3, float64 | 215.5 | 70.4 | 3.06× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 464.8 | 151.7 | 3.06× faster |
| multiply | 3 elements | 260.4 | 84.9 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,541.5 | 4,416.9 | 3.07× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 316.6 | 3.07× faster |
| subtract | 3 elements | 259.4 | 84.6 | 3.07× faster |
| fliplr | 3 elements | 244.4 | 79.7 | 3.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,437.5 | 3,729.5 | 3.07× faster |
| ceil | 3 elements | 233.7 | 76.2 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,805.2 | 914.1 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,805.7 | 914.1 | 3.07× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 615.6 | 200.5 | 3.07× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 738.5 | 240.4 | 3.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,125.0 | 4,270.5 | 3.07× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 467.3 | 152.0 | 3.07× faster |
| integer operator.invert | 3 elements, int64 | 248.5 | 80.8 | 3.07× faster |
| Arguments: searchsorted right | 512 elements | 666.7 | 216.7 | 3.08× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 512 × 128 | 42,791.7 | 13,875.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,459.0 | 3.08× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 229.5 | 3.08× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,785.8 | 578.8 | 3.09× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,114.5 | 684.8 | 3.09× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,967.1 | 3,227.5 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,211.6 | 716.1 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,210.6 | 715.8 | 3.09× faster |
| Arguments: randint dtype | 512 Boolean elements | 2,870.8 | 929.1 | 3.09× faster |
| array | 1,024 elements | 20,068.1 | 6,487.8 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,042.0 | 4,208.1 | 3.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 723.0 | 233.1 | 3.10× faster |
| in-place bitwise and | 1,024 elements | 645.5 | 208.0 | 3.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.0 | 792.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,208.0 | 4,250.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,208.0 | 4,250.0 | 3.11× faster |
| Arguments: ones dtype | 512 × 3, int64 | 829.2 | 266.6 | 3.11× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 746.7 | 239.9 | 3.11× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 47,064.0 | 15,102.9 | 3.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,750.0 | 3,770.5 | 3.12× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 47,059.4 | 15,097.9 | 3.12× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 3,293.1 | 1,055.8 | 3.12× faster |
| Output reuse: invert | 8 × 3, int64 | 204.6 | 65.5 | 3.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 725.9 | 232.4 | 3.12× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 22,191.1 | 7,104.6 | 3.12× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 728.5 | 232.7 | 3.13× faster |
| diff | 1,024 elements | 1,352.8 | 432.1 | 3.13× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,777.5 | 567.4 | 3.13× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,770.5 | 3,750.0 | 3.14× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,063.1 | 2,249.6 | 3.14× faster |
| Arguments: full like shape | 512 × 3, float64 | 981.3 | 312.5 | 3.14× faster |
| Output reuse: fabs | 8 × 3, float64 | 226.6 | 72.1 | 3.14× faster |
| floor divide | 3 elements | 268.7 | 85.5 | 3.14× faster |
| diag | 3 elements | 661.7 | 210.2 | 3.15× faster |
| integer pow | 3 elements, int64 | 258.0 | 82.0 | 3.15× faster |
| integer add | 3 elements, int64 | 258.3 | 81.9 | 3.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,708.5 | 3,708.1 | 3.16× faster |
| Output reuse: amax | 512 × 3, float64 | 6,574.0 | 2,081.9 | 3.16× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,922.5 | 1,875.0 | 3.16× faster |
| integer power | 3 elements, int64 | 258.0 | 81.5 | 3.16× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,792.1 | 4,041.9 | 3.16× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 512 × 128 | 42,819.3 | 13,514.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,531.6 | 798.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,531.3 | 797.9 | 3.17× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,770.5 | 3,708.1 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,833.0 | 4,041.5 | 3.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,827.1 | 575.0 | 3.18× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,805.6 | 6,861.0 | 3.18× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 7,379.1 | 2,320.9 | 3.18× faster |
| distance | 1,024 elements | 1,298.5 | 408.0 | 3.18× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,775.3 | 557.8 | 3.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,534.7 | 795.7 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 7,433.4 | 2,331.3 | 3.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,318.0 | 726.6 | 3.19× faster |
| in-place left shift | 1,024 elements | 666.9 | 209.0 | 3.19× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,784.4 | 558.5 | 3.19× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,272.6 | 1,336.8 | 3.20× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.8 | 295.9 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 330.1 | 103.2 | 3.20× faster |
| logical and | 1,024 elements | 1,062.5 | 332.1 | 3.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,466.7 | 1,083.3 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 735.0 | 229.7 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 10,866.4 | 3,392.5 | 3.20× faster |
| frombuffer.offset | 3 elements | 332.1 | 103.6 | 3.20× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,478.2 | 1,397.0 | 3.21× faster |
| 2D vector unary plus | pre-existing rows | 244.5 | 76.3 | 3.21× faster |
| random.rand | 3 elements | 358.3 | 111.8 | 3.21× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 512 × 64 | 21,819.7 | 6,805.3 | 3.21× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 172,866.6 | 53,900.0 | 3.21× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,274.3 | 1,331.6 | 3.21× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,281.3 | 1,333.3 | 3.21× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,712.5 | 533.3 | 3.21× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 2,970.1 | 924.6 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,556.0 | 795.6 | 3.21× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,283.0 | 1,331.6 | 3.22× faster |
| inner | 1,024 elements | 619.1 | 192.4 | 3.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,219.4 | 33,568.1 | 3.22× faster |
| 3D vector unary plus | pre-existing rows | 245.5 | 76.1 | 3.22× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,195.6 | 33,544.7 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 917.0 | 3.23× faster |
| hypot | 1,024 elements | 2,275.8 | 705.1 | 3.23× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 10,926.6 | 3,384.1 | 3.23× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 283,800.0 | 87,866.6 | 3.23× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,826.4 | 565.4 | 3.23× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,818.8 | 562.5 | 3.23× faster |
| integer operator.positive | 3 elements, int64 | 246.9 | 76.4 | 3.23× faster |
| integer less | 3 elements, int64 | 258.5 | 79.9 | 3.23× faster |
| eye | 32 × 32 | 1,000.0 | 309.2 | 3.23× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,725.0 | 533.3 | 3.23× faster |
| bitwise or | 3 elements | 256.2 | 79.2 | 3.24× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,237.7 | 1,927.6 | 3.24× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,829.2 | 564.8 | 3.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,385.6 | 427.8 | 3.24× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,566.4 | 792.1 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 108,170.1 | 33,380.8 | 3.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,685.2 | 828.1 | 3.24× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 108,119.8 | 33,338.1 | 3.24× faster |
| sort | 3 elements, non-monotonic | 538.3 | 165.9 | 3.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,684.4 | 827.1 | 3.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 388.8 | 119.8 | 3.25× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,820.4 | 868.7 | 3.25× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,683.3 | 826.5 | 3.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,685.1 | 826.8 | 3.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.0 | 826.8 | 3.25× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 21,341.3 | 6,564.3 | 3.25× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,867.1 | 7,640.2 | 3.25× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 21,392.2 | 6,568.2 | 3.26× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 24,886.9 | 7,641.0 | 3.26× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 6,516.7 | 2,000.0 | 3.26× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 613.3 | 188.2 | 3.26× faster |
| integer less equal | 3 elements, int64 | 259.5 | 79.6 | 3.26× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 307,233.2 | 94,183.4 | 3.26× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,033.3 | 316.7 | 3.26× faster |
| bitwise xor | 3 elements | 257.6 | 78.9 | 3.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,683.4 | 821.1 | 3.27× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 865,333.4 | 264,783.2 | 3.27× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,375.0 | 3,479.2 | 3.27× faster |
| copy | 3 elements | 284.2 | 86.9 | 3.27× faster |
| integer not equal | 3 elements, int64 | 258.7 | 79.1 | 3.27× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 307,316.8 | 93,891.6 | 3.27× faster |
| integer equal | 3 elements, int64 | 258.6 | 79.0 | 3.27× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 389.2 | 118.8 | 3.28× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,734,300.0 | 529,475.0 | 3.28× faster |
| Output reuse: fmax | 8 × 3, float64 | 360.2 | 109.9 | 3.28× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 867,741.8 | 264,675.0 | 3.28× faster |
| hstack | 1,024 elements | 1,145.8 | 349.3 | 3.28× faster |
| cumprod | 1,024 elements | 4,402.3 | 1,341.7 | 3.28× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,736,316.6 | 528,791.6 | 3.28× faster |
| integer greater equal | 3 elements, int64 | 259.3 | 79.0 | 3.28× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,250.0 | 1,293.4 | 3.29× faster |
| stack | 1,024 elements | 1,565.1 | 475.8 | 3.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,718.7 | 826.5 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,716.8 | 825.8 | 3.29× faster |
| bitwise and | 3 elements | 257.9 | 78.4 | 3.29× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,936.5 | 1,802.6 | 3.29× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,230.9 | 1,284.7 | 3.29× faster |
| integer greater | 3 elements, int64 | 259.3 | 78.6 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,020.5 | 916.0 | 3.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 384.6 | 116.5 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,166.6 | 959.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,166.0 | 958.5 | 3.30× faster |
| less | 3 elements | 265.5 | 80.3 | 3.31× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.6 | 300.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,053.3 | 4,249.0 | 3.31× faster |
| squared length | 1,024 elements | 525.4 | 158.8 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.5 | 916.5 | 3.32× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 606.6 | 182.7 | 3.32× faster |
| greater equal | 3 elements | 263.6 | 79.4 | 3.32× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,831.8 | 1,755.1 | 3.32× faster |
| equal | 3 elements | 264.7 | 79.7 | 3.32× faster |
| 3D vector negation | pre-existing rows | 247.0 | 74.3 | 3.32× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 4,137.2 | 1,244.8 | 3.32× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 4,138.9 | 1,244.8 | 3.32× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,553.2 | 81,057.9 | 3.33× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,101.4 | 331.1 | 3.33× faster |
| 2D vector negation | pre-existing rows | 247.1 | 74.3 | 3.33× faster |
| not equal | 3 elements | 264.6 | 79.5 | 3.33× faster |
| integer multiply | 3 elements, int64 | 258.7 | 77.7 | 3.33× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 269,624.1 | 80,948.6 | 3.33× faster |
| Output reuse: round | 512 × 3, float64 | 753.9 | 226.2 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,125.3 | 937.7 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,083.0 | 624.9 | 3.33× faster |
| count nonzero | 1,024 elements | 514.3 | 154.3 | 3.33× faster |
| greater | 3 elements | 263.7 | 79.1 | 3.33× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,123.2 | 936.7 | 3.33× faster |
| fmin.different | 3 elements | 256.2 | 76.8 | 3.34× faster |
| less equal | 3 elements | 266.0 | 79.5 | 3.35× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 34,111.5 | 10,190.9 | 3.35× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,245.4 | 968.8 | 3.35× faster |
| positive | 1,024 elements | 633.4 | 189.1 | 3.35× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 595.7 | 177.7 | 3.35× faster |
| integer subtract | 3 elements, int64 | 257.0 | 76.5 | 3.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,389.2 | 412.9 | 3.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 5,884.4 | 1,748.5 | 3.37× faster |
| Array method: max | 3 elements | 370.1 | 109.9 | 3.37× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,291.6 | 92,108.4 | 3.37× faster |
| right shift | 3 elements | 257.8 | 76.5 | 3.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 362,520.9 | 107,535.4 | 3.37× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,833.0 | 2,620.1 | 3.37× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,404.7 | 1,602.5 | 3.37× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,486.5 | 1,329.9 | 3.37× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,778.6 | 527.2 | 3.37× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 362,594.3 | 107,426.7 | 3.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,950.8 | 577.5 | 3.38× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 57,525.0 | 17,016.6 | 3.38× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,848.1 | 1,728.9 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,862.6 | 2,619.8 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 700.0 | 206.9 | 3.38× faster |
| Output reuse: fmin | 8 × 3, float64 | 359.1 | 106.0 | 3.39× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 971.6 | 286.6 | 3.39× faster |
| Output reuse: divide | 8 × 3, float64 | 347.6 | 102.5 | 3.39× faster |
| Arguments: full dtype | 8 × 3, int64 | 602.1 | 177.4 | 3.39× faster |
| mod | 3 elements | 269.9 | 79.5 | 3.39× faster |
| vstack | 3 elements | 1,183.1 | 348.3 | 3.40× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,894.5 | 2,618.0 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,893.7 | 2,617.0 | 3.40× faster |
| remainder | 3 elements | 270.9 | 79.6 | 3.40× faster |
| Output reuse: logical not | 512 × 3, float64 | 748.4 | 219.8 | 3.41× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 310,333.4 | 90,941.8 | 3.41× faster |
| rollaxis | 16 × 64 | 395.7 | 115.9 | 3.41× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,535.8 | 8,646.7 | 3.42× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,554.8 | 8,648.3 | 3.42× faster |
| vecdot | 1,024 elements | 626.1 | 183.1 | 3.42× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 581.1 | 169.9 | 3.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 5,910.4 | 1,727.7 | 3.42× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,455.9 | 425.4 | 3.42× faster |
| Array method: min | 3 elements | 370.5 | 108.2 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 292.0 | 3.43× faster |
| 3D vector subtraction | pre-existing rows | 271.9 | 79.4 | 3.43× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,280.3 | 1,833.4 | 3.43× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,154.8 | 2,088.0 | 3.43× faster |
| left shift | 3 elements | 258.4 | 75.4 | 3.43× faster |
| 2D vector subtraction | pre-existing rows | 271.0 | 79.1 | 3.43× faster |
| Output reuse: isinf | 8 × 3, float64 | 210.9 | 61.5 | 3.43× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 1,250.1 | 3.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,145.5 | 916.0 | 3.43× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 290.9 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,020.5 | 1,750.0 | 3.44× faster |
| Output reuse: signbit | 8 × 3, float64 | 204.3 | 59.4 | 3.44× faster |
| Output reuse: positive | 512 × 3, float64 | 746.6 | 217.0 | 3.44× faster |
| flatnonzero | 3 elements | 593.4 | 172.4 | 3.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,167.0 | 1,791.5 | 3.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 210.9 | 61.3 | 3.44× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 7,437.5 | 2,158.4 | 3.45× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,125.0 | 1,485.0 | 3.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,158.4 | 625.0 | 3.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,216.7 | 641.7 | 3.45× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 1,591.1 | 460.3 | 3.46× faster |
| Array method: prod | 3 elements | 450.4 | 130.2 | 3.46× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,270.5 | 3,833.4 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,062.6 | 1,750.1 | 3.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,964.8 | 566.4 | 3.47× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 1,782.2 | 513.7 | 3.47× faster |
| eye | 2 × 2 | 689.7 | 198.8 | 3.47× faster |
| rollaxis | 1 × 3 | 400.2 | 115.3 | 3.47× faster |
| not equal | 1,024 elements | 673.1 | 193.7 | 3.47× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,771.0 | 2,811.2 | 3.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 211.5 | 60.8 | 3.48× faster |
| 3D vector component-wise multiplication | pre-existing rows | 277.3 | 79.8 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,084.0 | 1,750.0 | 3.48× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 575.5 | 165.4 | 3.48× faster |
| operator.matmul | 1,024 elements | 669.3 | 192.2 | 3.48× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.1 | 78.9 | 3.49× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 729.0 | 209.0 | 3.49× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,534.3 | 39,128.1 | 3.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,697.6 | 2,490.3 | 3.49× faster |
| logical not | 1,024 elements | 640.8 | 183.4 | 3.49× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 20,208.2 | 5,783.4 | 3.49× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,250.0 | 3,792.0 | 3.49× faster |
| full | 1,024 elements | 652.3 | 186.7 | 3.49× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,208.0 | 917.0 | 3.50× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 11,347.3 | 3,243.0 | 3.50× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,574.0 | 735.5 | 3.50× faster |
| 3D vector addition | pre-existing rows | 276.2 | 78.9 | 3.50× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 136,474.7 | 38,988.4 | 3.50× faster |
| greater equal | 1,024 elements | 674.6 | 192.7 | 3.50× faster |
| intp | scalar 3 | 192.6 | 55.0 | 3.50× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,901.0 | 7,963.5 | 3.50× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,636.9 | 1,037.7 | 3.50× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 16,454.6 | 4,693.2 | 3.51× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,573.0 | 1,018.6 | 3.51× faster |
| less | 1,024 elements | 674.8 | 192.4 | 3.51× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,199.4 | 911.8 | 3.51× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,578.1 | 449.6 | 3.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,201.0 | 911.9 | 3.51× faster |
| greater | 1,024 elements | 675.3 | 192.4 | 3.51× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,483.1 | 707.0 | 3.51× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 27,989.6 | 7,968.8 | 3.51× faster |
| less equal | 1,024 elements | 675.5 | 192.3 | 3.51× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,819.6 | 517.5 | 3.52× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 27,890.6 | 7,932.2 | 3.52× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 16,443.2 | 4,674.3 | 3.52× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,839.2 | 522.5 | 3.52× faster |
| clip | 16 × 16, int64, broadcast array bounds | 1,770.6 | 502.9 | 3.52× faster |
| equal | 1,024 elements | 676.2 | 192.0 | 3.52× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,390.4 | 1,530.6 | 3.52× faster |
| 2D vector addition | pre-existing rows | 275.3 | 78.1 | 3.53× faster |
| integer operator.less equal | 3 elements, int64 | 273.2 | 77.5 | 3.53× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 28,046.9 | 7,953.1 | 3.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,937.5 | 833.0 | 3.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,707.0 | 483.7 | 3.53× faster |
| integer operator.less | 3 elements, int64 | 274.3 | 77.7 | 3.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,812.5 | 3,625.1 | 3.53× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 7,653.5 | 2,164.8 | 3.54× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 592.8 | 167.6 | 3.54× faster |
| Array method: prod | 1,024 elements | 1,761.0 | 498.0 | 3.54× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,296.9 | 932.3 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,625.0 | 3.54× faster |
| integer operator.equal | 3 elements, int64 | 273.0 | 77.1 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,125.0 | 1,729.5 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,687.5 | 1,604.5 | 3.54× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,835.0 | 517.1 | 3.55× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,831.2 | 515.8 | 3.55× faster |
| integer operator.greater equal | 3 elements, int64 | 273.9 | 77.1 | 3.55× faster |
| integer operator.not equal | 3 elements, int64 | 274.3 | 77.2 | 3.56× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 582.4 | 163.7 | 3.56× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,571.2 | 441.0 | 3.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,854.0 | 3,604.5 | 3.57× faster |
| Arguments: astype dtype | 512 × 3, float64 | 891.7 | 250.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.5 | 584.1 | 3.57× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 3,007.5 | 842.7 | 3.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,395.5 | 1,792.0 | 3.57× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,842.1 | 515.8 | 3.57× faster |
| Output reuse: subtract | 8 × 3, float64 | 355.4 | 99.5 | 3.57× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,053.0 | 26,303.9 | 3.58× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 4,352.5 | 1,217.0 | 3.58× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,894.8 | 26,252.9 | 3.58× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,670.3 | 746.3 | 3.58× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,952.3 | 26,253.9 | 3.58× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,676.2 | 747.8 | 3.58× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,784.0 | 498.3 | 3.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,958.8 | 826.5 | 3.58× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,913.5 | 26,229.9 | 3.58× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,010.0 | 26,255.3 | 3.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.8 | 606.3 | 3.58× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,845.8 | 515.4 | 3.58× faster |
| integer operator.greater | 3 elements, int64 | 274.9 | 76.8 | 3.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,499.0 | 697.8 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,791.0 | 500.0 | 3.58× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,417.0 | 1,791.0 | 3.58× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,019.5 | 26,231.3 | 3.58× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 1,777.9 | 495.9 | 3.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,972.8 | 549.6 | 3.59× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 6,272.7 | 1,746.2 | 3.59× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,122.9 | 312.5 | 3.59× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,166.7 | 602.5 | 3.60× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 4,375.0 | 1,215.3 | 3.60× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 4,371.5 | 1,213.5 | 3.60× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,708.5 | 1,583.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 594.2 | 164.7 | 3.61× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,589.4 | 717.4 | 3.61× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 4,375.0 | 1,211.8 | 3.61× faster |
| Output reuse: multiply | 8 × 3, float64 | 359.3 | 99.5 | 3.61× faster |
| Array protocol: iter | 3 int64 elements | 427.8 | 118.3 | 3.62× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,091.4 | 1,131.1 | 3.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,588.1 | 715.5 | 3.62× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 541.0 | 3.62× faster |
| Arguments: index tuple | 512 × 3, float64 | 950.0 | 262.5 | 3.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,168.3 | 598.5 | 3.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,667.0 | 1,562.5 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,820.9 | 6,560.5 | 3.63× faster |
| arange: float stop | 10,000 elements | 3,550.8 | 977.4 | 3.63× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 61,800.0 | 17,008.4 | 3.63× faster |
| intp | scalar 1,024 | 201.5 | 55.4 | 3.64× faster |
| where | 1,024 elements | 1,046.8 | 287.9 | 3.64× faster |
| trace | 32 × 32 | 694.7 | 191.0 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,866.6 | 6,552.1 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,005.5 | 824.5 | 3.65× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,770.5 | 1,583.0 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,771.0 | 1,583.0 | 3.65× faster |
| int64 | scalar 3 | 202.9 | 55.6 | 3.65× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,847.4 | 1,327.7 | 3.65× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 542.0 | 3.65× faster |
| diff | 3 elements | 1,169.1 | 320.1 | 3.65× faster |
| Output reuse: add | 8 × 3, float64 | 353.4 | 96.8 | 3.65× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 585.0 | 160.2 | 3.65× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,396.0 | 1,750.0 | 3.65× faster |
| operator.right shift | 3 elements | 273.0 | 74.7 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,791.0 | 1,583.5 | 3.66× faster |
| int64 | scalar 1,024 | 202.7 | 55.4 | 3.66× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 3,864.4 | 1,056.0 | 3.66× faster |
| operator.xor | 3 elements | 274.2 | 74.9 | 3.66× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 1,553.3 | 424.2 | 3.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| full like | 1,024 elements | 766.0 | 209.0 | 3.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,163.4 | 589.7 | 3.67× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,657.6 | 996.7 | 3.67× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,166.3 | 590.0 | 3.67× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.5 | 74.5 | 3.67× faster |
| Arguments: index tuple | 8 × 3, float64 | 938.1 | 255.3 | 3.67× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,218.3 | 4,410.8 | 3.68× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 3,878.3 | 1,054.6 | 3.68× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 792.0 | 3.68× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 791.0 | 3.69× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,564.9 | 2,323.2 | 3.69× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,254.6 | 4,407.9 | 3.69× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 814.6 | 220.8 | 3.69× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,458.0 | 1,750.0 | 3.69× faster |
| integer operator.add | 3 elements, int64 | 273.5 | 74.0 | 3.69× faster |
| logical xor | 1,024 elements | 976.6 | 264.4 | 3.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,372.3 | 1,183.5 | 3.69× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.8 | 74.1 | 3.69× faster |
| operator.left shift | 3 elements | 273.8 | 74.0 | 3.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,594.1 | 2,323.6 | 3.70× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,798.1 | 3,459.4 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,708.0 | 1,541.9 | 3.70× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,547.9 | 417.9 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,416.0 | 1,458.0 | 3.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.5 | 582.9 | 3.72× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 583.0 | 3.72× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 1,551.7 | 417.1 | 3.72× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 21,591.6 | 5,800.0 | 3.72× faster |
| integer operator.subtract | 3 elements, int64 | 271.2 | 72.8 | 3.72× faster |
| integer operator.multiply | 3 elements, int64 | 274.5 | 73.7 | 3.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,178.1 | 584.5 | 3.73× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 1,546.9 | 415.0 | 3.73× faster |
| array equiv | 3 elements | 937.8 | 251.5 | 3.73× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,554.6 | 416.2 | 3.73× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 792.0 | 3.73× faster |
| count nonzero | 128 values, packed bool | 154.7 | 41.4 | 3.74× faster |
| Output reuse: trunc | 8 × 3, float64 | 209.3 | 55.9 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,458.0 | 1,458.0 | 3.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,477.1 | 6,537.6 | 3.74× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 27,942.6 | 7,458.3 | 3.75× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,706.4 | 722.2 | 3.75× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 27,927.1 | 7,448.0 | 3.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,703.9 | 720.4 | 3.75× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,252.1 | 333.4 | 3.76× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 1,559.0 | 414.9 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,605.8 | 693.0 | 3.76× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,531.3 | 6,514.5 | 3.77× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,864.3 | 1,557.0 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,417.0 | 1,437.5 | 3.77× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,125.0 | 1,625.0 | 3.77× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 562.5 | 3.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,578.6 | 946.9 | 3.78× faster |
| identity | 32 × 32 | 1,233.9 | 325.7 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.1 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,466.7 | 1,441.7 | 3.79× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 1,000.0 | 3.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,356.8 | 884.8 | 3.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,470.9 | 1,441.7 | 3.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,214.6 | 583.3 | 3.80× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,360.7 | 885.1 | 3.80× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 2,213.4 | 582.9 | 3.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,364.6 | 884.8 | 3.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,762.4 | 726.4 | 3.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,357.4 | 882.8 | 3.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,708.0 | 1,500.0 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,708.0 | 1,500.0 | 3.81× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 14,975.3 | 3,934.2 | 3.81× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 983.4 | 258.3 | 3.81× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 684.6 | 179.7 | 3.81× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 653.2 | 171.4 | 3.81× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,363.8 | 882.5 | 3.81× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 337,059.0 | 88,410.0 | 3.81× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 561,446.5 | 147,245.4 | 3.81× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 336,694.6 | 88,301.5 | 3.81× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 799.1 | 209.5 | 3.81× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 591,033.2 | 154,933.4 | 3.81× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,074.5 | 7,353.9 | 3.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 479.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,416.9 | 1,417.0 | 3.82× faster |
| Arguments: take clip | 8 × 3, float64 | 707.7 | 185.1 | 3.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,093.8 | 6,558.3 | 3.83× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 446.1 | 116.6 | 3.83× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 2,642.5 | 690.1 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 500.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,042.0 | 792.0 | 3.84× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 2,654.2 | 690.8 | 3.84× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,083.0 | 1,583.0 | 3.84× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 542.0 | 3.84× faster |
| Array method: any | 3 elements | 740.5 | 192.6 | 3.84× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,290.4 | 335.6 | 3.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,344.6 | 869.5 | 3.85× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.7 | 871.4 | 3.85× faster |
| Arguments: identity dtype | 8 × 8, int64 | 995.2 | 258.5 | 3.85× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,348.3 | 869.5 | 3.85× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,388.9 | 360.4 | 3.85× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,166.9 | 3.86× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 207,883.4 | 53,891.8 | 3.86× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 662.6 | 171.7 | 3.86× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 207,891.6 | 53,841.6 | 3.86× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,281.3 | 6,543.8 | 3.86× faster |
| array equiv | 1,024 elements | 1,400.4 | 362.2 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,125.0 | 1,583.0 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,583.0 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,062.5 | 791.0 | 3.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,351.1 | 864.9 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,397.9 | 6,554.1 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,651.2 | 2,489.9 | 3.88× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,654.3 | 2,490.6 | 3.88× faster |
| Output reuse: minimum | 8 × 3, float64 | 362.3 | 93.4 | 3.88× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,297.5 | 334.6 | 3.88× faster |
| Output reuse: copysign | 8 × 3, float64 | 352.4 | 90.7 | 3.88× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,678.9 | 946.9 | 3.88× faster |
| logical or | 1,024 elements | 1,063.0 | 273.6 | 3.89× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,806.2 | 464.5 | 3.89× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,887.7 | 742.5 | 3.89× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 746.6 | 191.9 | 3.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,083.6 | 792.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 791.5 | 3.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,363.8 | 863.4 | 3.90× faster |
| Array method: all | 1,024 elements | 1,053.5 | 270.4 | 3.90× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 750.2 | 192.3 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,791.0 | 459.0 | 3.90× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,846.5 | 729.2 | 3.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,417.0 | 875.0 | 3.91× faster |
| isclose | 128 × 128, strided int64, broadcast column | 54,196.7 | 13,876.0 | 3.91× faster |
| arange: float dtype | 10,000 elements | 3,551.6 | 909.2 | 3.91× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,791.5 | 458.4 | 3.91× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 1,545.4 | 395.4 | 3.91× faster |
| array equal | 3 elements | 801.9 | 204.9 | 3.91× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,723.0 | 1,206.2 | 3.92× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 1,542.1 | 393.8 | 3.92× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,558.3 | 6,520.8 | 3.92× faster |
| Output reuse: maximum | 8 × 3, float64 | 363.0 | 92.6 | 3.92× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 579.1 | 147.6 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,125.0 | 541.0 | 3.93× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 248,287.4 | 63,038.1 | 3.94× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 3,296.9 | 836.8 | 3.94× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 28,078.1 | 7,125.0 | 3.94× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,643.8 | 670.8 | 3.94× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 28,088.5 | 7,125.0 | 3.94× faster |
| ones | 1,024 elements | 709.8 | 179.9 | 3.95× faster |
| integer divide | 3 elements, int64 | 533.5 | 135.2 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,121.3 | 2,817.5 | 3.95× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 1,536.3 | 389.2 | 3.95× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 27,937.5 | 7,073.0 | 3.95× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 27,968.8 | 7,078.1 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,458.5 | 875.1 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.5 | 875.0 | 3.95× faster |
| integer true divide | 3 elements, int64 | 535.1 | 135.3 | 3.95× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 456.4 | 115.2 | 3.96× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 1,540.0 | 388.3 | 3.97× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,049.8 | 769.0 | 3.97× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 249,039.8 | 62,733.3 | 3.97× faster |
| trace | 1 × 3 | 687.8 | 173.2 | 3.97× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,479.5 | 875.0 | 3.98× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 508.1 | 127.6 | 3.98× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 250,740.8 | 62,991.6 | 3.98× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,655.8 | 1,169.5 | 3.98× faster |
| Arguments: index range | 512 × 3, float64 | 16,820.8 | 4,225.0 | 3.98× faster |
| interp.unordered | 3 elements | 524.8 | 131.8 | 3.98× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,312.5 | 1,333.0 | 3.99× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 12,057.8 | 3,024.2 | 3.99× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.5 | 168.3 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 588.5 | 147.5 | 3.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,093.9 | 1,025.2 | 3.99× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,651.3 | 413.5 | 3.99× faster |
| ravel multi index | 3 elements | 615.4 | 154.0 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,095.9 | 1,024.1 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,124.9 | 4.00× faster |
| Output reuse: prod | 512 × 3, float64 | 3,774.5 | 943.5 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 624.9 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,562.9 | 390.6 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 124.9 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 124.9 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 124.9 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 654.9 | 163.6 | 4.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,094.4 | 1,022.5 | 4.00× faster |
| repeat | 1,024 elements | 1,261.2 | 314.8 | 4.01× faster |
| array equal | 1,024 elements | 1,266.4 | 316.0 | 4.01× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 674.5 | 168.3 | 4.01× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 251,469.6 | 62,699.3 | 4.01× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,325.2 | 329.9 | 4.02× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 520.0 | 129.5 | 4.02× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.3 | 143.6 | 4.02× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,541.7 | 383.3 | 4.02× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.1 | 144.2 | 4.02× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 26,000.0 | 6,458.3 | 4.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,687.5 | 666.7 | 4.03× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,608.2 | 646.9 | 4.03× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.7 | 130.3 | 4.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,187.6 | 542.0 | 4.04× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 622.7 | 154.2 | 4.04× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 677.2 | 167.3 | 4.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,662.2 | 1,151.7 | 4.05× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 663.4 | 163.6 | 4.06× faster |
| 2D vector addition | indexed row, tuple as left operand | 527.4 | 130.0 | 4.06× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,830.4 | 450.8 | 4.06× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 23,236.0 | 5,722.3 | 4.06× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,839.6 | 452.9 | 4.06× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 711.3 | 175.0 | 4.07× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 445.9 | 109.7 | 4.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,070.8 | 754.6 | 4.07× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 589.7 | 144.9 | 4.07× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 63,177.1 | 15,519.5 | 4.07× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 6,442.9 | 1,582.1 | 4.07× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,759.4 | 1,414.2 | 4.07× faster |
| Output reuse: copysign | 512 × 3, float64 | 945.2 | 232.0 | 4.07× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 589.0 | 144.5 | 4.08× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 90,347.3 | 22,152.6 | 4.08× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 459.0 | 4.08× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 445.3 | 109.0 | 4.09× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,570.2 | 628.7 | 4.09× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 10,118.6 | 2,472.4 | 4.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,918.3 | 712.2 | 4.10× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 686.0 | 167.3 | 4.10× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,628.7 | 641.1 | 4.10× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 1,828.7 | 445.8 | 4.10× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 13,790.4 | 3,360.5 | 4.10× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 11,011.7 | 2,683.3 | 4.10× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 4,097 × 32 | 90,347.3 | 22,013.6 | 4.10× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,315.9 | 1,538.2 | 4.11× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 1,827.5 | 445.0 | 4.11× faster |
| around | 1,024 elements | 788.4 | 191.8 | 4.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,625.1 | 1,124.9 | 4.11× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,458.5 | 1,084.0 | 4.11× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,263.0 | 1,036.4 | 4.11× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 521.4 | 126.5 | 4.12× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,835.0 | 445.0 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 716.0 | 173.5 | 4.13× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,499.3 | 11,009.6 | 4.13× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 11,967.7 | 2,893.5 | 4.14× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,849.2 | 447.1 | 4.14× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,300.8 | 1,037.1 | 4.15× faster |
| Arguments: take wrap | 8 × 3, float64 | 724.2 | 174.4 | 4.15× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 4,097 × 9 | 26,055.3 | 6,264.0 | 4.16× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,375.0 | 1,291.0 | 4.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.4 | 161.1 | 4.17× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,093.9 | 1,942.0 | 4.17× faster |
| in-place mod | 1,024 elements | 2,084.1 | 500.0 | 4.17× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 435.1 | 104.3 | 4.17× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 48,402.7 | 11,597.3 | 4.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 672.9 | 161.0 | 4.18× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.6 | 127.1 | 4.18× faster |
| squared length | 128 values, stepped bool | 204.1 | 48.8 | 4.19× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 527.2 | 125.8 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.7 | 129.5 | 4.19× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.7 | 122.7 | 4.20× faster |
| 2D vector addition | indexed row, tuple as right operand | 528.4 | 125.8 | 4.20× faster |
| cumsum | 1,024 elements | 4,482.5 | 1,067.4 | 4.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,125.1 | 1,458.1 | 4.20× faster |
| argmin: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 358,944.6 | 85,416.7 | 4.20× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 625.4 | 148.6 | 4.21× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,367.6 | 324.5 | 4.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,067.5 | 726.9 | 4.22× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,573.1 | 372.7 | 4.22× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 206.4 | 48.8 | 4.23× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,807.9 | 900.2 | 4.23× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 815.4 | 192.7 | 4.23× faster |
| Arguments: full like dtype | 8 × 3, int64 | 754.2 | 178.2 | 4.23× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 4,097 × 8 | 23,222.3 | 5,486.0 | 4.23× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,856.7 | 4,687.3 | 4.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,329.9 | 549.8 | 4.24× faster |
| meshgrid | two 32-element vectors | 6,468.2 | 1,526.2 | 4.24× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,318.1 | 546.0 | 4.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.7 | 128.9 | 4.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,604.5 | 1,083.5 | 4.25× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,017.3 | 709.3 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 696.0 | 163.4 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.7 | 127.8 | 4.26× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,143.4 | 267.9 | 4.27× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 696.6 | 163.1 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 186.5 | 43.6 | 4.28× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.8 | 128.5 | 4.28× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 49,613.2 | 11,597.6 | 4.28× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 3,634.9 | 849.2 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 203.8 | 47.5 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 582.9 | 4.29× faster |
| argmax | 1,024 elements | 1,299.8 | 302.7 | 4.29× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,987.0 | 462.7 | 4.29× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 207.0 | 48.2 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 205.7 | 47.9 | 4.30× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 2,594.3 | 603.1 | 4.30× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,066.4 | 712.6 | 4.30× faster |
| argmax: axis=0, width 128, float64, columns, irregular | 4,097 × 128 | 358,916.7 | 83,375.0 | 4.30× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 1,804.6 | 419.2 | 4.31× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 93,898.4 | 21,795.4 | 4.31× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,067.4 | 21,828.3 | 4.31× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,627.6 | 377.3 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,520.5 | 584.0 | 4.32× faster |
| 3D vector addition | indexed row, tuple as right operand | 550.3 | 127.4 | 4.32× faster |
| round | 1,024 elements | 782.6 | 181.1 | 4.32× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 3,874,783.2 | 896,166.8 | 4.32× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 1,817.9 | 420.4 | 4.32× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 94,161.4 | 21,762.8 | 4.33× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 94,023.7 | 21,721.8 | 4.33× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 2,592.1 | 598.7 | 4.33× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.7 | 124.4 | 4.33× faster |
| Array protocol: iter | 1,024 int64 elements | 20,119.6 | 4,644.5 | 4.33× faster |
| interp | 3 elements | 523.5 | 120.8 | 4.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,595.2 | 599.0 | 4.33× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 1,941,708.4 | 447,925.0 | 4.33× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 4,097 × 17 | 48,375.0 | 11,153.0 | 4.34× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 551.0 | 126.9 | 4.34× faster |
| Output reuse: argmin | 8 × 3, float64 | 568.0 | 130.7 | 4.34× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 678.1 | 155.9 | 4.35× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,541.0 | 583.9 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,542.0 | 583.9 | 4.35× faster |
| identity | 2 × 2 | 924.6 | 212.2 | 4.36× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 2,564.3 | 588.5 | 4.36× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,654.2 | 379.2 | 4.36× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,779.8 | 1,324.0 | 4.37× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 3,474.4 | 794.2 | 4.37× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,788.5 | 1,323.1 | 4.37× faster |
| argmax: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 179,833.3 | 41,083.3 | 4.38× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,395.9 | 9,000.0 | 4.38× faster |
| Output reuse: argmax | 8 × 3, float64 | 568.6 | 129.9 | 4.38× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 682.9 | 155.9 | 4.38× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,448.0 | 9,005.1 | 4.38× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,942.4 | 1,584.5 | 4.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 1,368,450.0 | 312,183.2 | 4.38× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,787.3 | 1,320.0 | 4.38× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,624.7 | 826.7 | 4.38× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 766.7 | 174.8 | 4.39× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,945.1 | 2,493.7 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 541.0 | 4.39× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,187.5 | 8,927.0 | 4.39× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,595.1 | 590.8 | 4.39× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 2,980.6 | 678.0 | 4.40× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 186.2 | 42.3 | 4.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,385.3 | 2,133.5 | 4.40× faster |
| argmin: axis=0, width 64, float64, columns, irregular | 4,097 × 64 | 179,833.3 | 40,875.0 | 4.40× faster |
| integer operator.true divide | 3 elements, int64 | 551.7 | 125.3 | 4.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,597.7 | 589.8 | 4.40× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,806.7 | 1,317.7 | 4.41× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,579.2 | 358.3 | 4.41× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,328.1 | 8,921.9 | 4.41× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,735.8 | 620.3 | 4.41× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 64,394.8 | 14,584.4 | 4.42× faster |
| Arguments: searchsorted right | 8 elements | 627.4 | 142.1 | 4.42× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,207.9 | 499.9 | 4.42× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,374.7 | 310.6 | 4.43× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,664.2 | 827.8 | 4.43× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 624.0 | 140.6 | 4.44× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,702.1 | 833.8 | 4.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,941.6 | 886.7 | 4.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,089.0 | 2,494.1 | 4.45× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,597.4 | 809.1 | 4.45× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 627.1 | 141.0 | 4.45× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,329.1 | 748.2 | 4.45× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 33,076.3 | 7,427.1 | 4.45× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,952.3 | 886.4 | 4.46× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 39,507.1 | 8,855.6 | 4.46× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,768.2 | 843.7 | 4.47× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,710.9 | 605.8 | 4.47× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 3,768.5 | 841.8 | 4.48× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,694.8 | 825.2 | 4.48× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,480.1 | 1,670.4 | 4.48× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,704.2 | 826.2 | 4.48× faster |
| floor divide | 1,024 elements | 5,141.0 | 1,144.5 | 4.49× faster |
| Arguments: ones like shape | 8 × 3, float64 | 799.3 | 177.9 | 4.49× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 631.8 | 140.6 | 4.49× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.1 | 500.0 | 4.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,313.8 | 736.2 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 635.7 | 141.1 | 4.51× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 330.4 | 73.3 | 4.51× faster |
| Output reuse: var | 512 × 3, float64 | 13,005.8 | 2,885.9 | 4.51× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,883.2 | 860.7 | 4.51× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 12,034.7 | 2,666.7 | 4.51× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,888.5 | 861.5 | 4.51× faster |
| Array method: mean | 1,024 elements | 1,412.8 | 312.4 | 4.52× faster |
| divmod | 3 elements | 608.6 | 134.5 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 629.2 | 139.0 | 4.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.1 | 707.9 | 4.53× faster |
| Arguments: full like shape | 8 × 3, float64 | 804.5 | 177.5 | 4.53× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 1,820.8 | 401.7 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 630.5 | 139.0 | 4.54× faster |
| Output reuse: not equal | 512 × 3, float64 | 916.3 | 202.0 | 4.54× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 677,941.6 | 149,350.0 | 4.54× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 1,819.6 | 400.8 | 4.54× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,713.1 | 596.8 | 4.55× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 458.0 | 4.55× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 1,418.8 | 311.7 | 4.55× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 27,200.0 | 5,975.0 | 4.55× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 1,831.2 | 402.1 | 4.55× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,418.3 | 311.3 | 4.56× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 1,829.2 | 401.2 | 4.56× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,844.6 | 404.6 | 4.56× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 309,239.8 | 67,819.8 | 4.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 3,576.9 | 784.0 | 4.56× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,838.3 | 402.9 | 4.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 621.8 | 136.2 | 4.56× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,959.0 | 867.2 | 4.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,710.9 | 593.7 | 4.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,767.9 | 825.2 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,658.0 | 582.0 | 4.57× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 27,225.0 | 5,958.4 | 4.57× faster |
| Arguments: ones dtype | 8 × 3, int64 | 603.6 | 132.1 | 4.57× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 843.3 | 184.5 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,478.9 | 541.9 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,657.9 | 580.7 | 4.58× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 9,109.4 | 1,989.6 | 4.58× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,941.7 | 1,079.2 | 4.58× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 1,836.7 | 400.8 | 4.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,292.0 | 500.0 | 4.58× faster |
| Output reuse: std | 512 × 3, float64 | 13,538.4 | 2,952.6 | 4.59× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 1,840.8 | 401.3 | 4.59× faster |
| Output reuse: amin | 512 × 3, float64 | 6,573.4 | 1,429.6 | 4.60× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 6,295.2 | 1,368.1 | 4.60× faster |
| indices | 32 × 32 | 2,138.6 | 464.7 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 624.7 | 135.6 | 4.61× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,114.6 | 2,845.9 | 4.61× faster |
| Arguments: index range | 8 × 3, float64 | 1,240.6 | 269.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 541.9 | 4.61× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,678.2 | 580.4 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 541.5 | 4.62× faster |
| ptp | 1,024 elements | 1,530.9 | 331.3 | 4.62× faster |
| Arguments: var correction | 512 × 3, float64 | 13,020.9 | 2,816.7 | 4.62× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,131.9 | 893.8 | 4.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,036.3 | 873.0 | 4.62× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 196,645.2 | 42,532.9 | 4.62× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 9,104.1 | 1,968.7 | 4.62× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 198,188.9 | 42,848.6 | 4.63× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 4,097 × 4 | 12,048.5 | 2,604.2 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 626.6 | 135.4 | 4.63× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.5 | 97.6 | 4.65× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,787.5 | 1,460.4 | 4.65× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 5,395.2 | 1,160.6 | 4.65× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,520.5 | 542.0 | 4.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,459.1 | 958.0 | 4.65× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,979.2 | 2,787.5 | 4.66× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,061.1 | 5,378.7 | 4.66× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 500.0 | 4.67× faster |
| 2D vector subtraction | existing row, tuple as left operand | 451.0 | 96.6 | 4.67× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,170.9 | 464.8 | 4.67× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,437.0 | 735.7 | 4.67× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,992.3 | 2,989.9 | 4.68× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 1,924.8 | 410.6 | 4.69× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,616.7 | 771.4 | 4.69× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,587.5 | 2,891.7 | 4.70× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.1 | 4.71× faster |
| 2D vector addition | existing row, tuple as left operand | 455.3 | 96.6 | 4.71× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,282.9 | 272.1 | 4.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,412.3 | 723.6 | 4.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,700.0 | 360.5 | 4.72× faster |
| bincount | 1,024 elements | 1,557.4 | 330.2 | 4.72× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 757.2 | 160.5 | 4.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,098.6 | 867.4 | 4.73× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.1 | 291.0 | 4.73× faster |
| matmul | 3 elements | 515.8 | 109.1 | 4.73× faster |
| prod | 1,024 elements | 2,166.9 | 458.0 | 4.73× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,291.7 | 4.73× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,487.5 | 2,850.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 730.5 | 154.3 | 4.73× faster |
| Arguments: std correction | 512 × 3, float64 | 13,512.5 | 2,854.1 | 4.73× faster |
| broadcast shapes | 1,024 elements | 761.1 | 160.6 | 4.74× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,320.0 | 278.4 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 166.9 | 4.74× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,325.4 | 490.1 | 4.74× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 5,480.2 | 1,153.4 | 4.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,517.7 | 740.2 | 4.75× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,247.9 | 472.9 | 4.75× faster |
| broadcast shapes | 3 elements | 771.3 | 162.1 | 4.76× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 27,843.8 | 5,843.7 | 4.76× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,488.2 | 522.0 | 4.77× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,583.4 | 541.7 | 4.77× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,372.9 | 497.4 | 4.77× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 27,880.2 | 5,843.7 | 4.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,170.1 | 873.0 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 23,922.5 | 5,004.2 | 4.78× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.0 | 93.7 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,396.1 | 292.0 | 4.78× faster |
| Output reuse: equal | 512 × 3, float64 | 916.4 | 191.6 | 4.78× faster |
| in-place floor divide | 3 elements | 500.0 | 104.5 | 4.79× faster |
| in-place right shift | 3 elements | 500.0 | 104.5 | 4.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.1 | 583.0 | 4.79× faster |
| full | 3 elements | 494.3 | 103.1 | 4.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 291.0 | 4.79× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,176.0 | 870.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 624.9 | 4.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 624.9 | 4.80× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 178,994.7 | 37,224.2 | 4.81× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,891.7 | 809.0 | 4.81× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,347.4 | 903.5 | 4.81× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,587.9 | 1,161.0 | 4.81× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 41,645.3 | 8,651.8 | 4.81× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,214.4 | 875.0 | 4.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,207.9 | 666.0 | 4.82× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.6 | 93.9 | 4.82× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 737.5 | 153.0 | 4.82× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,833.3 | 4,527.7 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 441.6 | 91.5 | 4.83× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 1,816.7 | 376.2 | 4.83× faster |
| ones like | 1,024 elements | 891.0 | 184.5 | 4.83× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 1,820.8 | 376.2 | 4.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,624.9 | 542.0 | 4.84× faster |
| zeros like | 1,024 elements | 791.4 | 163.3 | 4.85× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 4,226.5 | 871.8 | 4.85× faster |
| moveaxis | 1 × 3 | 1,570.2 | 323.9 | 4.85× faster |
| vecdot | 3 elements | 480.4 | 99.1 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.1 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.1 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 10,654.1 | 2,195.9 | 4.85× faster |
| mean: empty rows | 10,000 elements | 6,255.3 | 1,289.2 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D vector addition | existing row, tuple as right operand | 454.0 | 93.5 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 291.5 | 4.86× faster |
| Arguments: isclose atol | 512 × 3, float64 | 10,687.5 | 2,200.0 | 4.86× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,298.7 | 884.8 | 4.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,059.6 | 629.7 | 4.86× faster |
| moveaxis | 16 × 64 | 1,570.7 | 323.2 | 4.86× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,833.5 | 583.0 | 4.86× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 639.6 | 131.6 | 4.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,459.1 | 917.0 | 4.86× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,864.5 | 1,000.0 | 4.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 290.9 | 4.87× faster |
| Output reuse: greater | 512 × 3, float64 | 917.9 | 188.4 | 4.87× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.5 | 91.0 | 4.87× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 28,225.0 | 5,783.4 | 4.88× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 21,833.3 | 4,472.3 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,541.5 | 520.5 | 4.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.1 | 562.5 | 4.89× faster |
| full like | 3 elements | 608.0 | 124.3 | 4.89× faster |
| Array method: sum | 3 elements | 374.7 | 76.6 | 4.89× faster |
| where | 3 elements | 533.3 | 108.9 | 4.90× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,000.0 | 2,042.0 | 4.90× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,833.3 | 8,736.0 | 4.90× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,205.4 | 1,061.4 | 4.90× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,013.3 | 410.0 | 4.91× faster |
| Output reuse: less | 512 × 3, float64 | 916.3 | 186.6 | 4.91× faster |
| Output reuse: greater equal | 512 × 3, float64 | 917.5 | 186.8 | 4.91× faster |
| Output reuse: less equal | 512 × 3, float64 | 916.9 | 186.6 | 4.91× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 1,667.0 | 4.92× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,193.0 | 1,054.1 | 4.93× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 42,805.3 | 8,680.7 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 583.0 | 4.93× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,083.0 | 2,042.0 | 4.94× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,437.5 | 290.9 | 4.94× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,100.0 | 425.0 | 4.94× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 329.1 | 4.95× faster |
| fromiter | 1,024 elements | 11,793.6 | 2,379.0 | 4.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,557.1 | 717.4 | 4.96× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,687.5 | 542.0 | 4.96× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 5,136.0 | 1,035.8 | 4.96× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.1 | 958.0 | 4.96× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,271.5 | 256.4 | 4.96× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 9,502.2 | 1,915.5 | 4.96× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 12,988.7 | 2,617.1 | 4.96× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 5,141.1 | 1,035.8 | 4.96× faster |
| stack | 3 elements | 1,232.8 | 248.3 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 472.3 | 95.1 | 4.96× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,220.0 | 1,050.4 | 4.97× faster |
| Output reuse: hypot | 8 × 3, float64 | 396.7 | 79.8 | 4.97× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,225,308.4 | 447,608.2 | 4.97× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.8 | 95.9 | 4.97× faster |
| zeros like: dtype=float | 512 elements | 808.3 | 162.5 | 4.97× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,222.9 | 1,049.7 | 4.98× faster |
| all | 1,024 elements | 1,453.1 | 291.8 | 4.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.5 | 292.1 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 584.1 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,481,650.0 | 895,908.4 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.6 | 291.5 | 5.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 466.9 | 93.2 | 5.01× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,083.5 | 615.6 | 5.01× faster |
| mod | 1,024 elements | 5,226.1 | 1,043.1 | 5.01× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 290.9 | 5.01× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 1,421.2 | 283.3 | 5.02× faster |
| 3D vector addition | existing row, tuple as right operand | 477.0 | 95.0 | 5.02× faster |
| 3D vector addition | existing row, tuple as left operand | 480.5 | 95.7 | 5.02× faster |
| remainder | 1,024 elements | 5,238.6 | 1,043.0 | 5.02× faster |
| zeros like: dtype=int | 512 elements | 816.6 | 162.5 | 5.03× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 3,420.7 | 680.6 | 5.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 479.4 | 95.4 | 5.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 478.4 | 95.2 | 5.03× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,451.0 | 884.9 | 5.03× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.6 | 92.8 | 5.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,764.2 | 2,136.1 | 5.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,916.2 | 774.6 | 5.06× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 690,366.9 | 136,437.3 | 5.06× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 440,008.4 | 86,933.2 | 5.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,437.5 | 1,667.0 | 5.06× faster |
| argsort | 64 × 64, bool, strided axis 0 | 30,360.5 | 5,998.1 | 5.06× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.1 | 292.0 | 5.07× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 1,431.2 | 282.5 | 5.07× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 583.5 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 542.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 3,771.0 | 742.8 | 5.08× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 176,815.9 | 34,818.4 | 5.08× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 19,570.0 | 3,853.3 | 5.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 270.5 | 5.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 675.8 | 132.8 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,334.0 | 458.0 | 5.10× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 674.2 | 132.2 | 5.10× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,523.4 | 886.6 | 5.10× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 29,600.0 | 5,800.0 | 5.10× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 594.1 | 115.9 | 5.12× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,747.3 | 14,582.5 | 5.13× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,287.9 | 640.8 | 5.13× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,658.3 | 323.1 | 5.13× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 19,238.9 | 3,747.5 | 5.13× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,176.2 | 1,008.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.1 | 5.14× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 5,174.0 | 1,007.3 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,499.9 | 292.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,354.0 | 458.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 875.0 | 5.14× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 5,148.4 | 1,000.7 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 137.5 | 5.15× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,109.6 | 2,931.5 | 5.15× faster |
| repeat | 3 elements | 570.5 | 110.5 | 5.16× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 5,173.2 | 1,000.7 | 5.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,314.0 | 641.0 | 5.17× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,958.7 | 570.4 | 5.19× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,175.0 | 419.3 | 5.19× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,666.0 | 7,426.2 | 5.21× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 319.1 | 61.2 | 5.21× faster |
| integer operator.matmul | 3 elements, int64 | 497.7 | 95.5 | 5.21× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,311.7 | 634.1 | 5.22× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 5,210.5 | 997.1 | 5.23× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,579.1 | 302.1 | 5.23× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,818.5 | 538.9 | 5.23× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 5,193.0 | 991.9 | 5.24× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,820.0 | 538.6 | 5.24× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,633.3 | 5,658.4 | 5.24× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,583.8 | 302.2 | 5.24× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 16,656.7 | 3,177.5 | 5.24× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 895,658.4 | 170,758.4 | 5.25× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,583.6 | 301.5 | 5.25× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,715.6 | 707.3 | 5.25× faster |
| Output reuse: stack | 8 × 3, float64 | 1,511.0 | 287.5 | 5.26× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,582.6 | 300.9 | 5.26× faster |
| sum | 1,024 elements | 1,042.9 | 198.0 | 5.27× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,537.5 | 291.6 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.1 | 5.28× faster |
| Output reuse: greater | 8 × 3, float64 | 366.7 | 69.4 | 5.29× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 8,435.0 | 1,595.1 | 5.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,645.5 | 500.0 | 5.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,646.0 | 500.0 | 5.29× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,351.2 | 632.5 | 5.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 290.9 | 5.30× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,287.9 | 1,185.6 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 303.0 | 57.1 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 541.0 | 5.31× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 2,496.7 | 469.6 | 5.32× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,340.3 | 2,132.0 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,202.1 | 225.6 | 5.33× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,666.0 | 500.0 | 5.33× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,296.9 | 618.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,333.5 | 249.9 | 5.34× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,334.0 | 249.9 | 5.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,246.9 | 606.4 | 5.35× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,520.8 | 842.2 | 5.37× faster |
| flatnonzero | 1,024 elements | 2,638.9 | 491.2 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,790.9 | 5.37× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,443.0 | 826.1 | 5.38× faster |
| clip | 1,024 elements | 1,903.0 | 353.7 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,916.0 | 541.9 | 5.38× faster |
| nonzero | 1,024 elements | 2,390.9 | 444.3 | 5.38× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,293.8 | 5,620.9 | 5.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,354.4 | 251.2 | 5.39× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 658.9 | 122.1 | 5.40× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,663.0 | 1,233.2 | 5.40× faster |
| integer divide | 1,024 elements, int64 | 1,600.0 | 295.9 | 5.41× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,363.8 | 621.8 | 5.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 366.4 | 67.7 | 5.41× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,683.5 | 1,234.6 | 5.41× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,479.5 | 458.0 | 5.41× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,707.9 | 500.0 | 5.42× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.5 | 500.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,354.5 | 249.9 | 5.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,166.5 | 584.1 | 5.42× faster |
| Output reuse: not equal | 8 × 3, float64 | 365.4 | 67.3 | 5.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.5 | 5.43× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,307.1 | 608.6 | 5.43× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,995.7 | 367.2 | 5.43× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,787.5 | 512.5 | 5.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 366.1 | 67.3 | 5.44× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,693.8 | 6,008.4 | 5.44× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,260.7 | 21,905.6 | 5.44× faster |
| integer true divide | 1,024 elements, int64 | 1,606.6 | 295.1 | 5.44× faster |
| Output reuse: equal | 8 × 3, float64 | 365.8 | 67.2 | 5.44× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,636.9 | 666.7 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 458.1 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 458.0 | 5.46× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,187.5 | 583.9 | 5.46× faster |
| Output reuse: less | 8 × 3, float64 | 366.2 | 67.1 | 5.46× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 11,388.8 | 2,083.3 | 5.47× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 119,162.2 | 21,776.5 | 5.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,812.5 | 1,792.0 | 5.48× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,222.7 | 770.5 | 5.48× faster |
| broadcast to | 3 elements | 1,385.0 | 252.4 | 5.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,375.0 | 250.1 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 250.1 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.1 | 5.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.1 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 250.1 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 249.9 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 249.9 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.1 | 249.9 | 5.50× faster |
| random.randint | 1,024 elements | 8,452.3 | 1,536.0 | 5.50× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,312.7 | 238.5 | 5.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,224.4 | 766.6 | 5.51× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,635.3 | 840.8 | 5.51× faster |
| Arguments: allclose atol | 512 × 3, float64 | 11,747.9 | 2,125.0 | 5.53× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,483.8 | 268.3 | 5.53× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 9,480.6 | 1,714.4 | 5.53× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 564.6 | 102.1 | 5.53× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,578.5 | 646.9 | 5.53× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,012.5 | 5,966.7 | 5.53× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,411.8 | 616.5 | 5.53× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 11,758.3 | 2,122.9 | 5.54× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 1,835.4 | 331.3 | 5.54× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,406.7 | 975.3 | 5.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 541.0 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,312.5 | 417.0 | 5.55× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 1,837.1 | 331.2 | 5.55× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,541.5 | 458.1 | 5.55× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,578.9 | 824.7 | 5.55× faster |
| broadcast to | 1,024 elements | 1,399.7 | 252.1 | 5.55× faster |
| zeros like: dtype=int | 8 elements | 706.3 | 127.0 | 5.56× faster |
| amax | 1,024 elements | 919.2 | 165.2 | 5.56× faster |
| amin | 1,024 elements | 913.2 | 164.0 | 5.57× faster |
| ravel multi index | 1,024 elements | 3,637.0 | 652.6 | 5.57× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,877.3 | 695.6 | 5.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,493.4 | 267.8 | 5.58× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,352.2 | 600.8 | 5.58× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 195,243.9 | 34,988.4 | 5.58× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,395.5 | 250.1 | 5.58× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,395.5 | 250.1 | 5.58× faster |
| argwhere | 1,024 elements | 3,737.6 | 669.7 | 5.58× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,396.0 | 250.1 | 5.58× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,395.5 | 249.9 | 5.58× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,395.5 | 249.9 | 5.58× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 1,838.7 | 329.2 | 5.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,387.8 | 964.4 | 5.59× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,577.7 | 819.2 | 5.59× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 1,329.6 | 237.9 | 5.59× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 3,886.7 | 695.3 | 5.59× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 1,847.5 | 330.4 | 5.59× faster |
| zeros like: dtype=bool | 512 elements | 745.8 | 133.3 | 5.59× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 3,295.1 | 588.5 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,333.1 | 416.5 | 5.60× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 222,476.0 | 39,635.3 | 5.61× faster |
| meshgrid | two 3-element vectors | 5,932.7 | 1,055.1 | 5.62× faster |
| zeros like: dtype=float | 8 elements | 704.1 | 125.0 | 5.63× faster |
| interp.unordered | 1,024 elements | 53,036.2 | 9,387.1 | 5.65× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,606.2 | 284.2 | 5.65× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,354.6 | 416.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 250.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 250.1 | 5.66× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 250.1 | 5.66× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 250.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.1 | 250.1 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.1 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 249.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 249.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.1 | 249.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.1 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 250.1 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 249.9 | 5.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 500.0 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,243.7 | 395.9 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 249.9 | 5.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 249.9 | 5.67× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 152,207.5 | 26,835.6 | 5.67× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,216.7 | 566.6 | 5.68× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 223,050.2 | 39,210.9 | 5.69× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,661.0 | 818.5 | 5.69× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,185.9 | 558.7 | 5.70× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 198,998.6 | 34,899.2 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 416.0 | 5.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 996.4 | 174.5 | 5.71× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 197,774.5 | 34,624.5 | 5.71× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,818.3 | 318.3 | 5.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 997.6 | 174.5 | 5.72× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 459.0 | 5.72× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 458.6 | 5.72× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 9,238.1 | 1,613.1 | 5.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,368.2 | 587.6 | 5.73× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,437.5 | 250.1 | 5.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 500.0 | 5.75× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 1,828.3 | 317.9 | 5.75× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,992.2 | 346.4 | 5.75× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 5,483.2 | 952.8 | 5.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 332.9 | 5.76× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 291,200.0 | 50,566.8 | 5.76× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,690.0 | 813.5 | 5.76× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 328.4 | 57.0 | 5.77× faster |
| Output reuse: stack | 512 × 3, float64 | 6,123.6 | 1,061.7 | 5.77× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,658.4 | 287.5 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,583.5 | 1,833.0 | 5.77× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 154,724.9 | 26,787.1 | 5.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,645.5 | 458.0 | 5.78× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,346.4 | 578.7 | 5.78× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,923.9 | 505.4 | 5.79× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,670.7 | 40,637.3 | 5.80× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 436.2 | 75.2 | 5.80× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 235,670.2 | 40,579.4 | 5.81× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 329.1 | 56.6 | 5.81× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 339,466.6 | 58,366.6 | 5.82× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 435.9 | 74.9 | 5.82× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,795.8 | 308.3 | 5.82× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,318.0 | 226.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 250.1 | 5.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 250.1 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 9,339.3 | 1,601.2 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 249.9 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 249.9 | 5.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 250.1 | 5.83× faster |
| searchsorted | 3 elements | 581.0 | 99.6 | 5.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.5 | 249.9 | 5.84× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.5 | 249.9 | 5.84× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.5 | 249.9 | 5.84× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 437.2 | 74.9 | 5.84× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 437.5 | 74.9 | 5.84× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,702.1 | 633.4 | 5.84× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 342,216.8 | 58,291.8 | 5.87× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 436.8 | 74.2 | 5.89× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,207.5 | 205.1 | 5.89× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,186.7 | 201.0 | 5.90× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,570.5 | 774.2 | 5.90× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 56,689.0 | 9,591.2 | 5.91× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 434.9 | 73.6 | 5.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,479.1 | 250.0 | 5.92× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 500.0 | 5.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.5 | 250.0 | 5.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 249.9 | 5.92× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 5,419.3 | 915.4 | 5.92× faster |
| degrees | 1,024 elements | 1,270.8 | 214.6 | 5.92× faster |
| Array method: any | 1,024 elements | 1,152.2 | 194.4 | 5.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.0 | 667.1 | 5.93× faster |
| argsort | 3 elements, non-monotonic | 713.9 | 120.1 | 5.94× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,323.0 | 222.5 | 5.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 233,900.4 | 39,338.1 | 5.95× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,237.3 | 544.4 | 5.95× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 941.6 | 158.3 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.1 | 5.95× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,309.9 | 220.1 | 5.95× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.0 | 5.95× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 84.0 | 5.95× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,045.8 | 1,183.3 | 5.95× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 83.9 | 5.96× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,987.0 | 333.3 | 5.96× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 7,245.6 | 1,215.4 | 5.96× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 234,249.9 | 39,279.5 | 5.96× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 421.0 | 70.5 | 5.97× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 175,972.7 | 29,434.1 | 5.98× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,547.7 | 760.4 | 5.98× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,411.3 | 735.5 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 250.1 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 250.1 | 6.00× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,465.6 | 244.3 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 437.5 | 6.00× faster |
| tile | 1,024 elements | 1,935.7 | 322.6 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,499.9 | 249.9 | 6.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 249.9 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 249.9 | 6.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,875.0 | 645.5 | 6.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,809.2 | 634.1 | 6.01× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,820.3 | 635.9 | 6.01× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,347.9 | 224.2 | 6.01× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 420.2 | 69.9 | 6.01× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 195,420.4 | 32,505.4 | 6.01× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,782.3 | 461.7 | 6.03× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,385.4 | 395.8 | 6.03× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 768.7 | 127.5 | 6.03× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 351,850.0 | 58,350.0 | 6.03× faster |
| rad2deg | 1,024 elements | 1,272.6 | 211.0 | 6.03× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,197.6 | 197.9 | 6.05× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,729.0 | 450.8 | 6.05× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,850.3 | 636.1 | 6.05× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,371.6 | 391.8 | 6.05× faster |
| radians | 1,024 elements | 1,272.6 | 210.2 | 6.05× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 421.4 | 69.6 | 6.06× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 72,632.6 | 11,985.5 | 6.06× faster |
| isneginf | 1,024 elements | 1,161.6 | 191.4 | 6.07× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,977.7 | 820.0 | 6.07× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 6,651.3 | 1,094.3 | 6.08× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 354,666.6 | 58,333.2 | 6.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,520.5 | 250.1 | 6.08× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 6,641.1 | 1,090.6 | 6.09× faster |
| deg2rad | 1,024 elements | 1,270.7 | 208.6 | 6.09× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,270.6 | 208.0 | 6.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,151.9 | 679.2 | 6.11× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,362.6 | 713.5 | 6.11× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,288.1 | 210.6 | 6.12× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,111,016.6 | 672,016.6 | 6.12× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,289.2 | 537.5 | 6.12× faster |
| take | 3 elements | 593.2 | 96.9 | 6.12× faster |
| sort | 64 × 64, bool, strided axis 0 | 28,932.1 | 4,718.6 | 6.13× faster |
| array split | 1,024 elements | 3,691.5 | 600.9 | 6.14× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,728.9 | 2,234.7 | 6.14× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,690.6 | 600.6 | 6.14× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,652.6 | 594.4 | 6.15× faster |
| operator.matmul | 3 elements | 520.4 | 84.7 | 6.15× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,068,975.0 | 336,500.0 | 6.15× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,689.7 | 599.9 | 6.15× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 446.1 | 72.5 | 6.15× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,904.9 | 633.8 | 6.16× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 3,762.5 | 610.4 | 6.16× faster |
| expand dims | 1,024 elements | 932.4 | 151.3 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 250.1 | 6.17× faster |
| split | 1,024 elements | 4,037.4 | 654.7 | 6.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,542.0 | 249.9 | 6.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 249.9 | 6.17× faster |
| inner | 3 elements | 473.3 | 76.7 | 6.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 209.0 | 6.18× faster |
| argmin | 3 elements | 613.0 | 99.2 | 6.18× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 209.0 | 6.18× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 3,762.5 | 608.3 | 6.19× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 67,605.6 | 10,927.7 | 6.19× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 720.9 | 116.5 | 6.19× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,655.1 | 267.3 | 6.19× faster |
| expand dims | 3 elements | 934.0 | 150.8 | 6.19× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,651.9 | 266.7 | 6.19× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 208.5 | 6.20× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,055.7 | 976.9 | 6.20× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,056.3 | 976.9 | 6.20× faster |
| around | 3 elements | 611.1 | 98.5 | 6.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,290.9 | 208.0 | 6.21× faster |
| hstack | 3 elements | 820.8 | 132.3 | 6.21× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 897.3 | 144.4 | 6.22× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 336,426.7 | 54,072.7 | 6.22× faster |
| Array method: mean | 3 elements | 1,205.4 | 192.7 | 6.26× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 445.6 | 71.1 | 6.26× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 184,782.5 | 29,472.6 | 6.27× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,673.0 | 266.6 | 6.28× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 321.0 | 51.1 | 6.28× faster |
| argmax | 3 elements | 611.5 | 97.3 | 6.28× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 444.8 | 70.7 | 6.29× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 359,027.7 | 57,069.7 | 6.29× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,359.3 | 692.7 | 6.29× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 48,388.6 | 7,680.3 | 6.30× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 6,276.5 | 996.2 | 6.30× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,047.9 | 483.4 | 6.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,227.5 | 194.7 | 6.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,312.0 | 208.0 | 6.31× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,840.6 | 608.4 | 6.31× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,434.6 | 5,603.5 | 6.32× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 48,402.7 | 7,653.0 | 6.32× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 90,333.4 | 14,278.0 | 6.33× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,664.8 | 578.8 | 6.33× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 90,333.3 | 14,264.0 | 6.33× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,010.4 | 1,579.2 | 6.34× faster |
| Output reuse: right shift | 8 × 3, int64 | 419.0 | 66.0 | 6.34× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 179,875.0 | 28,347.3 | 6.35× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,641.1 | 415.9 | 6.35× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 3,630.9 | 571.4 | 6.35× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,431.0 | 696.7 | 6.36× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 23,236.3 | 3,653.0 | 6.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 334.0 | 6.36× faster |
| Output reuse: left shift | 8 × 3, int64 | 420.9 | 66.1 | 6.36× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 23,250.0 | 3,652.7 | 6.37× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,429.6 | 695.8 | 6.37× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 26,014.0 | 4,083.3 | 6.37× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,649.8 | 572.3 | 6.38× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 2,723.5 | 425.8 | 6.40× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,412.8 | 1,002.6 | 6.40× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 131,009.3 | 20,464.0 | 6.40× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,068.4 | 166.8 | 6.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.5 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 208.0 | 6.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 208.0 | 6.41× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 26,027.7 | 4,055.7 | 6.42× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,651.1 | 568.2 | 6.43× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 130,899.2 | 20,345.9 | 6.43× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,662.5 | 258.3 | 6.44× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 855.5 | 132.8 | 6.44× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 4,975.2 | 772.1 | 6.44× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,485.3 | 695.8 | 6.45× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,041.7 | 316.7 | 6.45× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.7 | 327.1 | 6.47× faster |
| linspace: dtype=int64 | 512 samples | 3,754.2 | 579.1 | 6.48× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,165.9 | 334.0 | 6.48× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,544.2 | 700.6 | 6.49× faster |
| split | 3 elements | 3,530.4 | 543.3 | 6.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 23,427.1 | 3,604.2 | 6.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 500.0 | 6.50× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,357.3 | 669.7 | 6.51× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 856.3 | 131.5 | 6.51× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,145.9 | 329.2 | 6.52× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,586.2 | 702.3 | 6.53× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,104.5 | 474.6 | 6.54× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,613.6 | 704.3 | 6.55× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 876.8 | 133.8 | 6.55× faster |
| mean: empty rows | 576 elements | 3,508.9 | 535.2 | 6.56× faster |
| array split | 3 elements | 3,201.6 | 488.3 | 6.56× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,613.8 | 703.6 | 6.56× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 6,534.4 | 995.9 | 6.56× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,917.0 | 292.0 | 6.57× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 359,666.7 | 54,736.3 | 6.57× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 6,550.2 | 996.1 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 209.0 | 6.58× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 872.1 | 132.5 | 6.58× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 194,692.9 | 29,576.9 | 6.58× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 196,910.2 | 29,880.5 | 6.59× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 195,146.5 | 29,581.8 | 6.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,179.2 | 329.2 | 6.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,147.3 | 474.9 | 6.63× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,081.8 | 162.7 | 6.65× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 6,556.0 | 985.8 | 6.65× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,843.7 | 1,179.2 | 6.65× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 179,847.4 | 27,013.7 | 6.66× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,193.4 | 179.2 | 6.66× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 265,068.5 | 39,791.2 | 6.66× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 23,885.4 | 3,583.2 | 6.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 187.5 | 6.67× faster |
| dot | 3 elements | 363.6 | 54.5 | 6.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,702.6 | 704.7 | 6.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,395.5 | 209.1 | 6.67× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 265,040.7 | 39,695.3 | 6.68× faster |
| 3D vector dot product | pre-existing rows | 364.0 | 54.5 | 6.68× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,631.5 | 1,289.3 | 6.69× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 7,224.0 | 1,079.0 | 6.70× faster |
| logical and: int64 / int scalar | 10,000 elements | 6,540.2 | 976.6 | 6.70× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 6,429.1 | 957.0 | 6.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,466.9 | 515.0 | 6.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,469.5 | 514.7 | 6.74× faster |
| logical and: int64 / int scalar first | 10,000 elements | 6,585.1 | 976.9 | 6.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,687.6 | 249.9 | 6.75× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 666.5 | 6.75× faster |
| 2D vector dot product | pre-existing rows | 362.9 | 53.7 | 6.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,917.0 | 875.0 | 6.76× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 196,118.9 | 28,989.0 | 6.77× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,541.7 | 375.0 | 6.78× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 375.0 | 6.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,539.4 | 669.4 | 6.78× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 7,313.5 | 1,078.5 | 6.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,520.5 | 666.0 | 6.79× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,834.7 | 858.5 | 6.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 197,628.2 | 29,075.5 | 6.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.9 | 208.0 | 6.81× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 5,655.8 | 829.7 | 6.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,708.0 | 250.1 | 6.83× faster |
| diagflat | 32 elements | 2,535.0 | 371.0 | 6.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,417.0 | 500.0 | 6.83× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 202,002.9 | 29,545.6 | 6.84× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,569,425.0 | 668,141.6 | 6.84× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 68,347.0 | 9,972.3 | 6.85× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,212.5 | 760.5 | 6.85× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,559.0 | 227.4 | 6.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,854.0 | 416.1 | 6.86× faster |
| mean | 1,024 elements | 1,599.2 | 232.8 | 6.87× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,562.2 | 227.3 | 6.87× faster |
| ones | 3 elements | 542.9 | 78.9 | 6.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 375.1 | 6.89× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 75,290.8 | 10,925.0 | 6.89× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 68,777.7 | 9,972.3 | 6.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,152.8 | 457.0 | 6.90× faster |
| Output reuse: round | 8 × 3, float64 | 566.9 | 82.1 | 6.91× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,255.8 | 760.7 | 6.91× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,437.5 | 207.9 | 6.91× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 831.7 | 120.1 | 6.92× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,644.7 | 525.9 | 6.93× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,872.1 | 5,602.9 | 6.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 845.9 | 121.7 | 6.95× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 295.8 | 6.96× faster |
| round | 3 elements | 591.8 | 85.0 | 6.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 12,020.8 | 1,722.2 | 6.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,499.9 | 500.0 | 7.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,312.5 | 187.5 | 7.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.5 | 208.0 | 7.01× faster |
| Arguments: take clip | 512 × 3, float64 | 4,458.4 | 635.4 | 7.02× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,358.3 | 762.2 | 7.03× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 246,115.8 | 34,994.2 | 7.03× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,937.0 | 417.0 | 7.04× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 246,150.6 | 34,901.5 | 7.05× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 1,665.0 | 235.6 | 7.07× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 862,141.8 | 121,883.4 | 7.07× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 287,108.2 | 40,541.6 | 7.08× faster |
| Arguments: unique options | 512 elements | 20,291.7 | 2,864.6 | 7.08× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 866,816.6 | 122,033.4 | 7.10× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 7,671.7 | 1,079.6 | 7.11× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 12,048.7 | 1,694.5 | 7.11× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 198,767.8 | 27,919.3 | 7.12× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,673.1 | 515.7 | 7.12× faster |
| fabs | 1,024 elements | 1,294.8 | 181.8 | 7.12× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 212,520.3 | 29,809.3 | 7.13× faster |
| linspace: dtype=bool | 512 samples | 3,387.5 | 475.0 | 7.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,458.0 | 625.0 | 7.13× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,715.2 | 240.3 | 7.14× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 7,711.7 | 1,079.0 | 7.15× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,072.0 | 988.6 | 7.15× faster |
| Output reuse: radians | 512 × 3, float64 | 1,714.0 | 239.2 | 7.17× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 1,738,083.4 | 242,325.0 | 7.17× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 1,689.2 | 235.4 | 7.18× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 362,575.0 | 50,516.8 | 7.18× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 1,741,433.2 | 242,483.4 | 7.18× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 5,462.5 | 760.5 | 7.18× faster |
| unique: return index | 8 elements | 2,635.4 | 366.7 | 7.19× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 5,825.7 | 809.8 | 7.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,499.9 | 625.0 | 7.20× faster |
| 3D vector squared length | pre-existing rows | 381.9 | 53.0 | 7.21× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,433,666.6 | 337,525.0 | 7.21× faster |
| squared length | 3 elements | 382.4 | 52.9 | 7.22× faster |
| Output reuse: sum | 8 × 3, float64 | 1,117.9 | 154.4 | 7.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,066.7 | 561.5 | 7.24× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,100,341.6 | 151,775.0 | 7.25× faster |
| ones like | 3 elements | 721.9 | 99.5 | 7.26× faster |
| Output reuse: all | 512 × 3, float64 | 4,438.3 | 611.1 | 7.26× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,103,350.0 | 151,616.6 | 7.28× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 1,711.9 | 234.6 | 7.30× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.5 | 416.0 | 7.31× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,247.8 | 716.9 | 7.32× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 29,806.7 | 4,060.0 | 7.34× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,672.5 | 500.2 | 7.34× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,298.7 | 857.7 | 7.34× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 37,105.8 | 5,051.2 | 7.35× faster |
| 2D vector squared length | pre-existing rows | 384.6 | 52.3 | 7.36× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 29,874.2 | 4,058.3 | 7.36× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 37,105.8 | 5,039.8 | 7.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,512.2 | 748.4 | 7.37× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 2,239,400.0 | 303,941.6 | 7.37× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,288.6 | 717.0 | 7.38× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,041.6 | 954.6 | 7.38× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 2,240,725.0 | 303,716.6 | 7.38× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 9,109.4 | 1,234.4 | 7.38× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 1,736.0 | 234.8 | 7.39× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 399.7 | 54.0 | 7.40× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 6,322.9 | 854.2 | 7.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,854.0 | 249.9 | 7.42× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,346.7 | 585.9 | 7.42× faster |
| argmin | 1,024 elements | 1,299.8 | 175.1 | 7.42× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 363.9 | 48.8 | 7.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,112.5 | 283.4 | 7.45× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 196,881.6 | 26,408.3 | 7.46× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 9,099.0 | 1,218.8 | 7.47× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 399.7 | 53.4 | 7.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,250.1 | 166.9 | 7.49× faster |
| outer | 3 elements | 1,110.4 | 147.8 | 7.51× faster |
| cumsum | 3 elements | 840.7 | 111.7 | 7.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,054.7 | 671.1 | 7.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,059.9 | 670.9 | 7.54× faster |
| linspace: dtype=int64 | 8 samples | 2,956.3 | 391.7 | 7.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 187.5 | 7.55× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,459.0 | 458.0 | 7.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,404.3 | 583.0 | 7.55× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,139.9 | 150.8 | 7.56× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,417.0 | 187.5 | 7.56× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 19,652.7 | 2,599.6 | 7.56× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 1,692.8 | 223.9 | 7.56× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 19,700.2 | 2,600.4 | 7.58× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,752.5 | 363.2 | 7.58× faster |
| vector norm: ord=1, axis=0 | 8 elements | 947.9 | 125.0 | 7.58× faster |
| allclose | 1,024 elements | 10,816.2 | 1,426.1 | 7.58× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,713.4 | 43,565.9 | 7.59× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,876.3 | 510.3 | 7.60× faster |
| coplanar: integer points | 10,000 elements | 86,836.4 | 11,419.8 | 7.60× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,270.6 | 167.1 | 7.61× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 330,800.8 | 43,493.1 | 7.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 375.1 | 7.61× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 200,575.7 | 26,355.2 | 7.61× faster |
| unique: return index | 512 elements | 13,702.0 | 1,800.0 | 7.61× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 171,042.9 | 22,409.3 | 7.63× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,079.2 | 1,581.2 | 7.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,500.6 | 458.0 | 7.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,187.6 | 417.0 | 7.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,917.0 | 250.1 | 7.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 375.0 | 7.67× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 16,151.9 | 2,102.5 | 7.68× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,801.0 | 624.8 | 7.68× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 567.7 | 73.9 | 7.69× faster |
| Output reuse: amax | 8 × 3, float64 | 1,177.5 | 153.0 | 7.70× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 16,188.5 | 2,103.1 | 7.70× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 7,592.7 | 985.6 | 7.70× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,291.0 | 166.9 | 7.73× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 167.1 | 7.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 166.9 | 7.74× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,111.8 | 143.6 | 7.74× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 2,630.8 | 338.5 | 7.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,165.0 | 149.7 | 7.78× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 166.0 | 7.78× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 33,395.5 | 4,289.5 | 7.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,811.7 | 745.4 | 7.80× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 1,723.1 | 220.8 | 7.80× faster |
| isposinf | 1,024 elements | 1,496.7 | 191.1 | 7.83× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,112.2 | 142.0 | 7.83× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,621.3 | 589.8 | 7.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,848.5 | 745.1 | 7.85× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 6,885.9 | 876.9 | 7.85× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,649.7 | 464.2 | 7.86× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 1,725.8 | 219.0 | 7.88× faster |
| Arguments: interp period | 8 elements | 5,407.6 | 685.9 | 7.88× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 307,358.2 | 38,808.2 | 7.92× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 307,333.4 | 38,741.8 | 7.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,636.0 | 457.7 | 7.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,515.8 | 441.7 | 7.96× faster |
| Output reuse: prod | 8 × 3, float64 | 1,081.7 | 135.7 | 7.97× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,649.3 | 457.8 | 7.97× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,479.5 | 185.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 250.1 | 8.00× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 6,481.9 | 809.6 | 8.01× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,645.8 | 454.8 | 8.02× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,876.3 | 483.4 | 8.02× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,958.3 | 2,608.3 | 8.04× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,412.5 | 300.0 | 8.04× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 269,768.0 | 33,542.6 | 8.04× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,754.5 | 341.1 | 8.07× faster |
| random.uniform | 3 elements | 1,073.1 | 132.8 | 8.08× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 270,151.4 | 33,415.2 | 8.08× faster |
| isneginf | 3 elements | 806.4 | 99.7 | 8.09× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,813.0 | 1,458.5 | 8.10× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 575,512.5 | 71,018.1 | 8.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,687.5 | 208.0 | 8.11× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 285,670.4 | 35,210.4 | 8.11× faster |
| take | 1,024 elements | 2,905.7 | 358.0 | 8.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,709.0 | 332.9 | 8.14× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,602.7 | 20,083.0 | 8.15× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,462.5 | 302.1 | 8.15× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,118.5 | 259.7 | 8.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.0 | 250.1 | 8.16× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,687.9 | 451.8 | 8.16× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,686.5 | 451.6 | 8.16× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,406.2 | 1,151.0 | 8.17× faster |
| 3D vector squared distance | pre-existing rows | 629.6 | 76.8 | 8.19× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,520.5 | 551.4 | 8.20× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,202.1 | 145.9 | 8.24× faster |
| squared distance | 3 elements | 629.6 | 76.4 | 8.24× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,783.4 | 337.5 | 8.25× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.1 | 500.0 | 8.25× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 3,876.4 | 469.8 | 8.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,062.5 | 249.9 | 8.25× faster |
| Output reuse: amin | 8 × 3, float64 | 1,170.9 | 141.8 | 8.26× faster |
| linspace: dtype=bool | 8 samples | 2,754.1 | 333.3 | 8.26× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 163,580.0 | 19,754.3 | 8.28× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,671.8 | 201.8 | 8.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,145.5 | 500.0 | 8.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.5 | 417.0 | 8.29× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,349.1 | 47,856.1 | 8.30× faster |
| var | 1,024 elements | 5,207.0 | 627.1 | 8.30× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,427.8 | 532.5 | 8.32× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 397,360.2 | 47,783.0 | 8.32× faster |
| linspace: retstep=True | 512 samples | 2,841.7 | 341.6 | 8.32× faster |
| outer | 1,024 elements | 8,676.4 | 1,041.1 | 8.33× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,880.4 | 465.4 | 8.34× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,717.8 | 205.9 | 8.34× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,390.6 | 1,125.0 | 8.35× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,395.5 | 166.9 | 8.36× faster |
| linspace: endpoint=False | 512 samples | 2,650.0 | 316.7 | 8.37× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,414.6 | 645.8 | 8.38× faster |
| cross | 1,024 × 3 | 14,872.5 | 1,772.0 | 8.39× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,478.2 | 532.3 | 8.41× faster |
| std | 1,024 elements | 5,509.8 | 654.3 | 8.42× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 4,834.8 | 573.4 | 8.43× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 3,679.1 | 434.0 | 8.48× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,416.9 | 167.1 | 8.48× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 167.1 | 8.48× faster |
| 2D vector squared distance | pre-existing rows | 627.6 | 74.0 | 8.48× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.5 | 166.9 | 8.49× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,095.9 | 129.1 | 8.49× faster |
| cumprod | 3 elements | 812.0 | 95.1 | 8.54× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.5 | 375.0 | 8.56× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,209.0 | 375.0 | 8.56× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,734.0 | 552.2 | 8.57× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,791.0 | 208.0 | 8.61× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.61× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,150.2 | 17,637.1 | 8.63× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 4,860.9 | 562.9 | 8.64× faster |
| Arguments: index memoryview | 8 × 3, float64 | 961.0 | 111.2 | 8.64× faster |
| Output reuse: all | 8 × 3, float64 | 1,096.2 | 126.1 | 8.69× faster |
| zeros like | 3 elements | 631.3 | 72.6 | 8.70× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 12,981.6 | 1,491.1 | 8.71× faster |
| diagflat | 3 elements | 2,254.8 | 258.6 | 8.72× faster |
| Output reuse: any | 8 × 3, float64 | 1,099.8 | 126.0 | 8.73× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 401.5 | 45.9 | 8.74× faster |
| linspace: retstep=True | 8 samples | 2,404.2 | 275.0 | 8.74× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.5 | 333.1 | 8.76× faster |
| indices | 2 × 2 | 1,570.7 | 179.3 | 8.76× faster |
| logical and: int64 / int scalar first | 576 elements | 1,098.7 | 125.3 | 8.77× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 403.3 | 45.9 | 8.78× faster |
| logical and: int64 / int scalar | 576 elements | 1,096.8 | 124.4 | 8.82× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,792.0 | 1,334.0 | 8.84× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 2,692.1 | 304.3 | 8.85× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 806.7 | 91.1 | 8.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 334.0 | 8.86× faster |
| linspace: endpoint=False | 8 samples | 2,216.7 | 250.0 | 8.87× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,299.8 | 596.5 | 8.89× faster |
| Output reuse: logical xor | 8 × 3, float64 | 873.5 | 98.2 | 8.89× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 244,927.9 | 27,532.7 | 8.90× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 4,942.1 | 555.0 | 8.90× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 244,823.2 | 27,431.9 | 8.92× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 244,824.9 | 27,428.8 | 8.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,264.1 | 588.6 | 8.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 244,944.1 | 27,359.9 | 8.95× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,105.9 | 458.3 | 8.96× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 244,876.5 | 27,312.2 | 8.97× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,133.2 | 237.9 | 8.97× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,610.4 | 625.0 | 8.98× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 5,360.4 | 597.1 | 8.98× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 5,365.4 | 597.3 | 8.98× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 1,819.2 | 202.5 | 8.98× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 244,902.2 | 27,251.5 | 8.99× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 1,820.0 | 202.5 | 8.99× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,362.7 | 596.7 | 8.99× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 5,364.4 | 596.5 | 8.99× faster |
| Output reuse: any | 512 × 3, float64 | 4,114.5 | 455.7 | 9.03× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,780.5 | 529.0 | 9.04× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,041.3 | 115.1 | 9.05× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,129.1 | 2,225.0 | 9.05× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,125.0 | 454.9 | 9.07× faster |
| ptp | 3 elements | 1,345.9 | 148.1 | 9.09× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,273.2 | 139.9 | 9.10× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 246,090.8 | 27,017.1 | 9.11× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 246,111.9 | 27,011.7 | 9.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.1 | 292.0 | 9.13× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 245,970.3 | 26,797.0 | 9.18× faster |
| linspace: dtype=float64 | 512 samples | 3,002.0 | 327.1 | 9.18× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 246,018.1 | 26,793.8 | 9.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.0 | 208.5 | 9.19× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 307,520.3 | 33,423.6 | 9.20× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 2,696.7 | 292.9 | 9.21× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,930.1 | 29,205.4 | 9.21× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,277.9 | 138.6 | 9.22× faster |
| interp.periodic | 3 elements | 5,377.1 | 582.6 | 9.23× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 309,269.5 | 33,487.0 | 9.24× faster |
| any | 3 elements | 1,090.2 | 117.9 | 9.25× faster |
| 3D vector distance | pre-existing rows | 950.8 | 102.4 | 9.29× faster |
| distance | 3 elements | 951.6 | 102.4 | 9.29× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,398.3 | 29,092.7 | 9.33× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,091.5 | 117.0 | 9.33× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,081.1 | 115.6 | 9.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,958.0 | 209.0 | 9.37× faster |
| Output reuse: logical and | 8 × 3, float64 | 887.5 | 94.6 | 9.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,040.5 | 642.4 | 9.40× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,898.3 | 306.6 | 9.45× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,183.8 | 441.0 | 9.49× faster |
| linspace | 1,024 elements | 2,952.5 | 310.6 | 9.51× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,604.2 | 1,325.0 | 9.51× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,711.9 | 600.3 | 9.51× faster |
| prod | 3 elements | 872.6 | 91.7 | 9.52× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,443.2 | 151.5 | 9.53× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,175.0 | 227.1 | 9.58× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,158.3 | 225.0 | 9.59× faster |
| nansum | 1,024 elements, finite/NaN | 4,170.9 | 434.5 | 9.60× faster |
| 2D vector distance | pre-existing rows | 949.0 | 98.8 | 9.60× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,523.2 | 158.4 | 9.61× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 4,921.1 | 511.8 | 9.62× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,194.0 | 124.0 | 9.63× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 263,433.0 | 27,283.1 | 9.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,042.0 | 625.0 | 9.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,042.0 | 625.0 | 9.67× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 131,472.4 | 13,594.4 | 9.67× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 263,502.1 | 27,233.4 | 9.68× faster |
| isclose | 1,024 elements | 9,800.4 | 1,010.9 | 9.69× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 367,071.0 | 37,770.7 | 9.72× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 366,774.3 | 37,706.7 | 9.73× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,041.7 | 312.5 | 9.73× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,360.4 | 1,266.7 | 9.76× faster |
| Array method: all | 3 elements | 646.3 | 66.2 | 9.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,335.5 | 1,262.5 | 9.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,083.5 | 417.0 | 9.79× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,558.4 | 159.0 | 9.80× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,545.5 | 157.6 | 9.81× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 99,680.8 | 10,137.7 | 9.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,145.5 | 625.0 | 9.83× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 11,597.1 | 1,178.9 | 9.84× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,165.9 | 625.0 | 9.86× faster |
| Output reuse: take | 512 × 3, float64 | 3,837.6 | 388.0 | 9.89× faster |
| Arguments: randint dtype | 8 Boolean elements | 2,579.0 | 260.7 | 9.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,125.1 | 417.0 | 9.89× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,078.5 | 513.2 | 9.90× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,161.0 | 117.3 | 9.90× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,629.5 | 164.6 | 9.90× faster |
| linspace: dtype=float64 | 8 samples | 2,589.6 | 258.4 | 10.02× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 44,032.5 | 4,387.5 | 10.04× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,688.0 | 167.1 | 10.10× faster |
| clip | 3 elements | 1,168.0 | 115.4 | 10.12× faster |
| Output reuse: take | 8 × 3, float64 | 981.3 | 96.9 | 10.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,375.0 | 624.9 | 10.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,416.0 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,417.0 | 625.0 | 10.27× faster |
| Output reuse: logical or | 8 × 3, float64 | 887.2 | 86.4 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,437.5 | 625.0 | 10.30× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,132.9 | 400.8 | 10.31× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,179.3 | 14,698.3 | 10.35× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,128.1 | 398.5 | 10.36× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 152,104.9 | 14,636.5 | 10.39× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 2,013.3 | 192.6 | 10.45× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,125.0 | 674.3 | 10.57× faster |
| isposinf | 3 elements | 1,047.9 | 99.2 | 10.57× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,566.8 | 148.1 | 10.58× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 268,972.0 | 25,227.1 | 10.66× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,634.4 | 153.0 | 10.68× faster |
| amax | 3 elements | 820.6 | 76.3 | 10.76× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 271,021.3 | 25,118.4 | 10.79× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,448.0 | 875.0 | 10.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,662.1 | 153.0 | 10.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,666.3 | 152.8 | 10.90× faster |
| linalg.norm | 3 elements | 673.7 | 61.7 | 10.92× faster |
| sum | 3 elements | 846.9 | 77.5 | 10.92× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 7,435.4 | 679.8 | 10.94× faster |
| amin | 3 elements | 814.6 | 74.4 | 10.95× faster |
| 3D vector length (norm) | pre-existing rows | 675.9 | 61.7 | 10.96× faster |
| roll | 1,024 elements | 3,566.0 | 325.0 | 10.97× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,121.3 | 647.7 | 10.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,292.0 | 208.0 | 11.02× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 7,507.3 | 680.0 | 11.04× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,183.7 | 376.8 | 11.10× faster |
| 2D vector length (norm) | pre-existing rows | 674.6 | 60.7 | 11.11× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 41,041.7 | 3,694.3 | 11.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,197.9 | 645.8 | 11.15× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 284,099.1 | 25,420.9 | 11.18× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,919.4 | 19,154.1 | 11.22× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 284,134.6 | 25,313.4 | 11.22× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 7,711.7 | 685.6 | 11.25× faster |
| random.randint | 3 elements | 2,234.5 | 198.5 | 11.25× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,648.6 | 19,157.6 | 11.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,354.5 | 209.0 | 11.27× faster |
| squared length | 16,384 values, stepped bool | 5,475.5 | 483.7 | 11.32× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 308,500.0 | 27,216.6 | 11.33× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 7,773.5 | 685.2 | 11.34× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,776.4 | 18,929.7 | 11.40× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 309,475.0 | 27,133.2 | 11.41× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,036.1 | 90.6 | 11.43× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,532.5 | 18,930.4 | 11.44× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 350,000.0 | 30,358.4 | 11.53× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 414,000.0 | 35,816.6 | 11.56× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 351,700.0 | 30,358.4 | 11.58× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 352,366.8 | 30,325.0 | 11.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,598.8 | 137.4 | 11.64× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,023.1 | 87.4 | 11.71× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,241.6 | 105.8 | 11.73× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 41,111.0 | 3,500.0 | 11.75× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 357,158.4 | 30,391.8 | 11.75× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,027.0 | 427.4 | 11.76× faster |
| interp | 1,024 elements | 4,958.6 | 421.4 | 11.77× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,458.4 | 802.1 | 11.79× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,479.2 | 125.0 | 11.83× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 445,730.7 | 37,321.6 | 11.94× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,787.4 | 1,237.5 | 11.95× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 4,868.3 | 406.9 | 11.97× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,400.3 | 446.8 | 12.09× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 151,992.9 | 12,561.5 | 12.10× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 152,095.6 | 12,530.6 | 12.14× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 152,091.6 | 12,525.7 | 12.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 249.9 | 12.17× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,132.6 | 339.1 | 12.19× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,109.4 | 335.1 | 12.26× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,119.8 | 335.1 | 12.29× faster |
| 2D tile | 2 × 3, reps (2, 2) | 1,964.0 | 159.6 | 12.31× faster |
| mean | 3 elements | 1,391.7 | 111.6 | 12.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.5 | 458.0 | 12.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,750.0 | 459.0 | 12.53× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 2,731.2 | 217.9 | 12.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,770.6 | 459.0 | 12.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,792.0 | 459.0 | 12.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 250.1 | 12.66× faster |
| all | 3 elements | 1,036.8 | 81.7 | 12.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,236.5 | 407.2 | 12.86× faster |
| any | 1,024 elements | 1,504.9 | 117.0 | 12.86× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,400.9 | 418.6 | 12.90× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 139,183.2 | 10,750.0 | 12.95× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 249.9 | 13.00× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,267.7 | 404.0 | 13.04× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,739.1 | 16,312.1 | 13.04× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,940.5 | 16,209.2 | 13.14× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 4,128.1 | 313.5 | 13.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,042.3 | 154.6 | 13.21× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,236.7 | 169.3 | 13.21× faster |
| linalg.det | 3 × 3 | 1,462.1 | 110.6 | 13.21× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,238.1 | 169.3 | 13.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,104.5 | 458.0 | 13.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,125.0 | 459.0 | 13.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,125.0 | 458.0 | 13.37× faster |
| determinant | 3 × 3 | 1,477.5 | 110.4 | 13.38× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,745.1 | 130.3 | 13.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,145.6 | 458.0 | 13.42× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,700.0 | 2,287.5 | 13.42× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 35,300.0 | 2,627.5 | 13.43× faster |
| Output reuse: isneginf | 8 × 3, float64 | 757.0 | 56.2 | 13.46× faster |
| Output reuse: clip | 8 × 3, float64 | 1,162.3 | 86.4 | 13.46× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 68,434.8 | 5,015.6 | 13.64× faster |
| sum | 16,384 values, packed bool | 4,754.3 | 348.4 | 13.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,417.0 | 250.0 | 13.67× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,354.6 | 464.7 | 13.67× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,107,383.4 | 299,383.4 | 13.72× faster |
| sum | 128 values, packed bool | 1,244.4 | 90.6 | 13.73× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,456.7 | 106.0 | 13.74× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,222.0 | 3,000.0 | 13.74× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,057,675.0 | 149,375.0 | 13.78× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,270.9 | 2,262.5 | 13.82× faster |
| argwhere | 3 elements | 1,259.9 | 90.7 | 13.89× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,854.2 | 133.4 | 13.90× faster |
| unique: return counts | 8 elements | 4,406.3 | 316.7 | 13.91× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 41,388.6 | 2,972.3 | 13.92× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,383.7 | 385.4 | 13.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,368.4 | 4,188.3 | 14.17× faster |
| linspace | 3 elements | 2,255.6 | 158.8 | 14.20× faster |
| tile | 3 elements | 1,659.8 | 116.6 | 14.24× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,928.9 | 415.0 | 14.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,375.0 | 375.0 | 14.33× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,608.3 | 529.2 | 14.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 208.0 | 14.42× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,666.2 | 184.7 | 14.44× faster |
| normalize | 3 elements | 1,075.0 | 74.5 | 14.44× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 268,382.9 | 18,568.7 | 14.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 268,114.4 | 18,545.5 | 14.46× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 267,174.0 | 18,460.1 | 14.47× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 267,333.5 | 18,448.5 | 14.49× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,031.7 | 139.8 | 14.53× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,109.1 | 144.5 | 14.59× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,103.5 | 18,363.8 | 14.65× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 269,475.7 | 18,351.5 | 14.68× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,698.0 | 2,291.7 | 14.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,375.0 | 229.5 | 14.71× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 38,985.8 | 2,630.4 | 14.82× faster |
| 3D vector normalization | pre-existing rows | 1,099.4 | 74.2 | 14.82× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,129.3 | 345.7 | 14.84× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 74,987.7 | 5,015.2 | 14.95× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 13,393.8 | 891.7 | 15.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,997.9 | 2,262.5 | 15.03× faster |
| roll | 3 elements | 3,384.6 | 224.9 | 15.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,645.5 | 375.0 | 15.06× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,193.1 | 344.4 | 15.08× faster |
| 2D vector normalization | pre-existing rows | 1,102.1 | 72.9 | 15.12× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,166.5 | 208.0 | 15.22× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,397.5 | 91.5 | 15.28× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 4,626,516.6 | 302,000.0 | 15.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 281,821.9 | 18,349.5 | 15.36× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 2,294,875.0 | 149,366.8 | 15.36× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 281,747.9 | 18,261.9 | 15.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,229.5 | 209.0 | 15.45× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,485.1 | 159.2 | 15.61× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 13,158.3 | 837.5 | 15.71× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,953.5 | 378.1 | 15.74× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,316.6 | 146.2 | 15.85× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,762.5 | 425.0 | 15.91× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,890.6 | 431.8 | 15.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,375.0 | 333.5 | 16.12× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 12,202.1 | 754.1 | 16.18× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,333.4 | 1,681.3 | 16.26× faster |
| Arguments: unique equal nan | 8 elements | 4,276.6 | 262.7 | 16.28× faster |
| Output reuse: var | 8 × 3, float64 | 4,977.3 | 303.0 | 16.43× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,625.0 | 1,681.2 | 16.43× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,674.6 | 769.3 | 16.48× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 293,344.4 | 17,752.1 | 16.52× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,431.3 | 1,654.1 | 16.58× faster |
| Arguments: unique options | 8 elements | 7,421.1 | 447.3 | 16.59× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 296,194.7 | 17,843.3 | 16.60× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 294,957.1 | 17,766.9 | 16.60× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,811.6 | 1,665.9 | 16.69× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,294.7 | 316.8 | 16.71× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,693.7 | 1,654.1 | 16.74× faster |
| random.seed | seed value | 1,523.5 | 90.8 | 16.77× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,667.0 | 333.5 | 16.99× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,021.0 | 292.0 | 17.20× faster |
| nanmin | 3 elements, finite/NaN | 1,541.7 | 89.6 | 17.21× faster |
| Output reuse: isposinf | 8 × 3, float64 | 978.5 | 56.6 | 17.30× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,041.5 | 291.0 | 17.33× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 308,511.6 | 17,789.2 | 17.34× faster |
| nanmax | 3 elements, finite/NaN | 1,536.5 | 88.5 | 17.35× faster |
| Output reuse: std | 8 × 3, float64 | 5,329.9 | 299.2 | 17.82× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,166.0 | 287.7 | 17.96× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,641.0 | 11,978.6 | 18.09× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 216,259.8 | 11,872.3 | 18.22× faster |
| allclose | 16 × 16, strided float64, broadcast column | 11,295.4 | 613.5 | 18.41× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,396.0 | 292.0 | 18.48× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,268.8 | 1,410.4 | 18.63× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,337.5 | 1,408.4 | 18.70× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 264,449.2 | 14,065.4 | 18.80× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 264,313.5 | 14,044.4 | 18.82× faster |
| Arguments: var correction | 8 × 3, float64 | 5,097.1 | 270.5 | 18.84× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,542.1 | 292.0 | 18.98× faster |
| Array protocol: contains | 3 int64 elements | 964.8 | 50.8 | 19.01× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,333.3 | 1,383.3 | 19.04× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,595.8 | 1,383.4 | 19.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,882.3 | 146.5 | 19.68× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,456.2 | 679.2 | 19.81× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 284,138.7 | 14,030.2 | 20.25× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 284,215.0 | 14,022.0 | 20.27× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,546.4 | 10,920.1 | 20.56× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,006.6 | 10,294.0 | 20.60× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,383.8 | 504.0 | 20.60× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 224,794.6 | 10,904.0 | 20.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,028.0 | 146.6 | 20.65× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 211,792.7 | 10,200.1 | 20.76× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,044.2 | 242.8 | 20.77× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 228,037.2 | 10,936.1 | 20.85× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,709.7 | 10,230.7 | 20.99× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 212,587.8 | 10,129.5 | 20.99× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 229,215.0 | 10,912.3 | 21.01× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,459.4 | 257.1 | 21.24× faster |
| unique: return counts | 512 elements | 7,543.8 | 350.0 | 21.55× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 212,095.3 | 9,771.1 | 21.71× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 215,362.8 | 9,913.0 | 21.73× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,636.7 | 9,783.9 | 21.94× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 214,668.9 | 9,770.2 | 21.97× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,345.8 | 237.8 | 22.48× faster |
| Arguments: std correction | 8 × 3, float64 | 5,411.8 | 239.6 | 22.59× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,283.3 | 100.5 | 22.72× faster |
| nansum | 3 elements, finite/NaN | 2,136.0 | 92.3 | 23.14× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 3,801.9 | 161.3 | 23.57× faster |
| unique | 3 elements | 3,667.0 | 154.0 | 23.82× faster |
| coplanar: integer points | 576 elements | 18,321.4 | 693.9 | 26.41× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,201.0 | 157.7 | 26.64× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,421.8 | 9,154.9 | 27.03× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 247,534.8 | 9,068.4 | 27.30× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 173,414.6 | 6,300.0 | 27.53× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,184.9 | 151.1 | 27.69× faster |
| unique | 1,024 elements | 13,585.0 | 487.0 | 27.90× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,912.2 | 1,318.9 | 28.75× faster |
| isclose | 16 × 16, strided int64, broadcast column | 10,545.6 | 358.6 | 29.40× faster |
| Arguments: isclose atol | 8 × 3, float64 | 7,576.5 | 249.2 | 30.41× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 7,589.5 | 249.3 | 30.45× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 291,720.1 | 9,555.7 | 30.53× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 332,246.6 | 10,857.8 | 30.60× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 17,937.5 | 585.4 | 30.64× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 291,722.6 | 9,469.7 | 30.81× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 334,919.1 | 10,790.9 | 31.04× faster |
| unique: axis=0, return index | 8 × 2 | 12,956.2 | 416.7 | 31.09× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,663.8 | 495.8 | 31.59× faster |
| unique: axis=0, return counts | 512 × 2 | 126,147.9 | 3,889.6 | 32.43× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 28,099.8 | 836.8 | 33.58× faster |
| unique: axis=0, return counts | 8 × 2 | 14,533.3 | 422.9 | 34.36× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 143,222.9 | 4,085.4 | 35.06× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 8,516.7 | 226.5 | 37.61× faster |
| std | 3 elements | 4,753.4 | 123.9 | 38.38× faster |
| isclose | 3 elements | 7,573.0 | 190.4 | 39.77× faster |
| unique: axis=0, return index | 512 × 2 | 135,602.1 | 3,389.5 | 40.01× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 61,704.5 | 1,384.9 | 44.56× faster |
| var | 3 elements | 4,431.9 | 95.4 | 46.45× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 311,861.9 | 6,493.6 | 48.03× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 308,786.0 | 6,420.5 | 48.09× faster |
| Arguments: allclose atol | 8 × 3, float64 | 8,472.1 | 176.0 | 48.12× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 8,496.7 | 176.0 | 48.27× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 242,793.1 | 4,837.5 | 50.19× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,130.0 | 4,817.6 | 50.47× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 242,924.4 | 4,748.5 | 51.16× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 243,147.8 | 4,703.1 | 51.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 274,963.9 | 5,236.8 | 52.51× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 275,380.2 | 5,142.9 | 53.55× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 317,060.9 | 5,781.5 | 54.84× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 319,791.4 | 5,693.0 | 56.17× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 279,815.4 | 4,848.6 | 57.71× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 279,981.1 | 4,729.9 | 59.19× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 9,445.2 | 149.2 | 63.32× faster |
| allclose | 3 elements | 8,485.8 | 123.0 | 68.98× faster |
| cross | 3 elements | 9,501.2 | 79.5 | 119.57× faster |
| Array protocol: repr | 3 int64 elements | 9,966.0 | 82.6 | 120.61× faster |
| 3D vector cross product | pre-existing rows | 9,537.5 | 79.1 | 120.63× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 25,376.6 | 133.6 | 189.88× faster |
| coplanar | 4 points | 11,831.0 | 49.7 | 238.12× faster |
| coplanar | 1,024 points | 717,924.6 | 1,081.6 | 663.78× faster |
| get vector math | Python setting | — | 41.7 | — |
| set vector math | Python setting | — | 40.8 | — |
| vector math | Python setting | — | 753.8 | — |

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
