# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-23 20:37 MST on **george2**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4419/5042**
Output reuse at or above 2.0× NumPy: **856/1372**
Median nvarray vs NumPy: **2.50× faster** · Average nvarray vs NumPy: **3.91× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,767.0 | 245,931.3 | 22.84× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,781.0 | 245,922.7 | 22.81× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,792.7 | 245,918.7 | 22.79× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 10,887.3 | 245,869.1 | 22.58× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,966.6 | 245,853.8 | 22.42× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,245.3 | 245,874.9 | 21.86× slower |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,328.7 | 245,936.0 | 21.71× slower |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,435.6 | 245,988.8 | 21.51× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,482.9 | 246,099.8 | 21.43× slower |
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,487.8 | 245,915.9 | 21.41× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,493.6 | 245,853.1 | 21.39× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,508.7 | 245,827.2 | 21.36× slower |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 11,079.1 | 221,462.0 | 19.99× slower |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 11,093.3 | 221,516.7 | 19.97× slower |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,142.2 | 221,461.4 | 19.88× slower |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,410.2 | 221,507.2 | 19.41× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 11,944.7 | 221,476.0 | 18.54× slower |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 11,999.2 | 221,477.3 | 18.46× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,156.2 | 245,848.7 | 17.37× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,340.5 | 245,720.8 | 17.13× slower |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,436.9 | 245,846.7 | 17.03× slower |
| logical or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,551.8 | 245,765.0 | 16.89× slower |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,635.5 | 245,961.3 | 16.81× slower |
| logical or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,746.1 | 245,969.7 | 16.68× slower |
| logical or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,756.7 | 246,073.0 | 16.68× slower |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 14,979.0 | 245,994.4 | 16.42× slower |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 14,994.4 | 246,158.3 | 16.42× slower |
| Contour: same column **NumPy wins** | 10,000 × 2, float64 | 245.8 | 3,918.8 | 15.94× slower |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,764.3 | 221,370.7 | 14.99× slower |
| logical xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,811.5 | 221,304.8 | 14.94× slower |
| logical xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,840.4 | 221,616.5 | 14.93× slower |
| logical xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,835.4 | 221,518.5 | 14.93× slower |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 15,026.3 | 221,499.7 | 14.74× slower |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 15,086.3 | 221,456.8 | 14.68× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 483.0 | 5,272.0 | 10.92× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 487.3 | 5,305.3 | 10.89× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 488.9 | 5,308.1 | 10.86× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 508.9 | 5,285.0 | 10.39× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,789.4 | 203,422.0 | 9.78× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,939.8 | 183,355.6 | 9.68× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,204.2 | 184,248.2 | 9.59× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,212.4 | 184,076.0 | 9.58× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,302.2 | 184,198.6 | 9.54× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,352.4 | 202,979.0 | 9.51× slower |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 567.7 | 5,295.3 | 9.33× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,311.4 | 187,338.0 | 9.22× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 528.1 | 4,795.2 | 9.08× slower |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 531.7 | 4,795.3 | 9.02× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,849.6 | 187,332.2 | 8.98× slower |
| logical or: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, bool | 586.3 | 5,259.6 | 8.97× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,017.0 | 187,240.8 | 8.91× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,307.8 | 187,274.2 | 8.79× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 607.8 | 5,314.2 | 8.74× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,551.2 | 184,154.8 | 8.54× slower |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 571.7 | 4,802.1 | 8.40× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,978.4 | 183,283.2 | 8.34× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,369.6 | 183,955.6 | 8.22× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,520.2 | 184,210.4 | 8.18× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,929.8 | 187,398.6 | 8.17× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,541.2 | 184,221.2 | 8.17× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,239.6 | 187,402.0 | 8.06× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,915.2 | 184,407.0 | 8.05× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,307.6 | 187,470.8 | 8.04× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,994.2 | 184,698.4 | 8.03× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,933.4 | 207,834.8 | 8.01× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,726.6 | 205,331.8 | 7.98× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,063.8 | 184,070.6 | 7.98× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,712.2 | 203,324.4 | 7.91× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,812.2 | 187,766.8 | 7.89× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,321.4 | 183,861.0 | 7.88× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,384.4 | 184,211.0 | 7.88× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,833.8 | 187,648.2 | 7.87× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,822.8 | 187,532.0 | 7.87× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,951.0 | 187,537.4 | 7.83× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,568.0 | 184,146.2 | 7.81× slower |
| logical xor: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, bool | 616.6 | 4,764.9 | 7.73× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,851.2 | 184,261.0 | 7.73× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,587.6 | 187,391.8 | 7.62× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,580.2 | 187,628.4 | 7.33× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,428.2 | 186,115.6 | 7.32× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,629.2 | 187,502.2 | 7.32× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,858.6 | 203,298.0 | 7.30× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,850.4 | 187,810.4 | 7.27× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,291.6 | 203,210.6 | 7.18× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,415.8 | 202,608.6 | 7.13× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,561.8 | 203,244.8 | 7.12× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 29,056.0 | 202,461.2 | 6.97× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,912.8 | 207,524.0 | 6.94× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,950.2 | 207,687.0 | 6.93× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,956.4 | 203,037.8 | 6.78× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,117.6 | 202,534.8 | 6.72× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,540.0 | 204,102.6 | 6.68× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,736.2 | 204,011.2 | 6.64× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,186.4 | 184,636.4 | 6.33× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,396.0 | 184,071.0 | 6.26× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,692.6 | 185,163.6 | 6.24× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 30,191.4 | 184,581.2 | 6.11× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,592.0 | 189,735.6 | 5.82× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 33,904.2 | 189,475.2 | 5.59× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 36,231.0 | 189,343.4 | 5.23× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 36,256.0 | 189,396.2 | 5.22× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 628.5 | 3,113.7 | 4.95× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 630.9 | 3,117.1 | 4.94× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 634.0 | 3,112.4 | 4.91× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 633.4 | 3,108.8 | 4.91× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 652.9 | 3,114.5 | 4.77× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 659.6 | 3,122.4 | 4.73× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 671.6 | 3,119.5 | 4.64× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 604.0 | 2,803.4 | 4.64× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 675.5 | 3,126.4 | 4.63× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 610.7 | 2,805.0 | 4.59× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 617.9 | 2,807.8 | 4.54× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 619.0 | 2,804.5 | 4.53× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 43,906.6 | 195,874.2 | 4.46× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 44,038.8 | 195,202.6 | 4.43× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 44,042.4 | 193,807.0 | 4.40× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 640.6 | 2,730.5 | 4.26× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 746.5 | 3,117.7 | 4.18× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 654.2 | 2,731.9 | 4.18× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 684.4 | 2,853.7 | 4.17× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 684.3 | 2,851.8 | 4.17× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 684.0 | 2,850.7 | 4.17× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 685.4 | 2,854.3 | 4.16× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 747.6 | 3,112.6 | 4.16× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 45,773.2 | 190,477.6 | 4.16× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 755.0 | 3,121.2 | 4.13× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 691.2 | 2,855.9 | 4.13× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 755.1 | 3,119.6 | 4.13× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 691.8 | 2,853.4 | 4.12× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 692.0 | 2,853.7 | 4.12× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 691.8 | 2,851.9 | 4.12× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 692.6 | 2,854.9 | 4.12× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 683.0 | 2,812.3 | 4.12× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 683.2 | 2,808.0 | 4.11× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 684.9 | 2,807.9 | 4.10× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 689.9 | 2,808.3 | 4.07× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 690.7 | 2,809.6 | 4.07× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 702.5 | 2,857.6 | 4.07× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 47,270.2 | 192,041.2 | 4.06× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 673.0 | 2,728.5 | 4.05× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 696.4 | 2,807.3 | 4.03× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 678.2 | 2,732.2 | 4.03× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 49,133.2 | 192,243.2 | 3.91× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 713.7 | 2,778.1 | 3.89× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 55,715.8 | 216,669.0 | 3.89× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 50,441.2 | 195,976.4 | 3.89× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 49,591.8 | 190,728.2 | 3.85× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 724.6 | 2,776.0 | 3.83× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 56,516.2 | 216,497.0 | 3.83× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 713.6 | 2,730.4 | 3.83× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 725.9 | 2,775.4 | 3.82× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 727.4 | 2,777.6 | 3.82× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 732.8 | 2,775.0 | 3.79× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 733.1 | 2,774.0 | 3.78× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 738.5 | 2,774.1 | 3.76× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 765.5 | 2,866.4 | 3.74× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 730.9 | 2,733.2 | 3.74× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 731.2 | 2,730.8 | 3.73× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 771.3 | 2,865.6 | 3.72× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 735.5 | 2,729.2 | 3.71× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 58,555.0 | 217,026.8 | 3.71× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 753.8 | 2,776.3 | 3.68× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 756.6 | 2,781.4 | 3.68× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 59,122.6 | 216,691.0 | 3.67× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 754.3 | 2,733.5 | 3.62× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 779.8 | 2,816.1 | 3.61× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 759.1 | 2,731.5 | 3.60× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 782.6 | 2,815.0 | 3.60× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 779.0 | 2,780.9 | 3.57× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 796.2 | 2,814.2 | 3.53× slower |
| Contour: minimum identical **NumPy wins** | 16,384 elements | 4,655.3 | 16,430.3 | 3.53× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 798.2 | 2,816.9 | 3.53× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 803.8 | 2,817.3 | 3.51× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,988.4 | 73,493.6 | 3.50× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 810.9 | 2,817.6 | 3.47× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 826.8 | 2,781.5 | 3.36× slower |
| Contour: minimum identical **NumPy wins** | 10,000 elements | 3,011.4 | 10,015.3 | 3.33× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 836.7 | 2,780.6 | 3.32× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 826.8 | 2,735.5 | 3.31× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 61,140.2 | 200,149.0 | 3.27× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 61,620.6 | 201,471.4 | 3.27× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 61,318.6 | 200,115.0 | 3.26× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 839.4 | 2,738.1 | 3.26× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 61,826.8 | 200,444.4 | 3.24× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 844.4 | 2,734.6 | 3.24× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 851.5 | 2,737.8 | 3.22× slower |
| Contour: minimum identical **NumPy wins** | 4,096 elements | 1,320.8 | 4,198.9 | 3.18× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 893.7 | 2,735.5 | 3.06× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 898.2 | 2,736.5 | 3.05× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,833.8 | 77,847.4 | 3.01× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 3,383.2 | 10,177.8 | 3.01× slower |
| norm: rank 2, int64, contiguous, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 89,155.2 | 266,862.0 | 2.99× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 962.3 | 2,818.6 | 2.93× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 968.1 | 2,817.4 | 2.91× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 971.8 | 2,819.7 | 2.90× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 18,738.8 | 53,470.4 | 2.85× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,074.4 | 53,634.8 | 2.81× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,835.2 | 57,969.6 | 2.78× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 1,014.9 | 2,820.1 | 2.78× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,897.0 | 73,207.2 | 2.72× slower |
| norm: rank 2, int64, reversed, axis=None, ord=fro **NumPy wins** | 35,937 × 3 | 99,470.8 | 268,873.6 | 2.70× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,195.8 | 73,292.6 | 2.69× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 1,060.0 | 2,739.4 | 2.58× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,693.2 | 66,340.0 | 2.58× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,036.8 | 53,903.6 | 2.56× slower |
| norm: rank 1, int64, contiguous, axis=None, ord=2 **NumPy wins** | 35,937 elements | 34,786.0 | 88,637.2 | 2.55× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 1,078.6 | 2,739.9 | 2.54× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 3,718.0 | 9,443.9 | 2.54× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 633.6 | 1,609.1 | 2.54× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 634.8 | 1,610.2 | 2.54× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,389.4 | 53,664.6 | 2.51× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 1,095.5 | 2,738.6 | 2.50× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 1,100.5 | 2,737.6 | 2.49× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,799.4 | 73,930.4 | 2.48× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,192.8 | 74,693.6 | 2.47× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,942.4 | 53,728.4 | 2.45× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 658.6 | 1,609.6 | 2.44× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,185.0 | 53,936.2 | 2.43× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,602.6 | 53,688.0 | 2.38× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,798.2 | 53,951.0 | 2.37× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,838.4 | 53,943.2 | 2.36× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 683.6 | 1,610.7 | 2.36× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,080.6 | 53,844.4 | 2.33× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 699.3 | 1,600.6 | 2.29× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,629.4 | 53,864.2 | 2.28× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 715.8 | 1,617.2 | 2.26× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,941.4 | 54,072.4 | 2.26× slower |
| norm: rank 1, int64, reversed, axis=None, ord=2 **NumPy wins** | 35,937 elements | 44,975.8 | 101,259.6 | 2.25× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,912.8 | 53,747.4 | 2.25× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,500.6 | 59,433.0 | 2.24× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,965.8 | 53,458.6 | 2.23× slower |
| Contour: minimum identical **NumPy wins** | 2,048 elements | 964.4 | 2,147.3 | 2.23× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,980.6 | 59,630.0 | 2.21× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,603.8 | 64,461.4 | 2.18× slower |
| Contour: same column **NumPy wins** | 1,000 × 2, float64 | 233.0 | 504.9 | 2.17× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,527.0 | 54,655.2 | 2.14× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,492.8 | 63,106.2 | 2.14× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,835.4 | 54,118.8 | 2.09× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,627.4 | 38,404.8 | 2.06× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 685.3 | 1,388.0 | 2.03× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 683.8 | 1,382.9 | 2.02× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 695.7 | 1,406.0 | 2.02× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 692.5 | 1,394.3 | 2.01× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 19,201.0 | 38,286.2 | 1.99× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 707.7 | 1,407.1 | 1.99× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 700.7 | 1,382.1 | 1.97× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 120,619.0 | 234,890.2 | 1.95× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 121,018.8 | 235,152.8 | 1.94× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,503.0 | 49,494.3 | 1.94× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,703.6 | 49,870.7 | 1.94× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 25,575.0 | 49,588.7 | 1.94× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 155,813.8 | 300,796.6 | 1.93× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 25,601.0 | 49,381.3 | 1.93× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 25,505.0 | 49,056.7 | 1.92× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 121,965.0 | 234,585.8 | 1.92× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 25,673.7 | 49,275.3 | 1.92× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 122,386.0 | 234,547.6 | 1.92× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 157,504.5 | 299,037.3 | 1.90× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 26,079.7 | 49,231.3 | 1.89× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,422.8 | 44,124.4 | 1.88× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,760.0 | 55,939.6 | 1.88× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,262.4 | 41,788.6 | 1.88× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 26,443.0 | 49,612.3 | 1.88× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 175,862.6 | 328,484.5 | 1.87× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,971.6 | 44,674.6 | 1.86× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 155,915.8 | 288,927.0 | 1.85× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,546.6 | 47,085.4 | 1.84× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,925.2 | 38,435.0 | 1.84× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,207.8 | 42,585.8 | 1.83× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,563.4 | 39,506.8 | 1.83× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,050.4 | 42,125.8 | 1.83× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 180,115.7 | 328,921.1 | 1.83× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,250.8 | 42,165.0 | 1.81× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,807.8 | 46,796.8 | 1.81× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 31,541.2 | 57,078.4 | 1.81× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 157,212.7 | 284,198.3 | 1.81× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 179,531.8 | 324,091.9 | 1.81× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,039.4 | 39,677.0 | 1.80× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,312.2 | 20,332.7 | 1.80× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 180,296.9 | 322,260.0 | 1.79× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,371.6 | 38,151.4 | 1.79× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 182,331.3 | 322,955.4 | 1.77× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 143,955.4 | 251,870.0 | 1.75× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,796.4 | 3,118.1 | 1.74× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,792.1 | 3,109.9 | 1.74× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,363.4 | 19,687.5 | 1.73× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 1,801.0 | 3,115.5 | 1.73× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 1,805.2 | 3,117.0 | 1.73× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 382.0 | 658.4 | 1.72× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 395.3 | 676.3 | 1.71× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,736.6 | 55,657.4 | 1.70× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 615.3 | 1,037.4 | 1.69× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,452.0 | 5,817.4 | 1.69× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,458.6 | 5,816.0 | 1.68× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 618.2 | 1,036.0 | 1.68× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,880.8 | 50,006.4 | 1.67× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,781.0 | 49,803.4 | 1.67× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 144,791.6 | 242,088.8 | 1.67× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,270.5 | 5,442.1 | 1.66× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 146,871.4 | 242,159.6 | 1.65× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 37,751.7 | 62,214.0 | 1.65× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,883.8 | 39,070.0 | 1.64× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 38,038.0 | 61,947.3 | 1.63× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,242.8 | 39,097.4 | 1.61× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 149,724.0 | 241,352.8 | 1.61× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 27,192.8 | 43,829.5 | 1.61× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 53.6 | 86.3 | 1.61× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 54.3 | 85.3 | 1.57× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 3,413.1 | 5,353.4 | 1.57× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 36,352.4 | 56,584.8 | 1.56× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 602,798.8 | 924,816.8 | 1.53× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 691.2 | 1,055.7 | 1.53× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 692.1 | 1,056.5 | 1.53× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 692.3 | 1,056.2 | 1.53× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 692.5 | 1,056.4 | 1.53× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 28,957.4 | 44,132.5 | 1.52× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 693.2 | 1,053.8 | 1.52× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 694.5 | 1,054.8 | 1.52× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 696.8 | 1,055.5 | 1.51× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 698.8 | 1,055.2 | 1.51× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 10,816.5 | 16,122.6 | 1.49× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 48,140.6 | 70,664.8 | 1.47× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 669.2 | 969.2 | 1.45× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 669.9 | 968.7 | 1.45× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 44,527.6 | 64,011.2 | 1.44× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 1,231,882.0 | 1,765,787.0 | 1.43× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 46,600.8 | 66,735.0 | 1.43× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 32,468.0 | 46,330.6 | 1.43× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 10,745.6 | 15,114.9 | 1.41× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 9,385.8 | 13,192.4 | 1.41× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 48,305.2 | 67,885.4 | 1.41× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 57,149.2 | 80,119.2 | 1.40× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 9,541.0 | 13,370.8 | 1.40× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 9,488.6 | 13,269.7 | 1.40× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,395.3 | 8,911.5 | 1.39× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 44,897.0 | 62,349.0 | 1.39× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 6,408.8 | 8,884.8 | 1.39× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 59,581.8 | 82,398.6 | 1.38× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 9,804.1 | 13,494.0 | 1.38× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 6,479.8 | 8,880.4 | 1.37× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 779.0 | 1,062.7 | 1.36× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 6,558.1 | 8,945.1 | 1.36× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 9,753.6 | 13,290.9 | 1.36× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 11,182.1 | 15,141.7 | 1.35× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 785.4 | 1,061.0 | 1.35× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 44,717.4 | 60,381.0 | 1.35× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,216.0 | 15,093.5 | 1.35× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 57,264.2 | 77,011.6 | 1.34× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,712.4 | 52,032.0 | 1.34× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,726.3 | 18,423.5 | 1.34× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 11,277.0 | 15,124.7 | 1.34× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 47,305.4 | 63,434.0 | 1.34× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 9,557.1 | 12,803.9 | 1.34× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,066.1 | 13,478.4 | 1.34× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 723.8 | 969.1 | 1.34× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,404.1 | 8,545.2 | 1.33× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 39,119.7 | 52,185.3 | 1.33× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 59,766.0 | 79,649.0 | 1.33× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 4,097 × 128 | 1,313,228.7 | 1,749,125.7 | 1.33× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 35,954.8 | 47,700.8 | 1.33× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 731.1 | 969.0 | 1.33× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 6,447.0 | 8,539.9 | 1.32× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 734.3 | 968.7 | 1.32× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 576 × 3 × 5 | 7,325.6 | 9,658.0 | 1.32× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 736.6 | 970.3 | 1.32× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 735.5 | 967.8 | 1.32× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 806.5 | 1,060.1 | 1.31× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 6,496.4 | 8,532.6 | 1.31× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 738.6 | 969.2 | 1.31× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,967.7 | 18,280.0 | 1.31× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 9,825.9 | 12,856.5 | 1.31× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 7,326.7 | 9,572.3 | 1.31× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 44,803.2 | 58,531.2 | 1.31× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,540.3 | 17,676.8 | 1.31× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 123,622.9 | 160,997.0 | 1.30× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 121,663.3 | 158,193.8 | 1.30× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,660.0 | 17,747.2 | 1.30× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 9,806.9 | 12,738.0 | 1.30× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 6,576.8 | 8,524.4 | 1.30× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 318,961.2 | 411,810.8 | 1.29× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,122.3 | 7,867.2 | 1.29× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 19,549.3 | 25,103.3 | 1.28× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 334,851.2 | 428,959.4 | 1.28× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,573.8 | 17,342.5 | 1.28× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 761.5 | 969.7 | 1.27× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 63,255.6 | 80,329.8 | 1.27× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 674.0 | 855.9 | 1.27× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,105.1 | 12,831.4 | 1.27× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 838.5 | 1,060.8 | 1.27× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 767.8 | 971.3 | 1.26× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 19,440.7 | 24,579.7 | 1.26× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 69,578.0 | 87,852.0 | 1.26× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,705.3 | 17,279.7 | 1.26× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,232.3 | 9,077.3 | 1.26× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 4,097 × 128 | 1,355,968.3 | 1,701,791.7 | 1.26× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,845.5 | 17,296.5 | 1.25× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 68,551.0 | 85,575.0 | 1.25× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 480.7 | 599.5 | 1.25× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,832.0 | 17,246.8 | 1.25× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 36,261.4 | 45,160.3 | 1.25× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 35,893.0 | 44,661.0 | 1.24× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 665.2 | 827.3 | 1.24× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 480.4 | 597.3 | 1.24× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 480.7 | 597.6 | 1.24× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 217,931.7 | 270,783.7 | 1.24× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,093.0 | 10,050.8 | 1.24× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 481.6 | 598.0 | 1.24× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 662.5 | 822.6 | 1.24× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 666.0 | 824.9 | 1.24× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 664.8 | 822.5 | 1.24× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 664.4 | 820.5 | 1.24× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 664.8 | 820.4 | 1.23× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 63,286.2 | 78,042.6 | 1.23× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,302.5 | 1,601.2 | 1.23× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 10,733.2 | 13,182.9 | 1.23× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,394.6 | 7,853.3 | 1.23× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 781.6 | 957.5 | 1.23× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 4,097 × 128 | 3,535,664.6 | 4,325,583.7 | 1.22× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 693.9 | 846.6 | 1.22× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 794.2 | 966.8 | 1.22× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 4,097 × 128 | 3,661,127.6 | 4,453,190.0 | 1.22× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 119,906.7 | 145,528.0 | 1.21× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 660.1 | 800.6 | 1.21× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 660.6 | 800.7 | 1.21× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,233.0 | 8,758.2 | 1.21× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 10,698.3 | 12,931.3 | 1.21× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 100,687.0 | 121,285.0 | 1.20× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 787.3 | 948.1 | 1.20× slower |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 15,519.8 | 18,678.6 | 1.20× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 103,124.3 | 124,038.0 | 1.20× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 103,215.0 | 124,099.0 | 1.20× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,117.7 | 9,749.5 | 1.20× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 10,681.2 | 12,805.4 | 1.20× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,087.9 | 9,694.6 | 1.20× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 56,102.3 | 67,159.7 | 1.20× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 65,255.0 | 77,905.0 | 1.19× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 102,013.0 | 121,638.7 | 1.19× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 803.0 | 953.8 | 1.19× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 19,974.7 | 23,713.0 | 1.19× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,157.9 | 9,666.2 | 1.18× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 56,975.0 | 67,479.0 | 1.18× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 68,527.2 | 81,038.2 | 1.18× slower |
| Contour: isfinite all **NumPy wins** | 16,384 elements | 4,742.9 | 5,607.0 | 1.18× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,616.7 | 9,002.7 | 1.18× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,510.8 | 17,125.8 | 1.18× slower |
| logical and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,562.8 | 17,131.0 | 1.18× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,293.3 | 1,518.6 | 1.17× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 121,235.0 | 142,205.3 | 1.17× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 609,768.6 | 713,064.4 | 1.17× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 19,903.0 | 23,214.0 | 1.17× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 833.3 | 971.6 | 1.17× slower |
| Temporary arrays: add **NumPy wins** | 9,801 × 3, float64, matrix/matrix | 19,037.1 | 22,158.1 | 1.16× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,371.3 | 9,742.8 | 1.16× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 839.0 | 974.4 | 1.16× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 121,468.7 | 140,912.3 | 1.16× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,576.3 | 8,780.3 | 1.16× slower |
| logical and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,338.6 | 16,581.1 | 1.16× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 842.6 | 973.6 | 1.16× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,241.3 | 12,961.7 | 1.15× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,848.0 | 17,114.5 | 1.15× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,365.7 | 9,639.2 | 1.15× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,425.5 | 9,650.6 | 1.15× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,173.3 | 12,784.3 | 1.14× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,973.0 | 11,407.3 | 1.14× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 13,380.8 | 15,298.3 | 1.14× slower |
| Arguments: rollaxis start **NumPy wins** | 512 × 1 × 3, float64 | 691.8 | 790.6 | 1.14× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 123,556.8 | 141,065.6 | 1.14× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 694,353.3 | 792,693.3 | 1.14× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 679.0 | 773.1 | 1.14× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 48,893.3 | 55,502.3 | 1.14× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,471.6 | 9,616.3 | 1.14× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,512.9 | 16,470.6 | 1.13× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 120,150.7 | 135,968.0 | 1.13× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,420.6 | 1,602.8 | 1.13× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 235,581.3 | 265,659.3 | 1.13× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 13,367.8 | 15,074.4 | 1.13× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 146,955.3 | 164,569.7 | 1.12× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 147,135.7 | 164,526.4 | 1.12× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 12,887.1 | 14,405.3 | 1.12× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,986.3 | 11,161.4 | 1.12× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 49,978.0 | 55,786.3 | 1.12× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,383.8 | 6,006.3 | 1.12× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 50,198.0 | 55,959.0 | 1.11× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 12,978.0 | 14,454.1 | 1.11× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,886.7 | 16,573.7 | 1.11× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 121,183.7 | 134,667.7 | 1.11× slower |
| logical and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,808.3 | 16,449.0 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 155,490.0 | 172,691.0 | 1.11× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,383.3 | 9,305.6 | 1.11× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,414.1 | 9,338.5 | 1.11× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,864.7 | 16,472.1 | 1.11× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 123,196.7 | 136,417.0 | 1.11× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,343.2 | 5,913.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 50,533.7 | 55,922.7 | 1.11× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 157,767.0 | 174,583.0 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 50,430.7 | 55,800.3 | 1.11× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,429.2 | 9,320.4 | 1.11× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 70,985.6 | 78,380.2 | 1.10× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,440.5 | 1,590.4 | 1.10× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,452.9 | 9,330.0 | 1.10× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,310.9 | 28,981.4 | 1.10× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,994.2 | 16,494.4 | 1.10× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 154,053.2 | 169,169.2 | 1.10× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 62,495.0 | 68,415.0 | 1.09× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 49,569.7 | 54,204.7 | 1.09× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 123,725.0 | 134,912.4 | 1.09× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 156,056.0 | 170,025.0 | 1.09× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 7,685.7 | 8,372.5 | 1.09× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,731.7 | 10,600.6 | 1.09× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 512 × 32 | 25,756.7 | 28,043.7 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 3 × 9 | 154,644.3 | 168,173.7 | 1.09× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 7,645.4 | 8,303.5 | 1.09× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 146,205.7 | 158,687.4 | 1.09× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 3 × 9 | 154,989.3 | 168,108.7 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 19,941.4 | 21,625.0 | 1.08× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 796,003.0 | 862,480.3 | 1.08× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 981.5 | 1,063.3 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 20,056.0 | 21,717.1 | 1.08× slower |
| Temporary arrays: multiply **NumPy wins** | 9,801 elements, float64, vector/vector | 6,378.5 | 6,902.8 | 1.08× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 901.3 | 974.1 | 1.08× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 146,847.0 | 158,650.6 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 50,108.3 | 54,136.0 | 1.08× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,082.5 | 3,329.4 | 1.08× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,496.2 | 1,614.8 | 1.08× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,915.7 | 20,411.3 | 1.08× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 4,097 × 9 | 52,696.7 | 56,863.3 | 1.08× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 984.6 | 1,062.2 | 1.08× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 11,422.0 | 12,307.7 | 1.08× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 62,839.7 | 67,644.3 | 1.08× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,220.3 | 5,617.7 | 1.08× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 4,097 × 9 | 52,694.3 | 56,692.3 | 1.08× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 50,149.7 | 53,870.3 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 151,409.0 | 162,629.3 | 1.07× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,181.0 | 18,431.0 | 1.07× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 50,395.0 | 54,027.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 151,351.7 | 162,229.7 | 1.07× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 11,449.3 | 12,264.0 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 20,212.7 | 21,640.6 | 1.07× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 3 × 9 | 20,565.9 | 22,015.1 | 1.07× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 50,414.0 | 53,884.7 | 1.07× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 20,334.7 | 21,717.9 | 1.07× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 156,508.0 | 166,677.6 | 1.06× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,212.5 | 5,544.5 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 81.8 | 87.0 | 1.06× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,429.0 | 15,328.5 | 1.06× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 3 × 9 | 20,686.3 | 21,914.0 | 1.06× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 696.0 | 737.1 | 1.06× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 35,937 × 2 × 3 | 240,898.8 | 255,058.6 | 1.06× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 4,097 × 128 | 1,333,892.0 | 1,408,679.7 | 1.06× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 51,109.3 | 53,960.4 | 1.06× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 3 × 9 | 155,096.7 | 163,609.4 | 1.05× slower |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,774.7 | 9,255.4 | 1.05× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 824.1 | 867.8 | 1.05× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 3 × 9 | 154,808.0 | 162,884.7 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 19,879.6 | 20,916.6 | 1.05× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 39,291.0 | 41,338.0 | 1.05× slower |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 20,070.6 | 21,107.0 | 1.05× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 38,360.0 | 40,277.0 | 1.05× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 38,765.0 | 40,530.7 | 1.05× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 713.5 | 745.9 | 1.05× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 4,097 × 9 | 52,676.7 | 55,065.7 | 1.05× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 4,097 × 32 | 264,303.3 | 275,977.0 | 1.04× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 26,357.8 | 27,521.0 | 1.04× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 708.5 | 739.8 | 1.04× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,462.8 | 20,317.2 | 1.04× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 706.9 | 737.5 | 1.04× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 4,097 × 9 | 52,839.3 | 55,081.7 | 1.04× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 38,985.7 | 40,616.3 | 1.04× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 45,328.3 | 47,218.3 | 1.04× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 4,097 × 32 | 265,011.7 | 275,535.0 | 1.04× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 744.8 | 773.1 | 1.04× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 713.7 | 740.9 | 1.04× slower |
| Temporary arrays: subtract **NumPy wins** | 35,937 elements, float64, vector/scalar | 16,313.8 | 16,934.5 | 1.04× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 713.3 | 740.1 | 1.04× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 714.9 | 741.0 | 1.04× slower |
| argmin: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 222,176.4 | 230,043.7 | 1.04× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,393.8 | 14,903.1 | 1.04× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 20,379.0 | 21,094.9 | 1.04× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 70,876.2 | 73,319.6 | 1.03× slower |
| Temporary arrays: subtract **NumPy wins** | 9,801 elements, float64, vector/scalar | 4,611.4 | 4,769.8 | 1.03× slower |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 20,178.7 | 20,855.9 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 82.8 | 85.5 | 1.03× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 3 × 9 | 20,563.1 | 21,232.1 | 1.03× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 512 × 17 | 3,109.1 | 3,209.5 | 1.03× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 205,393.3 | 211,908.7 | 1.03× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first **NumPy wins** | 512 × 9 | 7,390.0 | 7,623.5 | 1.03× slower |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first **NumPy wins** | 512 × 3 × 9 | 20,662.7 | 21,304.6 | 1.03× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 46,128.4 | 47,543.7 | 1.03× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 124,544.4 | 128,181.0 | 1.03× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 840.5 | 864.8 | 1.03× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 124,318.4 | 127,854.2 | 1.03× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 45,418.0 | 46,612.0 | 1.03× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 719.5 | 738.2 | 1.03× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first **NumPy wins** | 512 × 9 | 7,647.2 | 7,813.6 | 1.02× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first **NumPy wins** | 512 × 9 | 7,634.8 | 7,800.1 | 1.02× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 4,097 × 32 | 262,950.0 | 268,581.0 | 1.02× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first **NumPy wins** | 512 × 9 | 7,489.4 | 7,646.8 | 1.02× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,865.2 | 15,177.4 | 1.02× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 20,798.5 | 21,235.2 | 1.02× slower |
| log **NumPy wins** | 1,024 elements | 6,173.7 | 6,292.4 | 1.02× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 118,494.2 | 120,745.6 | 1.02× slower |
| 2D reflected subtraction **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,311.0 | 3,362.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 83.2 | 84.5 | 1.02× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 46,627.7 | 47,264.0 | 1.01× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 125,147.2 | 126,583.8 | 1.01× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 89,154.3 | 90,100.8 | 1.01× slower |
| Contour: isfinite all **NumPy wins** | 10,000 elements | 3,336.2 | 3,371.1 | 1.01× slower |
| Contour: column slice add **NumPy wins** | 1,000 × 2, float64 | 1,164.6 | 1,176.6 | 1.01× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 167,335.4 | 168,936.2 | 1.01× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, int64 | 167,723.7 | 169,190.9 | 1.01× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, int64 | 166,439.1 | 167,662.6 | 1.01× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 20,239.0 | 20,366.5 | 1.01× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 122,229.0 | 122,990.7 | 1.01× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 4,097 × 32 | 264,225.0 | 265,792.3 | 1.01× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 861.4 | 866.5 | 1.01× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, int64 | 168,989.0 | 169,934.7 | 1.01× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,327.3 | 26,461.5 | 1.01× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 972.9 | 977.2 | 1.00× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 125,749.0 | 126,276.4 | 1.00× slower |
| argmin: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,248.8 | 4,265.7 | 1.00× slower |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first **NumPy wins** | 512 × 9 | 7,566.7 | 7,581.9 | 1.00× slower |
| 2D log finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 873.0 | 874.5 | 1.00× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 76,047.0 | 76,069.0 | 1.00× slower |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 607,717.0 | 607,665.7 | 1.00× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,457.8 | 20,451.8 | 1.00× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 11,653.7 | 11,649.1 | 1.00× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 3, float64 | 766.0 | 765.5 | 1.00× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 25,342.7 | 25,316.8 | 1.00× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,489.6 | 26,457.8 | 1.00× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 50,001.0 | 49,911.3 | 1.00× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,592.3 | 7,568.3 | 1.00× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 7,622.4 | 7,596.3 | 1.00× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,291.5 | 4,276.0 | 1.00× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 276,337.0 | 274,999.6 | 1.00× faster |
| 2D reflected multiplication | 48 × 64 int64, reversed, scalar 17 | 3,324.0 | 3,307.0 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 21,000.7 | 20,882.2 | 1.01× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,469.7 | 145,629.0 | 1.01× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,687.0 | 20,563.0 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 50,175.3 | 49,804.0 | 1.01× faster |
| arcsinh | 1,024 elements | 17,021.3 | 16,890.4 | 1.01× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 567,765.0 | 563,196.3 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 50,039.3 | 49,608.0 | 1.01× faster |
| Array protocol: len | 1,024 int64 elements | 47.6 | 47.1 | 1.01× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,572.3 | 145,276.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,792.5 | 40,427.0 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,746.2 | 12,620.4 | 1.01× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 75,328.7 | 74,564.3 | 1.01× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,805.5 | 1,787.0 | 1.01× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,314.2 | 5,259.9 | 1.01× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 150,582.0 | 149,022.7 | 1.01× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 9,008.3 | 8,911.0 | 1.01× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 125,298.4 | 123,899.3 | 1.01× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 4,097 × 3 | 12,914.4 | 12,764.1 | 1.01× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 125,149.2 | 123,693.2 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,403.9 | 11,269.9 | 1.01× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 279,012.3 | 275,581.6 | 1.01× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,592.3 | 13,420.7 | 1.01× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 50,359.3 | 49,695.0 | 1.01× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 124,656.2 | 123,009.3 | 1.01× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,170.1 | 9,046.9 | 1.01× faster |
| 2D reflected addition | 48 × 64 int64, reversed, scalar 17 | 3,353.0 | 3,307.0 | 1.01× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,409.0 | 35,908.3 | 1.01× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 39,745.0 | 39,186.0 | 1.01× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 18,967.7 | 18,700.3 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,707.5 | 27,311.4 | 1.01× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 39,802.0 | 39,227.3 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 47.3 | 46.6 | 1.01× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 36,492.3 | 35,963.7 | 1.01× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 166,405.9 | 163,976.9 | 1.01× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,280.2 | 5,201.6 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,493.0 | 7,379.7 | 1.02× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,379.7 | 56,510.7 | 1.02× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 125,109.7 | 123,214.8 | 1.02× faster |
| pow | 1,024 elements | 16,705.3 | 16,449.7 | 1.02× faster |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 990.0 | 974.6 | 1.02× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 168,996.0 | 166,313.6 | 1.02× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 125,367.6 | 123,365.1 | 1.02× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 150,896.7 | 148,377.0 | 1.02× faster |
| power | 1,024 elements | 16,734.8 | 16,437.8 | 1.02× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 70,046.6 | 68,793.0 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,577.3 | 7,441.1 | 1.02× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 4,097 × 3 | 13,012.2 | 12,773.4 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,257.5 | 40,478.5 | 1.02× faster |
| stack: rank 3, bool, reversed, axis=3 | 4,097 × 3 × 5 | 39,789.7 | 39,031.7 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,062.0 | 49,103.5 | 1.02× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 39,812.0 | 39,049.3 | 1.02× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 5, float64 | 901.8 | 884.4 | 1.02× faster |
| sinh | 1,024 elements | 13,955.1 | 13,683.8 | 1.02× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 19,956.4 | 19,555.3 | 1.02× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 52,302.0 | 51,207.7 | 1.02× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,611.7 | 38,753.7 | 1.02× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 7,780.9 | 7,611.1 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,440.0 | 49,335.5 | 1.02× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,845.4 | 19,407.4 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,002.0 | 24,448.7 | 1.02× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,332,430.4 | 1,302,721.0 | 1.02× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 10,465.5 | 10,226.3 | 1.02× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 39,693.0 | 38,743.3 | 1.02× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 18,973.6 | 18,511.4 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,941.5 | 24,325.0 | 1.03× faster |
| stack: rank 3, bool, contiguous, axis=3 | 4,097 × 3 × 5 | 39,942.3 | 38,944.0 | 1.03× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 166,995.3 | 162,756.1 | 1.03× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 170,356.3 | 166,009.8 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,611.2 | 10,337.8 | 1.03× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 34,968.4 | 34,058.3 | 1.03× faster |
| arctan | 1,024 elements | 6,243.7 | 6,080.6 | 1.03× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 172,059.5 | 167,475.6 | 1.03× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 19,989.4 | 19,454.0 | 1.03× faster |
| expm1 | 1,024 elements | 7,470.9 | 7,260.2 | 1.03× faster |
| log10 | 1,024 elements | 9,431.2 | 9,164.5 | 1.03× faster |
| log1p | 1,024 elements | 8,382.4 | 8,139.2 | 1.03× faster |
| asarray | 3 elements | 92.0 | 89.3 | 1.03× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,144.1 | 19,555.3 | 1.03× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,602.0 | 1,555.0 | 1.03× faster |
| arcsin | 1,024 elements | 6,226.8 | 6,041.8 | 1.03× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 33,271.0 | 32,252.3 | 1.03× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,918.4 | 19,287.7 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,483.0 | 20,785.5 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 19,645.0 | 19,003.1 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,897.9 | 17,306.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,315.0 | 24,463.5 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,634.9 | 18,004.0 | 1.04× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 973.0 | 939.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,635.5 | 20,871.5 | 1.04× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,439.5 | 5,246.6 | 1.04× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,575.7 | 55,524.3 | 1.04× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,945.3 | 19,233.0 | 1.04× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 583,295.0 | 562,439.0 | 1.04× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,591.6 | 8,270.8 | 1.04× faster |
| stack: rank 3, bool, inner step, axis=3 | 4,097 × 3 × 5 | 40,633.3 | 39,113.3 | 1.04× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,566.0 | 24,606.5 | 1.04× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 854.0 | 821.4 | 1.04× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,942.5 | 16,292.0 | 1.04× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 16,355.2 | 15,724.7 | 1.04× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,455.2 | 5,243.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,493.9 | 20,656.0 | 1.04× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,310,172.3 | 1,258,396.3 | 1.04× faster |
| argmax: axis=0, width 9, float64, packed, periodic | 512 × 9 | 5,308.6 | 5,097.7 | 1.04× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,817.5 | 4,625.7 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,966.5 | 18,211.0 | 1.04× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,986.0 | 23,964.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,731.5 | 20,835.0 | 1.04× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,107.5 | 1,061.6 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,000.5 | 17,242.0 | 1.04× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,239.9 | 1,187.0 | 1.04× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,809.4 | 31,405.0 | 1.04× faster |
| tan | 1,024 elements | 8,103.2 | 7,755.0 | 1.04× faster |
| argmax: axis=0, width 9, float64, reversed, periodic | 512 × 9 | 5,304.9 | 5,076.8 | 1.04× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 40,736.7 | 38,947.6 | 1.05× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,844.8 | 4,631.7 | 1.05× faster |
| arctan2 | 1,024 elements | 16,702.4 | 15,958.0 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 7,724.4 | 7,375.1 | 1.05× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 7,697.8 | 7,347.9 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,953.9 | 19,041.0 | 1.05× faster |
| minimum | 35,937 × 1, float64 | 14,550.2 | 13,882.9 | 1.05× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,516.4 | 5,257.0 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,568.7 | 21,494.5 | 1.05× faster |
| argmax: axis=0, width 9, float64, stepped, periodic | 512 × 9 | 5,470.5 | 5,209.7 | 1.05× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 4,593.7 | 4,373.8 | 1.05× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 125,563.9 | 119,472.7 | 1.05× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,843.9 | 4,608.3 | 1.05× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 125,174.3 | 118,938.9 | 1.05× faster |
| sin | 1,024 elements | 6,808.8 | 6,468.4 | 1.05× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 125,562.5 | 119,188.1 | 1.05× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 723.8 | 687.0 | 1.05× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 124,756.6 | 118,403.2 | 1.05× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 512 × 32 | 19,078.8 | 18,089.8 | 1.05× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,563.2 | 9,047.5 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 62,959.8 | 59,548.3 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,279.5 | 10,668.2 | 1.06× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 585,328.7 | 553,320.3 | 1.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,108.5 | 19,953.5 | 1.06× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,515.6 | 5,208.4 | 1.06× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,320.6 | 3,134.9 | 1.06× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 192,077.4 | 181,081.0 | 1.06× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 933.5 | 879.5 | 1.06× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 944.0 | 887.5 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,843.3 | 10,190.4 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 69,307.3 | 65,086.2 | 1.06× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 996.5 | 935.5 | 1.07× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 13,277.0 | 12,458.9 | 1.07× faster |
| arccos | 1,024 elements | 6,335.2 | 5,943.8 | 1.07× faster |
| argmax: axis=0, width 9, float64, stepped, irregular | 512 × 9 | 5,494.0 | 5,153.0 | 1.07× faster |
| argmax: axis=0, width 8, float64, reversed, periodic | 512 × 8 | 4,854.2 | 4,551.2 | 1.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,311.5 | 6,851.6 | 1.07× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 7,452.2 | 6,977.6 | 1.07× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 6,288.0 | 5,882.5 | 1.07× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,457.9 | 16,324.0 | 1.07× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,118.0 | 17,869.5 | 1.07× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,274.7 | 18,947.4 | 1.07× faster |
| argmax: axis=0, width 8, float64, reversed, irregular | 512 × 8 | 4,861.9 | 4,538.3 | 1.07× faster |
| argmax: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,218.5 | 4,870.4 | 1.07× faster |
| stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 33,156.3 | 30,897.7 | 1.07× faster |
| exp | 1,024 elements | 6,030.0 | 5,617.6 | 1.07× faster |
| argmin: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,532.1 | 2,352.0 | 1.08× faster |
| stack: rank 3, bool, contiguous, axis=0 | 4,097 × 3 × 5 | 6,300.0 | 5,847.3 | 1.08× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 512 × 32 | 19,544.7 | 18,128.0 | 1.08× faster |
| argmax: axis=0, width 8, float64, packed, periodic | 512 × 8 | 4,884.2 | 4,523.9 | 1.08× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,897.4 | 9,163.7 | 1.08× faster |
| argmax: axis=0, width 4, float64, packed, irregular | 512 × 4 | 2,541.8 | 2,350.4 | 1.08× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 645.9 | 597.1 | 1.08× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,035.5 | 17,592.6 | 1.08× faster |
| log2 | 1,024 elements | 7,457.5 | 6,889.7 | 1.08× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,497.5 | 1,383.1 | 1.08× faster |
| argmax: axis=0, width 9, float64, reversed, irregular | 512 × 9 | 5,539.5 | 5,107.2 | 1.08× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 2,156.4 | 1,986.8 | 1.09× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,875.7 | 9,083.3 | 1.09× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 33,337.3 | 30,661.7 | 1.09× faster |
| Arguments: trace axes offset | 512 × 3 × 4, offset=1 | 9,216.2 | 8,467.3 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,539.6 | 36,323.2 | 1.09× faster |
| sin out **Below 2.0×** | 512 elements | 4,003.0 | 3,675.4 | 1.09× faster |
| argmin: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,566.0 | 2,353.5 | 1.09× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 2,177.7 | 1,994.4 | 1.09× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,075.9 | 1,900.7 | 1.09× faster |
| argmax: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,274.7 | 4,816.5 | 1.10× faster |
| argmax: axis=0, width 9, float64, packed, irregular | 512 × 9 | 5,584.1 | 5,094.6 | 1.10× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 755,087.4 | 688,796.6 | 1.10× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 266.8 | 243.3 | 1.10× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,729.0 | 21,624.5 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,014.9 | 19,145.5 | 1.10× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,073.4 | 977.3 | 1.10× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 84,210.3 | 76,617.3 | 1.10× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,215.0 | 10,202.0 | 1.10× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,242.3 | 10,219.0 | 1.10× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,478.5 | 6,794.5 | 1.10× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 29,022.0 | 26,327.0 | 1.10× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 508.0 | 460.8 | 1.10× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,060.2 | 4,585.3 | 1.10× faster |
| argmin: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,616.1 | 2,366.0 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 153,130.7 | 138,395.3 | 1.11× faster |
| argmax: axis=0, width 4, float64, reversed, irregular | 512 × 4 | 2,603.7 | 2,349.5 | 1.11× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 75,261.3 | 67,892.7 | 1.11× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,610.3 | 3,256.8 | 1.11× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 7,656.5 | 6,906.4 | 1.11× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 295,863.1 | 266,669.1 | 1.11× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 490.3 | 441.6 | 1.11× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 85,141.7 | 76,657.3 | 1.11× faster |
| Array method: tolist | 3 elements | 124.8 | 112.4 | 1.11× faster |
| Array method: transpose | 3 elements | 249.7 | 224.7 | 1.11× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 535.8 | 481.7 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 146,327.3 | 131,548.3 | 1.11× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 444.9 | 399.9 | 1.11× faster |
| argmax: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,616.1 | 2,349.8 | 1.11× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 1,966.5 | 1,766.0 | 1.11× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 151,403.3 | 135,921.6 | 1.11× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,336,464.7 | 1,199,115.7 | 1.11× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 35,225.7 | 31,603.0 | 1.11× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,198,152.0 | 1,074,678.0 | 1.11× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,196.9 | 2,867.0 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 50,020.3 | 44,840.3 | 1.12× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 82,725.3 | 74,068.7 | 1.12× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 17,041.4 | 15,256.3 | 1.12× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,318.7 | 5,656.0 | 1.12× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 74,420.0 | 66,614.4 | 1.12× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 146,690.4 | 131,244.3 | 1.12× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,306.7 | 15,484.1 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 50,073.3 | 44,790.3 | 1.12× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,368.6 | 8,375.7 | 1.12× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 2,209.7 | 1,974.6 | 1.12× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 17,290.6 | 15,450.8 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 50,200.3 | 44,851.0 | 1.12× faster |
| cos | 1,024 elements | 7,564.5 | 6,757.9 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 759,568.6 | 677,393.0 | 1.12× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 692,969.3 | 617,705.0 | 1.12× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 50,158.0 | 44,696.7 | 1.12× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 11,669.1 | 10,395.2 | 1.12× faster |
| argmin: axis=0, width 4, float64, packed, periodic | 512 × 4 | 2,618.6 | 2,331.9 | 1.12× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 512 × 8 | 5,192.0 | 4,618.4 | 1.12× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 6,351.0 | 5,649.0 | 1.12× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 19,953.2 | 17,744.9 | 1.12× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,204,169.4 | 1,070,797.2 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 136.9 | 121.7 | 1.12× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,939.9 | 1,724.1 | 1.13× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 464.1 | 412.2 | 1.13× faster |
| argmax: axis=0, width 4, float64, reversed, periodic | 512 × 4 | 2,648.1 | 2,351.1 | 1.13× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 17,300.7 | 15,358.0 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.4 | 110.4 | 1.13× faster |
| argmax: axis=0, width 8, float64, packed, irregular | 512 × 8 | 5,092.9 | 4,513.9 | 1.13× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 76,415.3 | 67,727.3 | 1.13× faster |
| Array method: transpose | 1,024 elements | 234.2 | 207.6 | 1.13× faster |
| fmin: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,101.7 | 976.3 | 1.13× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 512 × 8 | 5,166.1 | 4,576.1 | 1.13× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 453.3 | 401.0 | 1.13× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,746.0 | 10,384.0 | 1.13× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,199,140.8 | 1,059,444.0 | 1.13× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 19,895.1 | 17,558.4 | 1.13× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,197,704.0 | 1,056,189.6 | 1.13× faster |
| Arguments: identity dtype | 512 × 512, int64 | 42,395.4 | 37,379.4 | 1.13× faster |
| Array method: tobytes | 1,024 elements | 218.6 | 192.7 | 1.13× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 239,791.0 | 211,174.0 | 1.14× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,133.6 | 17,706.3 | 1.14× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 20,076.7 | 17,594.3 | 1.14× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,197.4 | 5,424.9 | 1.14× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,315,973.0 | 2,900,549.0 | 1.14× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 85,068.7 | 74,336.7 | 1.14× faster |
| argmin: axis=0, width 8, float64, reversed, periodic | 4,097 × 8 | 38,466.7 | 33,593.0 | 1.15× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 2,218.4 | 1,933.4 | 1.15× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 512 × 64 | 48,805.3 | 42,485.3 | 1.15× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 30,284.5 | 26,280.7 | 1.15× faster |
| argmin: axis=0, width 17, float64, packed, periodic | 4,097 × 17 | 100,805.3 | 87,478.0 | 1.15× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 442.6 | 384.0 | 1.15× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,450,977.0 | 1,257,010.7 | 1.15× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 477.4 | 413.6 | 1.15× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,330.6 | 2,884.8 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 139.7 | 120.9 | 1.15× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,336.7 | 6,353.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 283.6 | 245.5 | 1.16× faster |
| argmin: axis=0, width 17, float64, reversed, irregular | 4,097 × 17 | 102,076.7 | 88,286.0 | 1.16× faster |
| argmin: axis=0, width 8, float64, packed, irregular | 4,097 × 8 | 39,096.7 | 33,794.0 | 1.16× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 365,232.9 | 315,632.7 | 1.16× faster |
| argmin: axis=0, width 8, float64, packed, periodic | 4,097 × 8 | 38,853.7 | 33,550.7 | 1.16× faster |
| subtract | 1,024 elements | 635.7 | 548.5 | 1.16× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 512 × 32 | 20,324.0 | 17,534.7 | 1.16× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 512 × 32 | 20,856.2 | 17,980.2 | 1.16× faster |
| Array method: reshape | 1,024 elements | 207.8 | 179.1 | 1.16× faster |
| Array method: tolist | 1,024 elements | 13,762.5 | 11,860.7 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 5,465.9 | 4,709.7 | 1.16× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 9,849.4 | 8,484.4 | 1.16× faster |
| argmin: axis=0, width 17, float64, packed, irregular | 4,097 × 17 | 103,202.7 | 88,756.7 | 1.16× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,448.7 | 6,396.1 | 1.16× faster |
| argmin: axis=0, width 8, float64, reversed, irregular | 4,097 × 8 | 39,381.0 | 33,808.0 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 139.7 | 119.9 | 1.17× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,451.1 | 4,674.6 | 1.17× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 4,476.0 | 3,826.1 | 1.17× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 10,016.7 | 8,560.6 | 1.17× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 212,183.4 | 181,276.8 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.8 | 150.2 | 1.17× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,604.7 | 3,933.1 | 1.17× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 341,215.2 | 291,406.9 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,773.7 | 2,367.5 | 1.17× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 9,891.4 | 8,425.1 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 127.3 | 108.3 | 1.18× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 2,205.2 | 1,874.9 | 1.18× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,975.0 | 9,319.3 | 1.18× faster |
| argmin: axis=0, width 9, float64, stepped, periodic | 4,097 × 9 | 56,177.6 | 47,701.6 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 5,541.2 | 4,704.5 | 1.18× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 4,523.4 | 3,839.6 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 7,487.7 | 6,354.8 | 1.18× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 209,907.9 | 178,120.0 | 1.18× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 4,581.3 | 3,886.9 | 1.18× faster |
| argmin: axis=0, width 9, float64, packed, periodic | 4,097 × 9 | 45,524.0 | 38,622.6 | 1.18× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 84,218.3 | 71,440.4 | 1.18× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 7,379.1 | 6,256.9 | 1.18× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 84,245.7 | 71,416.3 | 1.18× faster |
| argmin: axis=0, width 9, float64, stepped, irregular | 4,097 × 9 | 57,150.7 | 48,436.7 | 1.18× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 365,105.3 | 309,035.2 | 1.18× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 7,423.3 | 6,281.0 | 1.18× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 10,041.1 | 8,492.4 | 1.18× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 3,914.2 | 3,308.4 | 1.18× faster |
| argmin: axis=0, width 17, float64, reversed, periodic | 4,097 × 17 | 103,408.3 | 87,385.3 | 1.18× faster |
| argmin: axis=0, width 9, float64, packed, irregular | 4,097 × 9 | 45,536.3 | 38,478.3 | 1.18× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 264,162.0 | 223,208.0 | 1.18× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 7,542.9 | 6,370.6 | 1.18× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,600.0 | 4,726.1 | 1.18× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 84,910.3 | 71,584.3 | 1.19× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 9,856.0 | 8,298.8 | 1.19× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 82,772.7 | 69,654.7 | 1.19× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 110,890.0 | 93,226.0 | 1.19× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,857.7 | 3,243.1 | 1.19× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 83,698.3 | 70,319.7 | 1.19× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 4,097 × 4 | 20,547.7 | 17,253.0 | 1.19× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 2,239.5 | 1,879.9 | 1.19× faster |
| argmin: axis=0, width 9, float64, reversed, irregular | 4,097 × 9 | 46,063.0 | 38,654.3 | 1.19× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 9,842.8 | 8,257.4 | 1.19× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 3,946.7 | 3,310.1 | 1.19× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,002.3 | 9,222.0 | 1.19× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 264,952.0 | 221,940.0 | 1.19× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 5,523.5 | 4,624.2 | 1.19× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 3,172.4 | 2,655.8 | 1.19× faster |
| argmin: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,188.5 | 1,831.8 | 1.19× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 109,959.3 | 92,023.3 | 1.19× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 262,811.4 | 219,847.0 | 1.20× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,337.0 | 4,461.2 | 1.20× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 4,656.5 | 3,891.2 | 1.20× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,094.4 | 2,584.8 | 1.20× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 526,582.2 | 439,448.2 | 1.20× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,434,706.3 | 2,863,242.0 | 1.20× faster |
| divmod | 1,024 elements | 10,094.4 | 8,411.4 | 1.20× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 433.8 | 361.4 | 1.20× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 10,208.8 | 8,500.9 | 1.20× faster |
| Arguments: norm keepdims | 512 × 3, float64 | 11,421.5 | 9,503.5 | 1.20× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 13,461.4 | 11,199.9 | 1.20× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 13,489.8 | 11,208.5 | 1.20× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,371.5 | 4,462.3 | 1.20× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 263,345.7 | 218,736.7 | 1.20× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,196.0 | 1,823.1 | 1.20× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 5,668.3 | 4,694.1 | 1.21× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 4,097 × 4 | 20,711.5 | 17,150.3 | 1.21× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,780.2 | 8,098.1 | 1.21× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,199.5 | 1,820.4 | 1.21× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,704.1 | 9,686.1 | 1.21× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 7,478.0 | 6,182.5 | 1.21× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,091.0 | 1,727.7 | 1.21× faster |
| argmax: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,240.1 | 1,847.1 | 1.21× faster |
| 2D reflected true division | 48 × 64 int64, reversed, scalar 17 | 4,791.9 | 3,947.5 | 1.21× faster |
| argmax: axis=0, width 3, float64, packed, periodic | 512 × 3 | 2,222.4 | 1,828.6 | 1.22× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 9, float64 | 1,080.7 | 889.0 | 1.22× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 512 × 32 | 26,368.0 | 21,691.0 | 1.22× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 576 × 2 × 3 | 3,409.5 | 2,803.9 | 1.22× faster |
| fmax: paired column views, independent, allocate | 512 rows, parent width 8, float64 | 1,083.7 | 890.8 | 1.22× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 23,168.3 | 19,037.5 | 1.22× faster |
| argmin: axis=0, width 3, float64, reversed, irregular | 512 × 3 | 2,246.4 | 1,845.0 | 1.22× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 72,332.0 | 59,406.8 | 1.22× faster |
| Array method: tobytes | 3 elements | 106.8 | 87.5 | 1.22× faster |
| argmin: axis=0, width 9, float64, reversed, periodic | 4,097 × 9 | 46,721.0 | 38,229.4 | 1.22× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 7,445.4 | 6,087.8 | 1.22× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,816.8 | 3,933.0 | 1.22× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 10,137.6 | 8,272.4 | 1.23× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,692.2 | 11,159.3 | 1.23× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 994.5 | 810.5 | 1.23× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 65,445.9 | 53,327.8 | 1.23× faster |
| argmin: axis=0, width 17, float64, stepped, periodic | 4,097 × 17 | 120,054.7 | 97,780.7 | 1.23× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 46,313.2 | 37,717.1 | 1.23× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,369.5 | 6,001.1 | 1.23× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,506.3 | 10,171.8 | 1.23× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 1,956.7 | 1,591.1 | 1.23× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 944.0 | 767.5 | 1.23× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 7,492.8 | 6,088.9 | 1.23× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 512 × 128 | 123,213.0 | 100,090.7 | 1.23× faster |
| argmax: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,272.4 | 1,844.7 | 1.23× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 107,309.0 | 86,973.3 | 1.23× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 512 × 128 | 121,447.0 | 98,356.3 | 1.23× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 276,559.3 | 223,807.3 | 1.24× faster |
| argmax: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,276.5 | 1,842.3 | 1.24× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,433.6 | 6,008.6 | 1.24× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,747.4 | 11,112.0 | 1.24× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 88,515.3 | 71,440.7 | 1.24× faster |
| argmax: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,301.3 | 1,856.2 | 1.24× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 30,272.6 | 24,410.6 | 1.24× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 277,631.0 | 223,854.7 | 1.24× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,679.0 | 6,994.6 | 1.24× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 555.4 | 447.6 | 1.24× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 30,327.6 | 24,437.4 | 1.24× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 566,311.7 | 456,240.6 | 1.24× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 512 × 64 | 49,637.3 | 39,978.3 | 1.24× faster |
| argmin: axis=0, width 3, float64, stepped, irregular | 512 × 3 | 2,289.0 | 1,841.6 | 1.24× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,271.8 | 11,469.9 | 1.24× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 14,221.2 | 11,420.0 | 1.25× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 512 × 32 | 25,810.3 | 20,719.0 | 1.25× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 556,095.6 | 445,618.2 | 1.25× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 5,769.3 | 4,621.3 | 1.25× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, bool | 464.4 | 371.4 | 1.25× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,117.1 | 9,678.4 | 1.25× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 512 × 64 | 50,835.4 | 40,559.0 | 1.25× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 5,845.0 | 4,658.6 | 1.25× faster |
| argmin: axis=0, width 3, float64, packed, irregular | 512 × 3 | 2,278.8 | 1,814.6 | 1.26× faster |
| argmin: axis=0, width 3, float64, reversed, periodic | 512 × 3 | 2,278.2 | 1,813.0 | 1.26× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,125.2 | 13,626.6 | 1.26× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 512 × 128 | 122,417.0 | 97,351.3 | 1.26× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 512 × 64 | 62,777.0 | 49,922.7 | 1.26× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,199.3 | 13,676.7 | 1.26× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 2,858.7 | 2,270.2 | 1.26× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 512 × 128 | 123,262.3 | 97,773.7 | 1.26× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,732.7 | 6,914.5 | 1.26× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 114,380.0 | 90,492.0 | 1.26× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 13,716.1 | 10,845.7 | 1.26× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 2,888.2 | 2,283.4 | 1.26× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 2,011.1 | 1,589.5 | 1.27× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,691.1 | 3,707.3 | 1.27× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 4,097 × 64 | 794,322.0 | 627,586.3 | 1.27× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,060.0 | 837.5 | 1.27× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 512 × 128 | 120,106.7 | 94,781.0 | 1.27× faster |
| Contour: isfinite all | 4,096 elements | 1,946.6 | 1,532.4 | 1.27× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,549.9 | 1,219.8 | 1.27× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 692.3 | 543.5 | 1.27× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,351,257.2 | 1,059,332.2 | 1.28× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 512 × 128 | 120,842.7 | 94,687.3 | 1.28× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 97,052.3 | 75,877.3 | 1.28× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 13,867.9 | 10,833.2 | 1.28× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 585,545.0 | 457,277.0 | 1.28× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,773.6 | 10,741.5 | 1.28× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 576 × 2 × 3 | 3,397.2 | 2,649.2 | 1.28× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,782.8 | 4,508.3 | 1.28× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 10,317.4 | 8,037.2 | 1.28× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 956.5 | 745.1 | 1.28× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,821.8 | 4,531.8 | 1.28× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 6,277.3 | 4,880.2 | 1.29× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 202,802.8 | 157,187.4 | 1.29× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 570,264.2 | 441,385.0 | 1.29× faster |
| argmin: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,391.5 | 1,849.9 | 1.29× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 13,803.1 | 10,676.6 | 1.29× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,361,718.2 | 1,053,005.2 | 1.29× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 701.3 | 542.0 | 1.29× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 554,983.2 | 428,922.6 | 1.29× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,177.7 | 2,455.7 | 1.29× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,149.7 | 1,661.3 | 1.29× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 10,356.6 | 7,999.5 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 146,484.0 | 113,071.3 | 1.30× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,665.5 | 11,318.3 | 1.30× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 98,196.0 | 75,665.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 50,094.4 | 38,594.4 | 1.30× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 53,055.3 | 40,866.3 | 1.30× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 7,897.7 | 6,081.7 | 1.30× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,828.8 | 3,706.3 | 1.30× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 7,835.3 | 6,013.3 | 1.30× faster |
| argmin: axis=0, width 17, float64, stepped, irregular | 4,097 × 17 | 121,399.0 | 93,126.0 | 1.30× faster |
| Arguments: ravel multi index modes | 8 elements | 983.8 | 753.9 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,339.0 | 38,545.7 | 1.31× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,523.0 | 9,581.4 | 1.31× faster |
| argmax: axis=0, width 3, float64, stepped, periodic | 512 × 3 | 2,397.7 | 1,834.2 | 1.31× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 52,472.3 | 40,129.6 | 1.31× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,375.3 | 69,046.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,548.1 | 9,581.1 | 1.31× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 6, float64 | 296,188.2 | 226,096.5 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 19,882.2 | 15,169.7 | 1.31× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,695.6 | 44,775.0 | 1.31× faster |
| Array method: reshape | 3 elements | 207.5 | 158.2 | 1.31× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 596,899.3 | 454,877.7 | 1.31× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,234.2 | 2,464.5 | 1.31× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 90,687.3 | 69,058.7 | 1.31× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,408.0 | 68,845.0 | 1.31× faster |
| integer divide | 1,024 elements, int64 | 2,368.4 | 1,801.2 | 1.31× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 9,042.6 | 6,875.3 | 1.32× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 90,777.0 | 69,013.7 | 1.32× faster |
| argmin: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,223.1 | 2,448.7 | 1.32× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 24,845.3 | 18,853.7 | 1.32× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 512 × 64 | 52,348.6 | 39,705.0 | 1.32× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 6,339.6 | 4,808.4 | 1.32× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,060.9 | 9,146.6 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 149,198.0 | 113,074.4 | 1.32× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,589.0 | 1,203.0 | 1.32× faster |
| square | 3 elements | 378.4 | 286.4 | 1.32× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,310.7 | 7,791.7 | 1.32× faster |
| argmin: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,254.8 | 2,458.0 | 1.32× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 10,333.7 | 7,793.0 | 1.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 31,469.4 | 23,725.4 | 1.33× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 69,433.7 | 52,338.3 | 1.33× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,897.7 | 11,228.2 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 20,113.9 | 15,154.1 | 1.33× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 588,175.3 | 443,110.3 | 1.33× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,313.9 | 5,508.8 | 1.33× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 211,366.1 | 159,158.6 | 1.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 9,083.9 | 6,829.5 | 1.33× faster |
| argmin: axis=0, width 8, float64, stepped, irregular | 4,097 × 8 | 57,351.3 | 43,074.7 | 1.33× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 31,377.5 | 23,562.0 | 1.33× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 69,981.7 | 52,547.4 | 1.33× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,196.5 | 9,906.1 | 1.33× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,403.0 | 52,091.7 | 1.33× faster |
| argmin: axis=0, width 64, float64, stepped, periodic | 512 × 64 | 63,025.3 | 47,284.3 | 1.33× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,882.7 | 52,391.3 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 497,756.4 | 373,157.6 | 1.33× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,262.1 | 2,443.8 | 1.33× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 5,942.7 | 4,448.9 | 1.34× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 9,094.9 | 6,807.4 | 1.34× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 2,637.5 | 1,972.5 | 1.34× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 67,020.7 | 50,021.3 | 1.34× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 31,786.4 | 23,721.5 | 1.34× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 25,243.0 | 18,836.7 | 1.34× faster |
| integer true divide | 1,024 elements, int64 | 2,414.2 | 1,800.8 | 1.34× faster |
| ceil | 1,024 elements | 600.7 | 447.6 | 1.34× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 595.5 | 443.1 | 1.34× faster |
| argmax: axis=0, width 4, float64, stepped, periodic | 512 × 4 | 3,247.5 | 2,412.1 | 1.35× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, bool | 499.7 | 371.1 | 1.35× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 9,179.6 | 6,814.5 | 1.35× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 268.3 | 199.2 | 1.35× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,051.6 | 8,944.8 | 1.35× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 31,694.2 | 23,492.6 | 1.35× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 14,835.0 | 10,995.4 | 1.35× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 50,975.7 | 37,779.3 | 1.35× faster |
| Arguments: empty dtype | 8 × 3, int64 | 263.1 | 194.8 | 1.35× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 631,834.2 | 467,360.0 | 1.35× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 17,156.5 | 12,661.7 | 1.35× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 25,460.3 | 18,787.0 | 1.36× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 50,170.0 | 37,015.3 | 1.36× faster |
| Arguments: astype copy | 512 × 3, float64 | 159.1 | 117.2 | 1.36× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 14,904.1 | 10,943.5 | 1.36× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,192.1 | 1,609.1 | 1.36× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,482.0 | 66,380.3 | 1.36× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 539,078.5 | 395,437.2 | 1.36× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 2,694.7 | 1,975.1 | 1.36× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 330.2 | 242.0 | 1.36× faster |
| sqrt | 1,024 elements | 1,174.7 | 860.4 | 1.37× faster |
| argmax: axis=0, width 4, float64, stepped, irregular | 512 × 4 | 3,298.7 | 2,416.0 | 1.37× faster |
| Column-major output: add | 16 × 8, float64, transposed | 545.8 | 399.4 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 146,060.0 | 106,867.3 | 1.37× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 12,555.0 | 9,184.3 | 1.37× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 327.9 | 239.8 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 146,134.3 | 106,852.7 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,844.9 | 14,510.1 | 1.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,420.4 | 1,769.7 | 1.37× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,312.6 | 5,345.9 | 1.37× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 50,040.7 | 36,571.0 | 1.37× faster |
| argmin: axis=0, width 8, float64, stepped, periodic | 4,097 × 8 | 57,610.7 | 42,094.3 | 1.37× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,700.3 | 66,225.0 | 1.37× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,723.4 | 10,744.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,499.5 | 1,094.0 | 1.37× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 67,649.3 | 49,324.7 | 1.37× faster |
| Output reuse: divide: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, float64 | 220,300.1 | 160,321.7 | 1.37× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 12,648.8 | 9,203.5 | 1.37× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 50,275.0 | 36,578.7 | 1.37× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 92,413.3 | 67,176.3 | 1.38× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 94,295.3 | 68,435.6 | 1.38× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 31,452.2 | 22,820.3 | 1.38× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,387.3 | 65,580.0 | 1.38× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 25,704.7 | 18,649.3 | 1.38× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 519.2 | 376.4 | 1.38× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 550.3 | 398.9 | 1.38× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 520,402.7 | 377,065.0 | 1.38× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 577,118.4 | 417,940.8 | 1.38× faster |
| Arguments: astype copy | 8 × 3, float64 | 145.5 | 105.4 | 1.38× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 7,542.5 | 5,458.8 | 1.38× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,671.7 | 65,622.3 | 1.38× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,364.5 | 987.5 | 1.38× faster |
| Array method: ravel | 1,024 elements | 139.4 | 100.8 | 1.38× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 9,083.5 | 6,557.7 | 1.39× faster |
| Column-major output: square | 15 × 9, float64, transposed | 643.3 | 463.6 | 1.39× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 31,684.8 | 22,802.6 | 1.39× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 569,750.4 | 409,707.6 | 1.39× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 577,011.2 | 414,906.8 | 1.39× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,767.3 | 8,453.8 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,060.0 | 14,407.1 | 1.39× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,814.5 | 9,196.9 | 1.39× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 31,304.7 | 22,453.1 | 1.39× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 12,882.1 | 9,237.4 | 1.39× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,353.0 | 968.0 | 1.40× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 8,109.3 | 5,801.4 | 1.40× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 64,687.6 | 46,268.0 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 65,060.3 | 46,493.7 | 1.40× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 514.6 | 367.6 | 1.40× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,332.3 | 5,235.9 | 1.40× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 9,252.4 | 6,604.8 | 1.40× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,419.0 | 47,375.3 | 1.40× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 657.2 | 468.6 | 1.40× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,034.4 | 10,713.5 | 1.40× faster |
| Array method: ravel | 3 elements | 139.6 | 99.4 | 1.40× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 11,842.2 | 8,410.3 | 1.41× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 31,616.0 | 22,448.5 | 1.41× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 8,146.4 | 5,778.5 | 1.41× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 9,248.6 | 6,558.8 | 1.41× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 11,959.0 | 8,474.7 | 1.41× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 65,234.0 | 46,152.0 | 1.41× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,164.7 | 17,794.4 | 1.41× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 68,037.7 | 48,101.7 | 1.41× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,251.5 | 884.0 | 1.42× faster |
| arange: float stop | 10,000 elements | 5,495.0 | 3,874.1 | 1.42× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,096.4 | 3,591.4 | 1.42× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 649.2 | 457.3 | 1.42× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,850,722.2 | 1,303,218.4 | 1.42× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,639.1 | 8,897.8 | 1.42× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 1,905.9 | 1,341.3 | 1.42× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 435.0 | 306.0 | 1.42× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 660,336.6 | 464,624.9 | 1.42× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,337,756.2 | 941,002.2 | 1.42× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 25,100.7 | 17,639.7 | 1.42× faster |
| floor | 1,024 elements | 603.1 | 423.7 | 1.42× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,575.1 | 8,828.0 | 1.42× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 73,566.0 | 51,635.0 | 1.42× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,162.4 | 1,517.5 | 1.42× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,332.2 | 4,442.1 | 1.43× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 73,619.0 | 51,628.0 | 1.43× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,369,976.4 | 960,205.0 | 1.43× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 73,684.7 | 51,623.0 | 1.43× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 68,248.4 | 47,783.7 | 1.43× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,425.7 | 63,261.0 | 1.43× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 25,289.3 | 17,674.7 | 1.43× faster |
| arange: integer step float dtype | 10,000 elements | 5,481.5 | 3,827.1 | 1.43× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,110.5 | 5,659.0 | 1.43× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 66,906.7 | 46,668.7 | 1.43× faster |
| float64 | scalar 3 | 132.2 | 92.2 | 1.43× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 2,165.4 | 1,510.0 | 1.43× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 5,058.7 | 3,526.6 | 1.43× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 69,920.7 | 48,683.0 | 1.44× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 11,960.6 | 8,327.3 | 1.44× faster |
| Contour: same column | 40 × 2, float64 | 233.3 | 162.4 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 50,441.3 | 35,100.3 | 1.44× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 680.1 | 473.1 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 146,399.7 | 101,833.3 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 74,269.3 | 51,615.7 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 146,343.3 | 101,685.3 | 1.44× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,109.1 | 5,632.6 | 1.44× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 9,451.9 | 6,565.0 | 1.44× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,601.1 | 1,111.0 | 1.44× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 318.3 | 220.8 | 1.44× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 50,139.0 | 34,768.0 | 1.44× faster |
| float64 | scalar 1,024 | 132.3 | 91.7 | 1.44× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 31,315.5 | 21,701.8 | 1.44× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 14,934.4 | 10,340.8 | 1.44× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 11,948.2 | 8,269.9 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,482.1 | 5,175.9 | 1.45× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,217.6 | 9,828.5 | 1.45× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,165.0 | 4,260.8 | 1.45× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,275.5 | 5,714.0 | 1.45× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 31,519.0 | 21,757.9 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 74,346.7 | 51,318.0 | 1.45× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 74,411.4 | 51,258.7 | 1.45× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,294.0 | 62,192.7 | 1.45× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 66,832.7 | 46,018.4 | 1.45× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 25,555.0 | 17,596.0 | 1.45× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 12,777.0 | 8,795.4 | 1.45× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,397.0 | 961.0 | 1.45× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 12,466.1 | 8,573.6 | 1.45× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 66,840.4 | 45,967.7 | 1.45× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 31,250.5 | 21,487.8 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 19,909.9 | 13,685.9 | 1.45× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,079,361.2 | 741,440.8 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 74,555.4 | 51,181.3 | 1.46× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 31,474.9 | 21,589.3 | 1.46× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 90,572.4 | 62,107.7 | 1.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 90,308.0 | 61,917.7 | 1.46× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 12,529.9 | 8,589.9 | 1.46× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,171.9 | 5,595.9 | 1.46× faster |
| Output reuse: divide: rank 2, column divisor, left **Below 2.0×** | 35,937 × 8, float64 | 341,975.4 | 234,167.4 | 1.46× faster |
| isfinite | 1,024 elements | 613.7 | 420.0 | 1.46× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 339.4 | 232.2 | 1.46× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,876.2 | 8,812.3 | 1.46× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,106.1 | 3,494.4 | 1.46× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,082.7 | 5,529.9 | 1.46× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 566.7 | 387.7 | 1.46× faster |
| arange: descending float | 10,000 elements | 5,556.8 | 3,801.6 | 1.46× faster |
| stack: rank 2, bool, contiguous, axis=0 | 4,097 × 3 | 2,955.6 | 2,020.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 50,053.3 | 34,207.0 | 1.46× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 75,078.0 | 51,272.0 | 1.46× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 946.0 | 645.9 | 1.46× faster |
| arange: fractional step | 10,000 elements | 5,559.9 | 3,795.4 | 1.46× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 1,382,901.0 | 943,724.6 | 1.47× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 66,872.7 | 45,599.0 | 1.47× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 67,552.0 | 46,044.7 | 1.47× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,097,860.2 | 748,147.0 | 1.47× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 14,200.7 | 9,676.3 | 1.47× faster |
| argmin: axis=0, width 2, float64, packed, periodic | 512 × 2 | 2,032.7 | 1,384.7 | 1.47× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 14,426.1 | 9,809.6 | 1.47× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,260.0 | 5,613.4 | 1.47× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 12,671.2 | 8,601.4 | 1.47× faster |
| Output reuse: greater equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,329.6 | 5,648.8 | 1.47× faster |
| Contour: bound column add | 1,000 × 2, float64 | 813.0 | 551.3 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 146,092.7 | 99,063.7 | 1.47× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 14,533.0 | 9,854.0 | 1.47× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,246.2 | 3,557.1 | 1.47× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 10,199.4 | 6,913.2 | 1.48× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 427.1 | 289.5 | 1.48× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 642,125.8 | 435,199.5 | 1.48× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,288.1 | 10,357.1 | 1.48× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,377.5 | 932.5 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 146,131.7 | 98,924.7 | 1.48× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,092.5 | 9,539.9 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 50,482.3 | 34,172.3 | 1.48× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,534.0 | 3,068.8 | 1.48× faster |
| arange: float dtype | 10,000 elements | 5,509.9 | 3,729.2 | 1.48× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 16,774.7 | 11,344.0 | 1.48× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 10,144.2 | 6,859.6 | 1.48× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 16,724.5 | 11,309.1 | 1.48× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 849,718.5 | 574,251.3 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,252.7 | 13,681.6 | 1.48× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 5,064.7 | 3,419.4 | 1.48× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 8,503.9 | 5,737.6 | 1.48× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,277.9 | 861.5 | 1.48× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 10,093.0 | 6,800.9 | 1.48× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 8,317.3 | 5,602.0 | 1.48× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,557.9 | 9,128.4 | 1.49× faster |
| Column-major output: add | 15 × 9, float64, transposed | 699.4 | 470.8 | 1.49× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 828,008.7 | 557,321.3 | 1.49× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,275.4 | 10,275.3 | 1.49× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 10,194.3 | 6,855.7 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 19,975.6 | 13,430.2 | 1.49× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 12,699.8 | 8,535.0 | 1.49× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,096,891.4 | 736,996.8 | 1.49× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 920.9 | 618.6 | 1.49× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 305,912.6 | 205,336.6 | 1.49× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 14,569.8 | 9,779.5 | 1.49× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 656,304.2 | 440,419.8 | 1.49× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,494.5 | 1,002.9 | 1.49× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 14,414.6 | 9,673.0 | 1.49× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 831,112.5 | 557,716.0 | 1.49× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 14,541.1 | 9,756.5 | 1.49× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 8,580.1 | 5,755.8 | 1.49× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 10,135.8 | 6,796.1 | 1.49× faster |
| argmin: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,913.5 | 1,280.9 | 1.49× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 305,203.2 | 204,186.8 | 1.49× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,099.2 | 1,403.4 | 1.50× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,490.1 | 5,002.8 | 1.50× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,585.0 | 7,733.9 | 1.50× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 1,101,372.4 | 735,129.0 | 1.50× faster |
| Column-major output: less | 99 × 331, float64, transposed | 8,498.9 | 5,666.9 | 1.50× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 362,551.8 | 241,568.0 | 1.50× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,978.1 | 3,314.5 | 1.50× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 10,081.5 | 6,703.8 | 1.50× faster |
| argmax: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,939.2 | 1,288.9 | 1.50× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 14,582.8 | 9,691.4 | 1.50× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 872,456.0 | 579,674.4 | 1.51× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 10,124.0 | 6,725.2 | 1.51× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,414.6 | 5,588.2 | 1.51× faster |
| zeros | 1,024 elements | 270.7 | 179.7 | 1.51× faster |
| argmax: axis=0, width 2, float64, packed, periodic | 512 × 2 | 1,903.9 | 1,263.5 | 1.51× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 5,026.2 | 3,332.3 | 1.51× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 445.9 | 295.5 | 1.51× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 8,371.0 | 5,545.3 | 1.51× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,270.6 | 3,490.8 | 1.51× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 839,841.4 | 556,072.9 | 1.51× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, bool | 453.8 | 300.4 | 1.51× faster |
| true divide | 1,024 elements | 941.4 | 623.3 | 1.51× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,518.5 | 2,329.3 | 1.51× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,520.8 | 5,639.1 | 1.51× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 653,067.7 | 432,046.1 | 1.51× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,712.7 | 5,758.4 | 1.51× faster |
| argmax: axis=0, width 2, float64, reversed, periodic | 512 × 2 | 1,916.2 | 1,266.4 | 1.51× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 669.7 | 442.4 | 1.51× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 10,251.5 | 6,770.5 | 1.51× faster |
| Array method: all | 1,024 elements | 1,257.9 | 830.8 | 1.51× faster |
| divide | 1,024 elements | 946.6 | 624.9 | 1.51× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 856,900.6 | 565,628.0 | 1.51× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,271.5 | 9,413.1 | 1.52× faster |
| Arguments: ravel multi index modes | 512 elements | 3,653.4 | 2,407.1 | 1.52× faster |
| argmin: axis=0, width 2, float64, packed, irregular | 512 × 2 | 1,972.6 | 1,299.4 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,245.1 | 13,335.0 | 1.52× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,929.2 | 1,270.2 | 1.52× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,656.7 | 5,697.1 | 1.52× faster |
| sqrt out **Below 2.0×** | 512 elements | 798.1 | 525.1 | 1.52× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,724.3 | 5,738.3 | 1.52× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 462,710.9 | 304,127.2 | 1.52× faster |
| Output reuse: equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,292.5 | 5,448.8 | 1.52× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,312.4 | 9,393.5 | 1.52× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 751.6 | 493.2 | 1.52× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,546.7 | 5,607.9 | 1.52× faster |
| Output reuse: less **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,471.3 | 5,556.5 | 1.52× faster |
| Output reuse: not equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,237.1 | 5,398.7 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,427.4 | 4,865.6 | 1.53× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 313,511.2 | 205,349.6 | 1.53× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 4,498.7 | 2,945.3 | 1.53× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 35,937 elements, float64, two vectors, strided third column | 99,580.2 | 65,156.0 | 1.53× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 25,485.3 | 16,673.0 | 1.53× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 11,745.5 | 7,679.8 | 1.53× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 161,727.3 | 105,684.0 | 1.53× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,760.7 | 8,989.5 | 1.53× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 4,516.1 | 2,942.0 | 1.54× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 8,623.0 | 5,616.9 | 1.54× faster |
| integer negative | 1,024 elements, int64 | 511.9 | 333.3 | 1.54× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 4,306.1 | 2,802.2 | 1.54× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,757.2 | 10,898.5 | 1.54× faster |
| Output reuse: greater **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,732.0 | 5,677.5 | 1.54× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,678.3 | 5,633.6 | 1.54× faster |
| argmin: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,926.8 | 1,250.5 | 1.54× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 1,961.3 | 1,272.9 | 1.54× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 14,667.7 | 9,518.8 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,385.0 | 898.0 | 1.54× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, bool | 661.5 | 428.5 | 1.54× faster |
| argmin: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 1,941.2 | 1,257.3 | 1.54× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 555.9 | 359.9 | 1.54× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,763.2 | 10,852.1 | 1.54× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 10,230.4 | 6,616.2 | 1.55× faster |
| argmin: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 1,959.3 | 1,266.7 | 1.55× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 10,182.1 | 6,580.7 | 1.55× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 8,965.6 | 5,792.4 | 1.55× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 76,492.0 | 49,378.6 | 1.55× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,292.9 | 834.1 | 1.55× faster |
| iterable | 1,024 elements | 129.0 | 83.1 | 1.55× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,137.5 | 6,533.5 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 7,649.6 | 4,929.2 | 1.55× faster |
| Contour: add row in-place | 31 × 3, float64 | 969.7 | 624.4 | 1.55× faster |
| normalize | 1,024 elements | 2,687.1 | 1,730.0 | 1.55× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 8,450.0 | 5,440.2 | 1.55× faster |
| Output reuse: less equal **Below 2.0×** | 99 × 331, float64, column-major input and output | 8,663.2 | 5,575.9 | 1.55× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 2,500.4 | 1,608.9 | 1.55× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,307.4 | 3,414.7 | 1.55× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 157,957.0 | 101,540.7 | 1.56× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,755.8 | 5,628.1 | 1.56× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 4,627.3 | 2,973.1 | 1.56× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,141.9 | 1,375.3 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,152.1 | 3,306.5 | 1.56× faster |
| minimum | 512 × 1, float64 | 621.4 | 398.7 | 1.56× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 18,945.0 | 12,143.6 | 1.56× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 771.9 | 494.7 | 1.56× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 8,884.0 | 5,692.5 | 1.56× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 28,467.1 | 18,239.7 | 1.56× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 5,102.5 | 3,265.5 | 1.56× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,214.4 | 4,616.6 | 1.56× faster |
| Arguments: full array fill | 8 × 3, float64 | 677.3 | 433.4 | 1.56× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 18,883.2 | 12,080.3 | 1.56× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 7,247.1 | 4,633.3 | 1.56× faster |
| Contour: add row in-place | 32 × 3, float64 | 978.8 | 625.6 | 1.56× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 493,686.8 | 315,330.2 | 1.57× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 383,051.9 | 244,360.4 | 1.57× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 2,521.8 | 1,607.5 | 1.57× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,274.5 | 3,359.9 | 1.57× faster |
| Arguments: empty dtype | 512 × 3, int64 | 322.7 | 205.5 | 1.57× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,316.1 | 837.9 | 1.57× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 568.5 | 361.4 | 1.57× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 527,395.4 | 335,232.6 | 1.57× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,132.4 | 6,436.9 | 1.57× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,003.6 | 1,272.9 | 1.57× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,162.3 | 6,451.7 | 1.58× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 151,953.3 | 96,446.3 | 1.58× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 586.2 | 371.8 | 1.58× faster |
| Contour: add row in-place | 36 × 2, float64 | 961.5 | 608.4 | 1.58× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,103.2 | 3,228.8 | 1.58× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 4,392.1 | 2,777.9 | 1.58× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 551.0 | 348.4 | 1.58× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,142.1 | 6,410.5 | 1.58× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 76,667.7 | 48,444.3 | 1.58× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 8,933.6 | 5,644.6 | 1.58× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 157,313.3 | 99,358.7 | 1.58× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 314,585.5 | 198,506.5 | 1.58× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,013,385.8 | 1,900,917.0 | 1.59× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 6,270.7 | 3,955.5 | 1.59× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,325.5 | 835.9 | 1.59× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,329.4 | 838.3 | 1.59× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 4,568.2 | 2,877.3 | 1.59× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 134,881.0 | 84,948.7 | 1.59× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,639.0 | 4,810.5 | 1.59× faster |
| in-place floor divide | 1,024 elements | 1,877.0 | 1,181.6 | 1.59× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 61,134.4 | 38,349.0 | 1.59× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,767.4 | 8,634.0 | 1.59× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 7,685.9 | 4,812.2 | 1.60× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,327.8 | 831.3 | 1.60× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,883.3 | 8,681.6 | 1.60× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,281.5 | 801.0 | 1.60× faster |
| Column-major output: less | 128 × 256, float64, transposed | 9,042.0 | 5,650.2 | 1.60× faster |
| iterable | 3 elements | 133.4 | 83.3 | 1.60× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 75,395.6 | 47,088.7 | 1.60× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 75,328.7 | 46,971.0 | 1.60× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,340.4 | 834.6 | 1.61× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 10,871.8 | 6,769.4 | 1.61× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,389.3 | 7,712.8 | 1.61× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,047.7 | 3,141.6 | 1.61× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 261,713.5 | 162,753.6 | 1.61× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 134,771.0 | 83,796.3 | 1.61× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 2,848.0 | 1,770.4 | 1.61× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 581,008.0 | 360,952.2 | 1.61× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 550,082.0 | 341,683.0 | 1.61× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 314,325.5 | 195,227.9 | 1.61× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,393.0 | 865.0 | 1.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,056.2 | 654.1 | 1.61× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,948.6 | 5,541.6 | 1.61× faster |
| arange: bool | 1 elements | 274.2 | 169.8 | 1.61× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 12,419.4 | 7,690.1 | 1.61× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 260,798.5 | 161,434.0 | 1.62× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 538,287.4 | 332,908.2 | 1.62× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,172.1 | 5,664.9 | 1.62× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,271.4 | 1,402.5 | 1.62× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 557.5 | 344.1 | 1.62× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,463.2 | 902.8 | 1.62× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 11,913.2 | 7,345.5 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 604.4 | 371.8 | 1.63× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,395.1 | 856.9 | 1.63× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 101,977.0 | 62,569.6 | 1.63× faster |
| Contour: add row in-place | 40 × 2, float64 | 998.4 | 611.4 | 1.63× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,397.9 | 855.4 | 1.63× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 133,526.7 | 81,693.7 | 1.63× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 11,964.3 | 7,317.3 | 1.64× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 489.2 | 299.2 | 1.64× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,035.0 | 7,356.7 | 1.64× faster |
| integer add | 1,024 elements, int64 | 606.8 | 370.7 | 1.64× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 548,920.0 | 334,938.4 | 1.64× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 327,446.5 | 199,582.7 | 1.64× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 540,601.2 | 329,342.8 | 1.64× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,097.0 | 7,368.5 | 1.64× faster |
| arange: bool | 2 elements | 282.9 | 172.3 | 1.64× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 554,161.6 | 337,096.6 | 1.64× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 15,436.1 | 9,384.6 | 1.64× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 558,085.8 | 338,486.2 | 1.65× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,756.5 | 5,310.4 | 1.65× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,003.7 | 7,882.7 | 1.65× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,590.5 | 4,583.2 | 1.66× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 10,740.1 | 6,478.3 | 1.66× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,980.5 | 7,824.2 | 1.66× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 135,379.6 | 81,550.3 | 1.66× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,479.5 | 890.6 | 1.66× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 556,927.0 | 335,187.4 | 1.66× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,603.7 | 4,575.2 | 1.66× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,280.0 | 1,370.4 | 1.66× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, bool | 715.6 | 429.5 | 1.67× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 343,538.8 | 206,119.4 | 1.67× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 35,556.2 | 21,327.8 | 1.67× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,419.9 | 6,249.0 | 1.67× faster |
| Array method: astype | 1,024 elements | 768.8 | 460.6 | 1.67× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 20,591.3 | 12,332.9 | 1.67× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 6,315.8 | 3,780.4 | 1.67× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 467.4 | 279.6 | 1.67× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 386,041.1 | 230,902.5 | 1.67× faster |
| arange: integer step float dtype | 576 elements | 736.1 | 440.0 | 1.67× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,280.9 | 1,362.1 | 1.67× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 20,602.2 | 12,296.7 | 1.68× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,118.1 | 12,577.4 | 1.68× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 700.9 | 416.9 | 1.68× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 52,601.0 | 31,253.0 | 1.68× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 5,579.7 | 3,313.7 | 1.68× faster |
| Output reuse: floor **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,438.4 | 6,198.8 | 1.68× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 576.9 | 342.4 | 1.68× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,033.0 | 612.8 | 1.69× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,040.7 | 617.1 | 1.69× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 316,332.6 | 187,443.2 | 1.69× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 52,726.3 | 31,237.6 | 1.69× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 4,522.5 | 2,678.9 | 1.69× faster |
| add | 3 elements | 368.8 | 218.4 | 1.69× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 4,509.4 | 2,669.9 | 1.69× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,234.6 | 730.2 | 1.69× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,355.5 | 801.5 | 1.69× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 154,990.0 | 91,615.3 | 1.69× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 314,300.9 | 185,756.9 | 1.69× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 154,864.7 | 91,525.3 | 1.69× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 108,137.6 | 63,814.3 | 1.69× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,960.1 | 1,156.5 | 1.69× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,367.8 | 3,756.5 | 1.70× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,295.1 | 1,352.2 | 1.70× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,618.9 | 3,310.1 | 1.70× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 107,986.3 | 63,537.3 | 1.70× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 923.1 | 542.9 | 1.70× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,471.0 | 864.9 | 1.70× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,510.3 | 12,632.4 | 1.70× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,652.9 | 3,317.6 | 1.70× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 551.4 | 323.4 | 1.70× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,281.0 | 751.0 | 1.71× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 4,568.2 | 2,675.3 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,353.5 | 792.0 | 1.71× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 484.2 | 282.7 | 1.71× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 931.4 | 543.4 | 1.71× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 6,246.3 | 3,643.0 | 1.71× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 42,596.3 | 24,830.8 | 1.72× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,157.2 | 3,587.6 | 1.72× faster |
| stack: rank 3, bool, contiguous, axis=0 | 576 × 3 × 5 | 2,721.1 | 1,584.6 | 1.72× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,736.9 | 3,339.0 | 1.72× faster |
| isinf | 1,024 elements | 610.3 | 355.1 | 1.72× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 717.4 | 417.4 | 1.72× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,480.7 | 861.0 | 1.72× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 8, float64/float64 | 379,171.4 | 220,333.8 | 1.72× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 674.7 | 391.9 | 1.72× faster |
| integer operator.negative | 1,024 elements, int64 | 557.8 | 323.9 | 1.72× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,850.4 | 12,676.6 | 1.72× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 380,230.3 | 220,579.7 | 1.72× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 2,725.0 | 1,580.5 | 1.72× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 425,847.7 | 246,698.7 | 1.73× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 551.4 | 319.4 | 1.73× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 381,135.8 | 220,697.1 | 1.73× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 426,721.8 | 247,029.5 | 1.73× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 35,937 × 1, float64/float64 | 381,014.4 | 220,559.1 | 1.73× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,583.6 | 6,704.5 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 666.0 | 385.3 | 1.73× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 4,949.4 | 2,863.1 | 1.73× faster |
| empty | 3 elements | 167.0 | 96.6 | 1.73× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 7,162.0 | 4,141.4 | 1.73× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 35,937 × 1, float64/float64 | 426,538.4 | 246,636.4 | 1.73× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 35,937 × 1 by 9, float64/float64 | 426,954.0 | 246,875.6 | 1.73× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,959.5 | 2,866.5 | 1.73× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 10,115.8 | 5,846.1 | 1.73× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 466.1 | 269.1 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 812.5 | 469.0 | 1.73× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 469,449.8 | 270,944.5 | 1.73× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,131.5 | 1,230.1 | 1.73× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,301.1 | 3,058.8 | 1.73× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,124.0 | 12,762.0 | 1.73× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,624.2 | 2,090.0 | 1.73× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,187.3 | 3,565.7 | 1.74× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,390.3 | 21,529.2 | 1.74× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 444.5 | 255.9 | 1.74× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,552.6 | 12,396.3 | 1.74× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 37,383.7 | 21,501.6 | 1.74× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,528.5 | 1,454.3 | 1.74× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 691.3 | 397.3 | 1.74× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,783.5 | 3,321.2 | 1.74× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 21,572.2 | 12,386.8 | 1.74× faster |
| Array method: max | 1,024 elements | 685.9 | 393.8 | 1.74× faster |
| zeros | 3 elements | 169.2 | 97.0 | 1.74× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,229.7 | 12,732.3 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 5,025.4 | 2,877.8 | 1.75× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 13,823.5 | 7,914.4 | 1.75× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 13,191.9 | 7,552.8 | 1.75× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 155,595.7 | 89,059.9 | 1.75× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 17,474.7 | 10,001.2 | 1.75× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,139.7 | 1,224.3 | 1.75× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 **Below 2.0×** | 4,097 elements | 5,808.9 | 3,320.9 | 1.75× faster |
| arange: integer step | 10,000 elements | 3,419.8 | 1,955.0 | 1.75× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,045.4 | 5,733.1 | 1.75× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 1,613.5 | 920.5 | 1.75× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,119,245.4 | 1,209,014.6 | 1.75× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 7,402.9 | 4,220.5 | 1.75× faster |
| sinh | 3 elements | 403.3 | 229.9 | 1.75× faster |
| random.rand | 1,024 elements | 6,260.2 | 3,567.2 | 1.75× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,246.5 | 3,559.3 | 1.76× faster |
| nvarray | 3 elements | 169.0 | 96.3 | 1.76× faster |
| integer maximum | 1,024 elements, int64 | 627.4 | 357.1 | 1.76× faster |
| arctan | 3 elements | 381.9 | 217.3 | 1.76× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 13,917.7 | 7,920.1 | 1.76× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 4,187.6 | 2,382.8 | 1.76× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 4,187.8 | 2,382.0 | 1.76× faster |
| Output reuse: absolute **Below 2.0×** | 99 × 331, float64, column-major input and output | 10,054.7 | 5,716.4 | 1.76× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 **Below 2.0×** | 4,097 elements | 6,198.7 | 3,518.9 | 1.76× faster |
| integer operator.add | 1,024 elements, int64 | 673.7 | 382.2 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 12,425.7 | 7,048.1 | 1.76× faster |
| logical and: int64 / float scalar first | 10,000 elements | 13,806.1 | 7,824.3 | 1.76× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 156,466.2 | 88,663.4 | 1.76× faster |
| Array method: min | 1,024 elements | 709.7 | 402.1 | 1.77× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 37,574.8 | 21,260.6 | 1.77× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 17,457.7 | 9,867.4 | 1.77× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,148.7 | 1,214.4 | 1.77× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 346,676.1 | 195,901.9 | 1.77× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 757.2 | 427.5 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 12,491.7 | 7,052.5 | 1.77× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,059.7 | 12,441.9 | 1.77× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,158.1 | 1,216.1 | 1.77× faster |
| size | 3 elements | 218.0 | 122.8 | 1.78× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 6,811.1 | 3,835.4 | 1.78× faster |
| size | 1,024 elements | 218.0 | 122.7 | 1.78× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 1,643.5 | 924.5 | 1.78× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 740.9 | 416.6 | 1.78× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,905.7 | 4,444.2 | 1.78× faster |
| Arguments: repeat counts | 8 × 3, float64 | 873.9 | 491.2 | 1.78× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,960.7 | 1,101.6 | 1.78× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 427,070.8 | 239,917.4 | 1.78× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,120.9 | 629.7 | 1.78× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 4,718.6 | 2,650.1 | 1.78× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 22,242.5 | 12,482.5 | 1.78× faster |
| arcsinh | 3 elements | 412.6 | 231.5 | 1.78× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 688.7 | 386.4 | 1.78× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 6,866.4 | 3,852.4 | 1.78× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,799.6 | 3,251.2 | 1.78× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,558.2 | 11,523.6 | 1.78× faster |
| subtract | 3 elements | 367.9 | 206.2 | 1.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 31,380.2 | 17,579.6 | 1.79× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 11,472.5 | 6,424.0 | 1.79× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 365,040.6 | 204,344.8 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 31,481.5 | 17,615.7 | 1.79× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 946.9 | 529.7 | 1.79× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,501.1 | 4,195.7 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 31,243.5 | 17,460.1 | 1.79× faster |
| logical and: int64 / float scalar | 10,000 elements | 13,987.6 | 7,816.2 | 1.79× faster |
| multiply | 3 elements | 368.5 | 205.8 | 1.79× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 112,026.6 | 62,518.0 | 1.79× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 24,681.7 | 13,761.3 | 1.79× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,466.0 | 6,948.7 | 1.79× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 12,625.3 | 7,034.4 | 1.79× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,614.6 | 1,456.2 | 1.80× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,090,008.4 | 1,163,428.0 | 1.80× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,378,160.4 | 767,151.8 | 1.80× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 90,229.3 | 50,200.0 | 1.80× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 90,339.6 | 50,225.0 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 31,452.0 | 17,475.0 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,551.4 | 1,417.5 | 1.80× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 90,408.6 | 50,225.9 | 1.80× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 12,713.1 | 7,058.5 | 1.80× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,310.3 | 5,167.0 | 1.80× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 11,519.5 | 6,390.7 | 1.80× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 1,947.7 | 1,080.1 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,128.1 | 2,843.6 | 1.80× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 90,518.3 | 50,193.7 | 1.80× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,108,662.4 | 1,169,159.2 | 1.80× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 2,508.2 | 1,390.6 | 1.80× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 24,663.0 | 13,670.7 | 1.80× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,285.0 | 2,928.5 | 1.80× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 90,551.3 | 50,174.3 | 1.80× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 6,820.1 | 3,776.0 | 1.81× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 365,847.2 | 202,464.2 | 1.81× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 7,509.4 | 4,153.6 | 1.81× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 323,901.3 | 178,997.1 | 1.81× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 2,524.2 | 1,393.5 | 1.81× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,610.3 | 11,350.6 | 1.82× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 5,131.7 | 2,825.7 | 1.82× faster |
| negative | 1,024 elements | 554.0 | 304.8 | 1.82× faster |
| where | 1,024 elements | 1,711.1 | 941.3 | 1.82× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,473.9 | 6,860.7 | 1.82× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,552.2 | 5,802.5 | 1.82× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,380.2 | 55,086.3 | 1.82× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 261,310.3 | 143,159.0 | 1.83× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 3,304.0 | 1,809.1 | 1.83× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 261,247.6 | 143,015.3 | 1.83× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 23,303.8 | 12,719.9 | 1.83× faster |
| arctan2 | 3 elements | 405.1 | 221.1 | 1.83× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 112,808.2 | 61,541.2 | 1.83× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, bool | 662.1 | 360.5 | 1.84× faster |
| Output reuse: bitwise and **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,877.9 | 7,010.6 | 1.84× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 6,937.8 | 3,776.1 | 1.84× faster |
| Output reuse: bitwise xor **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,820.1 | 6,974.3 | 1.84× faster |
| log1p | 3 elements | 386.0 | 209.7 | 1.84× faster |
| expm1 | 3 elements | 382.1 | 207.5 | 1.84× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,369.5 | 743.3 | 1.84× faster |
| Arguments: empty like shape | 8 × 3, float64 | 377.8 | 204.6 | 1.85× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 5,701.1 | 3,087.5 | 1.85× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 691.6 | 374.3 | 1.85× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,439.0 | 777.7 | 1.85× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 3,682.9 | 1,989.2 | 1.85× faster |
| Output reuse: bitwise or **Below 2.0×** | 99 × 331, int64, column-major input and output | 12,905.5 | 6,968.2 | 1.85× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 5,747.5 | 3,103.3 | 1.85× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 462,818.4 | 249,660.2 | 1.85× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 9 by 512 × 1, float64/float64 | 7,486.9 | 4,037.1 | 1.85× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,508.1 | 6,737.6 | 1.86× faster |
| Column-major output: add | 99 × 331, float64, transposed | 13,718.5 | 7,389.5 | 1.86× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 946.7 | 509.9 | 1.86× faster |
| Output reuse: Temporary arrays: stack **Below 2.0×** | 9,801 elements, float64, two vectors, strided third column | 34,957.5 | 18,812.8 | 1.86× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 5,688.8 | 3,061.2 | 1.86× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 3,299.5 | 1,773.6 | 1.86× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 5,715.1 | 3,071.3 | 1.86× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 9, float64/float64 | 7,554.8 | 4,057.2 | 1.86× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 12,467.4 | 6,691.4 | 1.86× faster |
| Arguments: tobytes order | 512 × 3, float64 | 945.4 | 507.2 | 1.86× faster |
| empty | 1,024 elements | 216.8 | 116.3 | 1.86× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 2,632.3 | 1,411.6 | 1.86× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,155.7 | 619.3 | 1.87× faster |
| frombuffer.writable | 1,024 elements | 252.8 | 135.4 | 1.87× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 333.6 | 178.6 | 1.87× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,317.2 | 3,381.4 | 1.87× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 12,828.1 | 6,858.3 | 1.87× faster |
| Contour: isfinite all | 2,048 elements | 1,495.9 | 798.9 | 1.87× faster |
| integer minimum | 1,024 elements, int64 | 633.8 | 338.4 | 1.87× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 512 × 1 by 8, float64/float64 | 6,881.9 | 3,673.0 | 1.87× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 36,105.1 | 19,238.1 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, int64, column-major input and output | 13,116.8 | 6,986.2 | 1.88× faster |
| signbit | 1,024 elements | 553.6 | 294.7 | 1.88× faster |
| log10 | 3 elements | 391.6 | 208.4 | 1.88× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 5,789.8 | 3,079.4 | 1.88× faster |
| log2 | 3 elements | 387.5 | 206.0 | 1.88× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 544.7 | 289.5 | 1.88× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 6,336.0 | 3,365.4 | 1.88× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 35,239.6 | 18,703.5 | 1.88× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 5,723.0 | 3,037.1 | 1.88× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 25,679.7 | 13,626.3 | 1.88× faster |
| less | 1,024 elements | 546.4 | 289.7 | 1.89× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 2,661.0 | 1,410.2 | 1.89× faster |
| sin out **Below 2.0×** | 8 elements | 428.7 | 227.2 | 1.89× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 3,263.4 | 1,728.8 | 1.89× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,279.0 | 1,736.4 | 1.89× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,080.7 | 14,864.4 | 1.89× faster |
| rint | 1,024 elements | 659.5 | 348.9 | 1.89× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 13,709.5 | 7,252.2 | 1.89× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,016.0 | 1,066.0 | 1.89× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 6,347.0 | 3,355.9 | 1.89× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 9,853.0 | 5,202.7 | 1.89× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,280.2 | 1,731.2 | 1.89× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 604.4 | 318.9 | 1.90× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,445.4 | 762.0 | 1.90× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 3,724.7 | 1,963.3 | 1.90× faster |
| Output reuse: 2D less with column and row broadcast **Below 2.0×** | 8 by 512 × 1, float64/float64 | 6,776.4 | 3,571.2 | 1.90× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,357.8 | 17,043.4 | 1.90× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 13,217.6 | 6,959.5 | 1.90× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 32,398.6 | 17,034.8 | 1.90× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 5,836.4 | 3,066.4 | 1.90× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,036.5 | 6,841.0 | 1.91× faster |
| arcsin | 3 elements | 381.5 | 200.0 | 1.91× faster |
| Column-major output: add | 128 × 256, int64, transposed | 13,919.9 | 7,295.6 | 1.91× faster |
| log | 3 elements | 381.0 | 199.7 | 1.91× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 742,961.0 | 389,216.6 | 1.91× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 13,373.5 | 7,000.0 | 1.91× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 13,279.8 | 6,950.5 | 1.91× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,122.9 | 6,858.8 | 1.91× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,230.1 | 1,165.0 | 1.91× faster |
| frombuffer.writable | 3 elements | 252.0 | 131.4 | 1.92× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 13,855.5 | 7,226.3 | 1.92× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,461.4 | 761.8 | 1.92× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,488.4 | 12,241.9 | 1.92× faster |
| exp | 3 elements | 381.3 | 198.6 | 1.92× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 260,581.7 | 135,685.6 | 1.92× faster |
| Column-major output: add | 99 × 331, int64, transposed | 13,386.8 | 6,969.0 | 1.92× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,176.8 | 612.3 | 1.92× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 6,335.4 | 3,296.4 | 1.92× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 602.2 | 313.3 | 1.92× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 373,019.0 | 194,002.0 | 1.92× faster |
| less equal | 1,024 elements | 556.3 | 289.2 | 1.92× faster |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 926.1 | 481.1 | 1.93× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 13,992.0 | 7,266.6 | 1.93× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 628,280.8 | 326,161.6 | 1.93× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,477.5 | 766.4 | 1.93× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 25,183.2 | 13,062.6 | 1.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,601.1 | 830.5 | 1.93× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 373,864.0 | 193,890.0 | 1.93× faster |
| equal | 1,024 elements | 554.9 | 287.6 | 1.93× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 5,865.5 | 3,039.7 | 1.93× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 622.2 | 322.4 | 1.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,209.3 | 626.6 | 1.93× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 601.7 | 311.6 | 1.93× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 958.9 | 495.9 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,389.3 | 717.9 | 1.94× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,563.6 | 1,841.2 | 1.94× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 36,917.0 | 19,071.9 | 1.94× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 36,927.2 | 19,072.2 | 1.94× faster |
| 3D vector addition | pre-existing rows | 399.0 | 206.0 | 1.94× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,286.4 | 6,855.8 | 1.94× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,831.5 | 3,005.7 | 1.94× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,762.8 | 1,938.2 | 1.94× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,159.9 | 597.1 | 1.94× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,040.4 | 12,887.9 | 1.94× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,483.3 | 763.3 | 1.94× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 599.3 | 308.4 | 1.94× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,479.4 | 760.9 | 1.94× faster |
| 2D vector addition | pre-existing rows | 398.2 | 204.7 | 1.95× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 37,130.2 | 19,089.3 | 1.95× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 608.7 | 312.6 | 1.95× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 5,315.0 | 2,728.0 | 1.95× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,396.7 | 19,183.4 | 1.95× faster |
| Output reuse: sqrt **Below 2.0×** | 99 × 331, float64, column-major input and output | 25,115.4 | 12,871.5 | 1.95× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,317.1 | 675.0 | 1.95× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,741,146.8 | 2,429,092.2 | 1.95× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,227.3 | 628.4 | 1.95× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,322.7 | 12,958.5 | 1.95× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,682.5 | 1,883.8 | 1.95× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 922.9 | 471.6 | 1.96× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,280.4 | 654.1 | 1.96× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,723.3 | 2,412.4 | 1.96× faster |
| trunc | 1,024 elements | 680.6 | 347.6 | 1.96× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,169.3 | 4,677.9 | 1.96× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 586.1 | 298.9 | 1.96× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,696,153.4 | 2,394,004.2 | 1.96× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 361,829.5 | 184,444.4 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,126.9 | 573.9 | 1.96× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,234.6 | 628.3 | 1.97× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,285.9 | 653.8 | 1.97× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 608.8 | 309.4 | 1.97× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 337,630.8 | 171,592.4 | 1.97× faster |
| pow | 3 elements | 408.9 | 207.8 | 1.97× faster |
| power | 3 elements | 409.0 | 207.6 | 1.97× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,833.3 | 2,959.6 | 1.97× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 2,681.8 | 1,360.6 | 1.97× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,403.7 | 711.5 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 292.7 | 148.3 | 1.97× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 691.4 | 350.3 | 1.97× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 13,885.2 | 7,035.5 | 1.97× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 11,677.0 | 5,913.1 | 1.97× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,134.2 | 574.3 | 1.97× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 659.8 | 334.0 | 1.98× faster |
| not equal | 1,024 elements | 567.5 | 287.2 | 1.98× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 13,701.5 | 6,932.6 | 1.98× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 3,009.1 | 1,522.2 | 1.98× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,219.8 | 4,663.5 | 1.98× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 653.1 | 330.3 | 1.98× faster |
| in-place multiply | 1,024 elements | 1,269.5 | 642.0 | 1.98× faster |
| cumprod | 1,024 elements | 5,167.6 | 2,609.7 | 1.98× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 537.6 | 271.2 | 1.98× faster |
| nvarray | 1,024 elements | 324.2 | 163.6 | 1.98× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 983.5 | 495.9 | 1.98× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 22,001.6 | 11,094.2 | 1.98× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,005.6 | 1,515.5 | 1.98× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 5,021.6 | 2,530.9 | 1.98× faster |
| Output reuse: negative **Below 2.0×** | 99 × 331, float64, column-major input and output | 9,767.5 | 4,920.2 | 1.99× faster |
| Array method: readonly_view | 1,024 elements | 251.6 | 126.7 | 1.99× faster |
| empty like | 3 elements | 285.0 | 143.5 | 1.99× faster |
| Output reuse: greater **Below 2.0×** | 512 × 3, float64 | 730.1 | 367.3 | 1.99× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,992.9 | 2,511.5 | 1.99× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 770,885.6 | 387,630.0 | 1.99× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 512 × 9 by 512 × 1, float64/float64 | 5,368.2 | 2,698.2 | 1.99× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,004.6 | 1,509.2 | 1.99× faster |
| Contour: readonly view | 12 × 2, float64 | 258.4 | 129.8 | 1.99× faster |
| Contour: readonly view | 36 × 2, float64 | 258.8 | 129.9 | 1.99× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 90,319.3 | 45,302.0 | 1.99× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,131.5 | 567.1 | 2.00× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 2,814.0 | 1,409.4 | 2.00× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,713.0 | 1,859.4 | 2.00× faster |
| Contour: readonly view | 1,000 × 2, float64 | 259.9 | 130.1 | 2.00× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 3,201.1 | 1,602.1 | 2.00× faster |
| arange: integer step | 576 elements | 651.0 | 325.4 | 2.00× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,136.9 | 568.1 | 2.00× faster |
| Arguments: empty like shape | 512 × 3, float64 | 439.5 | 219.5 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 944.8 | 471.6 | 2.00× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,225.8 | 611.5 | 2.00× faster |
| Contour: readonly view | 100 × 2, float64 | 259.7 | 129.3 | 2.01× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,229.7 | 612.1 | 2.01× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 946.5 | 471.0 | 2.01× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 3,249.3 | 1,616.9 | 2.01× faster |
| Output reuse: isfinite | 512 × 3, float64 | 629.4 | 313.1 | 2.01× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,295.8 | 644.5 | 2.01× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 90,688.7 | 45,096.0 | 2.01× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,185.4 | 589.3 | 2.01× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,333.6 | 663.0 | 2.01× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 4,971.4 | 2,470.8 | 2.01× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,273.0 | 1,129.5 | 2.01× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,146.5 | 4,544.8 | 2.01× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,312.8 | 651.6 | 2.01× faster |
| multiply | 1,024 elements | 706.8 | 350.6 | 2.02× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 5,457.4 | 2,706.8 | 2.02× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 5,495.2 | 2,722.7 | 2.02× faster |
| greater | 1,024 elements | 585.3 | 289.8 | 2.02× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,459.8 | 722.9 | 2.02× faster |
| Arguments: bincount minlength | 8 elements | 428.3 | 212.0 | 2.02× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 10,290.0 | 5,093.1 | 2.02× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 84,925.7 | 42,021.3 | 2.02× faster |
| arange: fractional step | 576 elements | 796.7 | 394.2 | 2.02× faster |
| Array method: readonly_view | 3 elements | 252.2 | 124.8 | 2.02× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 12,453.3 | 6,159.4 | 2.02× faster |
| concatenate | 1,024 elements | 1,129.8 | 558.4 | 2.02× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,250.4 | 8,524.9 | 2.02× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 14,343.1 | 7,088.1 | 2.02× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 17,253.0 | 8,525.8 | 2.02× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,268.5 | 626.7 | 2.02× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 5,072.3 | 2,504.7 | 2.03× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,170.3 | 1,069.8 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,039.0 | 1,497.5 | 2.03× faster |
| column stack | 1,024 elements | 2,666.1 | 1,313.5 | 2.03× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 3,753.9 | 1,849.4 | 2.03× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,983.7 | 1,961.2 | 2.03× faster |
| 3D vector component-wise multiplication | pre-existing rows | 399.4 | 196.5 | 2.03× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 14,250.3 | 7,010.7 | 2.03× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,270.8 | 5,052.5 | 2.03× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,944.4 | 4,890.8 | 2.03× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,281.6 | 9,971.5 | 2.03× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 28,980.4 | 14,246.9 | 2.03× faster |
| 3D vector subtraction | pre-existing rows | 398.0 | 195.4 | 2.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,312.2 | 644.0 | 2.04× faster |
| Arguments: full like array fill | 8 × 3, float64 | 813.6 | 399.2 | 2.04× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 3,713.7 | 1,821.9 | 2.04× faster |
| greater equal | 1,024 elements | 581.8 | 285.4 | 2.04× faster |
| Output reuse: greater equal | 512 × 3, float64 | 751.0 | 368.4 | 2.04× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,650.6 | 2,280.0 | 2.04× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 5,291.0 | 2,593.8 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,915.6 | 1,429.0 | 2.04× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 440.3 | 215.7 | 2.04× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,597.8 | 5,193.3 | 2.04× faster |
| Column-major output: add | 16 × 8, int64, transposed | 661.1 | 323.9 | 2.04× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 478.0 | 234.2 | 2.04× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,316.6 | 644.9 | 2.04× faster |
| integer remainder | 3 elements, int64 | 383.3 | 187.7 | 2.04× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,717.9 | 1,819.9 | 2.04× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,359.0 | 5,069.5 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,637.4 | 801.0 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.4 | 194.9 | 2.04× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,071.0 | 1,502.2 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 395.9 | 193.6 | 2.04× faster |
| frombuffer | 1,024 elements | 256.6 | 125.5 | 2.05× faster |
| integer mod | 3 elements, int64 | 383.7 | 187.5 | 2.05× faster |
| Arguments: interp boundaries | 512 elements | 3,059.1 | 1,494.0 | 2.05× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 10,026.8 | 4,895.0 | 2.05× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 9, float64 | 360,411.7 | 175,890.8 | 2.05× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,336.8 | 651.8 | 2.05× faster |
| arange: descending float | 576 elements | 796.3 | 388.1 | 2.05× faster |
| Column-major output: square | 99 × 331, float64, transposed | 10,135.9 | 4,940.7 | 2.05× faster |
| frombuffer | 3 elements | 257.1 | 125.3 | 2.05× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,433.8 | 1,673.3 | 2.05× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 31,608.2 | 15,402.5 | 2.05× faster |
| abs | 1,024 elements | 611.2 | 297.8 | 2.05× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 5,359.0 | 2,611.2 | 2.05× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 12,593.7 | 6,136.2 | 2.05× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 31,271.9 | 15,227.0 | 2.05× faster |
| fmax | 1,024 elements | 795.6 | 387.4 | 2.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,321.7 | 643.0 | 2.06× faster |
| Output reuse: floor | 15 × 9, float64, column-major input and output | 548.8 | 266.9 | 2.06× faster |
| absolute | 1,024 elements | 612.7 | 298.0 | 2.06× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 31,455.1 | 15,282.6 | 2.06× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 390.7 | 189.8 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,082.9 | 1,496.9 | 2.06× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 3,755.6 | 1,822.6 | 2.06× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,887,821.4 | 915,551.4 | 2.06× faster |
| Arguments: interp period | 512 elements | 16,632.9 | 8,052.1 | 2.07× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 90,291.6 | 43,709.3 | 2.07× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 127,556.0 | 61,735.0 | 2.07× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 424,632.4 | 205,465.2 | 2.07× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 31,356.0 | 15,170.0 | 2.07× faster |
| Contour: multiply row | 31 × 3, float64 | 1,061.7 | 513.3 | 2.07× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 73,490.4 | 35,447.3 | 2.07× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 3,831.1 | 1,847.6 | 2.07× faster |
| Output reuse: divide | 15 × 9, float64, column-major input and output | 684.3 | 329.9 | 2.07× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,224.8 | 10,710.6 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,195.6 | 575.6 | 2.08× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,501.3 | 43,558.7 | 2.08× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,258.6 | 605.6 | 2.08× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,014.5 | 488.0 | 2.08× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,818.7 | 1,836.6 | 2.08× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,022.0 | 972.0 | 2.08× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 12,494.0 | 6,005.3 | 2.08× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 13,901.6 | 6,681.4 | 2.08× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,048.4 | 503.8 | 2.08× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,080.4 | 8,205.0 | 2.08× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 73,288.3 | 35,194.3 | 2.08× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,739.5 | 1,795.7 | 2.08× faster |
| tan | 3 elements | 340.9 | 163.7 | 2.08× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,130.9 | 2,463.5 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,402.1 | 673.1 | 2.08× faster |
| interp.periodic | 1,024 elements | 38,544.1 | 18,489.0 | 2.08× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 933.6 | 447.6 | 2.09× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 763.1 | 365.9 | 2.09× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,730.1 | 1,787.4 | 2.09× faster |
| Array method: flatten | 3 elements | 247.6 | 118.7 | 2.09× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,363.0 | 1,609.8 | 2.09× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,937.9 | 1,882.3 | 2.09× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,334.5 | 637.8 | 2.09× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 3,834.4 | 1,831.6 | 2.09× faster |
| Contour: multiply row | 32 × 3, float64 | 1,074.1 | 512.5 | 2.10× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 14,014.1 | 6,686.9 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 937.9 | 447.3 | 2.10× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,022.8 | 487.8 | 2.10× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,076.5 | 4,328.5 | 2.10× faster |
| arccos | 3 elements | 336.4 | 160.3 | 2.10× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 22,821.4 | 10,871.6 | 2.10× faster |
| ndim | 3 elements | 181.5 | 86.4 | 2.10× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,454.1 | 692.0 | 2.10× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 264,080.0 | 125,642.7 | 2.10× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 682.5 | 324.5 | 2.10× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 14,079.3 | 6,687.7 | 2.11× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 611.1 | 290.1 | 2.11× faster |
| ndim | 1,024 elements | 181.1 | 85.9 | 2.11× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 615.1 | 291.7 | 2.11× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,374.0 | 2,548.6 | 2.11× faster |
| floor divide | 1,024 elements | 8,995.9 | 4,262.8 | 2.11× faster |
| Contour: multiply row | 36 × 2, float64 | 1,050.3 | 497.6 | 2.11× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,765.6 | 1,783.4 | 2.11× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 10,691.2 | 5,062.7 | 2.11× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 597.5 | 282.8 | 2.11× faster |
| cos | 3 elements | 341.4 | 161.4 | 2.12× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 591.4 | 279.6 | 2.12× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 9,142.4 | 4,318.4 | 2.12× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 5,654.2 | 2,670.2 | 2.12× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 3,731.0 | 1,761.2 | 2.12× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 127,353.7 | 60,094.3 | 2.12× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 10,658.4 | 5,027.6 | 2.12× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,761.7 | 1,772.8 | 2.12× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,268.4 | 597.5 | 2.12× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 2,796.1 | 1,316.1 | 2.12× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 13,929.0 | 6,551.4 | 2.13× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,376.6 | 1,588.1 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 383.5 | 180.4 | 2.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,132.1 | 1,472.0 | 2.13× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,365.6 | 64,065.0 | 2.13× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 13,896.0 | 6,526.3 | 2.13× faster |
| maximum | 1,024 elements | 656.7 | 308.4 | 2.13× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,882.3 | 1,353.3 | 2.13× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 128,905.3 | 60,517.3 | 2.13× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,382.2 | 1,587.2 | 2.13× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,020.3 | 478.7 | 2.13× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 745,312.8 | 349,631.0 | 2.13× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,368.3 | 63,880.7 | 2.13× faster |
| Array method: copy | 3 elements | 242.2 | 113.5 | 2.13× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,232.0 | 1,513.8 | 2.13× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,615.8 | 5,436.9 | 2.14× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,199.5 | 9,919.5 | 2.14× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 13,077.0 | 6,118.7 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 468.7 | 219.3 | 2.14× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 136,463.3 | 63,827.3 | 2.14× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,269.8 | 2,463.6 | 2.14× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,754.8 | 96,653.4 | 2.14× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,620.2 | 10,106.6 | 2.14× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 5,435.0 | 2,540.5 | 2.14× faster |
| Column-major output: add | 15 × 9, int64, transposed | 659.4 | 308.2 | 2.14× faster |
| Column-major output: less | 16 × 8, float64, transposed | 627.5 | 293.1 | 2.14× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 9,076.6 | 4,237.7 | 2.14× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 619.6 | 289.3 | 2.14× faster |
| Output reuse: absolute | 15 × 9, float64, column-major input and output | 468.2 | 218.4 | 2.14× faster |
| random.uniform | 1,024 elements | 7,885.1 | 3,677.8 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,344.7 | 1,560.0 | 2.14× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 532.8 | 248.5 | 2.14× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 206,893.4 | 96,487.0 | 2.14× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,009.7 | 470.9 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 386.1 | 180.0 | 2.14× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,323.0 | 1,548.5 | 2.15× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 126,940.7 | 59,148.3 | 2.15× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 61,571.7 | 28,688.6 | 2.15× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 793.1 | 369.5 | 2.15× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,202.7 | 559.9 | 2.15× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 10,378.6 | 4,824.0 | 2.15× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 689.2 | 320.2 | 2.15× faster |
| minimum | 1,024 elements | 661.0 | 307.1 | 2.15× faster |
| operator.divmod | 3 elements | 954.6 | 443.4 | 2.15× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,017.7 | 472.6 | 2.15× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 1,749.0 | 811.9 | 2.15× faster |
| integer less | 1,024 elements, int64 | 650.4 | 301.8 | 2.15× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 136,182.4 | 63,196.0 | 2.15× faster |
| Contour: multiply row | 40 × 2, float64 | 1,081.1 | 501.7 | 2.16× faster |
| fmin | 1,024 elements | 815.0 | 378.1 | 2.16× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,522.0 | 9,982.5 | 2.16× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 466.5 | 216.3 | 2.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,102.2 | 511.1 | 2.16× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,032.7 | 1,869.6 | 2.16× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,034.2 | 1,406.3 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,099.7 | 509.4 | 2.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,231.5 | 570.1 | 2.16× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 13,970.6 | 6,464.4 | 2.16× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,069,497.4 | 1,882,261.4 | 2.16× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,046.0 | 1,869.5 | 2.16× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 2,839.8 | 1,312.0 | 2.16× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 2,702.2 | 1,248.2 | 2.16× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 6,944.9 | 3,207.1 | 2.17× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,336.4 | 2,001.9 | 2.17× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 3,916.4 | 1,805.5 | 2.17× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 1,704.4 | 785.5 | 2.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,111.3 | 512.2 | 2.17× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 556.2 | 256.2 | 2.17× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,464.9 | 4,817.1 | 2.17× faster |
| integer less equal | 1,024 elements, int64 | 656.1 | 301.9 | 2.17× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 471.1 | 216.8 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 935.6 | 430.4 | 2.17× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 19,974.2 | 9,188.4 | 2.17× faster |
| Output reuse: square | 99 × 331, float64, column-major input and output | 10,178.1 | 4,680.1 | 2.17× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 321,175.8 | 147,650.2 | 2.18× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 307,538.2 | 141,343.4 | 2.18× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 21,466.5 | 9,857.2 | 2.18× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 14,360.3 | 6,593.4 | 2.18× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,821.0 | 5,882.6 | 2.18× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,568.1 | 1,634.6 | 2.18× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 12,422.8 | 5,689.5 | 2.18× faster |
| Arguments: interp boundaries | 8 elements | 1,346.4 | 616.0 | 2.19× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 309,444.2 | 141,479.4 | 2.19× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 21,599.9 | 9,867.9 | 2.19× faster |
| Arguments: astype dtype | 8 × 3, float64 | 341.9 | 156.1 | 2.19× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 678.0 | 309.6 | 2.19× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 571.2 | 260.8 | 2.19× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,561.9 | 2,537.9 | 2.19× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 510.2 | 232.8 | 2.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 378.7 | 172.8 | 2.19× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,082.3 | 493.5 | 2.19× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 1,736.6 | 791.6 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 455.1 | 207.4 | 2.19× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 241,654.6 | 110,132.7 | 2.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,112.6 | 507.1 | 2.19× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 438.8 | 200.0 | 2.19× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 649.3 | 295.8 | 2.20× faster |
| integer greater equal | 1,024 elements, int64 | 657.0 | 299.2 | 2.20× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 604.4 | 275.1 | 2.20× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 17,374.2 | 7,908.9 | 2.20× faster |
| integer multiply | 1,024 elements, int64 | 734.3 | 334.3 | 2.20× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,101.1 | 501.1 | 2.20× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,066.8 | 4,580.3 | 2.20× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,214.4 | 6,464.1 | 2.20× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,984.3 | 1,811.8 | 2.20× faster |
| Column-major output: less | 15 × 9, float64, transposed | 619.2 | 281.5 | 2.20× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 20,110.9 | 9,143.2 | 2.20× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,738.7 | 10,328.7 | 2.20× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,093.9 | 2,313.8 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 775.9 | 351.9 | 2.21× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 934.7 | 423.8 | 2.21× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,080.8 | 7,739.6 | 2.21× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 1,626.5 | 737.0 | 2.21× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 653.0 | 295.6 | 2.21× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 28,890.3 | 13,065.5 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 778.8 | 351.6 | 2.21× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 656.9 | 296.5 | 2.22× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 700.5 | 316.2 | 2.22× faster |
| Column-major output: square | 16 × 8, float64, transposed | 631.9 | 285.1 | 2.22× faster |
| Contour: multiply row | 47 × 2, float64 | 1,118.5 | 504.7 | 2.22× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,728.0 | 3,485.7 | 2.22× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,082.4 | 4,096.2 | 2.22× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 3,911.4 | 1,762.3 | 2.22× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 931.4 | 419.4 | 2.22× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,680.6 | 3,458.0 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,111.7 | 500.4 | 2.22× faster |
| Output reuse: negative | 15 × 9, float64, column-major input and output | 539.8 | 243.0 | 2.22× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 12,522.0 | 5,634.7 | 2.22× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 682.4 | 306.7 | 2.23× faster |
| searchsorted | 1,024 elements | 13,668.7 | 6,142.1 | 2.23× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,349.5 | 605.9 | 2.23× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 18,747.5 | 8,405.1 | 2.23× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,118.3 | 4,085.7 | 2.23× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 710.5 | 318.3 | 2.23× faster |
| integer greater | 1,024 elements, int64 | 671.7 | 300.8 | 2.23× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,318.1 | 1,485.8 | 2.23× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,102.6 | 493.7 | 2.23× faster |
| sin | 3 elements | 355.7 | 159.2 | 2.23× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,366.7 | 1,954.8 | 2.23× faster |
| integer divmod | 3 elements, int64 | 935.6 | 418.8 | 2.23× faster |
| where(condition): 1d | 8 elements | 374.8 | 167.6 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,130.7 | 505.6 | 2.24× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 1,797.7 | 803.8 | 2.24× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 19,949.9 | 8,919.2 | 2.24× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,323.7 | 1,485.7 | 2.24× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 551.8 | 246.6 | 2.24× faster |
| Array method: astype | 3 elements | 312.9 | 139.8 | 2.24× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,701.3 | 1,651.8 | 2.24× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 1,768.4 | 789.0 | 2.24× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 1,750.2 | 780.2 | 2.24× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 19,939.8 | 8,884.9 | 2.24× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,106,693.4 | 492,653.0 | 2.25× faster |
| Array method: copy | 1,024 elements | 410.0 | 182.5 | 2.25× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 1,641.5 | 730.5 | 2.25× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 536.6 | 238.8 | 2.25× faster |
| Output reuse: logical not | 99 × 331, float64, column-major input and output | 22,480.3 | 10,001.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,404.9 | 1,957.6 | 2.25× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,792.9 | 7,017.0 | 2.25× faster |
| argmax | 1,024 elements | 1,152.4 | 511.8 | 2.25× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 71,020.2 | 31,527.9 | 2.25× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 901,006.0 | 399,854.6 | 2.25× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,244.5 | 995.6 | 2.25× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,335.0 | 592.0 | 2.26× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,331.2 | 1,920.2 | 2.26× faster |
| maximum | 3 elements | 380.8 | 168.8 | 2.26× faster |
| minimum | 3 elements | 379.8 | 168.3 | 2.26× faster |
| squared distance | 1,024 elements | 1,505.4 | 666.7 | 2.26× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,155.6 | 1,397.6 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,110.4 | 491.4 | 2.26× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 22,792.4 | 10,081.7 | 2.26× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 84,937.0 | 37,540.6 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,175.9 | 519.7 | 2.26× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,775.2 | 2,110.1 | 2.26× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 630.1 | 278.3 | 2.26× faster |
| Contour: multiply row | 48 × 2, float64 | 1,138.2 | 502.6 | 2.26× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,266.2 | 2,324.9 | 2.27× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,721.7 | 1,642.7 | 2.27× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,381.5 | 4,582.1 | 2.27× faster |
| fmin.different | 1,024 elements | 746.0 | 329.3 | 2.27× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 667.6 | 294.7 | 2.27× faster |
| floor | 3 elements | 338.4 | 149.3 | 2.27× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 314,368.4 | 138,608.1 | 2.27× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 705.1 | 310.9 | 2.27× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,315.5 | 579.5 | 2.27× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,763.3 | 7,382.6 | 2.27× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,190.6 | 524.0 | 2.27× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,762.5 | 7,372.6 | 2.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,250.8 | 550.1 | 2.27× faster |
| reshape | 1,024 elements | 635.9 | 279.6 | 2.27× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 443.6 | 194.9 | 2.28× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 10,424.7 | 4,571.8 | 2.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,768.0 | 1,650.0 | 2.28× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 301,061.1 | 131,737.4 | 2.29× faster |
| Output reuse: divide | 8 × 3, float64 | 560.4 | 245.1 | 2.29× faster |
| concatenate | 3 elements | 604.7 | 264.5 | 2.29× faster |
| Array method: flatten | 1,024 elements | 424.9 | 185.8 | 2.29× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 495.4 | 216.6 | 2.29× faster |
| unravel index | 3 elements | 793.5 | 346.8 | 2.29× faster |
| Arguments: fromiter count | 8 Python integers | 678.5 | 296.6 | 2.29× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,580.2 | 9,860.7 | 2.29× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,233.2 | 2,284.0 | 2.29× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,313.2 | 1,009.0 | 2.29× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 616.3 | 268.7 | 2.29× faster |
| fromiter | 3 elements | 554.1 | 241.3 | 2.30× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 40,075.1 | 17,434.9 | 2.30× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 31,359.9 | 13,637.0 | 2.30× faster |
| integer absolute | 1,024 elements, int64 | 603.3 | 262.3 | 2.30× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 3,776.0 | 1,641.3 | 2.30× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,207.1 | 17,468.6 | 2.30× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 72,689.8 | 31,574.9 | 2.30× faster |
| radians | 3 elements | 326.5 | 141.8 | 2.30× faster |
| integer operator.multiply | 1,024 elements, int64 | 734.8 | 319.0 | 2.30× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 3,760.3 | 1,631.9 | 2.30× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 33,769.6 | 14,649.9 | 2.31× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 683.3 | 296.4 | 2.31× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,367.2 | 593.0 | 2.31× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,826.6 | 1,659.4 | 2.31× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,620.4 | 1,135.9 | 2.31× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 1,768.9 | 766.7 | 2.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 17,254.0 | 7,478.3 | 2.31× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 3,943.8 | 1,708.2 | 2.31× faster |
| deg2rad | 3 elements | 325.9 | 141.2 | 2.31× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 3,769.8 | 1,632.4 | 2.31× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 611.8 | 264.9 | 2.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 17,169.7 | 7,434.5 | 2.31× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 752.9 | 326.0 | 2.31× faster |
| Arguments: bincount weights | 8 elements | 487.1 | 210.7 | 2.31× faster |
| rad2deg | 3 elements | 326.1 | 141.1 | 2.31× faster |
| integer operator.greater | 1,024 elements, int64 | 680.9 | 294.5 | 2.31× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 643.5 | 278.1 | 2.31× faster |
| integer abs | 1,024 elements, int64 | 606.9 | 262.2 | 2.31× faster |
| degrees | 3 elements | 326.1 | 140.9 | 2.31× faster |
| hypot | 3 elements | 375.1 | 161.9 | 2.32× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,770.8 | 5,510.3 | 2.32× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,280.5 | 1,846.5 | 2.32× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 3,744.4 | 1,614.4 | 2.32× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 37,340.7 | 16,088.5 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,618.5 | 1,989.0 | 2.32× faster |
| ceil | 3 elements | 338.3 | 145.6 | 2.32× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 150,553.6 | 64,771.7 | 2.32× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 606.3 | 260.8 | 2.32× faster |
| signbit | 3 elements | 371.1 | 159.6 | 2.33× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 649.9 | 279.4 | 2.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,828.4 | 7,230.5 | 2.33× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 611.3 | 262.6 | 2.33× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 575,352.6 | 247,037.0 | 2.33× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 656.3 | 281.8 | 2.33× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 575,492.3 | 247,088.0 | 2.33× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 605.9 | 259.9 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 706.7 | 303.1 | 2.33× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,233.0 | 528.6 | 2.33× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 90,476.3 | 38,768.7 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,195.8 | 512.2 | 2.33× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,343.5 | 575.4 | 2.33× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,330.7 | 998.1 | 2.34× faster |
| Output reuse: invert | 512 × 3, int64 | 593.2 | 253.7 | 2.34× faster |
| fmin | 3 elements | 442.7 | 189.2 | 2.34× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 90,745.3 | 38,753.0 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 3,214.5 | 1,372.7 | 2.34× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,152.0 | 1,772.0 | 2.34× faster |
| integer operator.greater equal | 1,024 elements, int64 | 688.3 | 293.6 | 2.34× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 31,689.6 | 13,515.5 | 2.34× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,325,772.8 | 991,762.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,663.9 | 1,987.6 | 2.35× faster |
| empty like | 1,024 elements | 335.6 | 143.0 | 2.35× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 645.4 | 275.0 | 2.35× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 976.8 | 416.2 | 2.35× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,908.9 | 7,204.1 | 2.35× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,321,847.6 | 989,145.0 | 2.35× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,735.0 | 4,147.0 | 2.35× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 37,596.5 | 16,015.4 | 2.35× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 11,252.5 | 4,790.8 | 2.35× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 704.1 | 299.7 | 2.35× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 519.8 | 221.2 | 2.35× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 584.2 | 248.5 | 2.35× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 694.2 | 295.2 | 2.35× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,097.4 | 466.5 | 2.35× faster |
| sqrt out | 8 elements | 372.8 | 158.4 | 2.35× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,890.0 | 803.1 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,738.1 | 2,011.5 | 2.36× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,033.0 | 438.5 | 2.36× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 350,840.4 | 148,867.8 | 2.36× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 151,608.0 | 64,232.0 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 620.6 | 262.9 | 2.36× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,026.3 | 1,704.9 | 2.36× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 499.5 | 211.4 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 714.6 | 302.4 | 2.36× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 1,911.8 | 808.9 | 2.36× faster |
| rint | 3 elements | 367.5 | 155.4 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,037.1 | 438.6 | 2.36× faster |
| integer operator.remainder | 3 elements, int64 | 406.7 | 171.9 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,111.6 | 469.8 | 2.37× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 35,412.8 | 14,965.4 | 2.37× faster |
| array | 3 elements | 318.7 | 134.6 | 2.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,092.9 | 1,306.0 | 2.37× faster |
| Output reuse: multiply | 8 × 3, float64 | 564.8 | 238.4 | 2.37× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 972.7 | 410.2 | 2.37× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 2,969.1 | 1,251.8 | 2.37× faster |
| arange: float stop | 576 elements | 756.0 | 318.7 | 2.37× faster |
| atleast 1d | 3 elements | 247.6 | 104.4 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,124.4 | 473.7 | 2.37× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 553.7 | 233.3 | 2.37× faster |
| isfinite | 3 elements | 385.1 | 162.1 | 2.38× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 510.7 | 214.9 | 2.38× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 719.8 | 302.8 | 2.38× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,769.1 | 2,425.8 | 2.38× faster |
| integer minimum | 3 elements, int64 | 371.6 | 156.2 | 2.38× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 624.9 | 262.6 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,106.5 | 464.9 | 2.38× faster |
| Output reuse: less equal | 512 × 3, float64 | 756.4 | 317.8 | 2.38× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 588.6 | 247.1 | 2.38× faster |
| where(condition): 2d | 8 × 2 | 640.9 | 268.6 | 2.39× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,065.5 | 2,119.3 | 2.39× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 577.0 | 241.3 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 962.4 | 402.4 | 2.39× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 619.1 | 258.7 | 2.39× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 2,262.9 | 945.4 | 2.39× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,388.2 | 1,415.5 | 2.39× faster |
| integer maximum | 3 elements, int64 | 376.0 | 157.0 | 2.39× faster |
| where(condition): 2d | 512 × 2 | 5,477.8 | 2,287.8 | 2.39× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 821.2 | 342.9 | 2.40× faster |
| atleast 1d | 1,024 elements | 245.8 | 102.6 | 2.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,805.1 | 2,006.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 776.8 | 324.3 | 2.40× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.3 | 473.7 | 2.40× faster |
| Output reuse: degrees | 8 × 3, float64 | 341.2 | 142.3 | 2.40× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 351,335.7 | 146,560.6 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 780.7 | 325.2 | 2.40× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,417.0 | 1,423.2 | 2.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,112.1 | 462.5 | 2.40× faster |
| fmax | 3 elements | 450.6 | 187.3 | 2.41× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 39,902.6 | 16,580.3 | 2.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,703.5 | 1,121.9 | 2.41× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 632.3 | 262.2 | 2.41× faster |
| Output reuse: not equal | 512 × 3, float64 | 741.1 | 307.2 | 2.41× faster |
| isnan | 3 elements | 392.4 | 162.7 | 2.41× faster |
| integer operator.less equal | 1,024 elements, int64 | 712.2 | 295.0 | 2.41× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 591.5 | 245.0 | 2.41× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 769.6 | 318.5 | 2.42× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,095.2 | 3,350.3 | 2.42× faster |
| integer operator.less | 1,024 elements, int64 | 712.9 | 295.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 773.5 | 320.0 | 2.42× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,499.1 | 1,447.5 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 773.9 | 319.5 | 2.42× faster |
| isnan | 1,024 elements | 590.2 | 243.7 | 2.42× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,359.7 | 974.0 | 2.42× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,211.2 | 499.7 | 2.42× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,111.1 | 458.2 | 2.43× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,615.0 | 1,077.6 | 2.43× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,019.4 | 1,243.6 | 2.43× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,588.4 | 1,477.5 | 2.43× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,127.9 | 3,345.3 | 2.43× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 1,966.4 | 808.7 | 2.43× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 206,408.0 | 84,876.0 | 2.43× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 8,008.8 | 3,290.4 | 2.43× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,674.8 | 2,331.1 | 2.43× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,370.6 | 973.7 | 2.43× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 40,298.4 | 16,551.5 | 2.43× faster |
| Output reuse: square | 512 × 3, float64 | 686.6 | 281.9 | 2.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,122.1 | 1,280.7 | 2.44× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,475.5 | 1,424.5 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,160.8 | 475.7 | 2.44× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 8,020.2 | 3,284.2 | 2.44× faster |
| trunc | 3 elements | 379.1 | 155.2 | 2.44× faster |
| shape | 3 elements | 202.6 | 82.9 | 2.44× faster |
| Output reuse: add | 8 × 3, float64 | 595.8 | 243.9 | 2.44× faster |
| integer operator.absolute | 1,024 elements, int64 | 620.7 | 253.9 | 2.44× faster |
| shape | 1,024 elements | 203.3 | 83.1 | 2.44× faster |
| transpose | 1 × 3 | 369.2 | 151.0 | 2.45× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,014.4 | 3,686.4 | 2.45× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 10,468.1 | 4,279.4 | 2.45× faster |
| logical and | 3 elements | 376.2 | 153.7 | 2.45× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 13,562.3 | 5,541.7 | 2.45× faster |
| integer equal | 1,024 elements, int64 | 595.2 | 243.1 | 2.45× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 877.8 | 358.3 | 2.45× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 607.3 | 247.8 | 2.45× faster |
| all | 1,024 elements | 2,081.4 | 849.2 | 2.45× faster |
| isinf | 3 elements | 392.4 | 160.1 | 2.45× faster |
| atleast 2d | 1,024 elements | 466.1 | 190.0 | 2.45× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,839.4 | 1,970.4 | 2.46× faster |
| result type | 1,024 elements | 183.7 | 74.8 | 2.46× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,497.6 | 1,423.1 | 2.46× faster |
| Arguments: diag offset | 8 × 3, float64 | 861.7 | 350.5 | 2.46× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,031.1 | 418.9 | 2.46× faster |
| result type | 3 elements | 183.7 | 74.6 | 2.46× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 299,427.0 | 121,605.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,823.4 | 1,551.7 | 2.46× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,341.5 | 950.1 | 2.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.1 | 454.0 | 2.47× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,087.1 | 1,656.2 | 2.47× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,182.4 | 884.0 | 2.47× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,149.4 | 465.4 | 2.47× faster |
| Output reuse: equal | 512 × 3, float64 | 752.0 | 304.4 | 2.47× faster |
| Output reuse: less | 512 × 3, float64 | 752.4 | 304.5 | 2.47× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 662.7 | 268.1 | 2.47× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 558,200.8 | 225,806.6 | 2.47× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 577.7 | 233.6 | 2.47× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 9,792.0 | 3,959.1 | 2.47× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,000.1 | 1,616.4 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 714.7 | 288.7 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,212.9 | 489.9 | 2.48× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,193.5 | 17,436.0 | 2.48× faster |
| operator.floordiv | 3 elements | 414.9 | 167.5 | 2.48× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 918.0 | 370.5 | 2.48× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,818.4 | 733.2 | 2.48× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.4 | 454.3 | 2.48× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,030.1 | 415.0 | 2.48× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,199.2 | 483.0 | 2.48× faster |
| transpose | 16 × 64 | 375.9 | 151.4 | 2.48× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,189.0 | 478.7 | 2.48× faster |
| bitwise invert | 3 elements | 329.7 | 132.7 | 2.48× faster |
| invert | 3 elements | 329.8 | 132.8 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,888.9 | 1,968.0 | 2.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,733.7 | 1,502.9 | 2.48× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 296,183.6 | 119,219.6 | 2.48× faster |
| bitwise not | 3 elements | 329.8 | 132.7 | 2.48× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,146.0 | 461.0 | 2.49× faster |
| Arguments: diag offset | 512 × 3, float64 | 872.6 | 351.1 | 2.49× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 706,272.2 | 283,885.4 | 2.49× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,860.3 | 1,551.1 | 2.49× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 577.0 | 231.9 | 2.49× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 8,087.0 | 3,248.9 | 2.49× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 409.2 | 164.4 | 2.49× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 645.8 | 259.4 | 2.49× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 519.5 | 208.5 | 2.49× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 43,048.6 | 17,272.6 | 2.49× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 43,119.4 | 17,300.9 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,778.5 | 7,530.0 | 2.49× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 923.8 | 370.4 | 2.49× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 2,116,495.4 | 848,168.2 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,896.0 | 7,571.5 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,029.5 | 3,617.5 | 2.50× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 297,622.2 | 119,223.8 | 2.50× faster |
| arange | 3 elements | 354.0 | 141.7 | 2.50× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 8,106.9 | 3,244.1 | 2.50× faster |
| 3D vector component-wise division | pre-existing rows | 386.2 | 154.5 | 2.50× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 39,893.1 | 15,954.4 | 2.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,027.7 | 410.8 | 2.50× faster |
| Output reuse: subtract | 8 × 3, float64 | 593.6 | 237.1 | 2.50× faster |
| isscalar | 3 elements | 684.2 | 273.2 | 2.50× faster |
| interp.unordered | 3 elements | 810.7 | 323.7 | 2.50× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,846.7 | 2,331.0 | 2.51× faster |
| diagonal | 1 × 3 | 601.2 | 239.6 | 2.51× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 36,991.0 | 14,739.1 | 2.51× faster |
| diagonal | 32 × 32 | 600.9 | 239.3 | 2.51× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 5,654.5 | 2,251.5 | 2.51× faster |
| Output reuse: logical and | 99 × 331, float64, column-major input and output | 37,027.1 | 14,739.1 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,141.6 | 454.3 | 2.51× faster |
| logical and | 1,024 elements | 1,615.6 | 642.6 | 2.51× faster |
| isscalar | 1,024 elements | 687.1 | 273.2 | 2.51× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 350,453.0 | 139,177.3 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,587.6 | 1,424.4 | 2.52× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 623.6 | 247.6 | 2.52× faster |
| atleast 2d | 3 elements | 477.0 | 189.3 | 2.52× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 39,865.6 | 15,818.5 | 2.52× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 297,875.8 | 118,193.0 | 2.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,819.5 | 1,514.6 | 2.52× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 581.8 | 230.6 | 2.52× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 39,766.1 | 15,758.9 | 2.52× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 39,925.0 | 15,808.4 | 2.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,430.7 | 566.4 | 2.53× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 18,706.8 | 7,404.1 | 2.53× faster |
| Output reuse: concatenate | 8 × 3, float64 | 698.5 | 276.4 | 2.53× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 664.9 | 263.0 | 2.53× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 425,604.6 | 168,248.2 | 2.53× faster |
| in-place true divide | 1,024 elements | 1,583.5 | 626.0 | 2.53× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,020.5 | 1,983.5 | 2.53× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,772.8 | 1,884.8 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,220.5 | 7,195.0 | 2.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,561.7 | 1,406.2 | 2.53× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 913.9 | 360.8 | 2.53× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 5, float64 | 260,372.7 | 102,772.4 | 2.53× faster |
| Array protocol: unpickle | 3 int64 elements | 2,832.7 | 1,116.9 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,240.6 | 3,641.5 | 2.54× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 2,977.1 | 1,172.1 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 1,555.0 | 2.54× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 659.6 | 259.6 | 2.54× faster |
| 2D vector component-wise division | pre-existing rows | 385.6 | 151.7 | 2.54× faster |
| frombuffer.offset | 3 elements | 484.5 | 190.5 | 2.54× faster |
| Output reuse: isnan | 512 × 3, float64 | 578.7 | 227.5 | 2.54× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,611.8 | 1,025.9 | 2.55× faster |
| reshape | 3 elements | 659.7 | 259.0 | 2.55× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 44,512.8 | 17,475.4 | 2.55× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,450.9 | 3,316.3 | 2.55× faster |
| in-place right shift | 1,024 elements | 1,268.5 | 497.5 | 2.55× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 657.9 | 257.9 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,985.5 | 1,561.5 | 2.55× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 716.6 | 280.7 | 2.55× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,311.0 | 513.3 | 2.55× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,294.0 | 216,628.7 | 2.55× faster |
| where(condition): 1d | 512 elements | 1,464.4 | 573.3 | 2.55× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,065.7 | 216,410.3 | 2.56× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 2,378.2 | 929.7 | 2.56× faster |
| frombuffer.offset | 1,024 elements | 487.7 | 190.4 | 2.56× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 6,770.8 | 2,642.8 | 2.56× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,165.9 | 455.0 | 2.56× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,033.6 | 1,574.0 | 2.56× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 54,812.0 | 21,378.7 | 2.56× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 620,035.5 | 241,758.4 | 2.56× faster |
| count nonzero | 16,384 values, packed bool | 1,022.5 | 398.4 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,166.9 | 454.6 | 2.57× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,309.6 | 510.1 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,166.1 | 454.1 | 2.57× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 579,597.8 | 225,679.2 | 2.57× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 7,539.5 | 2,934.3 | 2.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,163.5 | 2,008.4 | 2.57× faster |
| copysign | 3 elements | 413.2 | 160.7 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,853.0 | 6,942.1 | 2.57× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,776.4 | 1,468.0 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,528.8 | 2,149.1 | 2.57× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,154.9 | 2,003.2 | 2.57× faster |
| square | 1,024 elements | 674.5 | 262.0 | 2.57× faster |
| in-place floor divide | 3 elements | 880.5 | 342.0 | 2.57× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 18,937.0 | 7,349.4 | 2.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,919.3 | 1,908.3 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,258.0 | 7,080.0 | 2.58× faster |
| bitwise or | 1,024 elements | 665.9 | 258.2 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,040.6 | 1,178.4 | 2.58× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 626,861.5 | 242,922.7 | 2.58× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 6,729.7 | 2,606.2 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,261.8 | 2,036.7 | 2.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,805.1 | 1,472.5 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,171.8 | 453.4 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,176.3 | 454.9 | 2.59× faster |
| fabs | 3 elements | 368.7 | 142.5 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,241.9 | 2,026.3 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,565.7 | 2,150.4 | 2.59× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 351,355.8 | 135,719.6 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,402.0 | 2,086.0 | 2.59× faster |
| bincount | 3 elements | 380.3 | 146.8 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,304.5 | 2,048.0 | 2.59× faster |
| squared length | 16,384 values, packed bool | 1,022.7 | 394.7 | 2.59× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,031.5 | 1,554.8 | 2.59× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,422.1 | 3,246.8 | 2.59× faster |
| integer negative | 3 elements, int64 | 348.6 | 134.4 | 2.59× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,380.3 | 531.6 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,281.5 | 2,033.6 | 2.60× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 173,197.9 | 66,644.2 | 2.60× faster |
| integer abs | 3 elements, int64 | 330.1 | 127.0 | 2.60× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 174,983.5 | 67,289.7 | 2.60× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,477.0 | 4,027.3 | 2.60× faster |
| integer absolute | 3 elements, int64 | 330.3 | 127.0 | 2.60× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 173,507.0 | 66,680.1 | 2.60× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,953.1 | 3,438.6 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,250.3 | 480.1 | 2.60× faster |
| squeeze | 1 × 3 | 288.5 | 110.7 | 2.61× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,528.0 | 586.0 | 2.61× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,299.9 | 17,362.9 | 2.61× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,179.0 | 451.6 | 2.61× faster |
| nanmax | 1,024 elements, finite/NaN | 2,924.3 | 1,120.1 | 2.61× faster |
| bitwise xor | 1,024 elements | 672.6 | 257.6 | 2.61× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,612.3 | 1,382.6 | 2.61× faster |
| interp | 3 elements | 833.0 | 318.7 | 2.61× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 18,972.8 | 7,254.9 | 2.62× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,956.5 | 1,512.7 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,106.5 | 7,303.0 | 2.62× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,002.3 | 2,675.1 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,713.9 | 654.5 | 2.62× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 45,335.0 | 17,312.6 | 2.62× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 175,842.4 | 67,143.1 | 2.62× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,550.0 | 591.5 | 2.62× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 350,368.8 | 133,680.7 | 2.62× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,064.0 | 405.8 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,405.5 | 2,061.0 | 2.62× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,745.8 | 4,475.4 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,330.4 | 2,030.5 | 2.63× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,867.0 | 1,092.0 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,717.9 | 654.2 | 2.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 936.4 | 356.5 | 2.63× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 7,606.6 | 2,895.4 | 2.63× faster |
| Contour: assign row | 40 × 2, float64 | 281.4 | 107.1 | 2.63× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,127.9 | 429.1 | 2.63× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,046.5 | 2,679.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,232.5 | 1,227.9 | 2.63× faster |
| fmin.different | 3 elements | 412.2 | 156.5 | 2.63× faster |
| flip | 3 elements | 408.0 | 154.8 | 2.64× faster |
| sign | 3 elements | 341.4 | 129.4 | 2.64× faster |
| flip | 1,024 elements | 408.2 | 154.7 | 2.64× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 36,991.3 | 14,020.1 | 2.64× faster |
| Output reuse: logical or | 99 × 331, float64, column-major input and output | 36,993.1 | 14,013.4 | 2.64× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 926.2 | 350.8 | 2.64× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 243,718.0 | 92,272.2 | 2.64× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,156.0 | 1,194.5 | 2.64× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,216.7 | 1,974.4 | 2.64× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,900.6 | 1,097.6 | 2.64× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,369.7 | 14,129.6 | 2.64× faster |
| integer operator.equal | 1,024 elements, int64 | 625.9 | 236.6 | 2.65× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 37,162.0 | 14,044.8 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,145.0 | 1,187.0 | 2.65× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,146.0 | 432.5 | 2.65× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,965.7 | 3,380.4 | 2.65× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,142.2 | 8,722.6 | 2.65× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 627,552.8 | 236,202.5 | 2.66× faster |
| Output reuse: radians | 8 × 3, float64 | 341.3 | 128.3 | 2.66× faster |
| add | 1,024 elements | 720.6 | 270.7 | 2.66× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 396.6 | 149.0 | 2.66× faster |
| integer not equal | 1,024 elements, int64 | 647.0 | 243.0 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.8 | 431.9 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,696.0 | 7,017.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,271.0 | 6,481.4 | 2.66× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 629,916.0 | 236,331.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,220.0 | 7,210.1 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 945.1 | 354.4 | 2.67× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 56,980.4 | 21,340.3 | 2.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,146.7 | 428.8 | 2.67× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,210.5 | 1,948.2 | 2.67× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,560.5 | 1,331.1 | 2.67× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 643.0 | 240.3 | 2.68× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 19,268.5 | 7,199.9 | 2.68× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 924.7 | 345.5 | 2.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,509.6 | 1,684.3 | 2.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,166.5 | 1,181.9 | 2.68× faster |
| Arguments: tobytes order | 8 × 3, float64 | 387.8 | 144.7 | 2.68× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 350,797.8 | 130,852.8 | 2.68× faster |
| Column-major output: add | 128 × 256, float64, transposed | 19,074.8 | 7,114.9 | 2.68× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 924.1 | 344.4 | 2.68× faster |
| integer positive | 3 elements, int64 | 327.8 | 122.1 | 2.69× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,490.9 | 5,396.2 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 943.1 | 351.0 | 2.69× faster |
| Output reuse: sign | 512 × 3, float64 | 1,568.7 | 583.9 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,244.3 | 463.1 | 2.69× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 917.3 | 341.4 | 2.69× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,298.0 | 482.8 | 2.69× faster |
| outer | 1,024 elements | 11,888.8 | 4,419.5 | 2.69× faster |
| Output reuse: add | 1,024 elements, packed float64 | 751.2 | 279.2 | 2.69× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,835,113.0 | 681,470.0 | 2.69× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,930.8 | 1,459.7 | 2.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,144.7 | 424.8 | 2.69× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,922.9 | 2,940.4 | 2.69× faster |
| nonzero | 3 elements | 523.0 | 194.0 | 2.70× faster |
| integer operator.not equal | 1,024 elements, int64 | 648.4 | 240.3 | 2.70× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,810.1 | 2,152.7 | 2.70× faster |
| invert | 1,024 elements | 529.9 | 196.3 | 2.70× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 947.4 | 350.7 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,183.5 | 438.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,943.5 | 1,829.0 | 2.70× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,840,741.4 | 680,959.8 | 2.70× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 879.1 | 325.0 | 2.71× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 351,004.2 | 129,687.3 | 2.71× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 19,090.9 | 7,052.7 | 2.71× faster |
| matmul | 1,024 elements | 880.8 | 325.4 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 939.6 | 346.8 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,463.9 | 1,647.0 | 2.71× faster |
| true divide | 3 elements | 356.7 | 131.4 | 2.71× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,008.8 | 371.5 | 2.72× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 206,079.4 | 75,873.7 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 618.4 | 227.7 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,801.6 | 1,399.5 | 2.72× faster |
| Arguments: tile reps | 512 × 3, float64 | 11,659.6 | 4,290.6 | 2.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,803.9 | 2,503.2 | 2.72× faster |
| divide | 3 elements | 356.7 | 131.1 | 2.72× faster |
| operator.xor | 1,024 elements | 666.0 | 244.8 | 2.72× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 200,000.0 | 73,504.1 | 2.72× faster |
| floor divide | 3 elements | 390.7 | 143.5 | 2.72× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 619.5 | 227.6 | 2.72× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 3,959.0 | 1,454.3 | 2.72× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,121.2 | 6,656.7 | 2.72× faster |
| Contour: column slice add | 40 × 2, float64 | 929.5 | 341.3 | 2.72× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,241.1 | 1,923.9 | 2.72× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 940.9 | 345.4 | 2.72× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,752.8 | 2,111.0 | 2.73× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 894.9 | 328.4 | 2.73× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,108.0 | 6,642.6 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,114.4 | 1,509.1 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 938.4 | 344.0 | 2.73× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,399.7 | 1,245.9 | 2.73× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 953.0 | 349.2 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,163.4 | 426.3 | 2.73× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,203.3 | 440.9 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,219.5 | 1,179.5 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,598.9 | 6,814.0 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,155.8 | 423.2 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 672.6 | 246.2 | 2.73× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 205,831.9 | 75,333.2 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 674.1 | 246.6 | 2.73× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,165.7 | 3,351.9 | 2.73× faster |
| positive | 3 elements | 334.6 | 122.3 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,112.2 | 1,503.3 | 2.74× faster |
| count nonzero | 3 elements | 275.5 | 100.7 | 2.74× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 5,222.1 | 1,907.3 | 2.74× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,758.7 | 2,103.1 | 2.74× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 29,724.0 | 10,853.8 | 2.74× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 200,207.2 | 73,097.9 | 2.74× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,257.8 | 2,284.4 | 2.74× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,920.8 | 3,254.2 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,251.7 | 456.2 | 2.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,502.1 | 1,276.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,012.0 | 1,825.5 | 2.75× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,069.9 | 2,938.8 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,042.5 | 6,565.0 | 2.75× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 677.9 | 246.6 | 2.75× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 898.9 | 326.9 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,990.0 | 6,542.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,136.0 | 1,503.9 | 2.75× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 201,985.3 | 73,392.9 | 2.75× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 202,121.4 | 73,432.0 | 2.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,169.5 | 424.7 | 2.75× faster |
| round.decimals | 3 elements | 2,328.7 | 845.5 | 2.75× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,044.9 | 1,468.2 | 2.75× faster |
| nanmin | 1,024 elements, finite/NaN | 2,935.1 | 1,065.1 | 2.76× faster |
| integer true divide | 3 elements, int64 | 834.5 | 302.5 | 2.76× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,112.8 | 403.0 | 2.76× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 952.0 | 344.6 | 2.76× faster |
| sqrt | 3 elements | 326.7 | 118.2 | 2.76× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 648.1 | 234.3 | 2.77× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,767.2 | 638.7 | 2.77× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 310,887.0 | 112,273.4 | 2.77× faster |
| dot | 1,024 elements | 644.7 | 232.8 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 931.3 | 336.0 | 2.77× faster |
| isclose | 128 × 128, strided float64, broadcast column | 71,308.5 | 25,727.3 | 2.77× faster |
| copysign | 1,024 elements | 1,342.3 | 484.1 | 2.77× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 12,795.1 | 4,614.5 | 2.77× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 33,189.2 | 11,962.8 | 2.77× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,319.0 | 2,277.4 | 2.77× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,622.2 | 3,106.4 | 2.78× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 950.1 | 342.2 | 2.78× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,649.7 | 2,033.8 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,175.1 | 422.9 | 2.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,633.0 | 1,307.5 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,344.4 | 1,563.3 | 2.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,383.3 | 1,577.1 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,379.5 | 1,575.6 | 2.78× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 583,817.6 | 209,985.0 | 2.78× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 33,077.4 | 11,895.3 | 2.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,183.8 | 1,504.0 | 2.78× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,099.3 | 395.1 | 2.78× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,185.5 | 1,503.9 | 2.78× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 831.7 | 298.6 | 2.79× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,685.6 | 2,041.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,345.6 | 1,559.4 | 2.79× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,672.2 | 16,376.2 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,293.0 | 9,067.9 | 2.79× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,695.5 | 2,041.9 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,693.5 | 6,701.6 | 2.79× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,421.0 | 2,301.5 | 2.79× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 535,406.3 | 191,882.2 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,337.0 | 1,195.5 | 2.79× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 30,255.4 | 10,838.8 | 2.79× faster |
| in-place power | 3 elements | 448.0 | 160.5 | 2.79× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 678.0 | 242.8 | 2.79× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,088.5 | 389.7 | 2.79× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 535,847.6 | 191,714.8 | 2.80× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 15,452.7 | 5,527.6 | 2.80× faster |
| integer divide | 3 elements, int64 | 842.3 | 301.3 | 2.80× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 369,611.7 | 132,168.7 | 2.80× faster |
| ones | 1,024 elements | 1,058.3 | 378.3 | 2.80× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 5,662.3 | 2,024.3 | 2.80× faster |
| bitwise not | 1,024 elements | 554.7 | 198.3 | 2.80× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,354.5 | 2,271.6 | 2.80× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,196.1 | 1,499.9 | 2.80× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,809,169.4 | 1,003,896.8 | 2.80× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 769.5 | 275.0 | 2.80× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,099.8 | 392.9 | 2.80× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,812.4 | 2,786.7 | 2.80× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 686.5 | 244.7 | 2.81× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,579.7 | 562.9 | 2.81× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 565,041.6 | 201,338.0 | 2.81× faster |
| arange | 1,024 elements | 681.1 | 242.6 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,215.5 | 1,501.4 | 2.81× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,818.4 | 2,783.4 | 2.81× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 3,977,511.8 | 1,415,489.0 | 2.81× faster |
| around.decimals | 3 elements | 2,333.0 | 830.2 | 2.81× faster |
| in-place left shift | 1,024 elements | 1,128.5 | 401.5 | 2.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,657.1 | 6,281.1 | 2.81× faster |
| allclose | 128 × 128, strided float64, broadcast column | 73,325.4 | 26,082.7 | 2.81× faster |
| bitwise invert | 1,024 elements | 554.4 | 197.2 | 2.81× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 89,803.7 | 31,924.2 | 2.81× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,816,163.8 | 1,000,958.6 | 2.81× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,048,579.6 | 372,649.2 | 2.81× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 2,887.1 | 1,026.0 | 2.81× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,154.9 | 410.3 | 2.81× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,447.2 | 514.1 | 2.82× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 65,509.7 | 23,267.8 | 2.82× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 31,505.6 | 11,190.0 | 2.82× faster |
| vecdot | 1,024 elements | 781.2 | 277.3 | 2.82× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 309,843.4 | 109,954.8 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,457.0 | 1,226.0 | 2.82× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 693.1 | 245.7 | 2.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,369.5 | 4,735.5 | 2.82× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,996.4 | 3,185.6 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.4 | 1,497.5 | 2.82× faster |
| bitwise and | 1,024 elements | 680.0 | 240.6 | 2.83× faster |
| left shift | 1,024 elements | 691.2 | 244.6 | 2.83× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,739,041.4 | 2,030,352.4 | 2.83× faster |
| right shift | 1,024 elements | 782.7 | 276.7 | 2.83× faster |
| in-place add | 1,024 elements | 1,102.5 | 389.5 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 970.0 | 342.7 | 2.83× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 2,893.8 | 1,021.8 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,038.6 | 366.5 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,039.4 | 366.5 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 960.2 | 338.4 | 2.84× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,173.8 | 2,880.8 | 2.84× faster |
| integer operator.invert | 3 elements, int64 | 349.5 | 123.1 | 2.84× faster |
| Output reuse: Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 22,762.4 | 8,017.2 | 2.84× faster |
| fliplr | 1,024 elements | 352.3 | 124.1 | 2.84× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,979,418.6 | 1,401,250.0 | 2.84× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,839.7 | 1,351.8 | 2.84× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,812,081.2 | 2,045,863.4 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,752.3 | 968.5 | 2.84× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,860.1 | 6,284.0 | 2.84× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 241,809.8 | 85,059.0 | 2.84× faster |
| Output reuse: logical not | 8 × 3, float64 | 349.5 | 122.9 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,191.9 | 418.9 | 2.85× faster |
| abs | 3 elements | 342.5 | 120.1 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,483.6 | 2,273.5 | 2.85× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,610.0 | 6,520.0 | 2.85× faster |
| hypot | 1,024 elements | 9,072.7 | 3,176.9 | 2.86× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 91,040.3 | 31,869.4 | 2.86× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 932.5 | 326.4 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,052.6 | 368.3 | 2.86× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 954.7 | 334.0 | 2.86× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 931.0 | 325.4 | 2.86× faster |
| Output reuse: sign | 8 × 3, float64 | 347.8 | 121.5 | 2.86× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,175.0 | 1,458.5 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 672.0 | 234.6 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,223.4 | 427.1 | 2.86× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 385,123.0 | 134,281.8 | 2.87× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 928.6 | 323.7 | 2.87× faster |
| absolute | 3 elements | 342.8 | 119.5 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,403.5 | 1,186.0 | 2.87× faster |
| fliplr | 3 elements | 354.5 | 123.5 | 2.87× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 678.4 | 236.3 | 2.87× faster |
| 3D vector absolute value | pre-existing rows | 343.4 | 119.4 | 2.88× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 938.1 | 326.1 | 2.88× faster |
| 2D vector absolute value | pre-existing rows | 343.2 | 119.3 | 2.88× faster |
| Output reuse: sqrt | 8 × 3, float64 | 316.2 | 109.9 | 2.88× faster |
| isclose | 128 × 128, strided int64, broadcast column | 75,595.9 | 26,276.8 | 2.88× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,177.7 | 409.3 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,349.5 | 6,029.5 | 2.88× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,065.0 | 1,412.1 | 2.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,464.3 | 1,550.3 | 2.88× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,011.5 | 351.2 | 2.88× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,223.1 | 3,200.1 | 2.88× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,374.3 | 823.7 | 2.88× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,375,061.4 | 822,621.6 | 2.89× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,063.2 | 1,406.9 | 2.89× faster |
| Output reuse: vecdot | 8 × 3, float64 | 811.5 | 280.8 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,059.8 | 366.6 | 2.89× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 17,901.6 | 6,191.9 | 2.89× faster |
| Arguments: array dtype | 512 × 3, int64 | 122,028.9 | 42,205.9 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,658.5 | 8,175.5 | 2.89× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 5,834.3 | 2,015.7 | 2.89× faster |
| logical xor | 3 elements | 369.5 | 127.6 | 2.90× faster |
| operator.left shift | 1,024 elements | 702.5 | 242.6 | 2.90× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,229.9 | 5,948.5 | 2.90× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 387,153.6 | 133,510.4 | 2.90× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,198.0 | 413.0 | 2.90× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,863.1 | 2,710.2 | 2.90× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,613.3 | 1,244.5 | 2.90× faster |
| logical xor | 1,024 elements | 1,596.7 | 549.1 | 2.91× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,047.5 | 703.8 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,484.5 | 9,103.5 | 2.91× faster |
| Arguments: bincount weights | 512 elements | 1,023.4 | 351.6 | 2.91× faster |
| vstack | 1,024 elements | 2,408.5 | 827.4 | 2.91× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,237.5 | 1,111.9 | 2.91× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,566.4 | 1,224.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,948.0 | 8,559.5 | 2.91× faster |
| Arguments: take clip | 512 × 3, float64 | 2,466.2 | 846.0 | 2.91× faster |
| column stack | 3 elements | 1,636.3 | 561.2 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,270.8 | 435.8 | 2.92× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,695.3 | 923.2 | 2.92× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,098.0 | 1,403.4 | 2.92× faster |
| Arguments: bincount minlength | 512 elements | 929.2 | 318.2 | 2.92× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,755.0 | 2,655.3 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,067.6 | 365.4 | 2.92× faster |
| logical not | 3 elements | 336.3 | 115.1 | 2.92× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,871.5 | 2,692.9 | 2.92× faster |
| negative | 3 elements | 346.3 | 118.4 | 2.93× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 150,110.7 | 51,308.3 | 2.93× faster |
| Output reuse: ceil | 8 × 3, float64 | 329.4 | 112.5 | 2.93× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 150,177.3 | 51,278.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,358.0 | 1,488.0 | 2.93× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,744.1 | 2,640.4 | 2.93× faster |
| sign | 1,024 elements | 1,171.4 | 399.2 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,179.6 | 8,230.4 | 2.94× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,315.2 | 1,128.3 | 2.94× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 15,175.4 | 5,164.7 | 2.94× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 716.6 | 243.9 | 2.94× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 954.3 | 324.7 | 2.94× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 47,500.5 | 16,160.2 | 2.94× faster |
| Array protocol: pickle | 3 int64 elements | 4,204.0 | 1,429.6 | 2.94× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,421.8 | 823.5 | 2.94× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 977,939.7 | 332,430.7 | 2.94× faster |
| Output reuse: floor | 8 × 3, float64 | 329.8 | 112.1 | 2.94× faster |
| around.decimals | 1,024 elements | 3,646.4 | 1,238.9 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,212.5 | 411.6 | 2.95× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,024.8 | 64,482.2 | 2.95× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,176.1 | 399.0 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 986.0 | 334.4 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,325.0 | 8,587.0 | 2.95× faster |
| integer operator.absolute | 3 elements, int64 | 350.2 | 118.7 | 2.95× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 13,058.0 | 4,421.2 | 2.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,243.2 | 1,097.1 | 2.96× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,823.0 | 1,292.5 | 2.96× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 2,442.8 | 825.5 | 2.96× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 254,114,390.8 | 85,813,041.3 | 2.96× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 958.9 | 323.8 | 2.96× faster |
| Output reuse: rint | 8 × 3, float64 | 317.0 | 107.0 | 2.96× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,037.0 | 350.0 | 2.96× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,665.5 | 1,574.5 | 2.96× faster |
| integer operator.negative | 3 elements, int64 | 368.6 | 124.2 | 2.97× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,375.4 | 463.4 | 2.97× faster |
| Output reuse: add | 32,768 elements, packed float64 | 18,223.4 | 6,134.8 | 2.97× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,451.1 | 824.2 | 2.97× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,169.7 | 2,746.7 | 2.97× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 47,993.3 | 16,130.2 | 2.98× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 23,217.1 | 7,799.1 | 2.98× faster |
| integer pow | 3 elements, int64 | 362.8 | 121.8 | 2.98× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,143.7 | 719.2 | 2.98× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,195.8 | 401.1 | 2.98× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,814.2 | 63,669.0 | 2.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,959.1 | 991.8 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,639.0 | 8,591.0 | 2.98× faster |
| integer power | 3 elements, int64 | 363.1 | 121.6 | 2.98× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 12,889.2 | 4,316.4 | 2.99× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,024.7 | 343.1 | 2.99× faster |
| round.decimals | 1,024 elements | 3,717.1 | 1,244.5 | 2.99× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,202.7 | 1,406.7 | 2.99× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 576,126.6 | 192,727.8 | 2.99× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,250.5 | 1,421.9 | 2.99× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,448.6 | 1,153.6 | 2.99× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,875.2 | 2,633.1 | 2.99× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,763.7 | 2,595.7 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,584.0 | 1,532.5 | 2.99× faster |
| stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,353.5 | 786.7 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,237.8 | 413.7 | 2.99× faster |
| integer operator.invert | 1,024 elements, int64 | 576.3 | 192.6 | 2.99× faster |
| logical not | 1,024 elements | 1,068.2 | 356.9 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,092.6 | 364.7 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,039.1 | 346.8 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,066.5 | 355.9 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,766.0 | 589.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,234.5 | 2,079.0 | 3.00× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,222.0 | 2,073.3 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,134.2 | 377.9 | 3.00× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 575,236.9 | 191,600.7 | 3.00× faster |
| inner | 1,024 elements | 862.3 | 287.2 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 23,480.6 | 7,817.1 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,192.5 | 397.0 | 3.00× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 150,527.3 | 50,070.0 | 3.01× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 536,238.8 | 178,365.8 | 3.01× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 704.1 | 234.2 | 3.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,239.1 | 1,409.5 | 3.01× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,138.3 | 378.4 | 3.01× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 12,763.0 | 4,242.2 | 3.01× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 591,386.6 | 196,561.2 | 3.01× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 206,641.2 | 68,678.7 | 3.01× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,412.0 | 2,131.0 | 3.01× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,749.4 | 2,575.4 | 3.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,304.1 | 4,418.5 | 3.01× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 535,845.8 | 177,965.0 | 3.01× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,649.7 | 68,594.3 | 3.01× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,470.2 | 1,151.6 | 3.01× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,108.0 | 2,689.9 | 3.01× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,720.1 | 1,565.8 | 3.01× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,315.5 | 2,758.5 | 3.01× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,148.5 | 2,371.2 | 3.01× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 953.1 | 316.1 | 3.01× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,461.9 | 1,148.2 | 3.01× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,725.4 | 2,561.8 | 3.02× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,553.9 | 1,178.4 | 3.02× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,247.2 | 1,407.5 | 3.02× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 206,940.8 | 68,535.4 | 3.02× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 150,882.7 | 49,962.3 | 3.02× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,957.1 | 1,310.0 | 3.02× faster |
| Contour: fill rows | 40 × 2, float64 | 681.3 | 225.5 | 3.02× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 8,001.5 | 2,648.5 | 3.02× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,496.0 | 8,438.0 | 3.02× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 707.4 | 234.1 | 3.02× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,509.8 | 1,161.0 | 3.02× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 763.5 | 252.5 | 3.02× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 955.9 | 315.9 | 3.03× faster |
| sort | 3 elements, non-monotonic | 833.6 | 275.5 | 3.03× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,034.2 | 341.7 | 3.03× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,077.6 | 355.9 | 3.03× faster |
| diff | 1,024 elements | 2,395.9 | 791.3 | 3.03× faster |
| Output reuse: signbit | 8 × 3, float64 | 322.1 | 106.4 | 3.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,897.8 | 956.2 | 3.03× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,519.1 | 1,161.2 | 3.03× faster |
| sort | 64 × 64, bool, strided axis 0 | 21,677.1 | 7,151.4 | 3.03× faster |
| argmin | 1,024 elements | 1,138.1 | 375.2 | 3.03× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,488.5 | 819.9 | 3.04× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 971.0 | 319.6 | 3.04× faster |
| Array protocol: contains | 1,024 int64 elements | 1,745.6 | 573.8 | 3.04× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 155,537.0 | 51,109.0 | 3.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,852.6 | 937.3 | 3.04× faster |
| integer operator.positive | 3 elements, int64 | 348.3 | 114.4 | 3.04× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 634.5 | 208.3 | 3.05× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,532.0 | 1,159.0 | 3.05× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,188.5 | 390.0 | 3.05× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 955.4 | 313.5 | 3.05× faster |
| diag | 3 elements | 1,058.8 | 347.3 | 3.05× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 23,179.8 | 7,592.8 | 3.05× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,783.0 | 7,787.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,896.5 | 1,275.5 | 3.05× faster |
| logical or | 3 elements | 376.6 | 123.3 | 3.06× faster |
| broadcast arrays | 1,024 elements | 1,074.3 | 351.4 | 3.06× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 206,338.0 | 67,457.3 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,198.7 | 391.9 | 3.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,317.5 | 1,084.5 | 3.06× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 360.8 | 117.9 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,533.1 | 1,154.5 | 3.06× faster |
| copy | 3 elements | 435.5 | 142.2 | 3.06× faster |
| operator.right shift | 1,024 elements | 826.9 | 269.9 | 3.06× faster |
| integer positive | 1,024 elements, int64 | 572.8 | 187.0 | 3.06× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,068.6 | 348.8 | 3.06× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 4,612.5 | 1,505.0 | 3.06× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,251.3 | 407.9 | 3.07× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,122.7 | 365.9 | 3.07× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,109.4 | 361.5 | 3.07× faster |
| Output reuse: clip | 512 × 3, float64 | 2,509.3 | 817.6 | 3.07× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 23,100.2 | 7,524.9 | 3.07× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 155,911.3 | 50,766.0 | 3.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,235.8 | 1,053.5 | 3.07× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,289.7 | 1,071.0 | 3.07× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,128.3 | 367.0 | 3.07× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,686.3 | 873.7 | 3.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,517.0 | 493.4 | 3.07× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,738.6 | 5,761.6 | 3.08× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,269.0 | 412.1 | 3.08× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,052.5 | 1,316.0 | 3.08× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,516.3 | 492.3 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,565.8 | 1,157.4 | 3.08× faster |
| 2D vector unary plus | pre-existing rows | 353.8 | 114.8 | 3.08× faster |
| Output reuse: isnan | 8 × 3, float64 | 335.6 | 108.9 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,122.1 | 1,012.5 | 3.08× faster |
| random.rand | 3 elements | 555.8 | 180.2 | 3.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 774.7 | 251.2 | 3.08× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 915.2 | 296.7 | 3.08× faster |
| Output reuse: negative | 8 × 3, float64 | 332.8 | 107.8 | 3.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,764.1 | 4,782.8 | 3.09× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 23,302.9 | 7,544.5 | 3.09× faster |
| in-place power | 1,024 elements | 760.5 | 246.0 | 3.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,613.0 | 1,166.9 | 3.10× faster |
| less equal | 3 elements | 376.4 | 121.5 | 3.10× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,561.1 | 4,378.5 | 3.10× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,653.0 | 533.5 | 3.10× faster |
| integer operator.positive | 1,024 elements, int64 | 589.6 | 190.3 | 3.10× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 484,274.4 | 156,260.3 | 3.10× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 64,263,381.5 | 20,735,625.3 | 3.10× faster |
| 3D vector unary plus | pre-existing rows | 354.7 | 114.4 | 3.10× faster |
| Arguments: unique equal nan | 512 elements | 11,119.0 | 3,587.4 | 3.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,589.9 | 1,157.7 | 3.10× faster |
| logical and: int64 / float scalar first | 576 elements | 1,782.4 | 574.6 | 3.10× faster |
| bool | scalar 3 | 257.8 | 83.0 | 3.11× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 485,062.2 | 156,172.6 | 3.11× faster |
| integer equal | 3 elements, int64 | 364.9 | 117.5 | 3.11× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 644.5 | 207.5 | 3.11× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 958.0 | 308.0 | 3.11× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 796.5 | 256.0 | 3.11× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,623.3 | 7,591.9 | 3.11× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,864.2 | 1,562.7 | 3.11× faster |
| broadcast arrays | 3 elements | 1,093.6 | 351.3 | 3.11× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,635.7 | 1,168.0 | 3.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,143.6 | 367.2 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,824.5 | 7,969.0 | 3.12× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,303.0 | 418.2 | 3.12× faster |
| logical and: int64 / float scalar | 576 elements | 1,798.3 | 577.0 | 3.12× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 23,209.5 | 7,446.5 | 3.12× faster |
| less | 3 elements | 378.5 | 121.4 | 3.12× faster |
| not equal | 3 elements | 377.2 | 121.0 | 3.12× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 927.4 | 297.4 | 3.12× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,918.0 | 4,783.5 | 3.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,738.0 | 7,916.5 | 3.12× faster |
| equal | 3 elements | 382.3 | 122.3 | 3.13× faster |
| operator.matmul | 1,024 elements | 911.7 | 291.4 | 3.13× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,203.0 | 1,023.7 | 3.13× faster |
| isneginf | 1,024 elements | 1,769.0 | 565.0 | 3.13× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,386.1 | 1,081.3 | 3.13× faster |
| distance | 1,024 elements | 2,269.7 | 724.5 | 3.13× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,746.2 | 8,856.3 | 3.13× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,134.6 | 362.1 | 3.13× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,578.8 | 822.9 | 3.13× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,826.5 | 7,602.4 | 3.13× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,570.9 | 820.2 | 3.13× faster |
| bool | scalar 1,024 | 257.7 | 82.2 | 3.14× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,504.2 | 1,116.6 | 3.14× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,093.0 | 665.9 | 3.14× faster |
| integer less | 3 elements, int64 | 369.1 | 117.2 | 3.15× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,068.7 | 974.5 | 3.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,832.5 | 1,217.0 | 3.15× faster |
| Output reuse: abs | 8 × 3, float64 | 332.4 | 105.5 | 3.15× faster |
| bitwise or | 3 elements | 364.1 | 115.5 | 3.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,880.0 | 1,548.5 | 3.15× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 188,044.2 | 59,667.4 | 3.15× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,398.4 | 1,077.4 | 3.15× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,560.7 | 1,128.7 | 3.15× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 167,375.7 | 53,042.0 | 3.16× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,975.5 | 1,259.6 | 3.16× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 615,291.6 | 194,899.2 | 3.16× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 2,631.3 | 832.8 | 3.16× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,640.0 | 519.0 | 3.16× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 12,101.3 | 3,829.4 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,113.1 | 352.2 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 23,747.5 | 7,505.5 | 3.16× faster |
| ptp | 1,024 elements | 2,517.8 | 795.5 | 3.17× faster |
| squared length | 1,024 elements | 720.4 | 227.5 | 3.17× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,283.4 | 2,929.7 | 3.17× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,525.3 | 796.9 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,956.0 | 1,248.0 | 3.17× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,279.8 | 719.1 | 3.17× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,642.4 | 1,148.7 | 3.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,519.5 | 1,109.4 | 3.17× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,486.9 | 468.3 | 3.18× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,360.0 | 1,058.1 | 3.18× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 39,690.4 | 12,494.2 | 3.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,409.1 | 1,072.5 | 3.18× faster |
| integer less equal | 3 elements, int64 | 368.6 | 116.0 | 3.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,152.9 | 1,306.4 | 3.18× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 2,715.7 | 854.2 | 3.18× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,088.1 | 342.2 | 3.18× faster |
| integer greater equal | 3 elements, int64 | 370.1 | 116.3 | 3.18× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,868.4 | 587.0 | 3.18× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 552,326.6 | 173,473.5 | 3.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,845.1 | 1,521.4 | 3.18× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 23,241.3 | 7,296.5 | 3.19× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,844.0 | 4,973.5 | 3.19× faster |
| stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,419.7 | 759.2 | 3.19× faster |
| integer greater | 3 elements, int64 | 369.9 | 116.0 | 3.19× faster |
| array equal | 1,024 elements | 1,642.7 | 515.1 | 3.19× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 4,097 elements | 2,325.0 | 729.0 | 3.19× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,159.4 | 173,425.8 | 3.19× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,187.1 | 371.7 | 3.19× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 34,183.8 | 10,700.0 | 3.19× faster |
| bitwise and | 3 elements | 362.9 | 113.6 | 3.19× faster |
| ix | 1,024 elements | 1,948.7 | 609.9 | 3.20× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 3,560.3 | 1,113.9 | 3.20× faster |
| Output reuse: positive | 8 × 3, float64 | 329.8 | 103.2 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,833.5 | 1,511.5 | 3.20× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 3,469.3 | 1,084.9 | 3.20× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 166,900.9 | 52,183.2 | 3.20× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,711.2 | 3,036.2 | 3.20× faster |
| integer operator.true divide | 3 elements, int64 | 863.3 | 269.9 | 3.20× faster |
| Output reuse: isfinite | 8 × 3, float64 | 336.7 | 105.3 | 3.20× faster |
| squared length | 128 values, packed bool | 247.6 | 77.3 | 3.20× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 2,628.2 | 820.8 | 3.20× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 776.5 | 242.4 | 3.20× faster |
| remainder | 3 elements | 388.7 | 121.3 | 3.20× faster |
| mod | 3 elements | 388.7 | 121.2 | 3.21× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,013.7 | 316.0 | 3.21× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,378.0 | 4,793.0 | 3.21× faster |
| diag | 32 elements | 1,427.3 | 444.6 | 3.21× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,826.5 | 1,188.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,243.0 | 385.8 | 3.22× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 783.0 | 243.0 | 3.22× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,102.5 | 1,583.0 | 3.22× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,392.9 | 1,983.1 | 3.22× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,843.0 | 4,603.5 | 3.22× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,645.0 | 819.2 | 3.23× faster |
| bitwise xor | 3 elements | 363.7 | 112.7 | 3.23× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,649.3 | 820.3 | 3.23× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,654.6 | 1,131.0 | 3.23× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,461.6 | 1,689.2 | 3.23× faster |
| Output reuse: isinf | 8 × 3, float64 | 337.7 | 104.4 | 3.24× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,396.0 | 1,049.4 | 3.24× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,470.8 | 454.5 | 3.24× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,122.8 | 346.8 | 3.24× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,205.0 | 372.2 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,739.0 | 7,018.5 | 3.24× faster |
| Arguments: randint dtype | 512 Boolean elements | 5,254.9 | 1,621.8 | 3.24× faster |
| integer not equal | 3 elements, int64 | 379.8 | 117.2 | 3.24× faster |
| cumsum | 1,024 elements | 3,854.2 | 1,189.3 | 3.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,586.8 | 1,414.9 | 3.24× faster |
| array equiv | 1,024 elements | 1,956.2 | 603.4 | 3.24× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,409.7 | 1,976.2 | 3.24× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,492.0 | 1,076.3 | 3.24× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,230.3 | 379.2 | 3.24× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 1,846.8 | 568.5 | 3.25× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,510.0 | 1,080.2 | 3.25× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,514.5 | 1,081.1 | 3.25× faster |
| greater | 3 elements | 390.8 | 120.2 | 3.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 304.6 | 93.6 | 3.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,646.8 | 1,428.5 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,091.0 | 335.2 | 3.25× faster |
| integer subtract | 3 elements, int64 | 362.5 | 111.3 | 3.26× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,146.3 | 965.2 | 3.26× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 190,034.7 | 58,269.0 | 3.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,815.6 | 1,169.9 | 3.26× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,657.7 | 813.4 | 3.27× faster |
| integer multiply | 3 elements, int64 | 363.6 | 111.2 | 3.27× faster |
| Array method: sum | 1,024 elements | 754.4 | 230.8 | 3.27× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 306.8 | 93.8 | 3.27× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,525.0 | 2,605.2 | 3.27× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,056.2 | 7,653.4 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,595.3 | 1,097.4 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,580.5 | 1,092.8 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,214.1 | 370.2 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,420.5 | 1,652.6 | 3.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,172.2 | 967.0 | 3.28× faster |
| ix | 3 elements | 1,938.3 | 590.5 | 3.28× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,481.8 | 451.3 | 3.28× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 189,617.1 | 57,657.7 | 3.29× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,214.9 | 2,801.9 | 3.29× faster |
| integer add | 3 elements, int64 | 364.6 | 110.7 | 3.29× faster |
| Output reuse: invert | 8 × 3, int64 | 319.4 | 96.9 | 3.30× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,956.4 | 1,199.3 | 3.30× faster |
| vstack | 3 elements | 1,753.5 | 531.4 | 3.30× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,338.3 | 7,667.5 | 3.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 23,188.0 | 7,016.6 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,101.1 | 1,240.0 | 3.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,971.4 | 1,200.6 | 3.31× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,639.8 | 797.1 | 3.31× faster |
| 2D vector negation | pre-existing rows | 363.2 | 109.6 | 3.32× faster |
| 3D vector negation | pre-existing rows | 363.6 | 109.6 | 3.32× faster |
| right shift | 3 elements | 362.5 | 109.2 | 3.32× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,134.5 | 341.5 | 3.32× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 1,883.1 | 566.7 | 3.32× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 3,470.6 | 1,044.2 | 3.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,372.4 | 1,013.7 | 3.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,427.2 | 7,938.3 | 3.33× faster |
| ones like | 1,024 elements | 1,392.9 | 418.2 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,596.7 | 1,379.2 | 3.33× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,200.3 | 165,752.1 | 3.34× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,187.7 | 7,842.3 | 3.34× faster |
| copy | 1,024 elements | 703.2 | 210.5 | 3.34× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 14,950.3 | 4,475.3 | 3.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,281.5 | 1,877.5 | 3.35× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 553,039.4 | 165,235.0 | 3.35× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,166.5 | 348.4 | 3.35× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 22,968.6 | 6,847.7 | 3.35× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 2,559.8 | 762.8 | 3.36× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,181.0 | 2,435.2 | 3.36× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 477,662.6 | 142,174.7 | 3.36× faster |
| left shift | 3 elements | 368.8 | 109.8 | 3.36× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 477,723.0 | 142,177.0 | 3.36× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,214.3 | 2,742.1 | 3.36× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 497.2 | 147.9 | 3.36× faster |
| arange: float dtype | 576 elements | 747.4 | 222.3 | 3.36× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,882.7 | 559.4 | 3.37× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 13,877.0 | 4,121.9 | 3.37× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,845.6 | 547.8 | 3.37× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,616.4 | 1,369.8 | 3.37× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 469,747.9 | 139,381.2 | 3.37× faster |
| eye | 2 × 2 | 1,105.0 | 327.5 | 3.37× faster |
| Arguments: searchsorted right | 512 elements | 997.1 | 295.4 | 3.38× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 469,104.4 | 138,954.5 | 3.38× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,992.7 | 1,182.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,991.0 | 1,180.5 | 3.38× faster |
| trace | 32 × 32 | 990.5 | 293.0 | 3.38× faster |
| full | 1,024 elements | 1,031.9 | 305.1 | 3.38× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 719.0 | 212.6 | 3.38× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 125,809.6 | 37,194.4 | 3.38× faster |
| in-place subtract | 1,024 elements | 1,100.0 | 325.0 | 3.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 298.8 | 88.3 | 3.38× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 4,097 elements | 2,367.8 | 698.8 | 3.39× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 13,931.1 | 4,111.2 | 3.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,640.9 | 1,073.2 | 3.39× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 23,143.0 | 6,816.5 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,147.0 | 1,516.0 | 3.40× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,699.4 | 1,972.8 | 3.40× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,241.8 | 1,837.7 | 3.40× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 2,583.2 | 760.5 | 3.40× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,997.5 | 588.0 | 3.40× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,732.5 | 1,981.6 | 3.40× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,558.0 | 1,341.2 | 3.40× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,087.9 | 319.1 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,887.5 | 1,139.0 | 3.41× faster |
| diff | 3 elements | 1,752.5 | 513.0 | 3.42× faster |
| Array method: prod | 3 elements | 663.7 | 194.2 | 3.42× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 6,385.0 | 1,867.4 | 3.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,813.5 | 1,114.5 | 3.42× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,788.0 | 1,982.0 | 3.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,599.0 | 1,341.5 | 3.43× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,778.4 | 1,975.4 | 3.43× faster |
| Output reuse: fabs | 8 × 3, float64 | 356.2 | 103.8 | 3.43× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,030.8 | 1,173.5 | 3.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,588.6 | 462.5 | 3.43× faster |
| Array method: min | 3 elements | 518.3 | 150.9 | 3.44× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,193.4 | 2,384.1 | 3.44× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 417,583.2 | 121,476.7 | 3.44× faster |
| logical and: int64 / int scalar first | 10,000 elements | 13,874.7 | 4,035.6 | 3.44× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 302.6 | 88.0 | 3.44× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,249.9 | 363.2 | 3.44× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,264.5 | 367.4 | 3.44× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 308.7 | 89.6 | 3.45× faster |
| logical and: int64 / int scalar | 10,000 elements | 13,901.3 | 4,030.5 | 3.45× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,879.0 | 2,284.1 | 3.45× faster |
| Output reuse: round | 512 × 3, float64 | 1,373.1 | 397.9 | 3.45× faster |
| stack | 1,024 elements | 2,595.5 | 751.7 | 3.45× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,076.0 | 890.4 | 3.45× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 310.1 | 89.6 | 3.46× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 6,333.1 | 1,827.6 | 3.47× faster |
| hstack | 1,024 elements | 1,816.6 | 524.2 | 3.47× faster |
| Array method: prod | 1,024 elements | 1,754.7 | 504.8 | 3.48× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,108.4 | 318.5 | 3.48× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,260.3 | 5,246.4 | 3.48× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,898.0 | 1,118.7 | 3.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,756.2 | 1,364.3 | 3.49× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 760.9 | 218.2 | 3.49× faster |
| cross | 1,024 × 3 | 23,200.5 | 6,646.5 | 3.49× faster |
| full like | 1,024 elements | 1,215.4 | 347.8 | 3.49× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,696.0 | 1,057.8 | 3.49× faster |
| Array method: max | 3 elements | 517.7 | 148.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,489.6 | 1,283.5 | 3.50× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 422,644.9 | 120,803.3 | 3.50× faster |
| greater equal | 3 elements | 413.8 | 118.3 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,365.5 | 1,247.1 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,460.5 | 1,273.6 | 3.50× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 39,760.8 | 11,348.6 | 3.50× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,790.2 | 12,783.1 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,672.5 | 1,333.0 | 3.51× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,017.1 | 2,571.0 | 3.51× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 980.8 | 279.6 | 3.51× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 39,680.0 | 11,305.3 | 3.51× faster |
| Output reuse: fmin | 8 × 3, float64 | 578.1 | 164.7 | 3.51× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,138.9 | 2,033.3 | 3.51× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,235.0 | 351.6 | 3.51× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,372.0 | 390.5 | 3.51× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,202.4 | 2,616.7 | 3.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,491.0 | 1,276.0 | 3.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,373.2 | 1,242.5 | 3.52× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 974.1 | 276.3 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,589.0 | 3,284.0 | 3.53× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,823.0 | 1,649.1 | 3.53× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,729.6 | 1,904.3 | 3.53× faster |
| array equiv | 3 elements | 1,505.2 | 425.7 | 3.54× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,389,209.2 | 392,225.6 | 3.54× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,796.4 | 506.9 | 3.54× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,005.6 | 283.1 | 3.55× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 76,819.8 | 21,621.9 | 3.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,553.0 | 3,246.9 | 3.56× faster |
| Arguments: full dtype | 8 × 3, int64 | 922.0 | 259.0 | 3.56× faster |
| trace | 1 × 3 | 973.6 | 273.5 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,260.1 | 3.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,552.5 | 1,272.9 | 3.58× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 77,630.2 | 21,698.3 | 3.58× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 477.2 | 133.4 | 3.58× faster |
| rollaxis | 16 × 64 | 616.7 | 172.3 | 3.58× faster |
| isposinf | 1,024 elements | 2,248.7 | 628.0 | 3.58× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 478.0 | 133.3 | 3.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,512.0 | 1,258.0 | 3.59× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,435.4 | 1,514.5 | 3.59× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,620.9 | 2,122.3 | 3.59× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,490.9 | 972.0 | 3.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 969.9 | 270.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 969.2 | 269.6 | 3.59× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,719.4 | 1,034.7 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,617.5 | 3,509.5 | 3.60× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,256.5 | 1,739.9 | 3.60× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,651.9 | 1,848.6 | 3.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,560.0 | 3,489.0 | 3.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,904.9 | 1,083.0 | 3.61× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,204.6 | 1,998.1 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,607.5 | 3,219.1 | 3.61× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,232.5 | 2,002.7 | 3.61× faster |
| intp | scalar 1,024 | 294.8 | 81.6 | 3.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,397.5 | 3,425.1 | 3.62× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,411.6 | 8,673.2 | 3.62× faster |
| integer operator.equal | 3 elements, int64 | 394.2 | 108.8 | 3.62× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,474.7 | 1,510.1 | 3.63× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 60,742.5 | 16,747.0 | 3.63× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 31,159.2 | 8,578.5 | 3.63× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,547.1 | 976.1 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,627.0 | 3,199.4 | 3.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,580.9 | 1,260.5 | 3.63× faster |
| intp | scalar 3 | 294.7 | 81.1 | 3.63× faster |
| eye | 32 × 32 | 1,544.5 | 424.8 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,844.0 | 3,532.0 | 3.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,938.0 | 1,357.5 | 3.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,683.5 | 1,287.4 | 3.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,041.0 | 2,209.0 | 3.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,483.9 | 1,505.6 | 3.64× faster |
| int64 | scalar 1,024 | 295.8 | 81.2 | 3.65× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 30,241.4 | 8,294.5 | 3.65× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 975.0 | 267.3 | 3.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 968.8 | 265.6 | 3.65× faster |
| integer operator.less | 3 elements, int64 | 397.8 | 108.9 | 3.65× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,836.4 | 2,144.2 | 3.65× faster |
| Arguments: take clip | 8 × 3, float64 | 1,011.8 | 276.8 | 3.66× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,910.3 | 1,616.5 | 3.66× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,925.6 | 1,073.7 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,775.0 | 3,220.0 | 3.66× faster |
| integer operator.greater equal | 3 elements, int64 | 398.5 | 108.9 | 3.66× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,525.8 | 963.4 | 3.66× faster |
| integer operator.less equal | 3 elements, int64 | 396.6 | 108.3 | 3.66× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,430.0 | 3,120.5 | 3.66× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,365.0 | 372.5 | 3.66× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,178.2 | 321.4 | 3.67× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,511.6 | 1,502.5 | 3.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,873.0 | 1,327.9 | 3.67× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,302.9 | 354.5 | 3.68× faster |
| linalg.norm | 1,024 elements | 1,142.8 | 310.4 | 3.68× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,728.0 | 1,284.0 | 3.68× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,946.9 | 1,071.6 | 3.68× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 201,083.8 | 54,584.8 | 3.68× faster |
| Array protocol: iter | 1,024 int64 elements | 28,751.9 | 7,788.6 | 3.69× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,138.8 | 849.8 | 3.69× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,368.5 | 370.5 | 3.69× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,552.1 | 1,502.7 | 3.69× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,082.7 | 54,131.7 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,187.0 | 1,403.2 | 3.70× faster |
| argwhere | 1,024 elements | 5,200.2 | 1,406.4 | 3.70× faster |
| operator.right shift | 3 elements | 392.1 | 105.9 | 3.70× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,094.4 | 295.1 | 3.71× faster |
| integer operator.greater | 3 elements, int64 | 403.9 | 108.8 | 3.71× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,607.8 | 971.3 | 3.71× faster |
| rollaxis | 1 × 3 | 639.8 | 172.1 | 3.72× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 865.1 | 232.6 | 3.72× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 188,602.3 | 50,699.1 | 3.72× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,331.2 | 357.8 | 3.72× faster |
| int64 | scalar 3 | 302.4 | 81.2 | 3.72× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,332.4 | 357.8 | 3.72× faster |
| Array method: any | 3 elements | 1,117.4 | 299.9 | 3.73× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,143.4 | 573.2 | 3.74× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,962.2 | 3,733.2 | 3.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,917.0 | 1,314.5 | 3.74× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,827.6 | 2,358.5 | 3.74× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 962.9 | 256.9 | 3.75× faster |
| integer operator.bitwise or | 3 elements, int64 | 394.2 | 105.1 | 3.75× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 9,003.7 | 2,400.6 | 3.75× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,924.1 | 2,110.1 | 3.76× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,001.7 | 2,130.6 | 3.76× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,537.8 | 409.2 | 3.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 8,836.9 | 2,348.7 | 3.76× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 48,782.0 | 12,963.2 | 3.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,392.3 | 1,165.9 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,390.9 | 1,165.4 | 3.77× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 188,029.9 | 49,845.6 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,390.1 | 1,163.4 | 3.77× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.5 | 1,218.5 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,393.0 | 1,163.3 | 3.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,406.5 | 1,166.3 | 3.78× faster |
| integer operator.bitwise and | 3 elements, int64 | 394.1 | 104.3 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,093.5 | 2,935.0 | 3.78× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,605.0 | 16,556.1 | 3.78× faster |
| operator.xor | 3 elements | 396.9 | 105.0 | 3.78× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,331.8 | 352.1 | 3.78× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,701.1 | 16,575.0 | 3.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,807.5 | 741.9 | 3.78× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,638.5 | 1,489.8 | 3.78× faster |
| around | 1,024 elements | 1,364.5 | 360.5 | 3.78× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,540.4 | 1,199.5 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,064.4 | 2,921.5 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,766.0 | 1,257.5 | 3.79× faster |
| integer operator.not equal | 3 elements, int64 | 409.5 | 107.9 | 3.79× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 14,079.7 | 3,709.1 | 3.80× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,079.9 | 1,074.7 | 3.80× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,939.2 | 4,979.9 | 3.80× faster |
| array equal | 3 elements | 1,279.5 | 336.4 | 3.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,543.0 | 1,194.0 | 3.80× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 711,399.4 | 186,953.4 | 3.81× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,247.9 | 1,641.9 | 3.81× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,635.0 | 5,158.5 | 3.81× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,254.4 | 329.5 | 3.81× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,176.4 | 309.0 | 3.81× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,334.7 | 350.5 | 3.81× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,536.5 | 403.5 | 3.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,444.9 | 1,166.0 | 3.81× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 4,086.6 | 1,071.8 | 3.81× faster |
| Output reuse: fmax | 8 × 3, float64 | 612.0 | 160.4 | 3.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,371.4 | 1,406.1 | 3.82× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,902.3 | 497.3 | 3.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,318.5 | 1,651.5 | 3.83× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,888.8 | 1,015.5 | 3.83× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,710.5 | 70,928.6 | 3.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 974.7 | 254.4 | 3.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,388.7 | 1,404.8 | 3.84× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,306.0 | 861.6 | 3.84× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,244.4 | 70,560.0 | 3.84× faster |
| integer operator.add | 3 elements, int64 | 393.6 | 102.4 | 3.84× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 47,604.4 | 12,381.8 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,667.0 | 2,771.6 | 3.85× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,187.5 | 3,165.0 | 3.85× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,572.6 | 3,523.4 | 3.85× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,525.5 | 396.0 | 3.85× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,138.8 | 554.9 | 3.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,431.4 | 1,409.0 | 3.85× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,960.1 | 5,172.7 | 3.86× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,105.8 | 1,063.3 | 3.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,205.0 | 1,347.4 | 3.86× faster |
| ravel multi index | 3 elements | 995.6 | 257.7 | 3.86× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,860.0 | 1,515.9 | 3.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,179.5 | 3,149.5 | 3.87× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 25,784.8 | 6,665.7 | 3.87× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,141.0 | 1,587.5 | 3.87× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,888.3 | 1,005.0 | 3.87× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,860.6 | 739.0 | 3.87× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,590.2 | 927.3 | 3.87× faster |
| operator.left shift | 3 elements | 399.7 | 103.1 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,015.0 | 2,841.5 | 3.88× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 934.7 | 241.0 | 3.88× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,898.1 | 489.3 | 3.88× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 34,447.7 | 8,878.0 | 3.88× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 935.6 | 241.0 | 3.88× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,122.0 | 12,395.1 | 3.88× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,962.9 | 1,278.2 | 3.88× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 38,259.0 | 9,844.2 | 3.89× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 20,587.2 | 5,296.0 | 3.89× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,853.5 | 2,790.0 | 3.89× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,268.2 | 839.6 | 3.89× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 934.9 | 240.1 | 3.89× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,425.0 | 1,392.6 | 3.90× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 39,013.8 | 10,013.8 | 3.90× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 418,237.0 | 107,344.6 | 3.90× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 38,242.6 | 9,806.8 | 3.90× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,288,671.0 | 586,720.8 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,243.5 | 1,600.0 | 3.90× faster |
| integer operator.multiply | 3 elements, int64 | 394.0 | 100.8 | 3.91× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 6,809.7 | 1,741.4 | 3.91× faster |
| Arguments: allclose atol | 512 × 3, float64 | 20,696.8 | 5,292.0 | 3.91× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,809.1 | 462.5 | 3.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 5,083.0 | 1,299.1 | 3.91× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 500.1 | 127.7 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,038.0 | 1,286.9 | 3.91× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,590.0 | 1,170.9 | 3.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,061.4 | 3,076.5 | 3.92× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,926.4 | 746.2 | 3.92× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 13,880.2 | 3,538.6 | 3.92× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 76,256.0 | 19,436.4 | 3.92× faster |
| integer operator.subtract | 3 elements, int64 | 390.7 | 99.5 | 3.93× faster |
| count nonzero | 128 values, packed bool | 248.9 | 63.3 | 3.93× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 14,451.8 | 3,675.2 | 3.93× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 76,512.2 | 19,422.5 | 3.94× faster |
| Output reuse: argmax | 8 × 3, float64 | 843.2 | 214.0 | 3.94× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,151.1 | 292.0 | 3.94× faster |
| Output reuse: argmin | 8 × 3, float64 | 841.8 | 213.4 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,070.0 | 2,806.0 | 3.95× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,710.8 | 1,699.5 | 3.95× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 372,326.6 | 94,236.5 | 3.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,242.5 | 3,097.5 | 3.95× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,174.0 | 1,561.9 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,608.0 | 3,441.5 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,803.0 | 3,490.5 | 3.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,612.0 | 912.6 | 3.96× faster |
| flatnonzero | 3 elements | 934.0 | 235.7 | 3.96× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 845.1 | 213.2 | 3.96× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 538.2 | 135.7 | 3.97× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,152.9 | 1,299.0 | 3.97× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 39,189.9 | 9,878.2 | 3.97× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,918.2 | 483.5 | 3.97× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 968.7 | 244.1 | 3.97× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,687.0 | 3,449.5 | 3.97× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,250.8 | 1,575.3 | 3.97× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,079.7 | 523.8 | 3.97× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,593.3 | 401.2 | 3.97× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 319,383.6 | 80,397.6 | 3.97× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,555.1 | 1,649.5 | 3.97× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 9,008.7 | 2,264.6 | 3.98× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,222.9 | 307.4 | 3.98× faster |
| 2D vector addition | indexed row, tuple as left operand | 841.7 | 211.5 | 3.98× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,803.5 | 704.0 | 3.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,217.0 | 1,309.5 | 3.98× faster |
| in-place bitwise xor | 1,024 elements | 1,127.9 | 283.0 | 3.99× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,843.6 | 963.5 | 3.99× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,396.6 | 600.5 | 3.99× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,166.4 | 292.2 | 3.99× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,991.4 | 999.3 | 3.99× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,345,367.0 | 587,144.6 | 3.99× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 2,406.3 | 602.1 | 4.00× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,091.1 | 1,023.4 | 4.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,507.0 | 376.5 | 4.00× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,197.5 | 548.7 | 4.01× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 527.8 | 131.7 | 4.01× faster |
| 2D vector addition | indexed row, tuple as right operand | 856.8 | 213.8 | 4.01× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 931.1 | 232.0 | 4.01× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 926.6 | 230.7 | 4.02× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 528.2 | 131.5 | 4.02× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,532.0 | 630.4 | 4.02× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,383.6 | 1,091.1 | 4.02× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,137,960.6 | 780,586.0 | 4.02× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,696.9 | 919.2 | 4.02× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,430.2 | 604.1 | 4.02× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 2,411.8 | 599.3 | 4.02× faster |
| stack | 3 elements | 1,833.3 | 455.5 | 4.02× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,339.8 | 1,077.9 | 4.03× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,613.0 | 1,391.9 | 4.03× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,074.5 | 514.1 | 4.04× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 2,439.2 | 603.7 | 4.04× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 39,831.9 | 9,844.4 | 4.05× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 833.7 | 206.0 | 4.05× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,662.2 | 1,645.6 | 4.05× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,217.9 | 300.8 | 4.05× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,649.7 | 1,148.2 | 4.05× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,554.3 | 630.7 | 4.05× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,043.3 | 1,492.0 | 4.05× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,547.2 | 628.5 | 4.05× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 39,983.1 | 9,862.4 | 4.05× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 843.8 | 207.9 | 4.06× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,372.8 | 583.9 | 4.06× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,389.1 | 1,079.7 | 4.07× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 5,970.7 | 1,467.4 | 4.07× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 2,454.9 | 603.3 | 4.07× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,191.5 | 2,009.3 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,775.1 | 924.9 | 4.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,270.5 | 1,779.0 | 4.09× faster |
| round | 1,024 elements | 1,295.8 | 317.0 | 4.09× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,983.3 | 729.7 | 4.09× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 186,724.6 | 45,671.6 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 857.0 | 209.3 | 4.09× faster |
| amin | 1,024 elements | 1,433.6 | 350.0 | 4.10× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 5,906.1 | 1,441.6 | 4.10× faster |
| full like | 3 elements | 867.8 | 211.8 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 852.0 | 207.9 | 4.10× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,170.5 | 5,163.0 | 4.10× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,032.1 | 738.7 | 4.10× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,513.5 | 612.0 | 4.11× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,376.6 | 578.1 | 4.11× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 3,719.8 | 904.7 | 4.11× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 2,708.8 | 657.8 | 4.12× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,143.5 | 1,249.0 | 4.12× faster |
| 3D vector addition | indexed row, tuple as right operand | 888.3 | 215.4 | 4.12× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,131.2 | 274.1 | 4.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,022.6 | 3,396.9 | 4.13× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 632,639.3 | 152,998.2 | 4.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,436.5 | 1,556.5 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,970.5 | 3,134.0 | 4.14× faster |
| full | 3 elements | 697.8 | 168.4 | 4.14× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,042.0 | 1,216.0 | 4.15× faster |
| rad2deg | 1,024 elements | 1,727.9 | 416.7 | 4.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 959.5 | 231.3 | 4.15× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,146.4 | 276.2 | 4.15× faster |
| Array protocol: iter | 3 int64 elements | 572.0 | 137.8 | 4.15× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,142.7 | 274.8 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 865.6 | 208.1 | 4.16× faster |
| degrees | 1,024 elements | 1,732.8 | 416.6 | 4.16× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 2,750.8 | 661.1 | 4.16× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,044.8 | 48,307.0 | 4.16× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,221.6 | 773.9 | 4.16× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,224.9 | 294.3 | 4.16× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,020.7 | 725.1 | 4.17× faster |
| Arguments: searchsorted right | 8 elements | 938.9 | 225.3 | 4.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,233.2 | 295.2 | 4.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,521.5 | 5,151.5 | 4.18× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,373.6 | 5,354.5 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,520.2 | 1,320.9 | 4.18× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 200,851.5 | 48,054.8 | 4.18× faster |
| logical or | 1,024 elements | 1,617.0 | 386.9 | 4.18× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,722.4 | 411.8 | 4.18× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,054.0 | 491.1 | 4.18× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 886.3 | 211.9 | 4.18× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,393.2 | 572.1 | 4.18× faster |
| Arguments: fromiter count | 512 Python integers | 10,413.2 | 2,488.4 | 4.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,500.6 | 4,658.8 | 4.19× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,524.0 | 603.0 | 4.19× faster |
| Output reuse: greater | 8 × 3, float64 | 572.6 | 136.7 | 4.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,455.5 | 2,972.5 | 4.19× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,210.8 | 48,009.8 | 4.19× faster |
| positive | 1,024 elements | 805.6 | 192.0 | 4.20× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,226.0 | 766.4 | 4.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,400.0 | 5,320.5 | 4.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,093.0 | 1,209.0 | 4.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,506.6 | 1,069.6 | 4.21× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,903.7 | 1,163.0 | 4.22× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 34,129.8 | 8,094.0 | 4.22× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,425.0 | 575.0 | 4.22× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 976.3 | 231.4 | 4.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,659.0 | 5,133.0 | 4.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 885.5 | 209.8 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,258.5 | 3,141.5 | 4.22× faster |
| in-place bitwise or | 1,024 elements | 1,098.0 | 260.1 | 4.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 890.9 | 210.9 | 4.22× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 169,346.1 | 40,095.7 | 4.22× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,212.0 | 760.4 | 4.22× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 8,881.8 | 2,102.7 | 4.22× faster |
| 3D vector addition | indexed row, tuple as left operand | 895.2 | 211.8 | 4.23× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 870.1 | 205.6 | 4.23× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 204,379.2 | 48,266.5 | 4.23× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 980.5 | 231.5 | 4.23× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,096.1 | 494.9 | 4.24× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 417,709.7 | 98,579.4 | 4.24× faster |
| divmod | 3 elements | 944.0 | 222.8 | 4.24× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,954,631.6 | 460,752.4 | 4.24× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,222.6 | 287.9 | 4.25× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,362.4 | 555.6 | 4.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,122.0 | 3,085.5 | 4.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,237.5 | 291.0 | 4.25× faster |
| Output reuse: maximum | 8 × 3, float64 | 607.9 | 142.7 | 4.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,223.5 | 3,101.0 | 4.26× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 893.3 | 209.3 | 4.27× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 852.2 | 199.5 | 4.27× faster |
| identity | 2 × 2 | 1,503.6 | 351.9 | 4.27× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,377.7 | 556.2 | 4.27× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 167,435.7 | 39,166.7 | 4.27× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,690.9 | 1,331.2 | 4.27× faster |
| Arguments: ones dtype | 8 × 3, int64 | 867.3 | 202.7 | 4.28× faster |
| Output reuse: minimum | 8 × 3, float64 | 608.7 | 142.2 | 4.28× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,890.5 | 1,610.3 | 4.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,131.5 | 1,199.0 | 4.28× faster |
| amax | 1,024 elements | 1,428.6 | 332.7 | 4.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,675.2 | 855.6 | 4.30× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,876.7 | 1,598.9 | 4.30× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,360.6 | 548.7 | 4.30× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,913.5 | 1,142.1 | 4.30× faster |
| take | 1,024 elements | 2,285.3 | 531.2 | 4.30× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 186,270.0 | 43,278.6 | 4.30× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,721.1 | 1,327.6 | 4.31× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,373.0 | 550.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,830.0 | 1,350.5 | 4.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,240.0 | 1,675.0 | 4.32× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,559.6 | 1,054.0 | 4.33× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 7,153.7 | 1,653.3 | 4.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 583.6 | 134.9 | 4.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,508.5 | 579.5 | 4.33× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 2,502.0 | 578.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,695.6 | 1,314.5 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,188.9 | 274.4 | 4.33× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 75,626.3 | 17,437.9 | 4.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,459.0 | 5,177.5 | 4.34× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,582.1 | 1,516.5 | 4.34× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,507.5 | 808.1 | 4.34× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 8,072.4 | 1,857.3 | 4.35× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,928,671.2 | 443,515.4 | 4.35× faster |
| Output reuse: greater equal | 8 × 3, float64 | 577.6 | 132.8 | 4.35× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,159.1 | 496.0 | 4.35× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,391.9 | 549.5 | 4.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,932.0 | 1,132.3 | 4.36× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,435.7 | 1,476.5 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,407.5 | 552.0 | 4.36× faster |
| in-place bitwise and | 1,024 elements | 1,125.5 | 258.0 | 4.36× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 511,503.5 | 117,205.9 | 4.36× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 513,086.7 | 117,562.0 | 4.36× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,682.2 | 385.2 | 4.37× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 511,722.0 | 117,153.9 | 4.37× faster |
| interp | 1,024 elements | 7,376.4 | 1,688.7 | 4.37× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,603.5 | 1,739.8 | 4.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.9 | 276.7 | 4.37× faster |
| fromiter | 1,024 elements | 19,947.3 | 4,560.8 | 4.37× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,364.2 | 540.5 | 4.37× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,117.6 | 712.7 | 4.37× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 2,624.6 | 599.4 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,563.0 | 585.0 | 4.38× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,915.3 | 437.0 | 4.38× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,164.7 | 1,178.4 | 4.38× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 511,096.6 | 116,606.6 | 4.38× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 418,106.7 | 95,241.8 | 4.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 469,993.9 | 107,043.1 | 4.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,800.6 | 1,321.0 | 4.39× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 76,743.0 | 17,461.8 | 4.39× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 885.3 | 201.4 | 4.39× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 7,851.1 | 1,785.6 | 4.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,483.1 | 337.1 | 4.40× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 802.5 | 182.4 | 4.40× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,523.5 | 573.5 | 4.40× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 2,529.7 | 574.8 | 4.40× faster |
| squared length | 128 values, stepped bool | 299.2 | 68.0 | 4.40× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,977.7 | 1,130.8 | 4.40× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,148,478.0 | 1,168,783.8 | 4.40× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 2,643.3 | 599.5 | 4.41× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,154,407.2 | 1,168,082.6 | 4.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,907.0 | 4,964.5 | 4.41× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,573.5 | 583.0 | 4.41× faster |
| integer operator.power | 1,024 elements, int64 | 2,379.6 | 538.9 | 4.42× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 468,903.2 | 106,173.6 | 4.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,466.5 | 558.0 | 4.42× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,407.0 | 544.5 | 4.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,219.9 | 275.7 | 4.42× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,975.7 | 1,349.9 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,154.9 | 486.3 | 4.43× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 2,647.4 | 596.7 | 4.44× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 380,978.4 | 85,743.1 | 4.44× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,730.9 | 1,514.6 | 4.44× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,671.0 | 601.1 | 4.44× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 2,546.3 | 571.2 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,487.4 | 558.0 | 4.46× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 2,666.0 | 597.9 | 4.46× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,724.7 | 1,508.0 | 4.46× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,228.8 | 275.4 | 4.46× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,563.6 | 574.0 | 4.47× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 612,155.2 | 137,032.0 | 4.47× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,607.6 | 1,702.4 | 4.47× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 421,860.4 | 94,364.2 | 4.47× faster |
| identity | 32 × 32 | 2,017.5 | 451.3 | 4.47× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 2,661.0 | 594.9 | 4.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,163.5 | 4,943.1 | 4.48× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 384,036.4 | 85,635.7 | 4.48× faster |
| vecdot | 3 elements | 713.4 | 159.1 | 4.49× faster |
| repeat | 3 elements | 851.7 | 189.9 | 4.49× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,506.7 | 781.6 | 4.49× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,965.5 | 1,328.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,154.3 | 256.7 | 4.50× faster |
| Output reuse: positive | 512 × 3, float64 | 953.4 | 212.0 | 4.50× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 468,455.8 | 104,125.8 | 4.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,843.5 | 854.0 | 4.50× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,876.6 | 5,970.3 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,808.5 | 846.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,521.5 | 560.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,466.7 | 1,213.8 | 4.50× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 2,683.0 | 595.7 | 4.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,199.9 | 266.3 | 4.51× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,158.6 | 257.0 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,050.2 | 233.0 | 4.51× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,406.9 | 312.0 | 4.51× faster |
| moveaxis | 16 × 64 | 2,096.7 | 464.4 | 4.51× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,497.4 | 1,216.9 | 4.52× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,112.2 | 1,794.2 | 4.52× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,217.0 | 711.4 | 4.52× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 978.1 | 216.0 | 4.53× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,681.5 | 592.0 | 4.53× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,667.8 | 1,692.2 | 4.53× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,209.2 | 266.9 | 4.53× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.2 | 971.0 | 4.53× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,236.4 | 6,000.3 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,056.3 | 232.5 | 4.54× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 974,967.8 | 214,619.8 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,061.9 | 233.5 | 4.55× faster |
| Output reuse: stack | 8 × 3, float64 | 2,143.7 | 471.4 | 4.55× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,408.5 | 529.0 | 4.55× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 32,898.5 | 7,224.9 | 4.55× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 197,563.7 | 43,354.1 | 4.56× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,423.1 | 531.5 | 4.56× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,805.1 | 834.6 | 4.56× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 60,603.8 | 13,290.3 | 4.56× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,705.4 | 1,250.2 | 4.56× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,900.7 | 2,826.8 | 4.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,451.1 | 537.0 | 4.56× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,716.5 | 1,251.8 | 4.57× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,437.9 | 3,814.6 | 4.57× faster |
| Arguments: index range | 512 × 3, float64 | 27,005.4 | 5,904.1 | 4.57× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 7,489.9 | 1,634.5 | 4.58× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,957.4 | 1,081.2 | 4.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,202.3 | 262.1 | 4.59× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 15,431.9 | 3,363.0 | 4.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,953.8 | 1,078.9 | 4.59× faster |
| broadcast shapes | 1,024 elements | 1,127.5 | 245.5 | 4.59× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,021.0 | 874.0 | 4.60× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,553.0 | 554.5 | 4.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,185.8 | 257.2 | 4.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,839.5 | 832.4 | 4.61× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,294.1 | 713.5 | 4.62× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 31,687.0 | 6,862.7 | 4.62× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 197,255.9 | 42,704.8 | 4.62× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 196,483.9 | 42,491.4 | 4.62× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 31,833.0 | 6,880.3 | 4.63× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,303.5 | 281.6 | 4.63× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,064.3 | 229.9 | 4.63× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,311.3 | 714.7 | 4.63× faster |
| Output reuse: equal | 8 × 3, float64 | 554.2 | 119.6 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,065.9 | 229.9 | 4.64× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 195,762.4 | 42,221.2 | 4.64× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,046.0 | 4,532.0 | 4.64× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,638.1 | 1,860.0 | 4.64× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,071.1 | 230.5 | 4.65× faster |
| Arguments: isclose atol | 512 × 3, float64 | 18,528.8 | 3,986.3 | 4.65× faster |
| Array protocol: repr | 1,024 int64 elements | 30,690.5 | 6,600.6 | 4.65× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,655.8 | 1,213.9 | 4.66× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,331.1 | 714.6 | 4.66× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,044.6 | 224.0 | 4.66× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 62,042.2 | 13,277.7 | 4.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 581.1 | 124.4 | 4.67× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 7,516.4 | 1,608.3 | 4.67× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 201,337.7 | 43,074.3 | 4.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,383.0 | 1,151.0 | 4.68× faster |
| broadcast shapes | 3 elements | 1,148.0 | 245.3 | 4.68× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 197,425.2 | 42,186.3 | 4.68× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 201,553.8 | 43,042.6 | 4.68× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.5 | 555.0 | 4.69× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 204,985.1 | 43,740.0 | 4.69× faster |
| moveaxis | 1 × 3 | 2,113.4 | 450.9 | 4.69× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 204,394.9 | 43,580.7 | 4.69× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,051.0 | 224.1 | 4.69× faster |
| matmul | 3 elements | 754.1 | 160.6 | 4.69× faster |
| Output reuse: remainder | 512 × 3, float64 | 11,995.6 | 2,552.9 | 4.70× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 18,700.6 | 3,979.1 | 4.70× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 8,203.2 | 1,744.4 | 4.70× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,321.3 | 706.2 | 4.70× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,693.0 | 1,633.7 | 4.71× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,050.2 | 8,292.6 | 4.71× faster |
| Output reuse: not equal | 8 × 3, float64 | 579.6 | 123.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,728.5 | 791.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,657.5 | 563.5 | 4.72× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,468.8 | 1,159.4 | 4.72× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 9,985.3 | 2,115.8 | 4.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,404.0 | 4,535.0 | 4.72× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,133.5 | 1,298.7 | 4.72× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,121.0 | 1,083.1 | 4.73× faster |
| determinant | 32 × 32 | 9,605.0 | 2,030.8 | 4.73× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,120.7 | 1,082.3 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,371.5 | 501.1 | 4.73× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 13,462.7 | 2,843.3 | 4.73× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,128.0 | 871.8 | 4.74× faster |
| Output reuse: less | 8 × 3, float64 | 574.3 | 121.3 | 4.74× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,344.5 | 495.0 | 4.74× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,551.5 | 538.5 | 4.74× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 366,160.0 | 77,261.4 | 4.74× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,369.7 | 3,873.8 | 4.74× faster |
| interp.unordered | 1,024 elements | 61,213.5 | 12,904.2 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,341.5 | 282.5 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,606.5 | 548.5 | 4.75× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,670.8 | 1,401.9 | 4.76× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,953.5 | 829.5 | 4.77× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,961.7 | 8,171.5 | 4.77× faster |
| Output reuse: sum | 512 × 3, float64 | 9,041.7 | 1,895.7 | 4.77× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 8,035.6 | 1,683.5 | 4.77× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,070.3 | 224.1 | 4.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 469,926.8 | 98,285.0 | 4.78× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,571.8 | 1,373.4 | 4.78× faster |
| array | 1,024 elements | 30,150.3 | 6,296.1 | 4.79× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 38,758.9 | 8,092.7 | 4.79× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,007.0 | 1,044.9 | 4.79× faster |
| random.randint | 1,024 elements | 11,495.6 | 2,398.6 | 4.79× faster |
| Array method: any | 1,024 elements | 1,466.1 | 305.7 | 4.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,790.0 | 790.1 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,460.9 | 1,137.0 | 4.80× faster |
| clip | 1,024 elements | 2,203.7 | 458.0 | 4.81× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 8,046.2 | 1,672.1 | 4.81× faster |
| count nonzero | 1,024 elements | 792.9 | 164.5 | 4.82× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 374,057.8 | 77,609.4 | 4.82× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,747.9 | 1,605.5 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,516.6 | 521.4 | 4.83× faster |
| where | 3 elements | 786.8 | 163.0 | 4.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,901.3 | 1,222.2 | 4.83× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 327,414.0 | 67,750.4 | 4.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,214.5 | 4,389.5 | 4.83× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,163.0 | 4,582.5 | 4.84× faster |
| 2D vector addition | existing row, tuple as right operand | 689.6 | 142.6 | 4.84× faster |
| linalg.det | 32 × 32 | 9,606.1 | 1,985.6 | 4.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,432.3 | 1,949.4 | 4.84× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 38,888.3 | 8,034.5 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,640.5 | 545.5 | 4.84× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,555.2 | 1,354.1 | 4.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,531.0 | 4,444.5 | 4.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,488.5 | 4,434.0 | 4.85× faster |
| meshgrid | two 32-element vectors | 11,486.3 | 2,370.0 | 4.85× faster |
| bincount | 1,024 elements | 1,306.3 | 269.3 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,302.5 | 1,090.5 | 4.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 4,007.4 | 824.1 | 4.86× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,145.8 | 235.5 | 4.87× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,141.6 | 234.2 | 4.87× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,309.5 | 268.5 | 4.88× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 970.4 | 199.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,473.5 | 507.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,546.0 | 521.5 | 4.88× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 331,769.5 | 67,951.3 | 4.88× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 510,767.0 | 104,525.6 | 4.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,399.5 | 4,372.4 | 4.89× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 331,758.3 | 67,752.6 | 4.90× faster |
| repeat | 1,024 elements | 2,871.7 | 586.5 | 4.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,456.9 | 4,577.0 | 4.91× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,598.0 | 529.5 | 4.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 512,589.3 | 104,292.5 | 4.91× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,968.2 | 1,010.1 | 4.92× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 512,046.1 | 104,032.6 | 4.92× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,480.0 | 503.4 | 4.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,540.0 | 515.5 | 4.93× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 42,918.9 | 8,706.4 | 4.93× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,478.8 | 1,922.7 | 4.93× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,492.5 | 1,114.0 | 4.93× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 334,771.5 | 67,825.7 | 4.94× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,954.6 | 801.2 | 4.94× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 64,917.2 | 13,145.5 | 4.94× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,399.6 | 36,521.8 | 4.94× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,561.5 | 517.5 | 4.95× faster |
| 2D vector subtraction | existing row, tuple as left operand | 689.1 | 139.2 | 4.95× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,200.8 | 1,453.5 | 4.95× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,533.7 | 1,116.6 | 4.96× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,679.5 | 943.5 | 4.96× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,178.4 | 438.5 | 4.97× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,103.4 | 2,635.5 | 4.97× faster |
| integer power | 1,024 elements, int64 | 2,348.4 | 472.3 | 4.97× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 4,477.1 | 899.1 | 4.98× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,152.4 | 231.4 | 4.98× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 154,890.1 | 31,046.3 | 4.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,113.5 | 624.0 | 4.99× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,397.0 | 1,081.6 | 4.99× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,231.4 | 15,864.8 | 4.99× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,528.4 | 1,106.0 | 5.00× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,753.1 | 1,150.6 | 5.00× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 517,175.4 | 103,415.2 | 5.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,364.0 | 1,271.5 | 5.01× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,305.0 | 1,258.5 | 5.01× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 673.9 | 134.5 | 5.01× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 180,211.8 | 35,949.0 | 5.01× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,406.6 | 1,078.3 | 5.01× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,631.0 | 923.5 | 5.01× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,838,152.2 | 963,452.6 | 5.02× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 2,872.3 | 571.8 | 5.02× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,543.5 | 1,103.0 | 5.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 692.6 | 137.8 | 5.03× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,474.1 | 492.0 | 5.03× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,819,782.4 | 957,791.0 | 5.03× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,730.5 | 940.1 | 5.03× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,521.6 | 501.0 | 5.03× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,712.4 | 14,636.1 | 5.04× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,247.6 | 843.1 | 5.04× faster |
| take | 3 elements | 879.4 | 174.5 | 5.04× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,450.0 | 486.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,494.5 | 1,090.0 | 5.04× faster |
| 3D vector addition | existing row, tuple as right operand | 725.3 | 143.9 | 5.04× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,543.1 | 5,462.3 | 5.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,012.0 | 597.0 | 5.05× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,451.0 | 485.5 | 5.05× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,642.0 | 523.1 | 5.05× faster |
| 2D vector subtraction | existing row, tuple as right operand | 690.7 | 136.6 | 5.06× faster |
| indices | 32 × 32 | 3,227.6 | 637.8 | 5.06× faster |
| integer pow | 1,024 elements, int64 | 2,367.6 | 467.2 | 5.07× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,420.4 | 477.5 | 5.07× faster |
| 2D vector addition | existing row, tuple as left operand | 700.9 | 138.1 | 5.08× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 7,907.3 | 1,557.0 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,376.5 | 467.5 | 5.08× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,698.3 | 1,120.8 | 5.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,484.0 | 488.0 | 5.09× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,784.2 | 939.1 | 5.09× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 43,014.5 | 8,442.8 | 5.09× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,497.0 | 490.0 | 5.10× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 41,124.4 | 8,069.6 | 5.10× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,457.0 | 481.0 | 5.11× faster |
| outer | 3 elements | 1,766.5 | 345.2 | 5.12× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 697.4 | 136.2 | 5.12× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,963,988.0 | 968,444.4 | 5.13× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,443.5 | 476.5 | 5.13× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,959.6 | 772.0 | 5.13× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,136.9 | 806.5 | 5.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,661.8 | 908.0 | 5.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,266.0 | 1,025.5 | 5.14× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,153.0 | 419.1 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,651.5 | 516.0 | 5.14× faster |
| broadcast to | 3 elements | 2,071.3 | 403.0 | 5.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,786.2 | 930.9 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,588.6 | 503.0 | 5.15× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 349,443.1 | 67,886.9 | 5.15× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 2,785.1 | 540.3 | 5.15× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,588.6 | 890.0 | 5.16× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 350,989.3 | 67,999.4 | 5.16× faster |
| Output reuse: mean | 512 × 3, float64 | 11,436.0 | 2,215.5 | 5.16× faster |
| Array method: mean | 1,024 elements | 2,239.1 | 433.5 | 5.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,960.2 | 1,540.7 | 5.17× faster |
| broadcast to | 1,024 elements | 2,082.2 | 403.0 | 5.17× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 422,799.7 | 81,808.3 | 5.17× faster |
| logical and: int64 / int scalar first | 576 elements | 1,883.1 | 364.3 | 5.17× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 8,060.9 | 1,558.1 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,536.5 | 490.0 | 5.18× faster |
| 3D vector addition | existing row, tuple as left operand | 723.9 | 139.8 | 5.18× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,947.7 | 1,148.0 | 5.18× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,508.5 | 483.9 | 5.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,498.3 | 674.3 | 5.19× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 2,806.0 | 540.7 | 5.19× faster |
| 3D vector subtraction | existing row, tuple as left operand | 730.4 | 140.7 | 5.19× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,883.0 | 52,348.3 | 5.19× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,505.5 | 482.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,473.5 | 475.6 | 5.20× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,604.0 | 2,230.7 | 5.20× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,178,454.4 | 1,956,155.4 | 5.20× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,073.3 | 52,060.9 | 5.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,362.7 | 1,221.9 | 5.21× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,438.0 | 467.5 | 5.21× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,139.5 | 4,242.7 | 5.22× faster |
| mean: empty rows | 10,000 elements | 13,546.4 | 2,594.1 | 5.22× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,494.8 | 12,144.4 | 5.23× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 714.5 | 136.6 | 5.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,540.5 | 485.5 | 5.23× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,576.2 | 1,253.6 | 5.25× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,613.5 | 497.5 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,380.1 | 1,023.5 | 5.26× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,097.7 | 1,538.9 | 5.26× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,454.9 | 656.3 | 5.26× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,982.2 | 566.5 | 5.26× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,759.0 | 524.0 | 5.27× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,527.5 | 480.0 | 5.27× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,508.1 | 475.5 | 5.27× faster |
| 3D vector subtraction | existing row, tuple as right operand | 728.7 | 138.0 | 5.28× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 381,739.7 | 72,310.8 | 5.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,383.0 | 1,019.5 | 5.28× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 5,955.0 | 1,127.4 | 5.28× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,949.5 | 1,315.0 | 5.28× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 7,233.8 | 1,368.2 | 5.29× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,229.9 | 232.3 | 5.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,227.0 | 231.7 | 5.29× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 544.9 | 102.8 | 5.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,908.0 | 1,303.5 | 5.30× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 737.7 | 139.1 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,575.0 | 485.0 | 5.31× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 380,711.6 | 71,699.4 | 5.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,666.6 | 878.6 | 5.31× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,867.9 | 1,292.9 | 5.31× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 185,533.6 | 34,920.4 | 5.31× faster |
| zeros like: dtype=bool | 8 elements | 1,059.8 | 199.3 | 5.32× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 732.8 | 137.8 | 5.32× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,543.5 | 478.0 | 5.32× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,457.0 | 461.5 | 5.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,535.5 | 851.9 | 5.32× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,010.4 | 1,128.3 | 5.33× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,226.3 | 230.1 | 5.33× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 686.2 | 128.8 | 5.33× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,152.8 | 1,529.3 | 5.33× faster |
| logical and: int64 / int scalar | 576 elements | 1,893.7 | 355.1 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,446.0 | 1,020.5 | 5.34× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 774.0 | 145.0 | 5.34× faster |
| searchsorted | 3 elements | 881.4 | 165.1 | 5.34× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,477.7 | 650.9 | 5.34× faster |
| integer operator.matmul | 3 elements, int64 | 741.9 | 138.8 | 5.35× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,931.0 | 1,109.5 | 5.35× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 618.3 | 115.6 | 5.35× faster |
| nonzero | 1,024 elements | 2,951.9 | 551.4 | 5.35× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 309,006.2 | 57,639.6 | 5.36× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 618.8 | 115.4 | 5.36× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,403.5 | 448.0 | 5.37× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 643.5 | 119.9 | 5.37× faster |
| prod | 1,024 elements | 2,389.1 | 445.0 | 5.37× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,234.4 | 229.9 | 5.37× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 181,773.6 | 33,846.5 | 5.37× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 655.6 | 122.0 | 5.37× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,559.3 | 1,034.9 | 5.37× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,790.3 | 519.2 | 5.37× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 41,450.1 | 7,708.7 | 5.38× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,716.6 | 1,435.0 | 5.38× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,069.8 | 1,128.4 | 5.38× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,978.0 | 1,110.5 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,185.3 | 963.1 | 5.38× faster |
| linspace: dtype=int64 | 512 samples | 7,362.9 | 1,365.2 | 5.39× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,682.8 | 1,424.2 | 5.39× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,908.9 | 353.3 | 5.40× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,154.1 | 1,137.2 | 5.41× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 5,787.9 | 1,069.3 | 5.41× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,160.9 | 1,134.8 | 5.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,466.0 | 454.0 | 5.43× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 307,521.8 | 56,505.8 | 5.44× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,534.0 | 465.1 | 5.45× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,467.3 | 2,285.8 | 5.45× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,765.6 | 872.7 | 5.46× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,372,087.4 | 983,095.2 | 5.46× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,332.0 | 426.5 | 5.47× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 171,592.7 | 31,375.2 | 5.47× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,173.6 | 1,128.0 | 5.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,507.6 | 1,005.5 | 5.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,026.4 | 1,099.0 | 5.48× faster |
| Output reuse: left shift | 8 × 3, int64 | 658.8 | 120.1 | 5.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 8,159.5 | 1,486.5 | 5.49× faster |
| linspace: dtype=bool | 512 samples | 6,624.4 | 1,206.6 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,617.0 | 476.5 | 5.49× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 719.0 | 130.8 | 5.50× faster |
| expand dims | 3 elements | 1,280.9 | 233.0 | 5.50× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,623.8 | 1,022.6 | 5.50× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 4,939.8 | 897.7 | 5.50× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,997,585.4 | 1,997,151.0 | 5.51× faster |
| coplanar: integer points | 10,000 elements | 122,860.0 | 22,306.5 | 5.51× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,425.0 | 1,529.1 | 5.51× faster |
| expand dims | 1,024 elements | 1,285.6 | 233.2 | 5.51× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,511.0 | 455.5 | 5.51× faster |
| zeros like: dtype=bool | 512 elements | 1,117.1 | 202.6 | 5.52× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 88,058.6 | 15,951.2 | 5.52× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 4,982.0 | 902.2 | 5.52× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 1,951.7 | 353.0 | 5.53× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 657.5 | 118.9 | 5.53× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,153.0 | 1,292.8 | 5.53× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,034.0 | 728.6 | 5.54× faster |
| Arguments: split axis | 512 × 3, float64 | 5,747.2 | 1,038.0 | 5.54× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,220.8 | 1,664.5 | 5.54× faster |
| around | 3 elements | 942.8 | 170.1 | 5.54× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,601.1 | 1,370.6 | 5.55× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,704.2 | 487.3 | 5.55× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,820.6 | 507.8 | 5.55× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,974.0 | 1,615.1 | 5.56× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,090.8 | 196.3 | 5.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,950.5 | 1,068.9 | 5.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,483.3 | 1,703.4 | 5.57× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,691.4 | 1,380.5 | 5.57× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,519.6 | 452.2 | 5.57× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 43,081.7 | 7,719.1 | 5.58× faster |
| radians | 1,024 elements | 1,725.2 | 309.1 | 5.58× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,535.5 | 454.0 | 5.59× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,186.9 | 1,465.2 | 5.59× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,143.8 | 1,278.3 | 5.59× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,245.1 | 1,296.4 | 5.59× faster |
| zeros like: dtype=float | 8 elements | 1,054.4 | 188.4 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,018.0 | 896.5 | 5.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,814.5 | 860.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,617.9 | 1,003.1 | 5.60× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,286,990.6 | 1,836,314.2 | 5.60× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,470.7 | 1,154.7 | 5.60× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,201.6 | 927.9 | 5.61× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,924.0 | 343.1 | 5.61× faster |
| zeros like: dtype=int | 8 elements | 1,059.6 | 188.8 | 5.61× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 259,639.4 | 46,258.0 | 5.61× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,027.9 | 1,073.3 | 5.62× faster |
| Arguments: index range | 8 × 3, float64 | 2,234.0 | 397.4 | 5.62× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 1,975.3 | 351.1 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,854.0 | 862.5 | 5.63× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,507.9 | 445.0 | 5.64× faster |
| deg2rad | 1,024 elements | 1,735.4 | 307.4 | 5.64× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,323.0 | 943.0 | 5.64× faster |
| argsort | 3 elements, non-monotonic | 1,155.0 | 204.5 | 5.65× faster |
| in-place bitwise xor | 3 elements | 833.5 | 147.5 | 5.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,092.0 | 1,432.0 | 5.65× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,911.5 | 692.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,424.0 | 959.5 | 5.65× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,245.6 | 219.8 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,479.5 | 437.5 | 5.67× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,778.9 | 1,019.6 | 5.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,463.4 | 434.1 | 5.67× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,535.1 | 1,151.0 | 5.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,964.3 | 345.8 | 5.68× faster |
| in-place bitwise or | 3 elements | 841.0 | 148.0 | 5.68× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,107.3 | 1,072.9 | 5.69× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,462.8 | 10,092.6 | 5.69× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,300.5 | 404.0 | 5.69× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,898.0 | 1,035.6 | 5.70× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,454.0 | 1,133.2 | 5.70× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,745.1 | 1,008.7 | 5.70× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,829.6 | 1,022.7 | 5.70× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,636.5 | 462.5 | 5.70× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 42,473.3 | 7,442.2 | 5.71× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,376.9 | 416.4 | 5.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,334.5 | 408.0 | 5.72× faster |
| fabs | 1,024 elements | 1,813.5 | 316.8 | 5.73× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 159,340.8 | 27,799.4 | 5.73× faster |
| flatnonzero | 1,024 elements | 3,422.3 | 597.0 | 5.73× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,643.9 | 47,381.2 | 5.73× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,146.5 | 1,072.1 | 5.73× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,572.0 | 448.5 | 5.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,408.9 | 420.0 | 5.74× faster |
| Array method: sum | 3 elements | 511.5 | 89.1 | 5.74× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,452.2 | 426.3 | 5.75× faster |
| Output reuse: right shift | 8 × 3, int64 | 657.5 | 114.3 | 5.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,403.0 | 417.0 | 5.76× faster |
| Arguments: interp period | 8 elements | 9,221.1 | 1,599.8 | 5.76× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,611.6 | 1,146.0 | 5.77× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,698.6 | 2,025.6 | 5.78× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 271,338.6 | 46,973.7 | 5.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,380.0 | 412.0 | 5.78× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 12,429.9 | 2,149.9 | 5.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,487.5 | 949.1 | 5.78× faster |
| Output reuse: radians | 512 × 3, float64 | 2,380.1 | 411.0 | 5.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,716.5 | 814.0 | 5.79× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,064.9 | 1,563.6 | 5.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,817.0 | 827.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,360.0 | 405.0 | 5.83× faster |
| Output reuse: stack | 512 × 3, float64 | 6,992.6 | 1,200.0 | 5.83× faster |
| zeros like: dtype=float | 512 elements | 1,292.0 | 220.9 | 5.85× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 476,322.8 | 81,400.6 | 5.85× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,625.6 | 448.5 | 5.85× faster |
| zeros like: dtype=int | 512 elements | 1,297.1 | 221.4 | 5.86× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 1,893.1 | 322.9 | 5.86× faster |
| Arguments: split axis | 8 × 3, float64 | 5,672.4 | 967.3 | 5.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,381.0 | 406.0 | 5.86× faster |
| in-place right shift | 3 elements | 850.5 | 145.0 | 5.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,374.5 | 404.5 | 5.87× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 6,595.1 | 1,123.2 | 5.87× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,590.8 | 1,122.4 | 5.87× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,515.7 | 938.2 | 5.88× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,591.9 | 440.5 | 5.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,361.5 | 401.0 | 5.89× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,523,667.2 | 428,310.4 | 5.89× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,586.0 | 438.0 | 5.90× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,902,747.8 | 1,846,473.8 | 5.90× faster |
| in-place left shift | 3 elements | 850.0 | 143.5 | 5.92× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,580.5 | 435.5 | 5.93× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 12,560.3 | 2,117.1 | 5.93× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 314,086.3 | 52,898.4 | 5.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,291.6 | 722.2 | 5.94× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 314,400.8 | 52,878.6 | 5.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,299.5 | 722.9 | 5.95× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 315,745.5 | 53,080.5 | 5.95× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 318,546.8 | 53,532.4 | 5.95× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,315.5 | 389.0 | 5.95× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 316,727.2 | 53,171.2 | 5.96× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 160,404.1 | 26,905.2 | 5.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,735.0 | 794.0 | 5.96× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 9,261.5 | 1,552.6 | 5.97× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,470.5 | 413.4 | 5.98× faster |
| argmax | 3 elements | 903.0 | 151.1 | 5.98× faster |
| inner | 3 elements | 717.3 | 120.0 | 5.98× faster |
| split | 1,024 elements | 6,151.2 | 1,023.8 | 6.01× faster |
| meshgrid | two 3-element vectors | 10,114.4 | 1,682.2 | 6.01× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 782.0 | 130.0 | 6.01× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,267.1 | 377.0 | 6.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,450.5 | 407.0 | 6.02× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,837.8 | 969.5 | 6.02× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,472.0 | 410.0 | 6.03× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,338.5 | 387.5 | 6.04× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,313.8 | 217.6 | 6.04× faster |
| in-place bitwise and | 3 elements | 881.5 | 146.0 | 6.04× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,903.7 | 1,142.8 | 6.04× faster |
| remainder | 1,024 elements | 8,060.1 | 1,331.6 | 6.05× faster |
| array split | 1,024 elements | 5,676.5 | 937.5 | 6.05× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,212.2 | 200.1 | 6.06× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 778.5 | 128.5 | 6.06× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,268.4 | 209.3 | 6.06× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,507.5 | 413.5 | 6.06× faster |
| operator.matmul | 3 elements | 779.4 | 128.4 | 6.07× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,489.9 | 2,056.3 | 6.07× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,096.2 | 1,000.6 | 6.09× faster |
| in-place mod | 3 elements | 860.0 | 141.1 | 6.09× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,429.0 | 397.0 | 6.12× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 360,347.0 | 58,811.4 | 6.13× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,291.5 | 374.0 | 6.13× faster |
| interp.periodic | 3 elements | 8,909.2 | 1,451.0 | 6.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,613.5 | 425.5 | 6.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,930.0 | 802.5 | 6.14× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,990.8 | 1,137.6 | 6.15× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,219.4 | 198.3 | 6.15× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,472.0 | 402.0 | 6.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,578.5 | 419.0 | 6.15× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,381.6 | 387.0 | 6.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,981.5 | 809.0 | 6.16× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,457.5 | 399.0 | 6.16× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 7,014.9 | 1,138.6 | 6.16× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,475.0 | 401.5 | 6.16× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,663.8 | 594.0 | 6.17× faster |
| unique: return index | 512 elements | 15,076.5 | 2,441.0 | 6.18× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,288.7 | 26,246.3 | 6.18× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 903,203.0 | 146,010.2 | 6.19× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 906,335.4 | 146,328.4 | 6.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,921.9 | 4,183.9 | 6.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,251.5 | 1,493.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,528.0 | 408.0 | 6.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,315.0 | 372.5 | 6.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,026.0 | 1,451.1 | 6.22× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,767.5 | 924.9 | 6.24× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 26,112.4 | 4,179.0 | 6.25× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,787.1 | 924.2 | 6.26× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,079.8 | 810.7 | 6.27× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,120.1 | 338.3 | 6.27× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 926,352.2 | 147,615.8 | 6.28× faster |
| split | 3 elements | 5,458.7 | 869.5 | 6.28× faster |
| sum | 1,024 elements | 1,521.3 | 242.1 | 6.28× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,188.1 | 825.7 | 6.28× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,514.0 | 400.0 | 6.28× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 932,935.6 | 148,318.8 | 6.29× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,884.9 | 775.8 | 6.30× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,428.4 | 226.7 | 6.30× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,598.4 | 412.0 | 6.31× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,499.5 | 1,343.5 | 6.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,547.6 | 1,351.0 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,682.5 | 739.9 | 6.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,389.9 | 377.5 | 6.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,397.5 | 378.5 | 6.33× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,866.3 | 452.3 | 6.34× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,049.9 | 323.3 | 6.34× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,907.1 | 1,246.8 | 6.34× faster |
| in-place subtract | 3 elements | 820.0 | 129.0 | 6.36× faster |
| argmin | 3 elements | 920.8 | 144.7 | 6.37× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,269.0 | 1,295.9 | 6.38× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,905.5 | 768.5 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,673.5 | 1,356.5 | 6.39× faster |
| hstack | 3 elements | 1,186.4 | 185.5 | 6.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,920.5 | 456.5 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,348.0 | 1,303.0 | 6.41× faster |
| 2D vector cross product | pre-existing rows | 445.6 | 69.5 | 6.41× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 335,200.6 | 52,219.9 | 6.42× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,696.2 | 264.1 | 6.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,866.0 | 1,223.9 | 6.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,621.0 | 1,338.0 | 6.44× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 4,955.9 | 768.7 | 6.45× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,483.0 | 385.0 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,503.5 | 1,318.0 | 6.45× faster |
| array split | 3 elements | 4,991.5 | 772.6 | 6.46× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 351,121.0 | 54,313.5 | 6.46× faster |
| in-place multiply | 3 elements | 847.0 | 131.0 | 6.47× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,914.7 | 1,221.4 | 6.48× faster |
| mod | 1,024 elements | 8,051.4 | 1,241.5 | 6.49× faster |
| Array method: mean | 3 elements | 1,874.1 | 289.0 | 6.49× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 350,339.7 | 53,957.6 | 6.49× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,389.5 | 1,290.5 | 6.50× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,258.2 | 501.0 | 6.50× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,927.7 | 1,217.6 | 6.51× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,538.1 | 543.3 | 6.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,331.0 | 664.1 | 6.52× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,822.5 | 430.0 | 6.56× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 475,759.6 | 72,378.9 | 6.57× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 6,066.5 | 922.4 | 6.58× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,130.4 | 12,477.9 | 6.58× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,880.8 | 892.8 | 6.59× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 477,218.1 | 72,398.3 | 6.59× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,843.0 | 1,187.3 | 6.61× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,730.7 | 261.9 | 6.61× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,175.5 | 933.6 | 6.61× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,481.5 | 24,025.5 | 6.64× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 2,594.2 | 390.5 | 6.64× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 90,356.3 | 13,567.0 | 6.66× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,000.0 | 599.5 | 6.67× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,978.1 | 296.4 | 6.67× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 90,469.0 | 13,551.6 | 6.68× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,913.0 | 585.5 | 6.68× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,912.5 | 584.5 | 6.69× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 595,538.0 | 88,905.0 | 6.70× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,820,340.2 | 271,370.2 | 6.71× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 861,746.8 | 128,443.8 | 6.71× faster |
| ptp | 3 elements | 2,058.0 | 306.4 | 6.72× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,821,169.2 | 271,020.6 | 6.72× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 31,255.0 | 4,621.9 | 6.76× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 709.5 | 104.9 | 6.76× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 6,105.0 | 902.5 | 6.76× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 31,083.1 | 4,593.8 | 6.77× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,923.8 | 1,761.5 | 6.77× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,880.8 | 1,163.5 | 6.77× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 60,732.7 | 8,950.6 | 6.79× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 60,716.8 | 8,948.0 | 6.79× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 366,714.2 | 53,979.4 | 6.79× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 31,206.7 | 4,589.3 | 6.80× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,602.0 | 529.4 | 6.80× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,117.4 | 5,440.7 | 6.82× faster |
| ones like | 3 elements | 1,065.1 | 155.9 | 6.83× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,233.5 | 9,988.2 | 6.83× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,544.7 | 9,879.3 | 6.84× faster |
| zeros like | 1,024 elements | 1,219.7 | 178.2 | 6.84× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 31,410.4 | 4,581.0 | 6.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,981.5 | 580.0 | 6.86× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,177.8 | 899.8 | 6.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,076.5 | 447.5 | 6.87× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 7,826.7 | 1,137.5 | 6.88× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 887,686.6 | 128,362.0 | 6.92× faster |
| Output reuse: take | 512 × 3, float64 | 3,430.4 | 495.7 | 6.92× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 120,667.0 | 17,429.2 | 6.92× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 372,515.6 | 53,795.8 | 6.92× faster |
| linspace | 1,024 elements | 5,206.3 | 751.5 | 6.93× faster |
| Output reuse: amin | 512 × 3, float64 | 18,900.1 | 2,726.5 | 6.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,622.2 | 810.8 | 6.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,932.0 | 566.9 | 6.94× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,936.9 | 1,720.4 | 6.94× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 371,399.2 | 53,522.2 | 6.94× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,458.1 | 354.0 | 6.94× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,613.7 | 664.5 | 6.94× faster |
| in-place add | 3 elements | 886.4 | 127.5 | 6.95× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 168,278.0 | 24,186.5 | 6.96× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,186,739.2 | 742,389.0 | 6.99× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,965.0 | 709.5 | 7.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,166.0 | 738.0 | 7.00× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,354.3 | 478.3 | 7.01× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,295.0 | 325.5 | 7.05× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,156.4 | 589.1 | 7.06× faster |
| indices | 2 × 2 | 2,220.3 | 314.6 | 7.06× faster |
| cumsum | 3 elements | 1,314.6 | 186.0 | 7.07× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 170,513.2 | 24,088.6 | 7.08× faster |
| Output reuse: all | 512 × 3, float64 | 8,375.5 | 1,183.2 | 7.08× faster |
| tile | 1,024 elements | 2,880.0 | 406.3 | 7.09× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,564.4 | 926.0 | 7.09× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 5,746.3 | 809.3 | 7.10× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,364.5 | 333.0 | 7.10× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 168,245.9 | 23,690.1 | 7.10× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,539.6 | 920.2 | 7.11× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,285.5 | 321.5 | 7.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,561.0 | 1,623.0 | 7.12× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,145.4 | 1,002.1 | 7.13× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,963.0 | 415.5 | 7.13× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,411,963.6 | 756,889.2 | 7.15× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 87,890.0 | 12,287.6 | 7.15× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,122.2 | 995.0 | 7.16× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,504.3 | 488.1 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,797.5 | 389.5 | 7.18× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,478.1 | 205.6 | 7.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,850.0 | 396.0 | 7.20× faster |
| ravel multi index | 1,024 elements | 5,866.2 | 814.0 | 7.21× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,490.1 | 2,842.2 | 7.21× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 37,078.7 | 5,130.7 | 7.23× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,228.0 | 307.9 | 7.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,707.8 | 788.4 | 7.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,878.2 | 2,739.2 | 7.26× faster |
| in-place true divide | 3 elements | 915.5 | 126.0 | 7.27× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,694.4 | 232.9 | 7.27× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 934,862.8 | 128,502.8 | 7.28× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 932,651.2 | 128,187.2 | 7.28× faster |
| round | 3 elements | 914.9 | 125.4 | 7.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,912.0 | 536.0 | 7.30× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 169,530.0 | 23,222.1 | 7.30× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,549.0 | 349.0 | 7.30× faster |
| linspace: endpoint=False | 512 samples | 4,684.9 | 641.4 | 7.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,758.0 | 514.5 | 7.30× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,338.5 | 320.0 | 7.31× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,684.5 | 2,412.5 | 7.33× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,900.5 | 1,621.0 | 7.34× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 168,848.4 | 22,958.1 | 7.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,125.1 | 695.5 | 7.37× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,689.1 | 8,350.0 | 7.39× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,339.0 | 316.0 | 7.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,176.4 | 294.0 | 7.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,898.3 | 390.4 | 7.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,884.7 | 1,593.2 | 7.46× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,870.4 | 384.6 | 7.46× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,497.5 | 870.1 | 7.47× faster |
| allclose | 1,024 elements | 19,530.7 | 2,615.4 | 7.47× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,021.7 | 270.2 | 7.48× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,701.1 | 1,027.4 | 7.50× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 2,803.7 | 373.8 | 7.50× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 13,176.0 | 1,753.3 | 7.51× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,804.1 | 3,695.4 | 7.52× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 6,466.7 | 859.5 | 7.52× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 3,944.7 | 523.4 | 7.54× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,513.5 | 333.0 | 7.55× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,209.0 | 292.5 | 7.55× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,059.1 | 934.1 | 7.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,718.1 | 1,021.0 | 7.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 291.0 | 7.56× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,798.4 | 236.8 | 7.59× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,310.6 | 304.0 | 7.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,162.0 | 416.0 | 7.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,524.5 | 331.5 | 7.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,274.6 | 561.2 | 7.62× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,264.1 | 54,204.4 | 7.64× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,741.3 | 8,208.6 | 7.64× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 711.2 | 93.0 | 7.65× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,871.5 | 375.5 | 7.65× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 414,303.6 | 54,143.0 | 7.65× faster |
| random.uniform | 3 elements | 1,692.5 | 221.2 | 7.65× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 711.7 | 92.9 | 7.66× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,638.4 | 48,727.6 | 7.67× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,274.2 | 427.0 | 7.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,401.9 | 443.5 | 7.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,940.0 | 382.5 | 7.69× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 184,539.7 | 23,995.8 | 7.69× faster |
| 3D vector dot product | pre-existing rows | 539.6 | 70.1 | 7.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,909.5 | 377.5 | 7.71× faster |
| dot | 3 elements | 534.8 | 69.4 | 7.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,614.5 | 338.5 | 7.72× faster |
| ones | 3 elements | 784.3 | 101.5 | 7.72× faster |
| 2D vector dot product | pre-existing rows | 543.3 | 70.2 | 7.75× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 184,160.6 | 23,775.8 | 7.75× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 717.4 | 92.6 | 7.75× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,088.2 | 912.6 | 7.77× faster |
| clip | 3 elements | 1,709.2 | 219.9 | 7.77× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,849.7 | 1,653.2 | 7.77× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 13,369.4 | 1,720.1 | 7.77× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,347.9 | 558.9 | 7.78× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,267.0 | 290.5 | 7.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,469.1 | 316.0 | 7.81× faster |
| var | 1,024 elements | 10,510.9 | 1,344.7 | 7.82× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 733.1 | 93.7 | 7.82× faster |
| mean: empty rows | 576 elements | 6,820.7 | 871.1 | 7.83× faster |
| Output reuse: round | 8 × 3, float64 | 894.1 | 114.1 | 7.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 730.1 | 93.2 | 7.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,989.0 | 633.0 | 7.88× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 747.1 | 94.7 | 7.89× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,443.7 | 183.0 | 7.89× faster |
| std | 1,024 elements | 11,001.3 | 1,392.5 | 7.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,490.5 | 315.0 | 7.91× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,345.5 | 296.5 | 7.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,311.5 | 290.0 | 7.97× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 20,485.7 | 2,566.2 | 7.98× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,344.5 | 293.5 | 7.99× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,320.9 | 38,284.0 | 8.00× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 306,446.6 | 38,277.7 | 8.01× faster |
| operator.divmod | 1,024 elements | 10,200.4 | 1,273.1 | 8.01× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,860.5 | 357.0 | 8.01× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 409,756.1 | 51,130.9 | 8.01× faster |
| squared length | 16,384 values, stepped bool | 5,874.8 | 733.0 | 8.02× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 307,184.3 | 38,317.6 | 8.02× faster |
| Output reuse: amax | 512 × 3, float64 | 18,905.8 | 2,357.7 | 8.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,512.8 | 438.0 | 8.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,205.5 | 523.5 | 8.03× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,467.0 | 307.0 | 8.04× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 307,198.4 | 38,206.5 | 8.04× faster |
| isneginf | 3 elements | 1,249.3 | 155.3 | 8.05× faster |
| Output reuse: std | 512 × 3, float64 | 29,501.1 | 3,665.1 | 8.05× faster |
| linspace: retstep=True | 512 samples | 5,402.5 | 670.5 | 8.06× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,679.0 | 579.0 | 8.08× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,859.0 | 599.5 | 8.10× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,885.6 | 1,463.0 | 8.12× faster |
| diagflat | 32 elements | 4,278.2 | 526.5 | 8.13× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,868.2 | 2,443.3 | 8.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,677.5 | 2,661.0 | 8.15× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,555.0 | 559.0 | 8.15× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,288.5 | 279.5 | 8.19× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,849.9 | 713.0 | 8.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,786.3 | 217.6 | 8.21× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,171.4 | 264.0 | 8.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,772.4 | 580.0 | 8.23× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,901.5 | 231.1 | 8.23× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,444.5 | 296.6 | 8.24× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 868.5 | 105.3 | 8.25× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,093.0 | 253.4 | 8.26× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,368.9 | 407.9 | 8.26× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 5,863.1 | 709.5 | 8.26× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,019.7 | 244.3 | 8.27× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,316.0 | 279.5 | 8.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,618.5 | 556.0 | 8.31× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,174.3 | 741.4 | 8.33× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 6,188.7 | 742.0 | 8.34× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 377,453.5 | 45,176.1 | 8.36× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 25,991.1 | 3,106.5 | 8.37× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,467.9 | 175.4 | 8.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,693.2 | 559.6 | 8.39× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,213.5 | 263.5 | 8.40× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,260.8 | 1,457.7 | 8.41× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 2,721.8 | 323.0 | 8.43× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,486.1 | 1,004.7 | 8.45× faster |
| zeros like | 3 elements | 932.2 | 110.0 | 8.47× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,187.7 | 2,379.5 | 8.48× faster |
| integer divmod | 1,024 elements, int64 | 10,137.5 | 1,194.5 | 8.49× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,693.2 | 3,493.9 | 8.50× faster |
| Arguments: std correction | 512 × 3, float64 | 29,411.7 | 3,458.9 | 8.50× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,716.9 | 3,488.7 | 8.52× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,874.5 | 1,392.1 | 8.53× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,381.1 | 1,450.6 | 8.54× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,986.5 | 349.5 | 8.54× faster |
| isclose | 1,024 elements | 17,410.4 | 2,033.5 | 8.56× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,582,190.0 | 534,863.2 | 8.57× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,585,990.4 | 535,188.2 | 8.57× faster |
| mean | 1,024 elements | 2,674.2 | 311.3 | 8.59× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,317.1 | 269.6 | 8.60× faster |
| diagflat | 3 elements | 3,697.7 | 429.5 | 8.61× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 354,728.6 | 41,180.7 | 8.61× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,254.6 | 260.0 | 8.67× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,401.3 | 53,144.0 | 8.68× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,162.9 | 53,096.8 | 8.69× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,461.9 | 168.2 | 8.69× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,176.0 | 365.0 | 8.70× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 354,146.4 | 40,518.5 | 8.74× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,728.1 | 1,455.0 | 8.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,243.2 | 255.8 | 8.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,238.2 | 254.2 | 8.80× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,437.7 | 163.1 | 8.81× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,937.8 | 219.1 | 8.84× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,490.5 | 281.5 | 8.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,452.5 | 615.5 | 8.86× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,938.7 | 1,456.2 | 8.89× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 23,491.0 | 2,640.9 | 8.90× faster |
| linspace: dtype=int64 | 8 samples | 6,015.2 | 674.5 | 8.92× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,753.3 | 1,205.2 | 8.92× faster |
| Output reuse: amin | 8 × 3, float64 | 2,036.5 | 228.0 | 8.93× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 358,382.3 | 40,030.4 | 8.95× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,684.2 | 1,191.2 | 8.97× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 359,099.2 | 39,978.1 | 8.98× faster |
| squared length | 3 elements | 586.0 | 65.2 | 8.98× faster |
| cumprod | 3 elements | 1,257.1 | 139.9 | 8.99× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,771.6 | 1,197.0 | 9.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,459.0 | 273.0 | 9.01× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,714.4 | 523.3 | 9.01× faster |
| 2D vector squared length | pre-existing rows | 588.7 | 65.3 | 9.02× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,265.3 | 36,604.8 | 9.02× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 2,902.5 | 321.5 | 9.03× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,425.6 | 268.5 | 9.03× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 26,485.9 | 2,928.1 | 9.05× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,801.0 | 530.0 | 9.06× faster |
| 3D vector squared length | pre-existing rows | 592.7 | 65.4 | 9.06× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,946.7 | 50,885.7 | 9.08× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,010.9 | 662.0 | 9.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,515.4 | 277.0 | 9.08× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 730,401.6 | 80,391.8 | 9.09× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 730,215.7 | 80,346.9 | 9.09× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,300.5 | 253.0 | 9.09× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,403.0 | 36,285.6 | 9.11× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,730.1 | 518.8 | 9.12× faster |
| Output reuse: var | 512 × 3, float64 | 28,560.9 | 3,130.7 | 9.12× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 327,150.3 | 35,794.5 | 9.14× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 466,691.6 | 51,043.4 | 9.14× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 326,811.4 | 35,740.0 | 9.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,637.1 | 615.8 | 9.15× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,669.7 | 1,164.8 | 9.16× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,513.5 | 274.0 | 9.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,393.5 | 260.5 | 9.19× faster |
| linspace: dtype=float64 | 512 samples | 5,879.7 | 638.5 | 9.21× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 293,313.6 | 31,794.9 | 9.23× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 349,801.6 | 37,913.6 | 9.23× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 5,679.1 | 614.7 | 9.24× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,762.8 | 1,164.5 | 9.24× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 350,151.0 | 37,847.1 | 9.25× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 350,722.4 | 37,844.2 | 9.27× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,721.0 | 937.6 | 9.30× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,423.0 | 3,158.5 | 9.32× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,737.5 | 2,870.0 | 9.32× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 329,280.5 | 35,315.8 | 9.32× faster |
| Output reuse: prod | 8 × 3, float64 | 1,761.5 | 188.7 | 9.34× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,727.6 | 1,148.7 | 9.34× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 330,103.1 | 35,321.4 | 9.35× faster |
| linalg.det | 3 × 3 | 2,436.2 | 260.6 | 9.35× faster |
| Output reuse: all | 8 × 3, float64 | 1,803.7 | 192.4 | 9.37× faster |
| Contour: bound column add | 40 × 2, float64 | 557.0 | 59.4 | 9.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,433.2 | 1,645.1 | 9.38× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 460,943.7 | 49,031.2 | 9.40× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,154.9 | 49,016.4 | 9.41× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 728,927.1 | 77,242.4 | 9.44× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 729,080.5 | 77,257.5 | 9.44× faster |
| unique: return index | 8 elements | 4,800.9 | 506.3 | 9.48× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,601.8 | 3,014.3 | 9.49× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,635.3 | 172.3 | 9.49× faster |
| prod | 3 elements | 1,298.1 | 136.5 | 9.51× faster |
| determinant | 3 × 3 | 2,481.0 | 260.6 | 9.52× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,412.9 | 568.2 | 9.53× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,288.5 | 2,969.5 | 9.53× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 358,187.7 | 37,565.8 | 9.53× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,527.2 | 264.9 | 9.54× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,166.0 | 1,586.9 | 9.56× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,192.7 | 1,587.9 | 9.57× faster |
| Output reuse: amax | 8 × 3, float64 | 2,033.8 | 212.4 | 9.58× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,634.7 | 274.7 | 9.59× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,672.5 | 486.9 | 9.60× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,419.0 | 252.0 | 9.60× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,172.2 | 330.4 | 9.60× faster |
| Arguments: var correction | 512 × 3, float64 | 28,626.3 | 2,976.9 | 9.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,646.8 | 275.0 | 9.63× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,821.3 | 189.2 | 9.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 15,108.2 | 1,566.5 | 9.64× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,454.4 | 254.0 | 9.66× faster |
| any | 3 elements | 1,792.1 | 185.2 | 9.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 361,871.3 | 37,382.3 | 9.68× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 362,328.6 | 37,370.5 | 9.70× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 366,188.7 | 37,759.8 | 9.70× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,551.8 | 2,937.3 | 9.72× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,227.3 | 330.9 | 9.75× faster |
| Output reuse: any | 8 × 3, float64 | 1,796.7 | 183.8 | 9.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,426.0 | 555.0 | 9.78× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 366,544.2 | 37,422.3 | 9.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,282.9 | 232.5 | 9.82× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,783.5 | 181.1 | 9.85× faster |
| linspace: dtype=bool | 8 samples | 5,572.7 | 564.6 | 9.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 15,444.6 | 1,561.7 | 9.89× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,802.3 | 283.3 | 9.89× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 159,315.9 | 16,103.8 | 9.89× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,815.2 | 183.0 | 9.92× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 671.1 | 67.2 | 9.98× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,177.1 | 8,225.0 | 9.99× faster |
| Output reuse: take | 8 × 3, float64 | 1,480.7 | 147.0 | 10.07× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,435.3 | 142.0 | 10.11× faster |
| isposinf | 3 elements | 1,601.0 | 158.2 | 10.12× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 681.1 | 67.3 | 10.13× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,423.4 | 239.0 | 10.14× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 145,233.0 | 14,129.7 | 10.28× faster |
| Output reuse: clip | 8 × 3, float64 | 1,876.3 | 181.7 | 10.33× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 3,446.5 | 331.9 | 10.39× faster |
| Arguments: unique options | 512 elements | 31,646.4 | 3,030.7 | 10.44× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,083,822.4 | 486,675.0 | 10.45× faster |
| Output reuse: prod | 512 × 3, float64 | 8,630.3 | 814.4 | 10.60× faster |
| linspace: endpoint=False | 8 samples | 4,080.0 | 384.4 | 10.61× faster |
| Arguments: tile reps | 8 × 3, float64 | 2,866.6 | 269.9 | 10.62× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,212.7 | 3,032.5 | 10.62× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 145,462.3 | 13,676.4 | 10.64× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,289.5 | 214.9 | 10.65× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,071.0 | 1,131.0 | 10.67× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 22,568.4 | 2,113.6 | 10.68× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 22,601.9 | 2,111.4 | 10.70× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,267.0 | 38,527.4 | 10.73× faster |
| unravel index | 1,024 elements | 15,411.5 | 1,434.8 | 10.74× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 22,483.9 | 2,092.6 | 10.74× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,100.2 | 38,427.3 | 10.75× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,332.1 | 216.6 | 10.77× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,115.7 | 195.9 | 10.80× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 145,139.6 | 13,427.0 | 10.81× faster |
| Array method: all | 3 elements | 1,003.0 | 92.5 | 10.84× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 174,812.9 | 16,104.4 | 10.85× faster |
| linspace: subnormal scalar endpoints | 8 samples | 5,801.4 | 531.0 | 10.93× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,852.7 | 352.3 | 10.93× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 90,983.2 | 8,256.9 | 11.02× faster |
| Output reuse: any | 512 × 3, float64 | 7,532.8 | 683.2 | 11.03× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,860.4 | 348.0 | 11.09× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,875,539.8 | 978,329.6 | 11.12× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 23,295.0 | 2,094.6 | 11.12× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 149,658.3 | 13,452.7 | 11.12× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,738.3 | 1,140.2 | 11.17× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,603.1 | 1,126.3 | 11.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,112.6 | 1,349.2 | 11.20× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,462,759.2 | 487,644.6 | 11.20× faster |
| Arguments: size axis | 512 × 3, float64 | 1,759.1 | 156.3 | 11.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,430.7 | 5,361.1 | 11.27× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,262.0 | 1,081.0 | 11.34× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,420.9 | 5,319.5 | 11.36× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 729,800.0 | 63,804.2 | 11.44× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 729,746.3 | 63,676.9 | 11.46× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,208.6 | 105.2 | 11.49× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,143.4 | 794.3 | 11.51× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,243.0 | 32,399.4 | 11.52× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,154.1 | 1,139.4 | 11.54× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,435,712.4 | 982,435.2 | 11.64× faster |
| linspace: retstep=True | 8 samples | 4,793.6 | 411.6 | 11.65× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,494.4 | 5,280.3 | 11.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,590.7 | 5,280.9 | 11.66× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 378,071.7 | 32,355.8 | 11.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,488.0 | 1,066.0 | 11.72× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,198.5 | 5,386.3 | 11.73× faster |
| any | 1,024 elements | 2,227.4 | 189.6 | 11.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,740.5 | 403.0 | 11.76× faster |
| Arguments: size axis | 8 × 3, float64 | 1,710.6 | 144.9 | 11.81× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,473.5 | 28,914.5 | 11.84× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 319,501.8 | 26,953.3 | 11.85× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 319,781.0 | 26,929.7 | 11.87× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,525.0 | 1,054.0 | 11.88× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,425.3 | 5,333.5 | 11.89× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,761.5 | 232.1 | 11.90× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,567.7 | 634.5 | 11.93× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,929.3 | 245.2 | 11.95× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,655.6 | 28,678.2 | 11.95× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,649.0 | 26,493.6 | 11.95× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 316,490.1 | 26,432.2 | 11.97× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,149.2 | 513.6 | 11.97× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,738.2 | 5,312.5 | 12.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,756.7 | 5,313.2 | 12.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,093.4 | 1,503.5 | 12.03× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,420.6 | 33,987.8 | 12.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,487.5 | 1,026.5 | 12.17× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 338,100.5 | 27,746.0 | 12.19× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 413,211.5 | 33,823.5 | 12.22× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 338,511.7 | 27,569.9 | 12.28× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 7,879.4 | 638.1 | 12.35× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 338,077.2 | 27,376.7 | 12.35× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 341,118.4 | 27,524.5 | 12.39× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,619.2 | 1,660.1 | 12.42× faster |
| amax | 3 elements | 1,225.6 | 98.7 | 12.42× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,742.8 | 1,585.6 | 12.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 343,533.4 | 27,579.8 | 12.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 342,624.4 | 27,424.3 | 12.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,448.2 | 1,556.5 | 12.49× faster |
| amin | 3 elements | 1,251.3 | 100.0 | 12.51× faster |
| integer mod | 1,024 elements, int64 | 8,360.8 | 665.7 | 12.56× faster |
| integer remainder | 1,024 elements, int64 | 8,360.5 | 665.0 | 12.57× faster |
| sum | 3 elements | 1,249.0 | 99.3 | 12.58× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 271,971.0 | 21,543.9 | 12.62× faster |
| argwhere | 3 elements | 1,889.2 | 149.1 | 12.67× faster |
| tile | 3 elements | 2,369.5 | 186.7 | 12.69× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,703.7 | 212.4 | 12.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,510.5 | 1,061.0 | 12.73× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,903.6 | 227.2 | 12.78× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,729.5 | 370.0 | 12.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,951.0 | 386.5 | 12.81× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,869.5 | 223.8 | 12.82× faster |
| 3D vector distance | pre-existing rows | 1,534.5 | 119.7 | 12.83× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 646,892.6 | 50,425.5 | 12.83× faster |
| distance | 3 elements | 1,533.1 | 119.4 | 12.84× faster |
| random.seed | seed value | 1,388.1 | 108.0 | 12.85× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 646,438.6 | 50,274.1 | 12.86× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,712.0 | 443.5 | 12.88× faster |
| 2D vector distance | pre-existing rows | 1,530.0 | 118.7 | 12.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,317.5 | 1,031.0 | 12.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,447.5 | 1,040.0 | 12.93× faster |
| linalg.norm | 3 elements | 1,035.5 | 79.7 | 13.00× faster |
| Arguments: randint dtype | 8 Boolean elements | 4,687.7 | 359.7 | 13.03× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,685.5 | 129.3 | 13.03× faster |
| unique: axis=0, return counts | 512 × 2 | 196,318.9 | 15,022.3 | 13.07× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,471.3 | 648.2 | 13.07× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,922.5 | 2,197.5 | 13.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,519.5 | 1,022.5 | 13.22× faster |
| linspace: dtype=float64 | 8 samples | 5,164.7 | 389.5 | 13.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,861.0 | 441.0 | 13.29× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 373,488.4 | 28,098.9 | 13.29× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,783.5 | 359.0 | 13.32× faster |
| integer floor divide | 1,024 elements, int64 | 8,362.8 | 626.1 | 13.36× faster |
| 3D vector length (norm) | pre-existing rows | 1,063.1 | 79.3 | 13.40× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 37,561.3 | 2,801.4 | 13.41× faster |
| roll | 1,024 elements | 6,157.9 | 458.6 | 13.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,939.9 | 218.5 | 13.46× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 377,102.4 | 27,991.5 | 13.47× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,809.5 | 431.0 | 13.48× faster |
| squared distance | 3 elements | 965.6 | 71.5 | 13.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,730.5 | 421.9 | 13.58× faster |
| 2D vector squared distance | pre-existing rows | 974.3 | 71.6 | 13.61× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,760.7 | 2,698.9 | 13.62× faster |
| mean | 3 elements | 2,321.0 | 170.0 | 13.65× faster |
| operator.floordiv | 1,024 elements | 8,492.6 | 619.1 | 13.72× faster |
| unique: axis=0, return index | 512 × 2 | 206,036.9 | 14,969.5 | 13.76× faster |
| 2D vector length (norm) | pre-existing rows | 1,078.6 | 78.2 | 13.79× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,870.5 | 1,943.0 | 13.83× faster |
| 3D vector squared distance | pre-existing rows | 994.8 | 71.5 | 13.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,856.0 | 343.0 | 14.16× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,624.8 | 1,171.6 | 14.19× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 650,397.8 | 45,636.9 | 14.25× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 648,689.9 | 45,447.9 | 14.27× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 648,877.6 | 45,328.5 | 14.31× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 648,578.7 | 45,098.3 | 14.38× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 63,184.0 | 4,372.3 | 14.45× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,547.1 | 104.9 | 14.74× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 21,801.1 | 1,461.9 | 14.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,727.5 | 315.5 | 14.98× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,957.7 | 4,260.7 | 15.01× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 229,619.9 | 15,192.5 | 15.11× faster |
| all | 3 elements | 1,706.7 | 112.7 | 15.14× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 315,757.1 | 20,831.3 | 15.16× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 13,182.5 | 868.2 | 15.18× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,644.4 | 1,551.6 | 15.24× faster |
| random.randint | 3 elements | 4,188.3 | 273.4 | 15.32× faster |
| normalize | 3 elements | 1,742.0 | 113.5 | 15.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,760.0 | 765.0 | 15.37× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,640.1 | 171.5 | 15.39× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 4,912.6 | 317.6 | 15.47× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,986.9 | 771.5 | 15.54× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,390.1 | 4,363.3 | 15.67× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 175,427.1 | 11,165.4 | 15.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,637.0 | 734.0 | 15.85× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 323,613.1 | 20,370.2 | 15.89× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,750.5 | 1,800.9 | 15.96× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 322,900.5 | 20,219.2 | 15.97× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 323,142.2 | 20,182.1 | 16.01× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 69,058.4 | 4,309.6 | 16.02× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,748.5 | 1,791.5 | 16.05× faster |
| 2D vector normalization | pre-existing rows | 1,808.8 | 112.5 | 16.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,545.1 | 218.6 | 16.21× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,903.0 | 729.0 | 16.33× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 330,517.6 | 20,181.2 | 16.38× faster |
| 3D vector normalization | pre-existing rows | 1,862.6 | 113.6 | 16.40× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 4,936.6 | 298.9 | 16.52× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,166.9 | 191.7 | 16.52× faster |
| roll | 3 elements | 5,561.7 | 335.9 | 16.56× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 4,883.8 | 293.4 | 16.64× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 328,668.2 | 19,622.0 | 16.75× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 329,110.3 | 19,627.6 | 16.77× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 328,933.8 | 19,486.3 | 16.88× faster |
| nansum | 1,024 elements, finite/NaN | 7,261.8 | 424.6 | 17.10× faster |
| Output reuse: mean | 8 × 3, float64 | 3,791.4 | 221.3 | 17.14× faster |
| sum | 128 values, packed bool | 2,095.9 | 121.9 | 17.19× faster |
| linspace | 3 elements | 4,276.4 | 246.2 | 17.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,796.5 | 733.5 | 17.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,058.4 | 742.5 | 17.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,827.0 | 721.5 | 17.78× faster |
| nanmin | 3 elements, finite/NaN | 2,468.2 | 136.1 | 18.13× faster |
| unique: return counts | 8 elements | 8,923.5 | 484.0 | 18.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,095.5 | 705.0 | 18.57× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,731.1 | 146.9 | 18.59× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,652.3 | 195.3 | 18.70× faster |
| nanmax | 3 elements, finite/NaN | 2,562.0 | 135.3 | 18.94× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,069.6 | 267.6 | 18.94× faster |
| unique | 1,024 elements | 10,268.3 | 530.4 | 19.36× faster |
| Output reuse: var | 8 × 3, float64 | 9,536.0 | 490.3 | 19.45× faster |
| Array protocol: contains | 3 int64 elements | 1,342.8 | 68.7 | 19.55× faster |
| allclose | 16 × 16, strided float64, broadcast column | 21,486.3 | 1,089.5 | 19.72× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,886.3 | 195.2 | 19.91× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,712.0 | 532.5 | 20.12× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,226.4 | 756.3 | 20.13× faster |
| Output reuse: std | 8 × 3, float64 | 9,951.0 | 483.6 | 20.58× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,279.0 | 545.0 | 20.70× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,458.8 | 210.8 | 21.15× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,328.5 | 1,149.0 | 21.17× faster |
| Arguments: unique equal nan | 8 elements | 8,507.3 | 399.2 | 21.31× faster |
| sum | 16,384 values, packed bool | 9,589.6 | 445.2 | 21.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,887.0 | 502.5 | 21.67× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,758.8 | 2,794.2 | 22.10× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,168.1 | 2,766.0 | 22.11× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,654.4 | 887.5 | 22.15× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,850.7 | 218.2 | 22.23× faster |
| in-place mod | 1,024 elements | 9,016.5 | 401.1 | 22.48× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,595.9 | 2,737.0 | 22.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,986.0 | 1,103.5 | 22.64× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,946.2 | 2,695.0 | 22.99× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,887.2 | 430.0 | 23.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,404.0 | 491.0 | 23.22× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 34,440.6 | 1,467.1 | 23.47× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,571.5 | 847.1 | 24.28× faster |
| nansum | 3 elements, finite/NaN | 3,471.7 | 142.1 | 24.42× faster |
| coplanar: integer points | 576 elements | 32,884.1 | 1,340.7 | 24.53× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,298.5 | 746.0 | 24.53× faster |
| Arguments: var correction | 8 × 3, float64 | 9,724.7 | 396.3 | 24.54× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 13,461.8 | 533.6 | 25.23× faster |
| Arguments: isclose atol | 8 × 3, float64 | 13,430.5 | 530.9 | 25.30× faster |
| Arguments: unique options | 8 elements | 17,254.9 | 674.7 | 25.58× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,353.0 | 398.4 | 25.99× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,760.5 | 486.0 | 26.26× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,578.5 | 473.5 | 26.56× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,781.8 | 349.6 | 27.98× faster |
| Arguments: std correction | 8 × 3, float64 | 10,174.7 | 362.1 | 28.10× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,340.9 | 2,027.1 | 28.29× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,097.7 | 2,007.3 | 28.94× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,145.5 | 488.5 | 28.95× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,570.4 | 1,986.7 | 28.98× faster |
| isclose | 3 elements | 13,695.3 | 469.0 | 29.20× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,347.9 | 353.8 | 29.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,420.4 | 1,985.3 | 29.43× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,285.0 | 485.0 | 29.45× faster |
| unique | 3 elements | 7,052.9 | 236.8 | 29.79× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 15,092.4 | 488.0 | 30.93× faster |
| unique: return counts | 512 elements | 12,610.6 | 394.9 | 31.93× faster |
| Arguments: allclose atol | 8 × 3, float64 | 15,136.3 | 404.7 | 37.40× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 15,160.0 | 403.5 | 37.57× faster |
| allclose | 3 elements | 15,015.8 | 349.6 | 42.95× faster |
| std | 3 elements | 9,233.3 | 201.8 | 45.75× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 17,027.6 | 347.0 | 49.07× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 119,142.6 | 2,290.5 | 52.02× faster |
| unique: axis=0, return index | 8 × 2 | 33,661.8 | 620.2 | 54.28× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,966.5 | 776.7 | 55.32× faster |
| var | 3 elements | 8,713.6 | 153.8 | 56.66× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,531.8 | 849.9 | 61.81× faster |
| unique: axis=0, return counts | 8 × 2 | 40,133.1 | 643.8 | 62.34× faster |
| 3D vector cross product | pre-existing rows | 14,689.5 | 118.1 | 124.40× faster |
| cross | 3 elements | 14,789.3 | 118.2 | 125.14× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 31,799.6 | 252.1 | 126.12× faster |
| Array protocol: repr | 3 int64 elements | 19,524.8 | 100.4 | 194.42× faster |
| coplanar | 4 points | 19,926.2 | 69.7 | 285.73× faster |
| coplanar | 1,024 points | 1,114,061.3 | 1,709.6 | 651.66× faster |
| get vector math | Python setting | — | 57.1 | — |
| set vector math | Python setting | — | 54.8 | — |
| vector math | Python setting | — | 1,057.4 | — |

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
