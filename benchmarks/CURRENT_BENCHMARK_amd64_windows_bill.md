# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-23 20:37 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**10087 benchmark measurements** · **5042 NumPy comparisons**

nvarray faster than NumPy: **4332/5042**
Output reuse at or above 2.0× NumPy: **902/1372**
Median nvarray vs NumPy: **2.78× faster** · Average nvarray vs NumPy: **4.13× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: logical or: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,260.0 | 350,008.0 | 34.11× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,194.0 | 340,086.0 | 33.36× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,396.0 | 335,844.0 | 32.31× slower |
| Output reuse: logical or: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,612.0 | 334,888.0 | 31.56× slower |
| Output reuse: logical or: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,528.0 | 344,084.0 | 29.85× slower |
| Output reuse: logical or: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,434.0 | 316,364.0 | 27.67× slower |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 13,160.0 | 355,498.0 | 27.01× slower |
| Output reuse: logical xor: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 10,596.0 | 268,092.0 | 25.30× slower |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,574.0 | 266,744.0 | 25.23× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,632.0 | 266,922.0 | 25.11× slower |
| Output reuse: logical or: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 13,100.0 | 328,726.0 | 25.09× slower |
| Output reuse: logical xor: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,848.0 | 267,326.0 | 24.64× slower |
| logical or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 13,954.0 | 336,360.0 | 24.10× slower |
| Output reuse: logical and: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, bool | 9,924.0 | 234,940.0 | 23.67× slower |
| Output reuse: logical xor: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,738.0 | 276,444.0 | 23.55× slower |
| Output reuse: logical xor: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 12,042.0 | 276,630.0 | 22.97× slower |
| Output reuse: logical or: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 15,072.0 | 341,800.0 | 22.68× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, bool | 10,490.0 | 237,054.0 | 22.60× slower |
| Output reuse: logical and: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, bool | 10,402.0 | 231,998.0 | 22.30× slower |
| logical or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 13,568.0 | 300,504.0 | 22.15× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, bool | 10,750.0 | 236,388.0 | 21.99× slower |
| logical or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 15,272.0 | 332,230.0 | 21.75× slower |
| Output reuse: logical and: rank 1, same shape, right **Below 2.0×** | 300,000, bool | 11,246.0 | 242,054.0 | 21.52× slower |
| Output reuse: logical and: rank 1, same shape, left **Below 2.0×** | 300,000, bool | 11,636.0 | 243,028.0 | 20.89× slower |
| Output reuse: logical xor: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 13,280.0 | 267,544.0 | 20.15× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 10,132.0 | 200,354.0 | 19.77× slower |
| bitwise and: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 10,194.0 | 200,126.0 | 19.63× slower |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 13,566.0 | 266,140.0 | 19.62× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 10,102.0 | 198,076.0 | 19.61× slower |
| logical xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 13,822.0 | 267,630.0 | 19.36× slower |
| logical xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 13,962.0 | 268,694.0 | 19.24× slower |
| bitwise or: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 10,460.0 | 199,526.0 | 19.08× slower |
| Output reuse: logical xor: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,638.0 | 278,312.0 | 19.01× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, bool | 10,672.0 | 199,036.0 | 18.65× slower |
| bitwise xor: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, bool | 10,694.0 | 198,510.0 | 18.56× slower |
| bitwise and: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,180.0 | 206,102.0 | 18.43× slower |
| bitwise or: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 11,338.0 | 207,292.0 | 18.28× slower |
| logical xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 15,192.0 | 276,048.0 | 18.17× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, bool | 13,618.0 | 237,552.0 | 17.44× slower |
| Output reuse: logical and: rank 3, same shape, separate **Below 2.0×** | 1,000 × 100 × 3, bool | 15,044.0 | 258,712.0 | 17.20× slower |
| bitwise xor: rank 1, same shape, in-place **NumPy wins** | 300,000, bool | 13,756.0 | 233,390.0 | 16.97× slower |
| Output reuse: logical and: rank 1, same shape, separate **Below 2.0×** | 300,000, bool | 14,652.0 | 242,770.0 | 16.57× slower |
| bitwise or: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 13,734.0 | 199,744.0 | 14.54× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 13,788.0 | 200,358.0 | 14.53× slower |
| bitwise xor: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,012.0 | 200,302.0 | 14.30× slower |
| bitwise and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 14,018.0 | 199,868.0 | 14.26× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 14,130.0 | 198,974.0 | 14.08× slower |
| bitwise and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 15,406.0 | 207,322.0 | 13.46× slower |
| bitwise or: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 16,618.0 | 221,724.0 | 13.34× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 15,278.0 | 197,656.0 | 12.94× slower |
| bitwise xor: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 18,238.0 | 233,130.0 | 12.78× slower |
| Contour: same column **NumPy wins** | 10,000 × 2, float64 | 245.0 | 3,125.0 | 12.76× slower |
| Output reuse: logical or: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 596.0 | 7,202.0 | 12.08× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 19,240.0 | 229,080.0 | 11.91× slower |
| Output reuse: logical or: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 676.0 | 7,796.0 | 11.53× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,420.0 | 234,680.0 | 11.49× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,100.0 | 229,840.0 | 11.43× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,180.0 | 250,040.0 | 11.27× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,580.0 | 230,920.0 | 11.22× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,480.0 | 229,520.0 | 11.21× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 21,380.0 | 237,340.0 | 11.10× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,380.0 | 248,300.0 | 11.09× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,420.0 | 234,680.0 | 10.96× slower |
| Output reuse: logical or: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 556.0 | 5,970.0 | 10.74× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,060.0 | 232,300.0 | 10.53× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,740.0 | 227,960.0 | 10.49× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,180.0 | 230,340.0 | 10.39× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,500.0 | 252,880.0 | 10.32× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,780.0 | 231,660.0 | 10.17× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,560.0 | 228,980.0 | 10.15× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,340.0 | 236,020.0 | 10.11× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,080.0 | 232,600.0 | 10.08× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,020.0 | 231,880.0 | 10.07× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 25,100.0 | 252,620.0 | 10.06× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,480.0 | 236,280.0 | 10.06× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,980.0 | 230,140.0 | 10.01× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,480.0 | 232,480.0 | 9.90× slower |
| Output reuse: logical xor: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 574.0 | 5,678.0 | 9.89× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,420.0 | 231,260.0 | 9.87× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 23,660.0 | 233,620.0 | 9.87× slower |
| Output reuse: logical xor: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 580.0 | 5,676.0 | 9.79× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,820.0 | 232,580.0 | 9.76× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,660.0 | 248,100.0 | 9.67× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,680.0 | 247,720.0 | 9.65× slower |
| Output reuse: logical and: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, bool | 556.0 | 5,356.0 | 9.63× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,520.0 | 235,480.0 | 9.60× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,400.0 | 232,420.0 | 9.53× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,200.0 | 249,560.0 | 9.53× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,140.0 | 229,760.0 | 9.52× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 25,300.0 | 237,920.0 | 9.40× slower |
| Output reuse: logical xor: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 604.0 | 5,672.0 | 9.39× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 24,900.0 | 232,940.0 | 9.36× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 24,960.0 | 232,260.0 | 9.31× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,320.0 | 250,720.0 | 9.18× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,560.0 | 252,060.0 | 9.15× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,140.0 | 237,420.0 | 9.08× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 26,240.0 | 237,140.0 | 9.04× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,040.0 | 251,840.0 | 8.98× slower |
| logical or: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, bool | 790.0 | 7,092.0 | 8.98× slower |
| Output reuse: logical and: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, bool | 558.0 | 4,990.0 | 8.94× slower |
| Output reuse: logical and: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, bool | 560.0 | 5,004.0 | 8.94× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 25,920.0 | 231,500.0 | 8.93× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,120.0 | 248,540.0 | 8.84× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 26,420.0 | 232,740.0 | 8.81× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,080.0 | 249,380.0 | 8.58× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 27,260.0 | 231,940.0 | 8.51× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,700.0 | 56,300.0 | 8.40× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 28,260.0 | 232,760.0 | 8.24× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,100.0 | 233,160.0 | 8.01× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 29,060.0 | 232,700.0 | 8.01× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 29,100.0 | 232,820.0 | 8.00× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,260.0 | 233,120.0 | 7.97× slower |
| stack: rank 3, bool, contiguous, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 7,300.0 | 56,466.7 | 7.74× slower |
| bitwise or: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, bool | 552.0 | 4,224.0 | 7.65× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 30,440.0 | 231,480.0 | 7.60× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,600.0 | 230,380.0 | 7.53× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 31,420.0 | 232,420.0 | 7.40× slower |
| logical xor: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, bool | 800.0 | 5,820.0 | 7.28× slower |
| bitwise and: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, bool | 588.0 | 4,222.0 | 7.18× slower |
| bitwise xor: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, bool | 612.0 | 4,226.0 | 6.91× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 35,740.0 | 241,880.0 | 6.77× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 36,180.0 | 242,120.0 | 6.69× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 37,920.0 | 248,480.0 | 6.55× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 35,520.0 | 232,020.0 | 6.53× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 18,600.0 | 121,240.0 | 6.52× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 35,720.0 | 232,260.0 | 6.50× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 18,960.0 | 121,780.0 | 6.42× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 38,420.0 | 246,480.0 | 6.42× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 37,040.0 | 234,400.0 | 6.33× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,180.0 | 140,080.0 | 6.32× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,100.0 | 138,660.0 | 6.27× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 37,140.0 | 230,500.0 | 6.21× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 41,940.0 | 259,000.0 | 6.18× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 39,520.0 | 243,580.0 | 6.16× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 40,760.0 | 245,960.0 | 6.03× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 41,400.0 | 244,220.0 | 5.90× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 20,520.0 | 120,820.0 | 5.89× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 20,320.0 | 119,580.0 | 5.88× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,920.0 | 144,360.0 | 5.79× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 21,140.0 | 122,300.0 | 5.79× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,020.0 | 120,920.0 | 5.75× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,500.0 | 140,440.0 | 5.73× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 21,060.0 | 119,440.0 | 5.67× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,040.0 | 136,080.0 | 5.66× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 42,480.0 | 237,360.0 | 5.59× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 42,240.0 | 234,200.0 | 5.54× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,160.0 | 122,060.0 | 5.51× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,380.0 | 122,780.0 | 5.49× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 22,160.0 | 120,220.0 | 5.43× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 43,960.0 | 238,100.0 | 5.42× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 22,600.0 | 121,400.0 | 5.37× slower |
| bitwise or: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, bool | 802.0 | 4,296.0 | 5.36× slower |
| bitwise xor: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, bool | 824.0 | 4,388.0 | 5.33× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 25,760.0 | 137,000.0 | 5.32× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 22,740.0 | 119,740.0 | 5.27× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 45,040.0 | 235,860.0 | 5.24× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 26,260.0 | 136,840.0 | 5.21× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 20,920.0 | 107,380.0 | 5.13× slower |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,400.0 | 144,920.0 | 5.10× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,840.0 | 141,100.0 | 5.07× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 20,560.0 | 104,160.0 | 5.07× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,520.0 | 108,200.0 | 5.03× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 27,640.0 | 138,660.0 | 5.02× slower |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,540.0 | 136,680.0 | 4.96× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 27,740.0 | 137,520.0 | 4.96× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,240.0 | 119,360.0 | 4.92× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 21,600.0 | 106,200.0 | 4.92× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,320.0 | 108,900.0 | 4.88× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 28,060.0 | 136,420.0 | 4.86× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 2, float64 | 28,340.0 | 137,760.0 | 4.86× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,800.0 | 120,040.0 | 4.84× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 24,560.0 | 118,840.0 | 4.84× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 25,000.0 | 120,720.0 | 4.83× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 22,360.0 | 107,220.0 | 4.80× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 26,000.0 | 120,540.0 | 4.64× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 29,880.0 | 136,800.0 | 4.58× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 23,180.0 | 105,920.0 | 4.57× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 26,720.0 | 120,880.0 | 4.52× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 23,820.0 | 106,480.0 | 4.47× slower |
| bitwise and: rank 2, same shape, allocate **NumPy wins** | 2,048 × 3, bool | 962.0 | 4,294.0 | 4.46× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 23,940.0 | 106,080.0 | 4.43× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 28,080.0 | 124,340.0 | 4.43× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 35,937 rows, parent width 3, float64 | 31,600.0 | 139,400.0 | 4.41× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 24,540.0 | 107,340.0 | 4.37× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 2, float64 | 24,560.0 | 105,520.0 | 4.30× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 28,180.0 | 120,800.0 | 4.29× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 25,420.0 | 106,420.0 | 4.19× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 756.0 | 3,119.5 | 4.13× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 26,160.0 | 105,760.0 | 4.04× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,660.0 | 105,760.0 | 3.97× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 26,640.0 | 105,400.0 | 3.96× slower |
| Output reuse: fmin: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 720.0 | 2,833.0 | 3.93× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 732.5 | 2,819.5 | 3.85× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 738.5 | 2,822.0 | 3.82× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 2, float64 | 28,560.0 | 108,500.0 | 3.80× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 28,620.0 | 108,540.0 | 3.79× slower |
| Output reuse: fmax: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 733.0 | 2,767.5 | 3.78× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 66,520.0 | 250,900.0 | 3.77× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 788.0 | 2,955.0 | 3.75× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 68,720.0 | 257,620.0 | 3.75× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 76,200.0 | 285,580.0 | 3.75× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 744.0 | 2,759.0 | 3.71× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 70,840.0 | 258,140.0 | 3.64× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 30,680.0 | 111,200.0 | 3.62× slower |
| Output reuse: fmax: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 776.0 | 2,783.0 | 3.59× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 72,660.0 | 259,720.0 | 3.57× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 76,300.0 | 271,000.0 | 3.55× slower |
| Output reuse: fmin: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 875.0 | 3,105.0 | 3.55× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 35,660.0 | 125,980.0 | 3.53× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 3, float64 | 33,200.0 | 117,260.0 | 3.53× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 784.0 | 2,753.5 | 3.51× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 75,740.0 | 265,980.0 | 3.51× slower |
| Output reuse: fmax: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 813.0 | 2,841.5 | 3.50× slower |
| Output reuse: fmin: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 810.0 | 2,831.0 | 3.50× slower |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 3,587.5 | 12,437.5 | 3.47× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 36,180.0 | 125,100.0 | 3.46× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 694.5 | 2,400.5 | 3.46× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 36,040.0 | 123,540.0 | 3.43× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 750.0 | 2,545.5 | 3.39× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 79,220.0 | 267,500.0 | 3.38× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 725.5 | 2,364.5 | 3.26× slower |
| Output reuse: fmin: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 711.5 | 2,299.0 | 3.23× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 3, float64 | 33,180.0 | 106,580.0 | 3.21× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 38,420.0 | 122,560.0 | 3.19× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 698.0 | 2,226.0 | 3.19× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 739.5 | 2,357.0 | 3.19× slower |
| Output reuse: fmax: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 695.0 | 2,212.0 | 3.18× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 722.5 | 2,293.5 | 3.17× slower |
| Output reuse: maximum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 696.0 | 2,208.5 | 3.17× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 705.5 | 2,238.0 | 3.17× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 765.5 | 2,421.5 | 3.16× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 732.5 | 2,313.0 | 3.16× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 698.5 | 2,196.5 | 3.14× slower |
| Output reuse: minimum: paired column views, mixed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 749.0 | 2,352.5 | 3.14× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 39,540.0 | 124,180.0 | 3.14× slower |
| Output reuse: fmin: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 736.0 | 2,306.5 | 3.13× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 39,220.0 | 122,240.0 | 3.12× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 757.0 | 2,358.0 | 3.11× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 763.0 | 2,371.0 | 3.11× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 746.0 | 2,316.5 | 3.11× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 44,240.0 | 136,580.0 | 3.09× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 732.0 | 2,258.5 | 3.09× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 44,220.0 | 136,360.0 | 3.08× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 35,320.0 | 108,520.0 | 3.07× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 736.5 | 2,253.5 | 3.06× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 731.0 | 2,233.0 | 3.05× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 747.5 | 2,258.0 | 3.02× slower |
| Output reuse: minimum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 731.5 | 2,193.5 | 3.00× slower |
| Output reuse: maximum: paired column views, mixed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 737.5 | 2,209.5 | 3.00× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 757.0 | 2,264.5 | 2.99× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 42,400.0 | 125,780.0 | 2.97× slower |
| stack: rank 2, bool, contiguous, axis=0 **NumPy wins** | 4,097 × 3 | 4,137.5 | 12,225.0 | 2.95× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 846.5 | 2,477.0 | 2.93× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 41,600.0 | 121,640.0 | 2.92× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 730.5 | 2,128.5 | 2.91× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 4, float64 | 36,980.0 | 107,740.0 | 2.91× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 5, float64 | 42,220.0 | 122,820.0 | 2.91× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 846.5 | 2,454.5 | 2.90× slower |
| Output reuse: fmax: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 766.0 | 2,217.5 | 2.89× slower |
| Output reuse: fmin: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 820.0 | 2,354.5 | 2.87× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 814.0 | 2,333.5 | 2.87× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 726.0 | 2,080.0 | 2.87× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 825.5 | 2,321.5 | 2.81× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 803.5 | 2,255.0 | 2.81× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 5, float64 | 43,540.0 | 121,980.0 | 2.80× slower |
| fmin: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 789.0 | 2,206.0 | 2.80× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 848.5 | 2,372.0 | 2.80× slower |
| Output reuse: fmax: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 834.5 | 2,329.5 | 2.79× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 722.0 | 2,009.5 | 2.78× slower |
| Output reuse: maximum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 680.0 | 1,881.0 | 2.77× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 38,880.0 | 107,420.0 | 2.76× slower |
| Output reuse: minimum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 797.5 | 2,202.0 | 2.76× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 3, float64 | 806.0 | 2,211.5 | 2.74× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 729.0 | 1,999.0 | 2.74× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 7,225.0 | 19,683.3 | 2.72× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 842.0 | 2,284.0 | 2.71× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 807.5 | 2,186.5 | 2.71× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 828.5 | 2,237.5 | 2.70× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 7,150.0 | 19,283.3 | 2.70× slower |
| Output reuse: maximum: paired column views, reversed, stepped **Below 2.0×** | 512 rows, parent width 2, float64 | 889.5 | 2,389.0 | 2.69× slower |
| fmax: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 780.5 | 2,080.0 | 2.66× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 7,450.0 | 19,791.7 | 2.66× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 7,550.0 | 20,041.7 | 2.65× slower |
| Output reuse: minimum: paired column views, mixed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 704.5 | 1,864.5 | 2.65× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 811.5 | 2,147.5 | 2.65× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 762.5 | 2,014.5 | 2.64× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 834.5 | 2,204.5 | 2.64× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,345.5 | 8,836.4 | 2.64× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 7,266.7 | 19,183.3 | 2.64× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 963.0 | 2,540.0 | 2.64× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 830.0 | 2,187.0 | 2.63× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 7,075.0 | 18,600.0 | 2.63× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 14,283.3 | 37,516.7 | 2.63× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 829.0 | 2,175.0 | 2.62× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 14,383.3 | 37,466.7 | 2.60× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,287.5 | 26,787.5 | 2.60× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 863.0 | 2,244.0 | 2.60× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,625.0 | 27,575.0 | 2.60× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,350.0 | 26,825.0 | 2.59× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 814.0 | 2,107.5 | 2.59× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 854.5 | 2,211.0 | 2.59× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 832.5 | 2,152.5 | 2.59× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 7,316.7 | 18,883.3 | 2.58× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 958.0 | 2,469.0 | 2.58× slower |
| Output reuse: maximum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 730.5 | 1,879.5 | 2.57× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 777.5 | 1,996.0 | 2.57× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 738.0 | 1,894.0 | 2.57× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 895.5 | 2,298.0 | 2.57× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 863.5 | 2,214.5 | 2.56× slower |
| fmax: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 808.0 | 2,065.5 | 2.56× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,787.5 | 27,525.0 | 2.55× slower |
| Output reuse: minimum: paired column views, reversed, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 734.5 | 1,873.0 | 2.55× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 737.5 | 1,879.0 | 2.55× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 7,575.0 | 19,258.3 | 2.54× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 808.0 | 2,051.0 | 2.54× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,783.3 | 34,800.0 | 2.52× slower |
| fmin: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 871.0 | 2,193.0 | 2.52× slower |
| Output reuse: fmax: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 976.5 | 2,454.0 | 2.51× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 846.0 | 2,122.5 | 2.51× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 901.0 | 2,250.0 | 2.50× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,733.3 | 34,166.7 | 2.49× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 14,050.0 | 34,916.7 | 2.49× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,108.3 | 20,125.0 | 2.48× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 793.0 | 1,965.5 | 2.48× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,433.3 | 33,233.3 | 2.47× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,983.3 | 19,733.3 | 2.47× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 877.0 | 2,163.0 | 2.47× slower |
| Output reuse: fmin: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 972.5 | 2,395.5 | 2.46× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,916.7 | 34,250.0 | 2.46× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 965.0 | 2,372.5 | 2.46× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,112.5 | 24,725.0 | 2.44× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 807.5 | 1,962.5 | 2.43× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 750.0 | 1,820.5 | 2.43× slower |
| Contour: minimum identical **NumPy wins** | 10,000 elements | 2,565.0 | 6,215.0 | 2.42× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 804.5 | 1,928.0 | 2.40× slower |
| fmin: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 921.5 | 2,206.5 | 2.39× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 795.5 | 1,900.5 | 2.39× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 8,108.3 | 19,333.3 | 2.38× slower |
| maximum: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 771.0 | 1,834.0 | 2.38× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 694.5 | 1,650.5 | 2.38× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,375.0 | 24,562.5 | 2.37× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,537.5 | 24,912.5 | 2.36× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 839.0 | 1,982.5 | 2.36× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 4, float64 | 45,740.0 | 108,060.0 | 2.36× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 666.5 | 1,574.5 | 2.36× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,287.5 | 24,200.0 | 2.35× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 673.5 | 1,583.0 | 2.35× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 8,016.7 | 18,833.3 | 2.35× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 952.5 | 2,237.5 | 2.35× slower |
| minimum: paired column views, mixed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 833.5 | 1,950.5 | 2.34× slower |
| stack: rank 3, bool, contiguous, axis=0 **NumPy wins** | 576 × 3 × 5 | 3,872.7 | 8,927.3 | 2.31× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 795.0 | 1,825.5 | 2.30× slower |
| fmax: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 924.5 | 2,122.5 | 2.30× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 821.0 | 1,882.0 | 2.29× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 832.5 | 1,902.0 | 2.28× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 959.0 | 2,186.5 | 2.28× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 15,133.3 | 34,500.0 | 2.28× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 859.5 | 1,959.0 | 2.28× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 5, float64 | 842.0 | 1,917.0 | 2.28× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 1,044.5 | 2,374.5 | 2.27× slower |
| maximum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 812.0 | 1,836.0 | 2.26× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 769.5 | 1,735.5 | 2.26× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 774.0 | 1,734.5 | 2.24× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 998.5 | 2,229.5 | 2.23× slower |
| Output reuse: minimum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 756.0 | 1,684.0 | 2.23× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 928.5 | 2,067.0 | 2.23× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 2, float64 | 745.0 | 1,655.0 | 2.22× slower |
| minimum: paired column views, reversed, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 880.5 | 1,951.0 | 2.22× slower |
| fmax: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 1,094.0 | 2,422.0 | 2.21× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 745.5 | 1,650.0 | 2.21× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 772.5 | 1,692.0 | 2.19× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 1,077.5 | 2,351.5 | 2.18× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 843.0 | 1,838.5 | 2.18× slower |
| Output reuse: maximum: paired column views, shared, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 755.5 | 1,641.5 | 2.17× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 3, float64 | 768.0 | 1,656.0 | 2.16× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,367.5 | 13,687.5 | 2.15× slower |
| Contour: minimum identical **NumPy wins** | 16,384 elements | 4,758.3 | 10,208.3 | 2.15× slower |
| fmin: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 1,105.5 | 2,367.5 | 2.14× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 4, float64 | 799.0 | 1,709.0 | 2.14× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 9,290.9 | 19,854.5 | 2.14× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,181.8 | 19,581.8 | 2.13× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 9,245.5 | 19,527.3 | 2.11× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 863.5 | 1,823.0 | 2.11× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,486.0 | 13,674.5 | 2.11× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 9,463.6 | 19,872.7 | 2.10× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 35,200.0 | 73,733.4 | 2.09× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 67,220.0 | 140,700.0 | 2.09× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 9,036.4 | 18,890.9 | 2.09× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 70,140.0 | 146,400.0 | 2.09× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 37,033.3 | 77,166.6 | 2.08× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 9,590.9 | 19,963.6 | 2.08× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 36,366.7 | 75,666.7 | 2.08× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 753.0 | 1,565.0 | 2.08× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 12,950.0 | 26,875.0 | 2.08× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 930.0 | 1,930.0 | 2.08× slower |
| Contour: column slice add **NumPy wins** | 10,000 × 2, float64 | 3,665.0 | 7,580.0 | 2.07× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 8, float64 | 941.0 | 1,946.0 | 2.07× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 935.5 | 1,932.5 | 2.07× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 807.5 | 1,668.0 | 2.07× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 915.0 | 1,879.0 | 2.05× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 744.0 | 1,527.5 | 2.05× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 9,618.2 | 19,700.0 | 2.05× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 72,540.0 | 148,200.0 | 2.04× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 9, float64 | 82,920.0 | 169,320.0 | 2.04× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 73,420.0 | 149,840.0 | 2.04× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 8, float64 | 66,860.0 | 136,040.0 | 2.03× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,400.0 | 19,118.2 | 2.03× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 928.5 | 1,887.5 | 2.03× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 35,600.0 | 72,366.7 | 2.03× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,037.5 | 26,500.0 | 2.03× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 9,372.7 | 19,018.2 | 2.03× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,633.3 | 72,266.7 | 2.03× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 36,200.0 | 73,366.7 | 2.03× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 776.0 | 1,567.5 | 2.02× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,518.2 | 19,172.7 | 2.01× slower |
| maximum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 814.5 | 1,638.0 | 2.01× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 970.5 | 1,946.0 | 2.01× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 928.0 | 1,860.0 | 2.00× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 37,500.0 | 74,800.0 | 1.99× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 2, float64 | 770.0 | 1,534.0 | 1.99× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,736.4 | 19,345.5 | 1.99× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 37,766.6 | 74,766.7 | 1.98× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,518.2 | 18,809.1 | 1.98× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 37,066.7 | 73,033.3 | 1.97× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 19,000.0 | 37,233.3 | 1.96× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 836.5 | 1,634.5 | 1.95× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 35,937 rows, parent width 8, float64 | 72,080.0 | 139,940.0 | 1.94× slower |
| argmin: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 38,200.0 | 74,000.0 | 1.94× slower |
| minimum: paired column views, shared, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 835.5 | 1,614.0 | 1.93× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 964.0 | 1,861.0 | 1.93× slower |
| Output reuse: maximum: paired column views, independent, separate **Below 2.0×** | 35,937 rows, parent width 9, float64 | 77,860.0 | 149,840.0 | 1.92× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 5, float64 | 974.0 | 1,871.0 | 1.92× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 43,133.4 | 82,733.3 | 1.92× slower |
| Output reuse: minimum: paired column views, independent, separate **Below 2.0×** | 512 rows, parent width 9, float64 | 1,007.0 | 1,928.0 | 1.91× slower |
| argmin: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 18,633.3 | 35,633.3 | 1.91× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 869.5 | 1,643.5 | 1.89× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 13,200.0 | 24,900.0 | 1.89× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 45,166.7 | 85,200.0 | 1.89× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 13,300.0 | 25,087.5 | 1.89× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 3, float64 | 841.5 | 1,579.5 | 1.88× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 18,733.3 | 35,100.0 | 1.87× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 39,433.3 | 73,533.3 | 1.86× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 906.5 | 1,688.5 | 1.86× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 4, float64 | 883.5 | 1,644.0 | 1.86× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 19,616.7 | 36,433.3 | 1.86× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 18,650.0 | 34,633.3 | 1.86× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 44,866.7 | 83,300.0 | 1.86× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,700.0 | 36,450.0 | 1.85× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 43,400.0 | 80,200.0 | 1.85× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 40,766.7 | 75,200.0 | 1.84× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 1,048.0 | 1,922.5 | 1.83× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 40,233.3 | 73,766.7 | 1.83× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 20,016.7 | 36,583.3 | 1.83× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 44,066.7 | 80,533.4 | 1.83× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 45,033.3 | 82,200.0 | 1.83× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 19,333.3 | 35,216.7 | 1.82× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 45,233.3 | 82,366.7 | 1.82× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 20,300.0 | 36,800.0 | 1.81× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 100,000 × 3, float64 | 130,364.0 | 235,854.0 | 1.81× slower |
| Output reuse: divide: rank 1, same shape, left **Below 2.0×** | 300,000, float64 | 130,660.0 | 236,000.0 | 1.81× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 100,000 × 3, float64 | 130,866.0 | 235,502.0 | 1.80× slower |
| Output reuse: divide: rank 3, same shape, left **Below 2.0×** | 1,000 × 100 × 3, float64 | 130,480.0 | 234,404.0 | 1.80× slower |
| Output reuse: divide: rank 1, same shape, right **Below 2.0×** | 300,000, float64 | 130,662.0 | 234,436.0 | 1.79× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 130,314.0 | 233,304.0 | 1.79× slower |
| argmin: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 40,300.0 | 71,966.7 | 1.79× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 41,200.0 | 73,566.7 | 1.79× slower |
| divide: rank 1, same shape, in-place **NumPy wins** | 300,000, float64 | 149,198.0 | 266,138.0 | 1.78× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 45,166.7 | 80,333.3 | 1.78× slower |
| Output reuse: divide: rank 3, same shape, right **Below 2.0×** | 1,000 × 100 × 3, float64 | 131,050.0 | 233,046.0 | 1.78× slower |
| divide: rank 3, same shape, in-place **NumPy wins** | 1,000 × 100 × 3, float64 | 130,998.0 | 232,272.0 | 1.77× slower |
| Contour: same column **NumPy wins** | 1,000 × 2, float64 | 226.5 | 401.0 | 1.77× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 9, float64 | 1,067.5 | 1,875.0 | 1.76× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,462.5 | 9,591.7 | 1.76× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 19,933.3 | 34,633.3 | 1.74× slower |
| maximum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 1,081.0 | 1,877.0 | 1.74× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 5,466.7 | 9,491.7 | 1.74× slower |
| minimum: paired column views, independent, allocate **NumPy wins** | 512 rows, parent width 8, float64 | 1,101.5 | 1,909.0 | 1.73× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 6,057.1 | 10,490.5 | 1.73× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 19,966.7 | 34,533.3 | 1.73× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 53.3 | 92.2 | 1.73× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 512 × 32 | 20,866.7 | 36,033.3 | 1.73× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 6,147.6 | 10,595.2 | 1.72× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 41,600.0 | 71,600.0 | 1.72× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 54.0 | 92.9 | 1.72× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 19,516.7 | 33,583.3 | 1.72× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 5,537.5 | 9,525.0 | 1.72× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 6,100.0 | 10,466.7 | 1.72× slower |
| 2D tan finite-domain **NumPy wins** | 8 × 12, float64, contiguous | 700.0 | 1,200.0 | 1.71× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 21,416.7 | 36,683.3 | 1.71× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,904.8 | 10,100.0 | 1.71× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,416.7 | 9,258.3 | 1.71× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 6,057.1 | 10,352.4 | 1.71× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,412.5 | 9,208.3 | 1.70× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 6,014.3 | 10,228.6 | 1.70× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,504.2 | 9,312.5 | 1.69× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 5,575.0 | 9,412.5 | 1.69× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 6,123.8 | 10,304.8 | 1.68× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,990.5 | 10,052.4 | 1.68× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 6,109.5 | 10,228.6 | 1.67× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 5,691.7 | 9,520.8 | 1.67× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 6,390.5 | 10,676.2 | 1.67× slower |
| argmin: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 512 × 32 | 22,450.0 | 37,350.0 | 1.66× slower |
| Output reuse: divide: rank 2, same shape, right **Below 2.0×** | 2,048 × 3, float64 | 3,204.0 | 5,322.0 | 1.66× slower |
| Contour: minimum identical **NumPy wins** | 4,096 elements | 1,658.3 | 2,700.0 | 1.63× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 105,266.7 | 171,200.0 | 1.63× slower |
| Output reuse: divide: rank 2, same shape, left **Below 2.0×** | 2,048 × 3, float64 | 3,204.0 | 5,194.0 | 1.62× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 6,209.5 | 10,028.6 | 1.62× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 6,561.9 | 10,552.4 | 1.61× slower |
| argmin: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 22,633.3 | 36,350.0 | 1.61× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 442.7 | 710.5 | 1.60× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 6,108.3 | 9,791.7 | 1.60× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 118,500.0 | 189,466.7 | 1.60× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 107,233.3 | 171,133.4 | 1.60× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 55,000.0 | 87,533.3 | 1.59× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 108,333.3 | 172,033.3 | 1.59× slower |
| argmin: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 106,300.0 | 168,333.3 | 1.58× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 3,135.4 | 4,952.1 | 1.58× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 107,900.0 | 170,233.3 | 1.58× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 3,156.2 | 4,972.9 | 1.58× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 107,766.6 | 169,700.0 | 1.57× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 55,033.3 | 86,566.7 | 1.57× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 6,170.8 | 9,683.3 | 1.57× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 106,233.3 | 166,566.7 | 1.57× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 40,566.7 | 63,566.6 | 1.57× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 111,333.3 | 174,300.0 | 1.57× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 108,666.6 | 170,066.7 | 1.57× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 512 × 8 | 5,945.8 | 9,220.8 | 1.55× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,175.0 | 17,175.0 | 1.54× slower |
| argmin: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 512 × 8 | 6,141.7 | 9,425.0 | 1.53× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,065.0 | 16,980.0 | 1.53× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 43,366.6 | 66,466.7 | 1.53× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 110,700.0 | 169,466.7 | 1.53× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 103,100.0 | 157,500.0 | 1.53× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 113,533.3 | 172,800.0 | 1.52× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 115,166.7 | 174,700.0 | 1.52× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 56,733.3 | 85,600.0 | 1.51× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 113,633.3 | 171,366.7 | 1.51× slower |
| divide: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 3,108.0 | 4,686.0 | 1.51× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 102,800.0 | 154,266.7 | 1.50× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 516,540.0 | 773,980.0 | 1.50× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 57,066.7 | 84,833.3 | 1.49× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 3,104.2 | 4,589.6 | 1.48× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 3,125.0 | 4,600.0 | 1.47× slower |
| Output reuse: stack: rank 1, bool, column, axis=0 **Below 2.0×** | 4,097 elements | 2,875.0 | 4,229.2 | 1.47× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 3,110.4 | 4,533.3 | 1.46× slower |
| Arguments: trace axes offset **NumPy wins** | 512 × 3 × 4, offset=1 | 8,155.0 | 11,760.0 | 1.44× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 3,000.0 | 4,316.7 | 1.44× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 113,500.0 | 163,266.7 | 1.44× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 541,500.0 | 778,140.0 | 1.44× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 58,633.3 | 84,200.0 | 1.44× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 103,233.3 | 148,100.0 | 1.43× slower |
| stack: rank 1, bool, column, axis=0 **NumPy wins** | 4,097 elements | 2,975.0 | 4,262.5 | 1.43× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 57,166.7 | 81,900.0 | 1.43× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,099.9 | 7,299.9 | 1.43× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 103,833.3 | 148,433.3 | 1.43× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 113,900.0 | 162,666.7 | 1.43× slower |
| stack: rank 1, bool, contiguous, axis=0 **NumPy wins** | 4,097 elements | 2,929.2 | 4,170.8 | 1.42× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 3,183.3 | 4,529.2 | 1.42× slower |
| argmin: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 52,400.0 | 74,300.0 | 1.42× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 52,400.0 | 74,266.7 | 1.42× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 3,160.4 | 4,475.0 | 1.42× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 51,566.7 | 72,900.0 | 1.41× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 51,766.7 | 72,966.7 | 1.41× slower |
| Contour: bound column add **NumPy wins** | 10,000 × 2, float64 | 3,235.0 | 4,520.0 | 1.40× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 3,222.9 | 4,500.0 | 1.40× slower |
| Contour: minimum identical **NumPy wins** | 2,048 elements | 1,027.8 | 1,434.0 | 1.40× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 56,933.3 | 79,300.0 | 1.39× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 57,066.7 | 79,366.7 | 1.39× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 512 × 4 | 3,552.1 | 4,883.3 | 1.37× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 34,133.4 | 46,166.7 | 1.35× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 525.0 | 710.0 | 1.35× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 63,033.3 | 84,500.0 | 1.34× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 69,233.4 | 92,400.0 | 1.33× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 133,266.7 | 177,333.3 | 1.33× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 46,666.7 | 61,866.7 | 1.33× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,772.3 | 3,663.1 | 1.32× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,733.3 | 60,400.0 | 1.32× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 2,846.2 | 3,750.8 | 1.32× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 148,866.7 | 195,500.0 | 1.31× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 48,266.7 | 63,166.7 | 1.31× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 47,600.0 | 62,233.3 | 1.31× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 35,133.3 | 45,733.3 | 1.30× slower |
| Arguments: norm keepdims **NumPy wins** | 512 × 3, float64 | 9,475.0 | 12,300.0 | 1.30× slower |
| stack: rank 3, bool, column, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 50,133.3 | 64,900.0 | 1.29× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,790.8 | 3,584.6 | 1.28× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 512 × 4 | 3,547.9 | 4,518.8 | 1.27× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 120,066.6 | 152,733.3 | 1.27× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 512 × 3 | 2,884.6 | 3,660.0 | 1.27× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 2,820.0 | 3,573.8 | 1.27× slower |
| concatenate: rank 4, float64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 14,988.0 | 18,879.5 | 1.26× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 19,433.4 | 24,466.7 | 1.26× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 122,866.7 | 154,566.7 | 1.26× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 512 × 4 | 3,581.2 | 4,491.7 | 1.25× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 170,033.3 | 213,066.7 | 1.25× slower |
| stack: rank 3, bool, column, axis=2 **NumPy wins** | 4,097 × 3 × 5 | 48,733.3 | 60,866.7 | 1.25× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 46,000.0 | 57,266.7 | 1.24× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 512 × 3 | 2,878.5 | 3,583.1 | 1.24× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 134,466.7 | 167,333.3 | 1.24× slower |
| 2D reflected subtraction **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 4,100.0 | 1.24× slower |
| 2D reflected multiplication **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 4,100.0 | 1.24× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 512 × 4 | 3,577.1 | 4,443.7 | 1.24× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 31,605.0 | 39,240.0 | 1.24× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 21,366.7 | 26,466.6 | 1.24× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 46,733.3 | 57,766.7 | 1.24× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 48,100.0 | 59,166.7 | 1.23× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 10,466.7 | 12,866.7 | 1.23× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 2,721.5 | 3,344.6 | 1.23× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 2,730.8 | 3,352.3 | 1.23× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 13,972.8 | 17,109.2 | 1.22× slower |
| stack: rank 3, bool, column, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 48,200.0 | 58,966.7 | 1.22× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,749.2 | 3,352.3 | 1.22× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 79,444.0 | 95,704.0 | 1.20× slower |
| Contour: read-only buffer **NumPy wins** | 100 × 2, float64 | 557.0 | 666.0 | 1.20× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 8,065.0 | 9,610.0 | 1.19× slower |
| add: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 94,640.0 | 112,706.0 | 1.19× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,824.6 | 3,344.6 | 1.18× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,527.3 | 10,054.5 | 1.18× slower |
| Contour: read-only buffer **NumPy wins** | 36 × 2, float64 | 557.0 | 656.0 | 1.18× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 48,200.0 | 56,766.6 | 1.18× slower |
| 2D reflected addition **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 4,000.0 | 1.18× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 35,900.0 | 42,200.0 | 1.18× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 512 × 2 | 2,341.2 | 2,747.4 | 1.17× slower |
| multiply: rank 2, same shape, in-place **NumPy wins** | 100,000 × 3, float64 | 90,024.0 | 105,218.0 | 1.17× slower |
| Contour: read-only buffer **NumPy wins** | 1,000 × 2, float64 | 554.5 | 648.0 | 1.17× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 512 × 3 | 2,881.5 | 3,341.5 | 1.16× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 512 × 2 | 2,370.1 | 2,741.2 | 1.16× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 512 × 3 | 2,904.6 | 3,350.8 | 1.15× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 512 × 2 | 2,290.7 | 2,640.2 | 1.15× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 9,906.5 | 11,417.5 | 1.15× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,466.7 | 10,900.0 | 1.15× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 512 × 2 | 2,330.9 | 2,681.4 | 1.15× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 223,220.0 | 256,780.0 | 1.15× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 36,633.3 | 42,100.0 | 1.15× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 11,000.0 | 12,566.7 | 1.14× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 36,433.3 | 41,500.0 | 1.14× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 3, float64 | 223,720.0 | 254,460.0 | 1.14× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 10,057.5 | 11,419.0 | 1.14× slower |
| Temporary arrays: multiply **NumPy wins** | 35,937 elements, float64, vector/vector | 14,312.5 | 16,166.0 | 1.13× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,933.3 | 11,200.0 | 1.13× slower |
| Contour: isfinite all **NumPy wins** | 16,384 elements | 4,916.7 | 5,541.7 | 1.13× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 37,033.3 | 41,733.3 | 1.13× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 512 × 2 | 2,429.9 | 2,737.1 | 1.13× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 35,500.0 | 39,900.0 | 1.12× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 8,854.5 | 9,936.4 | 1.12× slower |
| Contour: read-only buffer **NumPy wins** | 12 × 2, float64 | 576.0 | 646.0 | 1.12× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 512 × 2 | 2,446.4 | 2,743.3 | 1.12× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 576 × 2 × 3 × 3 | 21,433.5 | 23,976.5 | 1.12× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 35,766.7 | 39,966.7 | 1.12× slower |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 224,860.0 | 251,260.0 | 1.12× slower |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 35,937 rows, parent width 2, float64 | 223,240.0 | 247,880.0 | 1.11× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 23,166.6 | 25,600.0 | 1.11× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,436.4 | 10,427.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 36,266.6 | 40,000.0 | 1.10× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 512 × 2 | 2,409.3 | 2,650.5 | 1.10× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 512 × 2 | 2,490.7 | 2,730.9 | 1.10× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 12,634.0 | 13,847.0 | 1.10× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,342.2 | 1,469.9 | 1.10× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 512 × 2 | 2,446.4 | 2,678.4 | 1.09× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 37,766.7 | 41,300.0 | 1.09× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,341.4 | 1,457.8 | 1.09× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 512 × 2 | 2,410.3 | 2,613.4 | 1.08× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 512 × 2 | 2,427.8 | 2,615.5 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 21,514.8 | 23,123.4 | 1.07× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 11,762.5 | 12,637.5 | 1.07× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,500.0 | 10,163.6 | 1.07× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,883.3 | 6,283.3 | 1.07× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 576 × 3 × 5 | 9,854.5 | 10,518.2 | 1.07× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 4,215.0 | 4,482.0 | 1.06× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 512 × 2 | 2,475.3 | 2,630.9 | 1.06× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 75,883.8 | 80,602.2 | 1.06× slower |
| logical and: rank 1, same shape, allocate **NumPy wins** | 300,000, bool | 14,174.0 | 14,990.0 | 1.06× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 4,259.5 | 4,501.0 | 1.06× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 22,966.6 | 24,266.7 | 1.06× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,727.3 | 10,263.6 | 1.06× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 576 × 3 × 5 | 9,863.6 | 10,400.0 | 1.05× slower |
| concatenate: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 16,667.5 | 17,549.0 | 1.05× slower |
| stack: rank 2, bool, column, axis=2 **NumPy wins** | 4,097 × 3 | 12,837.5 | 13,475.0 | 1.05× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 11,875.0 | 12,437.5 | 1.05× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 12,200.0 | 12,766.6 | 1.05× slower |
| hstack: rank 4, float64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 15,618.0 | 16,329.0 | 1.05× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 146,933.3 | 153,600.0 | 1.05× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,333.3 | 5,566.7 | 1.04× slower |
| argmax: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,300.0 | 4,487.5 | 1.04× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,100.0 | 5,316.6 | 1.04× slower |
| hstack: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 15,591.5 | 16,246.0 | 1.04× slower |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 11,687.5 | 12,175.0 | 1.04× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,432.4 | 22,282.0 | 1.04× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 12,237.5 | 12,712.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.8 | 87.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 84.3 | 87.5 | 1.04× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 576 × 3 × 5 | 10,009.1 | 10,381.8 | 1.04× slower |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 12,012.5 | 12,450.0 | 1.04× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 11,966.6 | 12,400.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 84.0 | 86.5 | 1.03× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 64,966.7 | 66,766.7 | 1.03× slower |
| subtract: rank 2, same shape, in-place **NumPy wins** | 2,048 × 3, float64 | 1,448.0 | 1,484.0 | 1.02× slower |
| logical and: rank 2, same shape, allocate **NumPy wins** | 100,000 × 3, bool | 13,622.0 | 13,942.0 | 1.02× slower |
| stack: rank 2, bool, column, axis=1 **NumPy wins** | 4,097 × 3 | 12,762.5 | 13,050.0 | 1.02× slower |
| Arguments: rollaxis start **NumPy wins** | 8 × 1 × 3, float64 | 749.5 | 765.5 | 1.02× slower |
| logical and: rank 3, same shape, allocate **NumPy wins** | 1,000 × 100 × 3, bool | 12,742.0 | 13,004.0 | 1.02× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 41,733.3 | 42,466.6 | 1.02× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 37,233.3 | 37,866.6 | 1.02× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 38,225.0 | 38,775.0 | 1.01× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 3,025.0 | 3,066.7 | 1.01× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 864,766.7 | 876,533.3 | 1.01× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 512 × 32 | 5,783.3 | 5,850.0 | 1.01× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 817,066.6 | 822,633.3 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 50.2 | 50.5 | 1.01× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 862,166.6 | 864,566.7 | 1.00× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 8,636.4 | 8,636.4 | same speed |
| Contour: isfinite all | 10,000 elements | 3,310.0 | 3,305.0 | 1.00× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 60,433.3 | 60,333.3 | 1.00× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 12,600.0 | 12,525.0 | 1.01× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 162,466.7 | 161,466.7 | 1.01× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 12,858.5 | 12,726.0 | 1.01× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 4,097 × 2 | 3,125.0 | 3,091.7 | 1.01× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 21,166.7 | 20,900.0 | 1.01× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 12,237.5 | 12,050.0 | 1.02× faster |
| multiply: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,474.0 | 1,450.0 | 1.02× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 12,562.5 | 12,350.0 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 51.5 | 50.5 | 1.02× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,251.5 | 10,040.2 | 1.02× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 9,909.1 | 9,700.0 | 1.02× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 42,701.0 | 41,720.7 | 1.02× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 15,155.5 | 14,805.5 | 1.02× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 835,366.7 | 816,066.7 | 1.02× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,398.5 | 13,055.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 96.9 | 94.0 | 1.03× faster |
| add: rank 2, same shape, in-place | 2,048 × 3, float64 | 1,496.0 | 1,450.0 | 1.03× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,312.5 | 4,175.0 | 1.03× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 5,860.5 | 5,648.5 | 1.04× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 33,700.0 | 32,466.7 | 1.04× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 2,299.5 | 2,215.0 | 1.04× faster |
| Output reuse: maximum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 2,460.5 | 2,363.0 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 240.7 | 230.5 | 1.04× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 19,433.3 | 18,600.0 | 1.04× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,350.0 | 7,000.1 | 1.05× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 12,099.5 | 11,517.5 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 19,354.2 | 18,353.5 | 1.05× faster |
| asarray | 3 elements | 91.0 | 85.8 | 1.06× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 2,500.0 | 2,350.0 | 1.06× faster |
| stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 31,833.3 | 29,900.0 | 1.06× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 9,781.8 | 9,181.8 | 1.07× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 26,583.7 | 24,907.5 | 1.07× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 9,945.5 | 9,318.2 | 1.07× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 13,120.5 | 12,292.0 | 1.07× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 7,900.1 | 7,399.9 | 1.07× faster |
| Output reuse: minimum: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 2,351.5 | 2,197.0 | 1.07× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 12,095.5 | 11,287.0 | 1.07× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 66,266.7 | 61,800.0 | 1.07× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,157.7 | 24,384.5 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,623.5 | 8,002.3 | 1.08× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 712.0 | 660.2 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,077.8 | 7,466.5 | 1.08× faster |
| hstack: rank 4, bool, reversed, axis=1 | 576 × 2 × 3 × 3 | 13,763.5 | 12,722.0 | 1.08× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 9,927.3 | 9,172.7 | 1.08× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,400.7 | 8,685.7 | 1.08× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 3,234.0 | 2,983.5 | 1.08× faster |
| log1p | 1,024 elements | 7,523.7 | 6,940.0 | 1.08× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,666.7 | 9,800.0 | 1.09× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 9,278.8 | 8,522.7 | 1.09× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,700.0 | 18,000.0 | 1.09× faster |
| expm1 | 1,024 elements | 6,265.5 | 5,712.5 | 1.10× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,428.5 | 6,764.0 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,251.8 | 82,893.8 | 1.10× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 19,600.0 | 17,800.0 | 1.10× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,400.0 | 8,533.3 | 1.10× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 68,933.4 | 62,566.7 | 1.10× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 62,266.7 | 56,500.0 | 1.10× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,872.7 | 3,509.1 | 1.10× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,671.5 | 8,760.5 | 1.10× faster |
| Array method: tolist | 3 elements | 129.4 | 117.1 | 1.10× faster |
| arcsinh | 1,024 elements | 18,269.5 | 16,530.0 | 1.11× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 840.0 | 760.0 | 1.11× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 31,233.3 | 28,166.7 | 1.11× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 290,400.0 | 261,600.0 | 1.11× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 2,048 × 3, float64 | 3,264.0 | 2,940.0 | 1.11× faster |
| sinh | 1,024 elements | 8,621.2 | 7,748.8 | 1.11× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,964.5 | 10,743.5 | 1.11× faster |
| Output reuse: fmin: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 3,242.0 | 2,906.0 | 1.12× faster |
| exp | 1,024 elements | 5,365.7 | 4,803.8 | 1.12× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,969.7 | 18,729.5 | 1.12× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 291,800.0 | 260,500.0 | 1.12× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,763.8 | 1,571.7 | 1.12× faster |
| arcsin | 1,024 elements | 6,687.0 | 5,934.7 | 1.13× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,619,066.7 | 1,435,366.7 | 1.13× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 12,446.0 | 11,021.5 | 1.13× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 5,978.5 | 5,291.5 | 1.13× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 5,994.5 | 5,289.5 | 1.13× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,740.5 | 1,535.0 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 79,171.3 | 69,628.2 | 1.14× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 36,333.3 | 31,900.0 | 1.14× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 64,300.0 | 56,400.0 | 1.14× faster |
| log10 | 1,024 elements | 5,997.5 | 5,260.5 | 1.14× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,166.7 | 28,200.0 | 1.14× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,647,833.3 | 1,444,300.0 | 1.14× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 268.5 | 235.0 | 1.14× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 11,066.7 | 9,666.7 | 1.14× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 3, float64 | 3,268.5 | 2,853.0 | 1.15× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,743.7 | 1,521.0 | 1.15× faster |
| sin out **Below 2.0×** | 512 elements | 3,190.0 | 2,780.0 | 1.15× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,719.5 | 1,496.5 | 1.15× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,741.3 | 1,514.7 | 1.15× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,723.3 | 1,496.5 | 1.15× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,833.3 | 8,533.3 | 1.15× faster |
| negative | 1,024 elements | 650.8 | 564.4 | 1.15× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,696,433.4 | 1,469,933.3 | 1.15× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,875.0 | 5,952.8 | 1.15× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 | 2,768.4 | 2,391.2 | 1.16× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,673.2 | 1,439.5 | 1.16× faster |
| arange: integer step float dtype | 10,000 elements | 5,404.5 | 4,646.5 | 1.16× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,727.3 | 3,190.9 | 1.17× faster |
| log | 1,024 elements | 5,914.8 | 5,042.3 | 1.17× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.5 | 115.5 | 1.17× faster |
| Array method: tolist | 1,024 elements | 16,485.0 | 14,049.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,833.5 | 60,348.0 | 1.17× faster |
| Output reuse: fmax: paired column views, reversed, left **Below 2.0×** | 512 rows, parent width 2, float64 | 3,274.5 | 2,788.0 | 1.17× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 36,266.7 | 30,866.7 | 1.17× faster |
| arange: descending float | 10,000 elements | 5,540.5 | 4,712.5 | 1.18× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,248.7 | 7,015.5 | 1.18× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,700.0 | 1.18× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,416.7 | 4,600.0 | 1.18× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 3,595.5 | 3,048.5 | 1.18× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,672,733.3 | 1,415,500.0 | 1.18× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,366.6 | 8,766.7 | 1.18× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 775,800.0 | 655,333.3 | 1.18× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 969,780.0 | 817,640.0 | 1.19× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 10,833.3 | 9,133.3 | 1.19× faster |
| Array protocol: reversed | 3 int64 elements | 324.1 | 273.2 | 1.19× faster |
| log2 | 1,024 elements | 9,765.7 | 8,229.5 | 1.19× faster |
| arange: float stop | 10,000 elements | 5,357.8 | 4,512.5 | 1.19× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,490.0 | 4,620.0 | 1.19× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,696,166.7 | 1,426,266.7 | 1.19× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,688,666.7 | 1,418,766.7 | 1.19× faster |
| Arguments: array copy | 8 × 3, float64 | 137.5 | 115.5 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,729.0 | 47,418.8 | 1.20× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,666,666.6 | 1,392,200.0 | 1.20× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,502.0 | 11,214.8 | 1.20× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,697,066.7 | 1,409,200.0 | 1.20× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 150,266.7 | 124,666.6 | 1.21× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 149,733.3 | 122,733.3 | 1.22× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 779,500.0 | 638,100.0 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| arange: fractional step | 10,000 elements | 5,579.8 | 4,554.5 | 1.23× faster |
| arange: float dtype | 10,000 elements | 5,324.5 | 4,337.5 | 1.23× faster |
| Array method: reshape | 1,024 elements | 209.3 | 170.4 | 1.23× faster |
| divide: rank 2, same shape, allocate | 2,048 × 3, float64 | 3,630.0 | 2,950.0 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.5 | 180.0 | 1.23× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 50,666.7 | 41,033.3 | 1.23× faster |
| arctan | 1,024 elements | 6,095.5 | 4,920.2 | 1.24× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,768.0 | 11,105.3 | 1.24× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 149,200.0 | 120,333.4 | 1.24× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,093,566.7 | 2,494,200.0 | 1.24× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,160.0 | 10,608.2 | 1.24× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 150,133.3 | 120,900.0 | 1.24× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 51,033.3 | 41,033.3 | 1.24× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,419.0 | 1,942.9 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 152,000.0 | 122,066.7 | 1.25× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 783,200.0 | 628,200.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 952,100.0 | 761,260.0 | 1.25× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 15,925.0 | 12,712.5 | 1.25× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 50,666.7 | 40,433.3 | 1.25× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 25,655.5 | 20,468.0 | 1.25× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 50,766.7 | 40,500.0 | 1.25× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,605.2 | 2,076.0 | 1.25× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 51,000.0 | 40,633.3 | 1.26× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 15,862.5 | 12,637.5 | 1.26× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,625.0 | 11,650.0 | 1.26× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,846.0 | 3,061.7 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,285.0 | 10,572.8 | 1.26× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,283,000.0 | 2,611,533.3 | 1.26× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 53,133.3 | 42,200.0 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 20,614.3 | 16,300.0 | 1.26× faster |
| Contour: column slice add | 1,000 × 2, float64 | 1,224.5 | 967.5 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 148,733.3 | 117,333.3 | 1.27× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,342,200.0 | 2,633,066.7 | 1.27× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 91,000.0 | 71,466.7 | 1.27× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 794,100.0 | 623,333.3 | 1.27× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,652.8 | 2,082.2 | 1.27× faster |
| Array method: transpose | 1,024 elements | 274.7 | 215.2 | 1.28× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 14,825.0 | 11,612.5 | 1.28× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 257.5 | 201.5 | 1.28× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,213,580.0 | 1,731,920.0 | 1.28× faster |
| Array method: transpose | 3 elements | 279.0 | 217.5 | 1.28× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 434,500.0 | 338,320.0 | 1.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,900.0 | 16,271.4 | 1.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 2,100.0 | 1.29× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 3,157.9 | 2,447.4 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 20,528.6 | 15,885.7 | 1.29× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 823,616.0 | 636,296.5 | 1.29× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 20,600.0 | 15,914.3 | 1.29× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,208.3 | 1,704.2 | 1.30× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 84,700.0 | 65,300.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 152,433.3 | 117,433.3 | 1.30× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 3,194.5 | 2,459.5 | 1.30× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 812,966.7 | 625,133.3 | 1.30× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,516.7 | 4,233.3 | 1.30× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 576,000.0 | 441,860.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 148,300.0 | 113,666.7 | 1.30× faster |
| power | 3 elements | 463.9 | 355.5 | 1.31× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 31,483.1 | 24,044.2 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 146,900.0 | 112,100.0 | 1.31× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 818,447.0 | 624,515.0 | 1.31× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,635.2 | 1,247.5 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 143.0 | 109.0 | 1.31× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 984,880.0 | 749,280.0 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 20,957.2 | 15,928.6 | 1.32× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 11,372.7 | 8,636.4 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 149,833.3 | 113,733.3 | 1.32× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 390,233.4 | 295,866.7 | 1.32× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 49,966.7 | 37,866.7 | 1.32× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 32,659.4 | 24,742.1 | 1.32× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 15,432.2 | 11,688.0 | 1.32× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 84,333.3 | 63,833.3 | 1.32× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 21,514.3 | 16,242.9 | 1.32× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 751.2 | 566.5 | 1.33× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 863,405.0 | 650,489.2 | 1.33× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,339.5 | 7,784.9 | 1.33× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,620.8 | 4,229.2 | 1.33× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,337.5 | 3,262.5 | 1.33× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 424,400.0 | 319,033.3 | 1.33× faster |
| pow | 3 elements | 477.3 | 358.8 | 1.33× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 405,400.0 | 304,200.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 181.2 | 135.8 | 1.34× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,654.2 | 4,233.3 | 1.34× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 409,240.0 | 306,080.0 | 1.34× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 11,927.3 | 8,918.2 | 1.34× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 96,766.7 | 72,266.7 | 1.34× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 85,500.0 | 63,833.3 | 1.34× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 11,718.2 | 8,745.4 | 1.34× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 149,866.6 | 111,766.7 | 1.34× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,225.0 | 1,658.3 | 1.34× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 389,833.4 | 290,500.0 | 1.34× faster |
| Contour: isfinite all | 4,096 elements | 2,083.3 | 1,550.0 | 1.34× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 688,960.0 | 512,160.0 | 1.35× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 85,666.7 | 63,600.0 | 1.35× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 74,866.7 | 55,500.0 | 1.35× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 51,966.7 | 38,500.0 | 1.35× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 5,787.5 | 4,287.5 | 1.35× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 51,300.0 | 37,966.7 | 1.35× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,414.3 | 1,785.7 | 1.35× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 50,733.3 | 37,433.3 | 1.36× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,263,433.3 | 2,406,800.0 | 1.36× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 88,600.0 | 65,333.4 | 1.36× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 385,466.7 | 284,100.0 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 20,628.6 | 15,200.0 | 1.36× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 49,933.3 | 36,766.7 | 1.36× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 826,629.3 | 608,426.3 | 1.36× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 51,433.3 | 37,833.3 | 1.36× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 680,380.0 | 500,420.0 | 1.36× faster |
| logical and: int64 / float scalar first | 10,000 elements | 15,839.5 | 11,645.3 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 152,433.3 | 112,066.7 | 1.36× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 119,829.7 | 88,093.7 | 1.36× faster |
| logical and: int64 / float scalar | 10,000 elements | 15,926.0 | 11,698.3 | 1.36× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,775.5 | 2,036.5 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,319.3 | 2,432.4 | 1.36× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 12,163.6 | 8,909.1 | 1.37× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 814,166.7 | 595,833.3 | 1.37× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 51,066.7 | 37,333.3 | 1.37× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 811,333.3 | 593,033.3 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,600.0 | 1,900.0 | 1.37× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 373,700.0 | 273,033.4 | 1.37× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,985.7 | 5,833.3 | 1.37× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 145,566.6 | 106,300.0 | 1.37× faster |
| arange: integer step | 10,000 elements | 3,793.5 | 2,767.2 | 1.37× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 779.5 | 568.5 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 149,733.3 | 109,166.6 | 1.37× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 15,986.3 | 11,649.5 | 1.37× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,066.7 | 48,133.4 | 1.37× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,412.5 | 3,212.5 | 1.37× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 5,783.3 | 4,208.3 | 1.37× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 6,100.0 | 4,433.3 | 1.38× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 120,393.0 | 87,455.3 | 1.38× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 15,767.5 | 11,450.5 | 1.38× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,323.3 | 3,865.0 | 1.38× faster |
| Array method: reshape | 3 elements | 210.9 | 153.1 | 1.38× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 6,266.7 | 4,533.3 | 1.38× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,504.5 | 3,981.3 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 149,233.3 | 107,766.7 | 1.38× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 150,533.3 | 108,700.0 | 1.38× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,603.2 | 22,796.8 | 1.39× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 98,533.3 | 71,033.3 | 1.39× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 399,900.0 | 288,100.0 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 21,042.9 | 15,157.2 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 21,014.3 | 15,128.6 | 1.39× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,490.9 | 2,509.1 | 1.39× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,882.9 | 18,603.3 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 8,057.1 | 5,785.7 | 1.39× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 8,057.1 | 5,785.7 | 1.39× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 430,833.3 | 309,033.4 | 1.39× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 148,600.0 | 106,533.4 | 1.39× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 82,766.6 | 59,333.3 | 1.39× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 59,100.0 | 42,366.7 | 1.39× faster |
| Arguments: ravel multi index modes | 512 elements | 4,060.0 | 2,910.0 | 1.40× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 20,600.0 | 14,757.1 | 1.40× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 395,566.7 | 283,333.4 | 1.40× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 50,766.7 | 36,300.0 | 1.40× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 51,766.7 | 37,000.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| in-place floor divide | 1,024 elements | 2,100.0 | 1,500.0 | 1.40× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,509.1 | 2,500.0 | 1.40× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 82,366.7 | 58,666.6 | 1.40× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 3,128.5 | 2,227.0 | 1.40× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 148,500.0 | 105,600.0 | 1.41× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 15,998.7 | 11,368.0 | 1.41× faster |
| stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 7,600.0 | 5,400.0 | 1.41× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 21,257.2 | 15,100.0 | 1.41× faster |
| Arguments: empty dtype | 8 × 3, int64 | 275.0 | 195.0 | 1.41× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 811,033.3 | 575,033.3 | 1.41× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 1,700.0 | 1.41× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 151,933.3 | 107,500.0 | 1.41× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 150,733.3 | 106,500.0 | 1.42× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 19,585.7 | 13,828.6 | 1.42× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,956.0 | 12,677.5 | 1.42× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 120.0 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 8,014.3 | 5,657.1 | 1.42× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 146,100.0 | 103,100.0 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 8,019.0 | 5,657.1 | 1.42× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,255.5 | 19,194.5 | 1.42× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 21,300.0 | 15,000.0 | 1.42× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,922.8 | 22,474.0 | 1.42× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 19,471.4 | 13,700.0 | 1.42× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 61,700.0 | 43,400.0 | 1.42× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,784.5 | 1,254.2 | 1.42× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 49,900.0 | 35,000.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 51,333.3 | 36,000.0 | 1.43× faster |
| float64 | scalar 1,024 | 134.5 | 94.2 | 1.43× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 149,600.0 | 104,766.7 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 135.0 | 94.5 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 50,766.7 | 35,533.3 | 1.43× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 19,557.1 | 13,685.7 | 1.43× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 50,066.7 | 35,000.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 51,566.7 | 36,033.3 | 1.43× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 50,100.0 | 35,000.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 6,271.4 | 4,381.0 | 1.43× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,743.5 | 2,608.5 | 1.44× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 60,533.3 | 42,166.7 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 151,500.0 | 105,433.4 | 1.44× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 83,266.7 | 57,833.3 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 6,047.6 | 4,200.0 | 1.44× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,500.0 | 10,063.6 | 1.44× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,539.5 | 5,227.5 | 1.44× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,707.5 | 8,810.5 | 1.44× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,645.0 | 8,767.0 | 1.44× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 8,176.2 | 5,666.7 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 20,842.8 | 14,428.6 | 1.44× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 66,800.0 | 46,233.3 | 1.44× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 83,133.3 | 57,533.3 | 1.44× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,218.2 | 9,827.3 | 1.45× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 50,166.7 | 34,666.7 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 149,266.7 | 103,033.3 | 1.45× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 66,166.7 | 45,666.7 | 1.45× faster |
| trunc | 1,024 elements | 792.8 | 546.0 | 1.45× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 391,200.0 | 269,300.0 | 1.45× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 6,433.3 | 4,428.6 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 50,900.0 | 35,033.3 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 149,700.0 | 102,900.0 | 1.45× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 148,700.0 | 102,166.7 | 1.46× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 61,800.0 | 42,433.3 | 1.46× faster |
| Arguments: ravel multi index modes | 8 elements | 1,081.0 | 742.0 | 1.46× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 557.5 | 382.3 | 1.46× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 149,233.3 | 102,266.7 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 52,533.3 | 35,966.7 | 1.46× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,000.0 | 13,685.7 | 1.46× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 817.0 | 559.0 | 1.46× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 19,528.6 | 13,357.1 | 1.46× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 19,557.1 | 13,371.4 | 1.46× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 65,966.7 | 45,100.0 | 1.46× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 150,766.7 | 103,033.3 | 1.46× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,871.4 | 5,376.2 | 1.46× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 409,733.3 | 279,700.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 50,800.0 | 34,666.7 | 1.47× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 50,100.0 | 34,133.3 | 1.47× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 51,133.3 | 34,833.3 | 1.47× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 64,466.7 | 43,900.0 | 1.47× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 9, float64 | 502,768.0 | 342,330.0 | 1.47× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 61,300.0 | 41,733.3 | 1.47× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 37,000.0 | 25,180.0 | 1.47× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 547.0 | 372.2 | 1.47× faster |
| sqrt | 1,024 elements | 1,116.0 | 759.0 | 1.47× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,700.0 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 8,090.5 | 5,500.0 | 1.47× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,400.0 | 2,308.3 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 153,233.3 | 104,033.3 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 21,285.7 | 14,442.9 | 1.47× faster |
| add | 3 elements | 416.2 | 282.0 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 50,733.3 | 34,366.7 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 20,757.1 | 14,057.2 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 20,700.0 | 14,014.3 | 1.48× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,414.3 | 5,019.0 | 1.48× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 83,333.3 | 56,400.0 | 1.48× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 408,566.6 | 276,233.3 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 6,261.9 | 4,223.8 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,800.0 | 14,028.6 | 1.48× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,571.4 | 5,104.8 | 1.48× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 64,066.7 | 43,166.7 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 51,366.6 | 34,600.0 | 1.48× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,552.4 | 5,085.7 | 1.49× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 65,366.7 | 44,000.0 | 1.49× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 51,366.7 | 34,533.3 | 1.49× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,531.3 | 1,701.5 | 1.49× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 14,854.5 | 9,981.8 | 1.49× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 85,933.3 | 57,733.3 | 1.49× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,754.5 | 8,559.0 | 1.49× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 14,590.9 | 9,781.8 | 1.49× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 62,600.0 | 41,966.7 | 1.49× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 591.5 | 396.3 | 1.49× faster |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 26,848.7 | 17,953.3 | 1.50× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 62,766.7 | 41,966.7 | 1.50× faster |
| Arguments: empty dtype | 512 × 3, int64 | 330.0 | 220.0 | 1.50× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 114,966.7 | 76,633.3 | 1.50× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 21,949.6 | 14,604.8 | 1.50× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 150,166.6 | 99,866.7 | 1.50× faster |
| ceil | 1,024 elements | 689.6 | 458.5 | 1.50× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 6,290.5 | 4,181.0 | 1.50× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 43,787.0 | 29,092.0 | 1.51× faster |
| floor | 1,024 elements | 701.2 | 465.4 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 8,285.7 | 5,495.2 | 1.51× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 73,500.0 | 48,700.0 | 1.51× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,283.3 | 2,175.0 | 1.51× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 43,982.5 | 29,128.5 | 1.51× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,528.6 | 4,985.7 | 1.51× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 30,888.8 | 20,451.3 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 6,404.8 | 4,238.1 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 21,228.6 | 14,042.9 | 1.51× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 28,168.5 | 18,628.4 | 1.51× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,571.4 | 5,004.8 | 1.51× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,552.4 | 4,990.5 | 1.51× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,082.0 | 7,980.5 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 8,142.9 | 5,376.2 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 21,257.1 | 14,028.6 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 21,700.0 | 14,314.3 | 1.52× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 20,842.8 | 13,742.8 | 1.52× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 116,033.4 | 76,300.0 | 1.52× faster |
| integer maximum | 1,024 elements, int64 | 785.3 | 516.1 | 1.52× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 392,780.0 | 257,720.0 | 1.52× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 8,438.1 | 5,519.0 | 1.53× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 119,766.6 | 78,333.3 | 1.53× faster |
| minimum | 1,024 elements | 782.7 | 510.2 | 1.53× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 8,009.5 | 5,219.0 | 1.53× faster |
| minimum | 512 × 1, float64 | 654.7 | 426.3 | 1.54× faster |
| Contour: same column | 40 × 2, float64 | 222.0 | 144.5 | 1.54× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 21,357.1 | 13,900.0 | 1.54× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 12,214.0 | 7,946.0 | 1.54× faster |
| arange: integer step float dtype | 576 elements | 834.5 | 542.8 | 1.54× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 79,366.7 | 51,533.3 | 1.54× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,066.0 | 3,938.4 | 1.54× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,262.5 | 9,250.0 | 1.54× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 484.3 | 314.0 | 1.54× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 51,833.3 | 33,600.0 | 1.54× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 27,694.6 | 17,937.2 | 1.54× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 53,766.6 | 34,800.0 | 1.55× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 477.5 | 308.3 | 1.55× faster |
| multiply | 3 elements | 404.7 | 261.2 | 1.55× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,481.8 | 4,181.8 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 21,214.3 | 13,685.7 | 1.55× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,670.0 | 10,098.8 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 8,090.5 | 5,204.8 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 21,785.7 | 14,000.0 | 1.56× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 51,733.3 | 33,233.3 | 1.56× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 79,266.6 | 50,766.7 | 1.56× faster |
| subtract | 3 elements | 411.1 | 263.2 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 8,085.7 | 5,171.4 | 1.56× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 12,318.5 | 7,870.0 | 1.57× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 15,643.2 | 9,981.5 | 1.57× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 8,290.5 | 5,285.7 | 1.57× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 9,139.5 | 5,825.5 | 1.57× faster |
| iterable | 3 elements | 131.5 | 83.8 | 1.57× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,099.5 | 11,523.5 | 1.57× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 617.8 | 393.0 | 1.57× faster |
| iterable | 1,024 elements | 131.0 | 83.3 | 1.57× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,279.0 | 812.8 | 1.57× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 18,178.0 | 11,549.0 | 1.57× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,818.8 | 2,426.0 | 1.57× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 47,699.5 | 30,270.0 | 1.58× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 6,581.0 | 4,176.2 | 1.58× faster |
| bitwise or: rank 1, same shape, in-place | 300,000, int64 | 169,252.0 | 107,390.0 | 1.58× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 6,095.0 | 3,855.0 | 1.58× faster |
| sqrt out **Below 2.0×** | 512 elements | 870.0 | 550.0 | 1.58× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 554.2 | 350.3 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 78,033.3 | 49,300.0 | 1.58× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 122,100.0 | 76,733.3 | 1.59× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 118,733.3 | 74,600.0 | 1.59× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 15,837.5 | 9,950.0 | 1.59× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 8,142.9 | 5,109.5 | 1.59× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 119,366.6 | 74,833.3 | 1.60× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 9,504.0 | 5,956.0 | 1.60× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 16,125.0 | 10,087.5 | 1.60× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 8,214.3 | 5,133.3 | 1.60× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 6,728.6 | 4,204.8 | 1.60× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,771.4 | 4,852.4 | 1.60× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 777,260.0 | 484,800.0 | 1.60× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 15,925.0 | 9,925.0 | 1.60× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 16,087.5 | 10,025.0 | 1.60× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 38,720.0 | 24,100.0 | 1.61× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 18,300.0 | 11,387.5 | 1.61× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 487.5 | 303.2 | 1.61× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 78,666.7 | 48,933.3 | 1.61× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,563.6 | 9,672.7 | 1.61× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 77,800.0 | 48,333.3 | 1.61× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 494.7 | 307.0 | 1.61× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 9,248.0 | 5,735.0 | 1.61× faster |
| maximum | 1,024 elements | 795.7 | 493.4 | 1.61× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,336.4 | 9,509.1 | 1.61× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 28,475.0 | 17,637.5 | 1.61× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 7,693.5 | 4,764.5 | 1.61× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 500.0 | 309.5 | 1.62× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,220.5 | 14,978.0 | 1.62× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 57,666.7 | 35,633.3 | 1.62× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 23,992.0 | 14,798.0 | 1.62× faster |
| fmax | 1,024 elements | 930.0 | 573.0 | 1.62× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 16,087.5 | 9,900.0 | 1.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 858,820.0 | 528,400.0 | 1.63× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,948.5 | 1,198.7 | 1.63× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 16,012.5 | 9,850.0 | 1.63× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 11,600.0 | 7,127.3 | 1.63× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 778,820.0 | 478,260.0 | 1.63× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 7,862.0 | 4,827.0 | 1.63× faster |
| fmin.different | 1,024 elements | 875.8 | 537.0 | 1.63× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,300.0 | 5,087.5 | 1.63× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 18,954.5 | 11,618.2 | 1.63× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 466,140.5 | 285,611.0 | 1.63× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,525.0 | 10,737.5 | 1.63× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 4,112.3 | 2,519.3 | 1.63× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 18,487.5 | 11,325.0 | 1.63× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 9,350.0 | 5,725.0 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 8,371.4 | 5,123.8 | 1.63× faster |
| bitwise and: rank 2, same shape, in-place | 100,000 × 3, int64 | 146,256.0 | 89,500.0 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 8,366.7 | 5,119.0 | 1.63× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 11,518.2 | 7,045.5 | 1.63× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 11,727.3 | 7,163.6 | 1.64× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,370.8 | 2,058.7 | 1.64× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 771,000.0 | 469,960.0 | 1.64× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,225.0 | 5,012.5 | 1.64× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 11,536.4 | 7,027.3 | 1.64× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 550.0 | 335.0 | 1.64× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 27,525.0 | 16,762.5 | 1.64× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 28,412.5 | 17,300.0 | 1.64× faster |
| fmin | 1,024 elements | 977.5 | 594.7 | 1.64× faster |
| Array method: ravel | 1,024 elements | 145.2 | 88.4 | 1.64× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 577.7 | 351.5 | 1.64× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 11,536.4 | 7,018.2 | 1.64× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 2,255.0 | 1,370.0 | 1.65× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 11,654.5 | 7,072.7 | 1.65× faster |
| bitwise or: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 142,758.0 | 86,622.0 | 1.65× faster |
| Array method: ravel | 3 elements | 144.9 | 87.9 | 1.65× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 79,166.6 | 48,000.0 | 1.65× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 525.5 | 318.5 | 1.65× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,063.6 | 6,700.0 | 1.65× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 449.2 | 272.0 | 1.65× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,181.0 | 2,531.0 | 1.65× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 11,238.1 | 6,800.0 | 1.65× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 27,712.5 | 16,762.5 | 1.65× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 17,000.0 | 10,275.0 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 8,314.3 | 5,009.5 | 1.66× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 11,285.7 | 6,795.2 | 1.66× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,380.9 | 1,433.3 | 1.66× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 27,950.0 | 16,825.0 | 1.66× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,463.6 | 6,900.0 | 1.66× faster |
| bitwise xor: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 149,234.0 | 89,794.0 | 1.66× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 16,850.0 | 10,137.5 | 1.66× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 16,018.2 | 9,636.4 | 1.66× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,590.9 | 11,781.8 | 1.66× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,950.9 | 2,373.7 | 1.66× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,454.5 | 8,681.8 | 1.66× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 209,891.2 | 126,028.5 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 9,620.5 | 5,768.0 | 1.67× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 18,025.0 | 10,800.0 | 1.67× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 79,300.0 | 47,366.7 | 1.67× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,352.4 | 1,404.8 | 1.67× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,990.9 | 7,754.5 | 1.68× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 78,033.3 | 46,533.3 | 1.68× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 77,133.3 | 45,966.7 | 1.68× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 11,828.6 | 7,042.9 | 1.68× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,093.0 | 3,626.5 | 1.68× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 511.0 | 304.0 | 1.68× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 449,726.3 | 267,398.0 | 1.68× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,712.3 | 2,798.5 | 1.68× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 9,262.5 | 5,500.0 | 1.68× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 11,709.5 | 6,947.6 | 1.69× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,518.2 | 9,200.0 | 1.69× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 502.8 | 298.0 | 1.69× faster |
| arange: bool | 1 elements | 280.5 | 166.0 | 1.69× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,718.5 | 2,792.3 | 1.69× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 29,384.2 | 17,389.0 | 1.69× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 781,880.0 | 462,640.0 | 1.69× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,900.0 | 41,333.3 | 1.69× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,290.9 | 8,427.3 | 1.70× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 31,218.8 | 18,388.2 | 1.70× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 10,271.0 | 6,047.0 | 1.70× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 522.7 | 307.8 | 1.70× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 8,528.6 | 5,019.1 | 1.70× faster |
| integer true divide | 1,024 elements, int64 | 2,733.6 | 1,608.0 | 1.70× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 11,909.1 | 7,000.0 | 1.70× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 534.5 | 314.0 | 1.70× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 471.8 | 277.0 | 1.70× faster |
| bitwise or: rank 2, same shape, in-place | 100,000 × 3, int64 | 150,154.0 | 88,120.0 | 1.70× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 9,287.5 | 5,450.0 | 1.70× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 79,800.0 | 46,766.7 | 1.71× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 26,423.0 | 15,446.5 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 8,428.6 | 4,923.8 | 1.71× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,972.7 | 8,745.4 | 1.71× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 584.5 | 341.3 | 1.71× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 360.0 | 210.0 | 1.71× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 166,100.0 | 96,833.3 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 8,414.3 | 4,904.8 | 1.72× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 11,981.8 | 6,981.8 | 1.72× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 19,909.1 | 11,600.0 | 1.72× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 79,466.7 | 46,266.7 | 1.72× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 491.5 | 286.0 | 1.72× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 71,800.0 | 41,766.6 | 1.72× faster |
| linalg.norm | 1,024 elements | 1,430.4 | 831.0 | 1.72× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,237,920.0 | 718,960.0 | 1.72× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 12,926.0 | 7,504.5 | 1.72× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 15,090.9 | 8,754.5 | 1.72× faster |
| bitwise and: rank 1, same shape, in-place | 300,000, int64 | 164,368.0 | 95,324.0 | 1.72× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 19,581.8 | 11,354.5 | 1.72× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 531.5 | 308.0 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,379.7 | 1,956.6 | 1.73× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 12,714.5 | 7,360.0 | 1.73× faster |
| arange: bool | 2 elements | 288.5 | 167.0 | 1.73× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,711.8 | 2,147.8 | 1.73× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,128.6 | 12,219.5 | 1.73× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 13,249.0 | 7,662.0 | 1.73× faster |
| bitwise xor: rank 2, same shape, in-place | 100,000 × 3, int64 | 149,908.0 | 86,692.0 | 1.73× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 363.5 | 210.0 | 1.73× faster |
| nvarray | 3 elements | 183.8 | 106.0 | 1.73× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,546.2 | 2,621.5 | 1.73× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 69,366.7 | 39,966.7 | 1.74× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 77,900.0 | 44,866.7 | 1.74× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 15,312.5 | 8,812.5 | 1.74× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 20,840.2 | 11,990.6 | 1.74× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 4,946.2 | 2,844.6 | 1.74× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 530.7 | 305.0 | 1.74× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 167,533.3 | 96,233.3 | 1.74× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 10,771.4 | 6,181.0 | 1.74× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 11,014.3 | 6,319.1 | 1.74× faster |
| Array method: max | 1,024 elements | 851.4 | 488.4 | 1.74× faster |
| Arguments: full array fill | 8 × 3, float64 | 765.3 | 438.5 | 1.75× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 80,400.0 | 46,066.7 | 1.75× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 20,227.3 | 11,581.8 | 1.75× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 156,833.4 | 89,800.0 | 1.75× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 20,981.8 | 12,009.1 | 1.75× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 7,418.2 | 4,245.5 | 1.75× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 491.0 | 280.7 | 1.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 27,050.0 | 15,462.5 | 1.75× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 76,633.3 | 43,800.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 800.0 | 1.75× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 13,200.0 | 7,527.3 | 1.75× faster |
| bitwise and: rank 3, same shape, in-place | 1,000 × 100 × 3, int64 | 150,808.0 | 85,990.0 | 1.75× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 73,966.6 | 42,166.6 | 1.75× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,050.5 | 598.5 | 1.76× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 76,866.7 | 43,766.7 | 1.76× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 78,400.0 | 44,600.0 | 1.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 27,075.0 | 15,400.0 | 1.76× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 11,657.1 | 6,628.6 | 1.76× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,749.3 | 6,678.3 | 1.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,593.8 | 2,610.8 | 1.76× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,668.8 | 947.9 | 1.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 26,612.5 | 15,112.5 | 1.76× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 171,660.0 | 97,460.0 | 1.76× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 8, float64 | 460,660.0 | 261,488.0 | 1.76× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 542.8 | 308.0 | 1.76× faster |
| absolute | 1,024 elements | 703.6 | 398.6 | 1.77× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 582.2 | 329.8 | 1.77× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 7, float64 | 441,964.0 | 250,152.0 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 77,333.3 | 43,766.7 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 11,547.6 | 6,533.3 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 77,833.3 | 44,033.3 | 1.77× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 483.0 | 273.3 | 1.77× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,233.3 | 1,262.5 | 1.77× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 11,692.2 | 6,608.8 | 1.77× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,300.0 | 1.77× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 11,257.1 | 6,361.9 | 1.77× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 144,333.3 | 81,533.3 | 1.77× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 13,818.2 | 7,800.0 | 1.77× faster |
| empty | 3 elements | 183.1 | 103.4 | 1.77× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 15,925.0 | 8,987.5 | 1.77× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 540.5 | 305.0 | 1.77× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 474.5 | 267.8 | 1.77× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 166,200.0 | 93,766.7 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 77,400.0 | 43,666.6 | 1.77× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 524.7 | 295.7 | 1.77× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,450.8 | 2,506.2 | 1.78× faster |
| divide | 1,024 elements | 981.3 | 552.5 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 27,975.0 | 15,737.5 | 1.78× faster |
| integer divide | 1,024 elements, int64 | 2,552.6 | 1,435.5 | 1.78× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 13,681.8 | 7,690.9 | 1.78× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 11,590.5 | 6,514.3 | 1.78× faster |
| Column-major output: square | 15 × 9, float64, transposed | 653.5 | 367.3 | 1.78× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 12,804.0 | 7,189.0 | 1.78× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,759.5 | 7,723.0 | 1.78× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 9,425.0 | 5,287.5 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 27,500.0 | 15,425.0 | 1.78× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,266.7 | 1,270.8 | 1.78× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 11,628.6 | 6,519.0 | 1.78× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 27,537.5 | 15,437.5 | 1.78× faster |
| true divide | 1,024 elements | 980.5 | 549.6 | 1.78× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 142,133.3 | 79,666.7 | 1.78× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 20,164.2 | 11,275.7 | 1.79× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,163.6 | 6,800.0 | 1.79× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 150,900.0 | 84,233.3 | 1.79× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 13,225.0 | 7,375.0 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,698.5 | 2,618.5 | 1.79× faster |
| zeros | 3 elements | 181.3 | 101.0 | 1.79× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 27,975.0 | 15,562.5 | 1.80× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,454.5 | 6,927.3 | 1.80× faster |
| 3D vector addition | pre-existing rows | 438.8 | 243.7 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 27,312.5 | 15,150.0 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 28,262.5 | 15,675.0 | 1.80× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 11,814.3 | 6,552.4 | 1.80× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 28,775.0 | 15,950.0 | 1.80× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,538.2 | 852.5 | 1.80× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 432,319.7 | 239,339.8 | 1.81× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 560.0 | 310.0 | 1.81× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 10,990.5 | 6,080.9 | 1.81× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 1,063.0 | 588.0 | 1.81× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 4,100.3 | 2,268.0 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 28,625.0 | 15,812.5 | 1.81× faster |
| Array method: min | 1,024 elements | 850.3 | 469.6 | 1.81× faster |
| arange: integer step | 576 elements | 717.0 | 395.8 | 1.81× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,696.9 | 2,592.3 | 1.81× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 134,733.4 | 74,200.0 | 1.82× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 11,800.0 | 6,495.2 | 1.82× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,742.9 | 6,461.9 | 1.82× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 401,946.0 | 221,084.3 | 1.82× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,121.5 | 2,816.9 | 1.82× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 514.3 | 282.8 | 1.82× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,565.0 | 7,457.0 | 1.82× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 386,571.2 | 212,492.5 | 1.82× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 28,978.0 | 15,916.0 | 1.82× faster |
| integer absolute | 1,024 elements, int64 | 1,032.2 | 565.5 | 1.83× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 28,162.5 | 15,425.0 | 1.83× faster |
| abs | 1,024 elements | 691.6 | 378.7 | 1.83× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 13,018.2 | 7,127.3 | 1.83× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 11,890.5 | 6,509.5 | 1.83× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,366.4 | 1,842.6 | 1.83× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,205.3 | 2,300.0 | 1.83× faster |
| isfinite | 1,024 elements | 776.5 | 424.5 | 1.83× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 26,500.0 | 14,472.7 | 1.83× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,813.8 | 2,627.7 | 1.83× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 38,037.0 | 20,750.0 | 1.83× faster |
| 2D vector addition | pre-existing rows | 439.7 | 239.6 | 1.83× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 26,572.7 | 14,481.8 | 1.83× faster |
| logical and | 1,024 elements | 1,514.3 | 825.2 | 1.83× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,572.5 | 1,945.7 | 1.84× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 152,100.0 | 82,766.6 | 1.84× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 387,166.0 | 210,658.7 | 1.84× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 573,040.0 | 311,700.0 | 1.84× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 13,190.9 | 7,172.7 | 1.84× faster |
| integer abs | 1,024 elements, int64 | 1,040.6 | 565.8 | 1.84× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 10,716.5 | 5,821.0 | 1.84× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 11,461.9 | 6,223.8 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 480.3 | 260.7 | 1.84× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 10,732.0 | 5,826.5 | 1.84× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,620,080.0 | 1,964,880.0 | 1.84× faster |
| interp.periodic | 1,024 elements | 51,920.0 | 28,160.3 | 1.84× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,302.0 | 4,497.0 | 1.85× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,027.8 | 556.1 | 1.85× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 443.7 | 240.0 | 1.85× faster |
| Contour: add tuple in-place | 36 × 2, float64 | 1,497.0 | 809.5 | 1.85× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 11,747.6 | 6,352.4 | 1.85× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 13,550.0 | 7,325.0 | 1.85× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,471.2 | 6,740.8 | 1.85× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,352.6 | 2,350.9 | 1.85× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 533.2 | 288.0 | 1.85× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 516.7 | 279.0 | 1.85× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,643.1 | 2,503.1 | 1.85× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 10,742.9 | 5,790.5 | 1.86× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 27,190.9 | 14,654.5 | 1.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 29,762.5 | 16,037.5 | 1.86× faster |
| Output reuse: divide: rank 2, same shape, separate **Below 2.0×** | 100,000 × 3, float64 | 138,386.0 | 74,538.0 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,620.2 | 1,410.9 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,099.7 | 8,129.4 | 1.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,541.5 | 2,443.1 | 1.86× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,813,440.0 | 974,560.0 | 1.86× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 740.5 | 397.5 | 1.86× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,230.0 | 660.0 | 1.86× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 11,809.5 | 6,333.3 | 1.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,547.7 | 2,438.5 | 1.86× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 295,260.0 | 158,280.0 | 1.87× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,845.8 | 5,277.9 | 1.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 27,075.0 | 14,500.0 | 1.87× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 77,366.7 | 41,433.3 | 1.87× faster |
| zeros | 1,024 elements | 318.6 | 170.4 | 1.87× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,061.7 | 567.7 | 1.87× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 78,100.0 | 41,733.3 | 1.87× faster |
| Output reuse: subtract **Below 2.0×** | 15 × 9, float64, column-major input and output | 542.3 | 289.7 | 1.87× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 76,500.0 | 40,833.3 | 1.87× faster |
| Contour: flatnonzero sparse | 16,384 elements | 3,216.7 | 1,716.7 | 1.87× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 15,215.0 | 8,118.3 | 1.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 27,787.5 | 14,825.0 | 1.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 26,487.5 | 14,125.0 | 1.88× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,585.8 | 844.5 | 1.88× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 23,099.9 | 12,300.0 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 12,147.6 | 6,466.7 | 1.88× faster |
| sin out **Below 2.0×** | 8 elements | 470.0 | 250.0 | 1.88× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 645.0 | 343.0 | 1.88× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,670.8 | 3,545.8 | 1.88× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,379.3 | 1,794.9 | 1.88× faster |
| 3D vector component-wise multiplication | pre-existing rows | 440.8 | 234.1 | 1.88× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,367.7 | 2,318.0 | 1.88× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,654.2 | 3,000.0 | 1.88× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 14,137.5 | 7,500.0 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 77,933.3 | 41,333.3 | 1.89× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 8,977.5 | 4,756.7 | 1.89× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 414,525.0 | 219,536.7 | 1.89× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 4,790.8 | 2,536.9 | 1.89× faster |
| subtract | 1,024 elements | 745.1 | 394.2 | 1.89× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,806.2 | 2,541.5 | 1.89× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 13,475.0 | 7,124.5 | 1.89× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 393,620.0 | 207,900.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 298,240.0 | 157,240.0 | 1.90× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 509.7 | 268.8 | 1.90× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 5,700.0 | 3,004.2 | 1.90× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 78,333.3 | 41,266.7 | 1.90× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,119.0 | 5,857.1 | 1.90× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,704.2 | 3,004.2 | 1.90× faster |
| 3D vector subtraction | pre-existing rows | 446.0 | 234.9 | 1.90× faster |
| Arguments: allclose atol | 512 × 3, float64 | 21,615.0 | 11,380.0 | 1.90× faster |
| Output reuse: logical not **Below 2.0×** | 15 × 9, float64, column-major input and output | 549.2 | 289.0 | 1.90× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 77,866.6 | 40,966.7 | 1.90× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 519,689.5 | 273,358.0 | 1.90× faster |
| integer mod | 1,024 elements, int64 | 7,778.2 | 4,088.8 | 1.90× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 136,400.0 | 71,700.0 | 1.90× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,080.0 | 3,190.9 | 1.91× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 78,133.3 | 41,000.0 | 1.91× faster |
| integer remainder | 1,024 elements, int64 | 7,825.0 | 4,104.3 | 1.91× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 13,350.0 | 7,000.0 | 1.91× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 514,740.0 | 269,660.0 | 1.91× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 4,261.4 | 2,231.6 | 1.91× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 388,271.3 | 203,267.5 | 1.91× faster |
| normalize | 1,024 elements | 3,024.1 | 1,582.5 | 1.91× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 181,064.3 | 94,543.5 | 1.92× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 4,833.8 | 2,523.1 | 1.92× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 1,709,780.0 | 892,000.0 | 1.92× faster |
| nvarray | 1,024 elements | 320.3 | 167.0 | 1.92× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 910.0 | 474.2 | 1.92× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,637.5 | 2,937.5 | 1.92× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 77,233.3 | 40,233.3 | 1.92× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 7,436.4 | 3,872.7 | 1.92× faster |
| arcsinh | 3 elements | 476.3 | 248.0 | 1.92× faster |
| 2D vector subtraction | pre-existing rows | 442.9 | 230.6 | 1.92× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 13,442.0 | 6,999.0 | 1.92× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,395.0 | 1,246.7 | 1.92× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 309,960.0 | 161,300.0 | 1.92× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 28,300.0 | 14,725.0 | 1.92× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 390,131.2 | 202,949.0 | 1.92× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,523.1 | 792.3 | 1.92× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 98,931.0 | 51,458.8 | 1.92× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 523.5 | 272.3 | 1.92× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 43,313.8 | 22,520.0 | 1.92× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 524.7 | 272.8 | 1.92× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 78,433.3 | 40,766.7 | 1.92× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 | 4,019.3 | 2,087.7 | 1.93× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,666.7 | 3,462.5 | 1.93× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 | 4,049.1 | 2,101.8 | 1.93× faster |
| arange: descending float | 576 elements | 943.7 | 489.2 | 1.93× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 27,512.5 | 14,262.5 | 1.93× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 28,962.5 | 15,012.5 | 1.93× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 12,085.7 | 6,261.9 | 1.93× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 36,062.5 | 18,662.5 | 1.93× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 35,000.0 | 18,087.5 | 1.94× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 27,636.4 | 14,281.8 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 551.2 | 284.7 | 1.94× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,417.5 | 2,280.7 | 1.94× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 11,576.2 | 5,976.2 | 1.94× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 494.5 | 255.2 | 1.94× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 4,976.9 | 2,567.7 | 1.94× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,753.8 | 1,420.0 | 1.94× faster |
| Array method: astype | 1,024 elements | 1,046.3 | 539.2 | 1.94× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 1,756,880.0 | 904,280.0 | 1.94× faster |
| size | 3 elements | 251.8 | 129.5 | 1.94× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 28,650.0 | 14,737.5 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 15 × 9, float64, column-major input and output | 562.7 | 289.2 | 1.95× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 84,722.5 | 43,538.0 | 1.95× faster |
| size | 1,024 elements | 252.0 | 129.5 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 529.0 | 271.7 | 1.95× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 420,768.7 | 216,128.8 | 1.95× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,652.4 | 5,981.0 | 1.95× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 545.8 | 280.0 | 1.95× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 292,220.0 | 149,900.0 | 1.95× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 574.2 | 294.5 | 1.95× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,898.2 | 8,149.7 | 1.95× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 4,943.1 | 2,533.8 | 1.95× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 138,866.7 | 71,166.7 | 1.95× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 416,724.7 | 213,550.3 | 1.95× faster |
| empty | 1,024 elements | 230.7 | 118.2 | 1.95× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,480.1 | 1,783.2 | 1.95× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 138,366.7 | 70,800.0 | 1.95× faster |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, int64/int64, reversed inputs, strided output | 3,482.8 | 1,780.5 | 1.96× faster |
| arange: fractional step | 576 elements | 958.0 | 489.5 | 1.96× faster |
| Contour: add row in-place | 31 × 3, float64 | 1,134.0 | 579.0 | 1.96× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 7,336.4 | 3,745.5 | 1.96× faster |
| Output reuse: logical xor **Below 2.0×** | 99 × 331, float64, column-major input and output | 42,145.1 | 21,511.8 | 1.96× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,450.0 | 740.0 | 1.96× faster |
| isscalar | 3 elements | 708.0 | 361.2 | 1.96× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 11,714.3 | 5,971.4 | 1.96× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 27,962.5 | 14,250.0 | 1.96× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 4,993.8 | 2,544.6 | 1.96× faster |
| Contour: add tuple in-place | 40 × 2, float64 | 1,610.0 | 820.0 | 1.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 5,666.7 | 2,885.7 | 1.96× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 387,197.0 | 196,920.8 | 1.97× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 36,075.0 | 18,337.5 | 1.97× faster |
| Output reuse: divide: rank 1, same shape, separate **Below 2.0×** | 300,000, float64 | 158,884.0 | 80,752.0 | 1.97× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,842.9 | 6,019.0 | 1.97× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 42,533.9 | 21,617.4 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 449.4 | 228.4 | 1.97× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 12,875.0 | 6,537.5 | 1.97× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 18,908.7 | 9,601.0 | 1.97× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 43,758.6 | 22,215.5 | 1.97× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,700.0 | 3,400.0 | 1.97× faster |
| Contour: add row in-place | 36 × 2, float64 | 1,144.0 | 580.5 | 1.97× faster |
| floor divide | 3 elements | 465.7 | 236.3 | 1.97× faster |
| Contour: bound column add | 1,000 × 2, float64 | 885.0 | 449.0 | 1.97× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,778.5 | 1,409.2 | 1.97× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 30,441.0 | 15,435.0 | 1.97× faster |
| Contour: add row in-place | 32 × 3, float64 | 1,138.5 | 577.0 | 1.97× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 28,662.5 | 14,525.0 | 1.97× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 5,038.0 | 2,552.0 | 1.97× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 26,377.0 | 13,347.0 | 1.98× faster |
| arctan | 3 elements | 417.2 | 211.0 | 1.98× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 4,816.9 | 2,435.4 | 1.98× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 5,614.3 | 2,838.1 | 1.98× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 12,837.5 | 6,487.5 | 1.98× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,031.0 | 4,057.9 | 1.98× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 4,810.8 | 2,430.8 | 1.98× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,980.0 | 2,007.7 | 1.98× faster |
| Output reuse: isfinite **Below 2.0×** | 512 × 3, float64 | 639.5 | 322.5 | 1.98× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 640.2 | 322.7 | 1.98× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 16,131.8 | 8,124.7 | 1.99× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,520.0 | 765.0 | 1.99× faster |
| Contour: isfinite all | 2,048 elements | 1,730.9 | 871.1 | 1.99× faster |
| Output reuse: absolute **Below 2.0×** | 4 × 512 × 8, reversed int64 input and stepped output | 22,335.2 | 11,225.2 | 1.99× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 11,600.0 | 5,828.6 | 1.99× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 | 36,300.0 | 18,237.5 | 1.99× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 640.5 | 321.3 | 1.99× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 10,093.5 | 5,057.5 | 2.00× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,211.5 | 3,612.3 | 2.00× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,478.9 | 740.6 | 2.00× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 20,175.0 | 10,100.0 | 2.00× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,428.0 | 1,215.5 | 2.00× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 35,500.0 | 17,766.7 | 2.00× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 4,861.5 | 2,432.3 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 700.0 | 2.00× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 1,100.0 | 2.00× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 30,526.5 | 15,253.5 | 2.00× faster |
| expm1 | 3 elements | 447.2 | 223.2 | 2.00× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 37,000.0 | 18,462.5 | 2.00× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 13,342.6 | 6,653.5 | 2.01× faster |
| frombuffer.writable | 3 elements | 262.2 | 130.8 | 2.01× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 21,710.5 | 10,824.0 | 2.01× faster |
| power | 1,024 elements | 17,134.5 | 8,541.3 | 2.01× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 4,461.4 | 2,221.1 | 2.01× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,716.7 | 854.2 | 2.01× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 24,935.0 | 12,405.5 | 2.01× faster |
| logical and: rank 2, same shape, allocate | 2,048 × 3, bool | 788.0 | 392.0 | 2.01× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 460,967.0 | 229,233.0 | 2.01× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 7,095.8 | 3,525.0 | 2.01× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 11,716.0 | 5,819.0 | 2.01× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 39,333.3 | 19,533.3 | 2.01× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,430.0 | 710.0 | 2.01× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,705.7 | 3,323.7 | 2.02× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,230.0 | 1,600.0 | 2.02× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,431.6 | 1,698.0 | 2.02× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 3,154.5 | 1,560.0 | 2.02× faster |
| Arguments: empty like shape | 8 × 3, float64 | 405.5 | 200.5 | 2.02× faster |
| remainder | 1,024 elements | 14,294.0 | 7,064.8 | 2.02× faster |
| Contour: add tuple in-place | 47 × 2, float64 | 1,688.5 | 834.5 | 2.02× faster |
| Contour: add tuple in-place | 48 × 2, float64 | 1,665.5 | 823.0 | 2.02× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 14,220.5 | 7,026.5 | 2.02× faster |
| bitwise xor: rank 1, same shape, in-place | 300,000, int64 | 198,684.0 | 98,134.0 | 2.02× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 37,800.0 | 18,662.5 | 2.03× faster |
| Contour: add tuple in-place | 32 × 3, float64 | 1,645.0 | 812.0 | 2.03× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,504.7 | 11,094.8 | 2.03× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,474.0 | 1,712.2 | 2.03× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 23,045.5 | 11,354.5 | 2.03× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 22,027.3 | 10,845.5 | 2.03× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 7,304.2 | 3,595.8 | 2.03× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,495.2 | 1,719.0 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,483.2 | 729.3 | 2.03× faster |
| Contour: add row in-place | 40 × 2, float64 | 1,162.5 | 571.5 | 2.03× faster |
| pow | 1,024 elements | 17,087.5 | 8,398.7 | 2.03× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 23,400.1 | 11,500.1 | 2.03× faster |
| log1p | 3 elements | 435.0 | 213.7 | 2.04× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,609.1 | 11,109.1 | 2.04× faster |
| mod | 1,024 elements | 14,948.0 | 7,343.4 | 2.04× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 568.0 | 278.5 | 2.04× faster |
| exp | 3 elements | 442.2 | 216.7 | 2.04× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 5,766.7 | 2,825.0 | 2.04× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,400.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,400.0 | 2.04× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 5,904.2 | 2,891.7 | 2.04× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 362.0 | 177.2 | 2.04× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,235.1 | 2,071.9 | 2.04× faster |
| arcsin | 3 elements | 459.3 | 224.5 | 2.05× faster |
| Array method: readonly_view | 3 elements | 277.8 | 135.7 | 2.05× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,972.7 | 10,736.4 | 2.05× faster |
| frombuffer.writable | 1,024 elements | 268.8 | 131.3 | 2.05× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 13,163.5 | 6,416.5 | 2.05× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,663.6 | 6,172.7 | 2.05× faster |
| Contour: add tuple in-place | 31 × 3, float64 | 1,665.0 | 811.0 | 2.05× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,990.9 | 6,327.3 | 2.05× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 548.7 | 267.2 | 2.05× faster |
| integer minimum | 1,024 elements, int64 | 773.9 | 376.4 | 2.06× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 5,808.3 | 2,825.0 | 2.06× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,286.2 | 2,570.8 | 2.06× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,354.5 | 10,863.6 | 2.06× faster |
| isscalar | 1,024 elements | 684.3 | 332.5 | 2.06× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 539.8 | 262.0 | 2.06× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 377,015.7 | 183,006.0 | 2.06× faster |
| Contour: add row in-place | 47 × 2, float64 | 1,192.0 | 578.5 | 2.06× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 569.2 | 276.3 | 2.06× faster |
| Output reuse: negative | 512 × 3, float64 | 1,246.5 | 604.7 | 2.06× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 539.0 | 261.5 | 2.06× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,414.0 | 1,656.2 | 2.06× faster |
| signbit | 1,024 elements | 737.0 | 357.5 | 2.06× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 70,153.5 | 34,010.0 | 2.06× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,249.2 | 2,543.1 | 2.06× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,818.2 | 11,054.5 | 2.06× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,463.6 | 6,036.4 | 2.06× faster |
| log | 3 elements | 438.0 | 212.0 | 2.07× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 102,933.3 | 49,800.0 | 2.07× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 511.3 | 247.2 | 2.07× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 13,018.2 | 6,290.9 | 2.07× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 70,007.5 | 33,828.5 | 2.07× faster |
| log10 | 3 elements | 450.0 | 217.3 | 2.07× faster |
| sinh | 3 elements | 462.5 | 223.2 | 2.07× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,347.0 | 3,545.0 | 2.07× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 545.7 | 263.2 | 2.07× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,289.5 | 2,068.4 | 2.07× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 22,127.3 | 10,663.6 | 2.08× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 549.5 | 264.7 | 2.08× faster |
| log2 | 3 elements | 448.5 | 216.0 | 2.08× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,548.2 | 1,707.5 | 2.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,459.8 | 1,662.5 | 2.08× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 5,983.3 | 2,875.0 | 2.08× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 253,340.0 | 121,700.0 | 2.08× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 7,327.3 | 3,518.2 | 2.08× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,370.8 | 2,097.5 | 2.08× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 548.8 | 263.2 | 2.08× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 6, float64 | 425,496.0 | 204,096.0 | 2.08× faster |
| Contour: readonly view | 100 × 2, float64 | 281.5 | 135.0 | 2.09× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,920,380.0 | 920,860.0 | 2.09× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 22,015.0 | 10,545.0 | 2.09× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 198,827.5 | 95,225.5 | 2.09× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 3,883,720.0 | 1,858,160.0 | 2.09× faster |
| Arguments: empty like shape | 512 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,543.0 | 1,693.8 | 2.09× faster |
| Contour: readonly view | 36 × 2, float64 | 282.5 | 135.0 | 2.09× faster |
| Column-major output: less | 15 × 9, float64, transposed | 505.5 | 241.5 | 2.09× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 547.0 | 261.2 | 2.09× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,867.4 | 1,846.2 | 2.09× faster |
| Contour: readonly view | 12 × 2, float64 | 281.0 | 134.0 | 2.10× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 2,973.8 | 1,416.9 | 2.10× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 594.5 | 283.3 | 2.10× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 41,896.5 | 19,956.0 | 2.10× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,319.3 | 2,054.4 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 2,900.0 | 2.10× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 22,527.3 | 10,709.1 | 2.10× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 441,477.2 | 209,785.2 | 2.10× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 623.3 | 296.0 | 2.11× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 5,176.9 | 2,458.5 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,799.9 | 2.11× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,601.8 | 1,234.5 | 2.11× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 124,345.8 | 58,942.3 | 2.11× faster |
| arctan2 | 1,024 elements | 13,243.0 | 6,276.0 | 2.11× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 585.3 | 276.7 | 2.11× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,464.0 | 692.3 | 2.11× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 936.5 | 442.7 | 2.12× faster |
| Output reuse: cos | 8 × 3, float64 | 461.3 | 218.0 | 2.12× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 7,150.0 | 3,379.2 | 2.12× faster |
| Output reuse: divide: rank 3, same shape, separate | 1,000 × 100 × 3, float64 | 157,224.0 | 74,284.0 | 2.12× faster |
| Contour: flatnonzero sparse | 10,000 elements | 2,415.0 | 1,140.0 | 2.12× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,241.7 | 2,945.8 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,450.0 | 1,627.3 | 2.12× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,540.2 | 1,669.1 | 2.12× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 556.0 | 262.0 | 2.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,390.0 | 655.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,450.0 | 2.12× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 120,014.5 | 56,530.5 | 2.12× faster |
| Column-major output: add | 15 × 9, float64, transposed | 667.5 | 313.8 | 2.13× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,270.8 | 2,945.8 | 2.13× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 698.7 | 328.0 | 2.13× faster |
| Arguments: transpose axes | 512 × 3, float64 | 490.0 | 230.0 | 2.13× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,547.3 | 1,664.8 | 2.13× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 6,970.8 | 3,266.7 | 2.13× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,022.3 | 3,287.2 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,622.3 | 1,693.8 | 2.14× faster |
| Column-major output: add | 16 × 8, float64, transposed | 627.7 | 293.5 | 2.14× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,448.0 | 1,610.5 | 2.14× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 7,487.5 | 3,495.8 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,487.1 | 1,627.7 | 2.14× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 700.0 | 2.14× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 699.9 | 2.14× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 102,800.0 | 47,966.7 | 2.14× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,699.2 | 1,726.0 | 2.14× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,936,580.0 | 1,366,820.0 | 2.15× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,226.2 | 2,432.3 | 2.15× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,173.0 | 3,337.7 | 2.15× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 636.3 | 296.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,436.3 | 1,598.0 | 2.15× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 606.3 | 281.7 | 2.15× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 199,782,500.0 | 92,847,050.0 | 2.15× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 850.0 | 395.0 | 2.15× faster |
| Contour: add row in-place | 48 × 2, float64 | 1,216.0 | 565.0 | 2.15× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 7,345.8 | 3,408.3 | 2.16× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,165,600.0 | 1,932,560.0 | 2.16× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 514.0 | 238.3 | 2.16× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,515.2 | 1,627.3 | 2.16× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,507.0 | 3,473.7 | 2.16× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 653.5 | 302.2 | 2.16× faster |
| Column-major output: less | 16 × 8, float64, transposed | 584.5 | 270.0 | 2.16× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,566.2 | 723.1 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,275.0 | 2,895.8 | 2.17× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 13,950.0 | 6,437.5 | 2.17× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 103,266.6 | 47,633.3 | 2.17× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 13,525.0 | 6,225.0 | 2.17× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 11,056.5 | 5,082.2 | 2.18× faster |
| argmax | 1,024 elements | 1,333.0 | 612.3 | 2.18× faster |
| count nonzero | 16,384 values, packed bool | 815.3 | 374.3 | 2.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,100.0 | 2,800.0 | 2.18× faster |
| Contour: readonly view | 1,000 × 2, float64 | 298.5 | 137.0 | 2.18× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 578.0 | 265.2 | 2.18× faster |
| Output reuse: sin | 8 × 3, float64 | 459.3 | 210.7 | 2.18× faster |
| empty like | 3 elements | 309.0 | 141.7 | 2.18× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 13,737.5 | 6,300.0 | 2.18× faster |
| square | 3 elements | 440.5 | 202.0 | 2.18× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,880,860.0 | 1,320,640.0 | 2.18× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 415.0 | 190.0 | 2.18× faster |
| integer mod | 3 elements, int64 | 426.8 | 195.3 | 2.18× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,124,960.0 | 1,429,600.0 | 2.19× faster |
| frombuffer | 3 elements | 280.5 | 128.3 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,587.1 | 725.0 | 2.19× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,603.5 | 3,471.9 | 2.19× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 60,286.0 | 27,519.0 | 2.19× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 103,033.3 | 47,000.0 | 2.19× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,358.3 | 2,900.0 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 495.7 | 226.0 | 2.19× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 540.3 | 246.3 | 2.19× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,408.8 | 3,373.7 | 2.20× faster |
| arctan2 | 3 elements | 466.1 | 212.2 | 2.20× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 37,635.5 | 17,133.0 | 2.20× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,120.0 | 2,330.8 | 2.20× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,371.1 | 623.7 | 2.20× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,232.3 | 2,378.5 | 2.20× faster |
| matmul | 1,024 elements | 1,010.6 | 459.4 | 2.20× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,417.5 | 3,370.2 | 2.20× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 7,589.5 | 3,447.4 | 2.20× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 3,429.0 | 1,556.5 | 2.20× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 37,874.5 | 17,181.0 | 2.20× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,409.5 | 3,358.7 | 2.21× faster |
| Arguments: repeat counts | 8 × 3, float64 | 1,020.5 | 462.5 | 2.21× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 5, float64 | 393,028.0 | 178,070.0 | 2.21× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,925,220.0 | 1,325,280.0 | 2.21× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,370.0 | 620.0 | 2.21× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 541.5 | 245.0 | 2.21× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 100,632.0 | 45,527.5 | 2.21× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,418,860.0 | 1,093,820.0 | 2.21× faster |
| integer remainder | 3 elements, int64 | 432.2 | 195.4 | 2.21× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 487.2 | 220.2 | 2.21× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 558.6 | 252.3 | 2.21× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 704.7 | 318.2 | 2.21× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,491,540.0 | 1,124,300.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,200.0 | 4,150.0 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,484.8 | 1,571.5 | 2.22× faster |
| frombuffer | 1,024 elements | 285.0 | 128.5 | 2.22× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 2,856.9 | 1,286.2 | 2.22× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 40,733.3 | 18,333.4 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,712.9 | 1,670.3 | 2.22× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 102,733.3 | 46,200.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,579.3 | 710.2 | 2.22× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 3,023.1 | 1,358.5 | 2.23× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 26,691.0 | 11,988.0 | 2.23× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 550.0 | 247.0 | 2.23× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,727.0 | 775.5 | 2.23× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 10,997.0 | 4,936.5 | 2.23× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 4,076.3 | 1,828.5 | 2.23× faster |
| cumprod | 1,024 elements | 4,915.5 | 2,204.8 | 2.23× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,233.6 | 552.3 | 2.23× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 103,000.0 | 46,100.0 | 2.23× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 759.2 | 339.7 | 2.23× faster |
| multiply | 1,024 elements | 774.2 | 346.4 | 2.24× faster |
| Contour: multiply float tuple | 36 × 2, float64 | 1,643.0 | 735.0 | 2.24× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 530.5 | 237.3 | 2.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,742.6 | 778.9 | 2.24× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 105,433.4 | 47,100.0 | 2.24× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 34,800.0 | 15,533.3 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,600.0 | 8,300.1 | 2.24× faster |
| Contour: assign row | 40 × 2, float64 | 274.0 | 122.0 | 2.25× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 10,372.5 | 4,617.5 | 2.25× faster |
| maximum | 3 elements | 421.2 | 187.5 | 2.25× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,840.0 | 5,269.7 | 2.25× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 104,333.4 | 46,433.3 | 2.25× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 10,545.5 | 4,692.5 | 2.25× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 724.2 | 322.3 | 2.25× faster |
| minimum | 3 elements | 419.9 | 186.7 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,097.3 | 2,265.5 | 2.25× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 400.0 | 2.25× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,283.0 | 3,235.8 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,537.1 | 1,571.5 | 2.25× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,450.8 | 9,085.8 | 2.25× faster |
| arccos | 3 elements | 405.5 | 180.1 | 2.25× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 10,590.0 | 4,702.0 | 2.25× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 14,225.0 | 6,312.5 | 2.25× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 9,620.0 | 4,268.5 | 2.25× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 528.0 | 234.3 | 2.25× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 10,109.8 | 4,478.5 | 2.26× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 191,880.0 | 85,000.0 | 2.26× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,735.4 | 768.7 | 2.26× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,978.5 | 5,301.5 | 2.26× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,762.3 | 3,431.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,900.0 | 2.26× faster |
| sqrt out | 8 elements | 430.0 | 190.0 | 2.26× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 646.3 | 285.3 | 2.27× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 11,918.7 | 5,259.5 | 2.27× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 12,014.8 | 5,301.0 | 2.27× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 61,004.5 | 26,902.5 | 2.27× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 607.7 | 268.0 | 2.27× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 37,200.0 | 16,400.0 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,085.5 | 2,240.5 | 2.27× faster |
| integer operator.power | 3 elements, int64 | 447.1 | 196.9 | 2.27× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,387,700.0 | 1,491,100.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,605.5 | 1,584.4 | 2.28× faster |
| isinf | 1,024 elements | 769.3 | 338.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 8,600.1 | 2.28× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 37,700.0 | 16,533.3 | 2.28× faster |
| dot | 1,024 elements | 819.4 | 359.2 | 2.28× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,806.2 | 791.7 | 2.28× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,747.7 | 3,394.7 | 2.28× faster |
| Output reuse: degrees | 8 × 3, float64 | 372.5 | 163.0 | 2.29× faster |
| Arguments: isclose atol | 512 × 3, float64 | 19,920.0 | 8,710.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,850.0 | 7,799.9 | 2.29× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,926.2 | 1,714.5 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,650.0 | 7,699.9 | 2.29× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 5,035.1 | 2,196.5 | 2.29× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,705.5 | 1,179.5 | 2.29× faster |
| where(condition): 1d | 8 elements | 390.0 | 170.0 | 2.29× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 515.3 | 224.5 | 2.30× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 564.0 | 245.5 | 2.30× faster |
| rint | 1,024 elements | 814.5 | 354.5 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,950.0 | 7,799.9 | 2.30× faster |
| sin | 3 elements | 372.8 | 161.9 | 2.30× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 747.5 | 324.5 | 2.30× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 3,118.5 | 1,352.3 | 2.31× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 704.7 | 305.5 | 2.31× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 580.5 | 251.5 | 2.31× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,255.7 | 544.0 | 2.31× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 570.2 | 247.0 | 2.31× faster |
| Arguments: astype dtype | 8 × 3, float64 | 388.0 | 168.0 | 2.31× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,191.0 | 515.2 | 2.31× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 2,952.3 | 1,276.9 | 2.31× faster |
| Output reuse: greater equal | 512 × 3, float64 | 825.2 | 356.5 | 2.31× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,225.4 | 1,824.6 | 2.32× faster |
| Array method: readonly_view | 1,024 elements | 282.0 | 121.8 | 2.32× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 856,440.0 | 369,520.0 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,216.0 | 1,386.7 | 2.32× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,737.8 | 9,364.2 | 2.32× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 512.5 | 220.7 | 2.32× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 513.8 | 221.2 | 2.32× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,370.1 | 589.7 | 2.32× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 586.0 | 252.0 | 2.33× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,001.5 | 6,879.5 | 2.33× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 5,173.7 | 2,222.8 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 586.7 | 252.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,178.9 | 1,794.1 | 2.33× faster |
| Output reuse: greater | 512 × 3, float64 | 852.5 | 365.8 | 2.33× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 693.5 | 297.5 | 2.33× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 563.0 | 241.5 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 440.3 | 188.6 | 2.33× faster |
| ndim | 1,024 elements | 209.5 | 89.8 | 2.33× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 570.2 | 244.3 | 2.33× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 575.3 | 246.3 | 2.34× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 580.3 | 248.3 | 2.34× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,931.6 | 1,682.0 | 2.34× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,422.5 | 2,317.2 | 2.34× faster |
| isinf | 3 elements | 436.5 | 186.5 | 2.34× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,771.2 | 4,600.3 | 2.34× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,429,560.0 | 1,464,360.0 | 2.34× faster |
| clip | 64 × 64, int64, broadcast array bounds | 12,181.2 | 5,200.8 | 2.34× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 568.7 | 242.7 | 2.34× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,450.0 | 2.34× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,450.0 | 2.34× faster |
| Contour: multiply float tuple | 47 × 2, float64 | 1,733.0 | 739.0 | 2.35× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 582.0 | 248.0 | 2.35× faster |
| Output reuse: add | 1,024 elements, packed float64 | 761.8 | 324.5 | 2.35× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,540.5 | 13,860.0 | 2.35× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 580.0 | 247.0 | 2.35× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 587.7 | 250.3 | 2.35× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,400.0 | 4,000.0 | 2.35× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 538.5 | 228.5 | 2.36× faster |
| integer floor divide | 3 elements, int64 | 451.2 | 191.4 | 2.36× faster |
| not equal | 1,024 elements | 677.8 | 287.5 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,942.6 | 1,671.5 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,400.0 | 7,799.9 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 1,950.0 | 2.36× faster |
| Output reuse: square | 8 × 3, float64 | 360.0 | 152.5 | 2.36× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 10,754.5 | 4,554.5 | 2.36× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 569.2 | 241.0 | 2.36× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 616.0 | 260.5 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,828.9 | 1,618.7 | 2.37× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 712.0 | 301.0 | 2.37× faster |
| Contour: multiply float tuple | 48 × 2, float64 | 1,730.5 | 731.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,550.0 | 1,500.0 | 2.37× faster |
| tan | 3 elements | 384.5 | 162.4 | 2.37× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 8,196.5 | 3,461.4 | 2.37× faster |
| signbit | 3 elements | 423.5 | 178.8 | 2.37× faster |
| floor | 3 elements | 382.9 | 161.6 | 2.37× faster |
| floor divide | 1,024 elements | 14,296.0 | 6,033.3 | 2.37× faster |
| ndim | 3 elements | 209.7 | 88.5 | 2.37× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 7,691.7 | 3,241.7 | 2.37× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 601.5 | 253.5 | 2.37× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,073.4 | 1,294.9 | 2.37× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,110.0 | 1,310.0 | 2.37× faster |
| Output reuse: trunc | 8 × 3, float64 | 355.0 | 149.5 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,500.1 | 4,000.0 | 2.38× faster |
| Array protocol: unpickle | 3 int64 elements | 3,453.7 | 1,453.2 | 2.38× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 13,525.0 | 5,687.5 | 2.38× faster |
| squeeze | 1 × 16 × 64 | 375.7 | 158.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,336.3 | 561.7 | 2.38× faster |
| Output reuse: multiply | 512 × 3, float64 | 956.5 | 402.0 | 2.38× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 40,766.7 | 17,133.3 | 2.38× faster |
| integer negative | 1,024 elements, int64 | 668.4 | 280.8 | 2.38× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 32,960.5 | 13,844.5 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,150.0 | 7,199.9 | 2.38× faster |
| greater | 1,024 elements | 674.5 | 283.1 | 2.38× faster |
| integer operator.power | 1,024 elements, int64 | 2,190.8 | 919.2 | 2.38× faster |
| less equal | 1,024 elements | 681.9 | 286.1 | 2.38× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 716,560.0 | 300,340.0 | 2.39× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 7,854.2 | 3,291.7 | 2.39× faster |
| Contour: multiply float tuple | 40 × 2, float64 | 1,676.5 | 702.5 | 2.39× faster |
| reshape | 1,024 elements | 720.5 | 301.7 | 2.39× faster |
| isnan | 3 elements | 400.3 | 167.5 | 2.39× faster |
| isfinite | 3 elements | 450.5 | 188.5 | 2.39× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 463.8 | 194.0 | 2.39× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,398.7 | 3,091.8 | 2.39× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,523.5 | 3,559.5 | 2.39× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,317.2 | 550.0 | 2.39× faster |
| Output reuse: isnan | 512 × 3, float64 | 619.8 | 258.7 | 2.40× faster |
| less | 1,024 elements | 685.3 | 285.9 | 2.40× faster |
| Array protocol: pickle | 3 int64 elements | 5,443.8 | 2,269.9 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,600.0 | 3,999.9 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 36,100.0 | 15,033.3 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,880.1 | 1,614.5 | 2.40× faster |
| Arguments: bincount weights | 512 elements | 1,070.0 | 445.0 | 2.40× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,554.2 | 2,725.0 | 2.41× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 596.5 | 248.0 | 2.41× faster |
| Contour: multiply float tuple | 32 × 3, float64 | 1,744.0 | 725.0 | 2.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,887.9 | 784.8 | 2.41× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,558.5 | 647.7 | 2.41× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,440.6 | 1,429.7 | 2.41× faster |
| 2D vector component-wise division | pre-existing rows | 443.5 | 184.2 | 2.41× faster |
| Array method: flatten | 3 elements | 270.6 | 112.3 | 2.41× faster |
| cos | 3 elements | 386.0 | 160.2 | 2.41× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 37,266.7 | 15,466.6 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,241.0 | 1,344.5 | 2.41× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 11,036.4 | 4,572.7 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,348.4 | 558.6 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,937.9 | 1,631.2 | 2.41× faster |
| squared length | 128 values, packed bool | 262.0 | 108.5 | 2.41× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,526.5 | 631.8 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,400.0 | 7,200.1 | 2.42× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 6,672.3 | 2,760.5 | 2.42× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,715.2 | 1,950.4 | 2.42× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,775,160.0 | 1,147,340.0 | 2.42× faster |
| Array method: astype | 3 elements | 360.3 | 149.0 | 2.42× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,631,740.0 | 2,327,380.0 | 2.42× faster |
| Output reuse: amin | 512 × 3, float64 | 15,601.0 | 6,446.2 | 2.42× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 710.7 | 293.5 | 2.42× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,800.0 | 1,979.2 | 2.43× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 7,862.5 | 3,241.7 | 2.43× faster |
| column stack | 1,024 elements | 3,313.3 | 1,366.0 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,508.2 | 1,858.6 | 2.43× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,556.9 | 641.5 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| where(condition): 2d | 8 × 2 | 680.0 | 280.0 | 2.43× faster |
| Array method: copy | 3 elements | 269.4 | 110.9 | 2.43× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 19,820.0 | 8,155.0 | 2.43× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 12,618.5 | 5,190.5 | 2.43× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,595.8 | 2,712.5 | 2.43× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 24,700.0 | 10,150.0 | 2.43× faster |
| Output reuse: amax | 512 × 3, float64 | 15,656.0 | 6,431.5 | 2.43× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 13,700.0 | 5,625.0 | 2.44× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 654.8 | 268.7 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,983.6 | 1,634.8 | 2.44× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 10,600.0 | 4,345.5 | 2.44× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 643.5 | 263.7 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,500.0 | 10,450.0 | 2.44× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 36,933.3 | 15,133.3 | 2.44× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,991.2 | 4,908.5 | 2.44× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 9,050.5 | 3,703.5 | 2.44× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,640,400.0 | 1,080,280.0 | 2.44× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,156.8 | 2,928.0 | 2.44× faster |
| Arguments: fromiter count | 8 Python integers | 751.3 | 307.3 | 2.45× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 494.7 | 202.2 | 2.45× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,200.0 | 10,300.0 | 2.45× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 10,290.9 | 4,200.0 | 2.45× faster |
| Output reuse: floor | 99 × 331, float64, column-major input and output | 9,269.3 | 3,782.3 | 2.45× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 13,575.0 | 5,537.5 | 2.45× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 674.5 | 275.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,033.6 | 1,644.5 | 2.45× faster |
| greater equal | 1,024 elements | 731.2 | 298.1 | 2.45× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,690,940.0 | 1,504,540.0 | 2.45× faster |
| ceil | 3 elements | 385.7 | 157.2 | 2.45× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,299.0 | 529.5 | 2.45× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,135.0 | 3,723.5 | 2.45× faster |
| Contour: multiply float tuple | 31 × 3, float64 | 1,750.5 | 713.5 | 2.45× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,748.0 | 1,527.5 | 2.45× faster |
| Arguments: bincount minlength | 8 elements | 504.2 | 205.5 | 2.45× faster |
| fmin | 3 elements | 507.7 | 206.5 | 2.46× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,698,100.0 | 1,503,160.0 | 2.46× faster |
| degrees | 3 elements | 407.9 | 165.7 | 2.46× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,350.0 | 10,300.0 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,355.1 | 550.0 | 2.46× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,138.0 | 867.7 | 2.46× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,450.0 | 1,400.0 | 2.46× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,583.3 | 2,670.8 | 2.46× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 49,143.5 | 19,934.5 | 2.47× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,158,440.0 | 1,280,640.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| rad2deg | 3 elements | 371.4 | 150.4 | 2.47× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 12,669.5 | 5,130.0 | 2.47× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,390.0 | 2,180.0 | 2.47× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,679.2 | 2,700.0 | 2.47× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,476,480.0 | 2,212,740.0 | 2.47× faster |
| Arguments: interp period | 512 elements | 20,650.0 | 8,340.0 | 2.48× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,010.5 | 407.8 | 2.48× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 636.3 | 256.6 | 2.48× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,393.0 | 561.7 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,009.4 | 407.0 | 2.48× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,572.0 | 4,665.5 | 2.48× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,222.3 | 492.2 | 2.48× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 660,925.0 | 266,019.0 | 2.48× faster |
| radians | 3 elements | 359.5 | 144.7 | 2.48× faster |
| logical and | 3 elements | 423.9 | 170.6 | 2.48× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,203.9 | 484.4 | 2.49× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 15,714.3 | 6,314.3 | 2.49× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 3,118.5 | 1,252.3 | 2.49× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,882.4 | 1,157.0 | 2.49× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 3,323.1 | 1,333.8 | 2.49× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 15,628.6 | 6,271.4 | 2.49× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,643.2 | 659.0 | 2.49× faster |
| fmax | 3 elements | 516.0 | 206.8 | 2.50× faster |
| squared length | 1,024 elements | 849.2 | 340.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,223.0 | 1,690.2 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,366.4 | 546.9 | 2.50× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 14,186.3 | 5,677.5 | 2.50× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 200.0 | 2.50× faster |
| in-place floor divide | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 898.7 | 359.5 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,087.1 | 1,633.2 | 2.50× faster |
| transpose | 1 × 3 | 403.0 | 161.0 | 2.50× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,153,040.0 | 1,259,080.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,300.0 | 10,100.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,865.6 | 1,543.0 | 2.51× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 29,950.3 | 11,953.5 | 2.51× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,304.3 | 520.3 | 2.51× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,570.7 | 1,822.3 | 2.51× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 49,441.0 | 19,703.5 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 637.5 | 253.9 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,397.3 | 556.3 | 2.51× faster |
| logical or | 1,024 elements | 1,533.6 | 610.3 | 2.51× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 15,871.4 | 6,314.3 | 2.51× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 185,076.2 | 73,625.8 | 2.51× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,222.2 | 2,475.3 | 2.51× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 638.3 | 253.9 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,186.7 | 1,664.5 | 2.52× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 24,400.0 | 9,700.1 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,276.6 | 1,699.2 | 2.52× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,663.7 | 1,455.5 | 2.52× faster |
| integer power | 1,024 elements, int64 | 2,077.6 | 825.2 | 2.52× faster |
| Output reuse: radians | 8 × 3, float64 | 382.8 | 152.0 | 2.52× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 9,422.0 | 3,741.6 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,028.1 | 1,599.2 | 2.52× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 418.2 | 166.0 | 2.52× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 13,640.8 | 5,411.2 | 2.52× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,017.0 | 2,781.5 | 2.52× faster |
| Arguments: full like array fill | 8 × 3, float64 | 1,001.8 | 397.0 | 2.52× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,283.3 | 1,695.8 | 2.53× faster |
| fromiter | 3 elements | 672.5 | 266.2 | 2.53× faster |
| deg2rad | 3 elements | 375.3 | 148.4 | 2.53× faster |
| integer pow | 1,024 elements, int64 | 2,081.7 | 823.2 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,299.9 | 1,700.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| hypot | 3 elements | 427.6 | 168.8 | 2.53× faster |
| where(condition): 1d | 512 elements | 1,875.0 | 740.0 | 2.53× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 433.5 | 171.0 | 2.54× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 14,325.0 | 5,650.0 | 2.54× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,112.3 | 3,195.6 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,500.1 | 9,650.0 | 2.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,327.0 | 522.7 | 2.54× faster |
| logical not | 1,024 elements | 1,165.6 | 459.0 | 2.54× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 16,071.4 | 6,328.6 | 2.54× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,389.5 | 940.7 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 2,400.0 | 2.54× faster |
| atleast 1d | 3 elements | 281.5 | 110.8 | 2.54× faster |
| atleast 1d | 1,024 elements | 281.0 | 110.5 | 2.54× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,285.5 | 1,685.2 | 2.54× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 7,188.5 | 2,825.7 | 2.54× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 610.7 | 240.0 | 2.54× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,950.0 | 9,800.0 | 2.55× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 8,080.8 | 3,171.7 | 2.55× faster |
| transpose | 16 × 64 | 407.0 | 159.7 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 893.0 | 350.5 | 2.55× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,387.9 | 544.5 | 2.55× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,861.5 | 2,692.0 | 2.55× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,176.3 | 3,205.8 | 2.55× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 8,143.8 | 3,192.6 | 2.55× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 8,090.3 | 3,170.9 | 2.55× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,345.3 | 527.0 | 2.55× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 498.5 | 195.3 | 2.55× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,380.0 | 540.0 | 2.56× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 8,125.0 | 3,179.2 | 2.56× faster |
| isclose | 128 × 128, strided int64, broadcast column | 71,443.7 | 27,948.0 | 2.56× faster |
| Output reuse: less equal | 512 × 3, float64 | 829.0 | 324.2 | 2.56× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,436.3 | 1,735.2 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,350.0 | 1,700.0 | 2.56× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,099.8 | 3,164.5 | 2.56× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,189.0 | 2,808.5 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,337.9 | 522.7 | 2.56× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,141.7 | 3,179.8 | 2.56× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 2,097.5 | 818.7 | 2.56× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,298.2 | 4,018.8 | 2.56× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,420.8 | 1,725.0 | 2.56× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,991.2 | 1,947.4 | 2.56× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 2,125.5 | 829.2 | 2.56× faster |
| empty like | 1,024 elements | 353.7 | 138.0 | 2.56× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 8,157.8 | 3,178.3 | 2.57× faster |
| integer less equal | 1,024 elements, int64 | 769.0 | 299.4 | 2.57× faster |
| Arguments: interp boundaries | 512 elements | 3,520.0 | 1,370.0 | 2.57× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 464,223.0 | 180,652.7 | 2.57× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,252.7 | 2,821.5 | 2.57× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,968.5 | 765.8 | 2.57× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 350.0 | 2.57× faster |
| Arguments: tobytes order | 8 × 3, float64 | 378.3 | 147.0 | 2.57× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,395.8 | 1,708.3 | 2.57× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 8,146.4 | 3,165.2 | 2.57× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,096.9 | 1,591.0 | 2.58× faster |
| operator.matmul | 1,024 elements | 1,137.0 | 441.5 | 2.58× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 8,187.2 | 3,177.4 | 2.58× faster |
| unravel index | 3 elements | 954.2 | 370.3 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,884.4 | 1,507.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,295.3 | 502.3 | 2.58× faster |
| invert | 3 elements | 374.6 | 145.3 | 2.58× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,076.8 | 4,682.8 | 2.58× faster |
| bitwise invert | 3 elements | 368.3 | 142.8 | 2.58× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,186.3 | 3,173.4 | 2.58× faster |
| shape | 1,024 elements | 234.8 | 91.0 | 2.58× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,145.7 | 3,156.0 | 2.58× faster |
| round.decimals | 3 elements | 2,739.2 | 1,060.2 | 2.58× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 15,871.4 | 6,142.9 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,317.2 | 509.4 | 2.59× faster |
| logical and: int64 / float scalar first | 576 elements | 2,151.7 | 831.7 | 2.59× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,366.4 | 528.1 | 2.59× faster |
| integer maximum | 3 elements, int64 | 416.2 | 160.8 | 2.59× faster |
| concatenate | 1,024 elements | 1,227.3 | 474.3 | 2.59× faster |
| interp.unordered | 1,024 elements | 42,818.3 | 16,543.5 | 2.59× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 164,026.5 | 63,343.8 | 2.59× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 15,585.7 | 6,014.3 | 2.59× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,522.7 | 4,443.8 | 2.59× faster |
| copysign | 3 elements | 482.8 | 186.0 | 2.60× faster |
| shape | 3 elements | 233.8 | 90.0 | 2.60× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 33,735.5 | 12,987.0 | 2.60× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 3, float64 | 357,560.0 | 137,618.0 | 2.60× faster |
| Output reuse: square | 512 × 3, float64 | 743.2 | 286.0 | 2.60× faster |
| Output reuse: not equal | 512 × 3, float64 | 844.0 | 324.7 | 2.60× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,998.2 | 1,922.8 | 2.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,341.0 | 1,285.2 | 2.60× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 410,072.2 | 157,696.0 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,045.7 | 1,555.1 | 2.60× faster |
| around.decimals | 3 elements | 2,713.5 | 1,043.0 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,468.8 | 1,333.2 | 2.60× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 568,104.5 | 218,116.2 | 2.60× faster |
| inner | 1,024 elements | 1,122.0 | 430.8 | 2.60× faster |
| logical and: int64 / float scalar | 576 elements | 2,111.7 | 810.5 | 2.61× faster |
| bitwise not | 3 elements | 372.5 | 142.9 | 2.61× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,012.0 | 2,689.0 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,735.3 | 665.2 | 2.61× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,057.5 | 1,171.5 | 2.61× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,209.4 | 463.3 | 2.61× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 2,134.7 | 817.5 | 2.61× faster |
| operator.divmod | 3 elements | 1,117.2 | 427.2 | 2.61× faster |
| stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 4,087.5 | 1,562.5 | 2.62× faster |
| divide: rank 2, column divisor, in-place | 100,000 × 3, float64 | 1,015,838.0 | 388,226.0 | 2.62× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,457.9 | 1,703.5 | 2.62× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,875.0 | 1,862.5 | 2.62× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 48,267.0 | 18,431.3 | 2.62× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 4,986.0 | 1,903.5 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,515.2 | 1,723.4 | 2.62× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 16,028.6 | 6,114.3 | 2.62× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 566,907.5 | 216,066.0 | 2.62× faster |
| add | 1,024 elements | 805.6 | 306.9 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,446.1 | 550.4 | 2.63× faster |
| rint | 3 elements | 446.0 | 169.7 | 2.63× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 6,557.1 | 2,495.2 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,850.0 | 7,550.0 | 2.63× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 6,285.7 | 2,390.5 | 2.63× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,103.8 | 3,081.3 | 2.63× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 5,007.0 | 1,903.5 | 2.63× faster |
| integer less | 1,024 elements, int64 | 770.5 | 292.9 | 2.63× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,450.0 | 1,691.7 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,900.0 | 2.63× faster |
| bitwise or: rank 2, same shape, allocate | 2,048 × 3, int64 | 3,590.0 | 1,364.0 | 2.63× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.8 | 1,216.0 | 2.63× faster |
| integer minimum | 3 elements, int64 | 418.6 | 159.0 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,050.0 | 7,600.1 | 2.64× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,929.8 | 9,069.7 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,077.3 | 1,543.4 | 2.64× faster |
| operator.floordiv | 3 elements | 473.8 | 179.3 | 2.64× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,092.6 | 413.3 | 2.64× faster |
| integer negative | 3 elements, int64 | 387.4 | 146.4 | 2.65× faster |
| where(condition): 2d | 512 × 2 | 6,300.0 | 2,380.0 | 2.65× faster |
| Output reuse: add | 512 × 3, float64 | 1,091.0 | 411.8 | 2.65× faster |
| Column-major output: square | 16 × 8, float64, transposed | 1,244.5 | 469.5 | 2.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 20,975.0 | 7,911.3 | 2.65× faster |
| integer greater | 1,024 elements, int64 | 767.1 | 289.2 | 2.65× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,509.5 | 2,831.0 | 2.65× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 472.5 | 178.0 | 2.65× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,548.8 | 582.8 | 2.66× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 10,035.7 | 3,776.2 | 2.66× faster |
| bitwise xor: rank 2, same shape, allocate | 2,048 × 3, int64 | 3,594.0 | 1,352.0 | 2.66× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,685.0 | 1,010.0 | 2.66× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,601.0 | 978.0 | 2.66× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 20,908.2 | 7,859.8 | 2.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,621.1 | 609.4 | 2.66× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 7,075.8 | 2,659.5 | 2.66× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,557.0 | 584.8 | 2.66× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,633,660.0 | 1,364,480.0 | 2.66× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,625.0 | 985.0 | 2.66× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,311.7 | 492.2 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,227.7 | 1,585.9 | 2.67× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 300.0 | 2.67× faster |
| integer greater equal | 1,024 elements, int64 | 787.1 | 295.0 | 2.67× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,695.0 | 1,010.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,232.8 | 461.7 | 2.67× faster |
| Output reuse: rint | 512 × 3, float64 | 1,040.5 | 389.5 | 2.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,823,920.0 | 682,640.0 | 2.67× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 671.5 | 251.2 | 2.67× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 673,121.0 | 251,783.5 | 2.67× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 16,157.1 | 6,042.9 | 2.67× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,394.8 | 521.6 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,317.2 | 492.6 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,018.7 | 380.9 | 2.67× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 6,991.0 | 2,612.9 | 2.68× faster |
| bitwise and: rank 2, same shape, allocate | 2,048 × 3, int64 | 3,580.0 | 1,338.0 | 2.68× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 175,141.3 | 65,445.8 | 2.68× faster |
| Output reuse: equal | 512 × 3, float64 | 860.3 | 321.2 | 2.68× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 6,442.9 | 2,404.8 | 2.68× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,520.0 | 940.0 | 2.68× faster |
| reshape | 3 elements | 727.2 | 271.3 | 2.68× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,403.5 | 1,642.1 | 2.68× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 27,121.0 | 10,109.0 | 2.68× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,828.9 | 1,427.0 | 2.68× faster |
| divide: rank 3, column divisor, in-place | 1,000 × 100 × 3, float64 | 1,000,916.0 | 372,826.0 | 2.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,573.4 | 585.9 | 2.69× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,232.7 | 1,203.5 | 2.69× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,649.6 | 1,730.9 | 2.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,841.0 | 1,801.2 | 2.69× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,239.5 | 460.9 | 2.69× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 597.0 | 222.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,115.2 | 1,530.1 | 2.69× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,243.0 | 462.1 | 2.69× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 883.7 | 328.5 | 2.69× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,401.0 | 2,750.2 | 2.69× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,504.5 | 2,045.0 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,428.1 | 1,644.1 | 2.69× faster |
| Output reuse: floor | 8 × 3, float64 | 354.3 | 131.5 | 2.69× faster |
| Output reuse: less | 512 × 3, float64 | 843.3 | 312.8 | 2.70× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 27,050.0 | 10,030.0 | 2.70× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,093.7 | 405.5 | 2.70× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 359,086.5 | 133,110.5 | 2.70× faster |
| Arguments: searchsorted right | 512 elements | 1,040.0 | 385.0 | 2.70× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,429.3 | 528.9 | 2.70× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,334.4 | 493.8 | 2.70× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 930,962.0 | 344,360.2 | 2.70× faster |
| integer divmod | 3 elements, int64 | 1,072.4 | 396.4 | 2.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,599.9 | 1,700.0 | 2.71× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 3,373.8 | 1,246.2 | 2.71× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,659.2 | 1,351.2 | 2.71× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,345.0 | 3,820.0 | 2.71× faster |
| isclose | 128 × 128, strided float64, broadcast column | 70,424.5 | 26,003.8 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,392.2 | 1,621.5 | 2.71× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,422.0 | 2,370.5 | 2.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,337.9 | 1,232.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,831.3 | 1,414.1 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,273.0 | 1,577.0 | 2.71× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 6,452.4 | 2,380.9 | 2.71× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 3,547.0 | 1,308.0 | 2.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,296.9 | 1,584.4 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,580.9 | 1,688.7 | 2.71× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 14,819.0 | 5,461.2 | 2.71× faster |
| Output reuse: logical not | 8 × 3, float64 | 367.0 | 135.2 | 2.71× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 44,127.8 | 16,256.7 | 2.71× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,504.0 | 2,764.3 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,382.0 | 1,614.1 | 2.71× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 838.0 | 308.5 | 2.72× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,912.5 | 1,808.3 | 2.72× faster |
| Array method: copy | 1,024 elements | 491.8 | 181.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,902.0 | 1,068.0 | 2.72× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,436.2 | 2,735.8 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,319.1 | 485.2 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,583.2 | 582.0 | 2.72× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,875.0 | 1,791.7 | 2.72× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 655.8 | 241.0 | 2.72× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 62,054,433.3 | 22,798,233.3 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,877.3 | 1,791.4 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,078.9 | 396.1 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 827.0 | 303.5 | 2.72× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 4, float64 | 376,892.0 | 138,188.0 | 2.73× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,120.5 | 2,244.0 | 2.73× faster |
| integer operator.remainder | 3 elements, int64 | 464.2 | 170.1 | 2.73× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,386.7 | 507.8 | 2.73× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,200.0 | 4,100.0 | 2.73× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 32,343.5 | 11,839.0 | 2.73× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,089.0 | 2,228.7 | 2.73× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 16,735.0 | 6,119.0 | 2.73× faster |
| Array protocol: contains | 1,024 int64 elements | 2,055.4 | 751.4 | 2.74× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,914.3 | 2,161.9 | 2.74× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,206.2 | 1,171.9 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,314.5 | 1,576.6 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 5,814.3 | 2,123.8 | 2.74× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,076.8 | 393.2 | 2.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,033.6 | 1,837.9 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,475.8 | 1,634.0 | 2.74× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,922.0 | 3,257.0 | 2.74× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 911.0 | 332.5 | 2.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,046.5 | 1,840.6 | 2.74× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,385.6 | 505.2 | 2.74× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 6,376.2 | 2,323.8 | 2.74× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,309.4 | 476.6 | 2.75× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,120.7 | 407.8 | 2.75× faster |
| Contour: multiply integer tuple | 32 × 3, float64 | 2,068.5 | 752.5 | 2.75× faster |
| Column-major output: add | 15 × 9, int64, transposed | 703.7 | 256.0 | 2.75× faster |
| concatenate | 3 elements | 774.0 | 281.5 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,355.5 | 493.0 | 2.75× faster |
| in-place true divide | 1,024 elements | 1,650.0 | 600.0 | 2.75× faster |
| in-place power | 1,024 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 830,675.5 | 301,988.7 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,469.9 | 534.4 | 2.75× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,891.6 | 3,230.2 | 2.75× faster |
| result type | 3 elements | 211.8 | 76.9 | 2.75× faster |
| atleast 2d | 3 elements | 524.0 | 190.3 | 2.75× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,626.0 | 2,042.5 | 2.75× faster |
| Output reuse: sqrt | 8 × 3, float64 | 385.0 | 139.7 | 2.75× faster |
| divide: rank 2, column divisor, in-place | 2,048 × 3, float64 | 21,544.0 | 7,820.0 | 2.75× faster |
| diagonal | 32 × 32 | 694.5 | 252.0 | 2.76× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,912.1 | 3,232.8 | 2.76× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,169.5 | 424.2 | 2.76× faster |
| count nonzero | 3 elements | 304.7 | 110.5 | 2.76× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,354.3 | 490.6 | 2.76× faster |
| result type | 1,024 elements | 211.1 | 76.5 | 2.76× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,897.5 | 3,221.1 | 2.76× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,530.5 | 553.2 | 2.77× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,346.5 | 486.7 | 2.77× faster |
| atleast 2d | 1,024 elements | 534.0 | 193.0 | 2.77× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,393.8 | 5,200.5 | 2.77× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 854.0 | 308.5 | 2.77× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 416,845.5 | 150,572.0 | 2.77× faster |
| Column-major output: add | 16 × 8, int64, transposed | 702.5 | 253.7 | 2.77× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,407.0 | 1,591.8 | 2.77× faster |
| isnan | 1,024 elements | 691.5 | 249.7 | 2.77× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 705.5 | 254.7 | 2.77× faster |
| Contour: multiply integer tuple | 36 × 2, float64 | 2,017.0 | 727.5 | 2.77× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,842.8 | 3,189.2 | 2.77× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 393,573.3 | 141,918.5 | 2.77× faster |
| Arguments: diag offset | 8 × 3, float64 | 967.3 | 348.8 | 2.77× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 766,901.0 | 276,510.0 | 2.77× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 38,275.0 | 13,800.0 | 2.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,306.6 | 471.1 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,187.5 | 428.1 | 2.77× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 9, float64 | 474,226.0 | 170,962.0 | 2.77× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,011.3 | 364.5 | 2.77× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,766,760.0 | 1,357,620.0 | 2.77× faster |
| Contour: multiply integer tuple | 40 × 2, float64 | 2,038.0 | 734.5 | 2.77× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 766,845.5 | 276,371.2 | 2.77× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,098.4 | 395.3 | 2.78× faster |
| Output reuse: sign | 512 × 3, float64 | 1,424.3 | 512.5 | 2.78× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 699.0 | 251.5 | 2.78× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,387.5 | 1,218.7 | 2.78× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 747.8 | 269.0 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,437.9 | 1,236.7 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,338.3 | 481.3 | 2.78× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 6,304.8 | 2,266.7 | 2.78× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 102,500.0 | 36,833.3 | 2.78× faster |
| Contour: multiply row | 36 × 2, float64 | 1,297.0 | 466.0 | 2.78× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 669.5 | 240.5 | 2.78× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,363.8 | 849.0 | 2.78× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,035.5 | 371.9 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 841.3 | 302.0 | 2.79× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,240,300.0 | 445,220.0 | 2.79× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 409,663.8 | 146,974.3 | 2.79× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 699.0 | 250.7 | 2.79× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,566.2 | 561.7 | 2.79× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,647,780.0 | 949,300.0 | 2.79× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,933.5 | 3,198.2 | 2.79× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,235,060.0 | 442,020.0 | 2.79× faster |
| allclose | 128 × 128, strided float64, broadcast column | 74,070.0 | 26,506.0 | 2.79× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 445.7 | 159.5 | 2.79× faster |
| Contour: multiply integer tuple | 31 × 3, float64 | 2,073.0 | 741.5 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,147.3 | 410.2 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,602.0 | 572.7 | 2.80× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,344.1 | 480.5 | 2.80× faster |
| diagonal | 1 × 3 | 708.5 | 253.3 | 2.80× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,968.0 | 1,415.3 | 2.80× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 475,400.0 | 169,540.0 | 2.80× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 654.3 | 233.3 | 2.80× faster |
| array | 3 elements | 368.2 | 131.2 | 2.81× faster |
| Contour: multiply integer tuple | 47 × 2, float64 | 2,090.5 | 745.0 | 2.81× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,405.5 | 500.8 | 2.81× faster |
| bincount | 3 elements | 428.3 | 152.5 | 2.81× faster |
| integer operator.negative | 1,024 elements, int64 | 737.1 | 262.3 | 2.81× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 464,860.0 | 165,380.0 | 2.81× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,075.4 | 382.4 | 2.81× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,807.3 | 1,352.5 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,150.0 | 6,800.1 | 2.82× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,749.1 | 1,686.0 | 2.82× faster |
| squared distance | 1,024 elements | 1,863.3 | 661.5 | 2.82× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,433.7 | 508.8 | 2.82× faster |
| Array method: flatten | 1,024 elements | 510.1 | 180.8 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 382.8 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,371.9 | 485.2 | 2.83× faster |
| Output reuse: ceil | 8 × 3, float64 | 363.0 | 128.3 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,250.0 | 6,800.1 | 2.83× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,763.2 | 1,682.5 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,161.3 | 410.2 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,200.0 | 8,900.0 | 2.83× faster |
| logical xor | 1,024 elements | 2,033.5 | 717.9 | 2.83× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 156,834.8 | 55,355.0 | 2.83× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,099.9 | 1,800.0 | 2.83× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 1,800.0 | 2.83× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 13,727.5 | 4,844.5 | 2.83× faster |
| trunc | 3 elements | 433.8 | 153.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,249.6 | 440.6 | 2.84× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,564.5 | 2,667.0 | 2.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,896.2 | 668.5 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,077.3 | 379.7 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,550.0 | 9,000.0 | 2.84× faster |
| fmin.different | 3 elements | 481.3 | 169.5 | 2.84× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,686.8 | 1,298.2 | 2.84× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 161,133.3 | 56,733.3 | 2.84× faster |
| fabs | 3 elements | 422.5 | 148.7 | 2.84× faster |
| Output reuse: sign | 8 × 3, float64 | 369.5 | 130.0 | 2.84× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,136.2 | 399.7 | 2.84× faster |
| Contour: multiply row | 47 × 2, float64 | 1,349.5 | 474.5 | 2.84× faster |
| integer abs | 3 elements, int64 | 383.4 | 134.7 | 2.85× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,663.2 | 1,636.8 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,901.2 | 1,368.4 | 2.85× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,848,140.0 | 1,348,880.0 | 2.85× faster |
| random.rand | 1,024 elements | 7,253.7 | 2,542.5 | 2.85× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,230.0 | 2,183.5 | 2.85× faster |
| Arguments: bincount weights | 8 elements | 563.7 | 197.5 | 2.85× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,089.1 | 381.3 | 2.86× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,801.8 | 1,680.7 | 2.86× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,512.0 | 2,629.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,556.2 | 1,243.7 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,360.5 | 475.8 | 2.86× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,353.1 | 1,172.3 | 2.86× faster |
| sign | 3 elements | 391.2 | 136.8 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 697.3 | 243.8 | 2.86× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 673.0 | 235.3 | 2.86× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 659.0 | 230.3 | 2.86× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 3,950.0 | 1,380.0 | 2.86× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,100.3 | 384.3 | 2.86× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,050.0 | 6,299.9 | 2.87× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 5,278.9 | 1,842.1 | 2.87× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 38,737.5 | 13,512.5 | 2.87× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,562.8 | 1,242.8 | 2.87× faster |
| arange: float stop | 576 elements | 789.5 | 275.2 | 2.87× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,240,840.0 | 432,440.0 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,361.3 | 474.2 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,334.4 | 1,161.3 | 2.87× faster |
| square | 1,024 elements | 777.5 | 270.8 | 2.87× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,106.2 | 385.2 | 2.87× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 6,842.9 | 2,380.9 | 2.87× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,085.9 | 377.3 | 2.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,960.2 | 1,723.4 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,050.0 | 8,700.0 | 2.88× faster |
| bitwise or: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,048.0 | 1,058.0 | 2.88× faster |
| Contour: multiply integer tuple | 48 × 2, float64 | 2,161.5 | 750.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,700.0 | 2.88× faster |
| nanmin | 1,024 elements, finite/NaN | 3,480.5 | 1,207.5 | 2.88× faster |
| integer absolute | 3 elements, int64 | 388.3 | 134.7 | 2.88× faster |
| Output reuse: rint | 8 × 3, float64 | 354.0 | 122.7 | 2.88× faster |
| bitwise and: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,034.0 | 1,052.0 | 2.88× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 38,937.5 | 13,500.0 | 2.88× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,194.1 | 1,800.8 | 2.88× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,133.7 | 393.0 | 2.88× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,102.7 | 1,766.8 | 2.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 931.5 | 322.3 | 2.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,034.4 | 357.8 | 2.89× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,871.5 | 3,414.8 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,170.3 | 404.7 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,314.8 | 1,837.1 | 2.89× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 678.1 | 234.4 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,200.0 | 8,700.1 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,300.0 | 3,900.0 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,082.0 | 373.4 | 2.90× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 153,666.7 | 53,000.0 | 2.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,325.0 | 456.6 | 2.90× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 989.5 | 340.6 | 2.90× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,114.5 | 383.6 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,211.7 | 416.8 | 2.91× faster |
| Output reuse: negative | 8 × 3, float64 | 393.2 | 135.3 | 2.91× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 27,156.7 | 9,339.5 | 2.91× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,231,800.0 | 423,380.0 | 2.91× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 6,733.3 | 2,314.3 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,860.9 | 1,670.3 | 2.91× faster |
| squared length | 16,384 values, packed bool | 830.2 | 285.3 | 2.91× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,746.2 | 1,286.3 | 2.91× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 38,487.5 | 13,200.0 | 2.92× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,016.4 | 348.4 | 2.92× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,100.0 | 6,200.0 | 2.92× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 342,851.3 | 117,405.7 | 2.92× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 155,266.7 | 53,166.7 | 2.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,941.0 | 1,348.4 | 2.92× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 167,324.7 | 57,216.5 | 2.92× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,805.7 | 1,300.0 | 2.93× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,303.9 | 445.3 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,099.9 | 1,400.0 | 2.93× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 927.0 | 316.5 | 2.93× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,194.5 | 407.8 | 2.93× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,348.4 | 460.2 | 2.93× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 343,011.3 | 117,043.5 | 2.93× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 10,088.4 | 3,440.8 | 2.93× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 5,449.1 | 1,857.9 | 2.93× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 343,706.2 | 117,156.8 | 2.93× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,256.6 | 428.1 | 2.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,994.9 | 1,701.2 | 2.94× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,026.2 | 349.5 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,432.4 | 1,168.7 | 2.94× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,729.7 | 1,269.9 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,362.9 | 1,144.9 | 2.94× faster |
| true divide | 3 elements | 404.9 | 137.9 | 2.94× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 3,845.5 | 1,309.1 | 2.94× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 343,482.0 | 116,867.2 | 2.94× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,563,180.0 | 871,920.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,896.5 | 1,664.1 | 2.94× faster |
| arange | 3 elements | 439.8 | 149.4 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,800.0 | 2.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,060.0 | 360.0 | 2.94× faster |
| sqrt | 3 elements | 382.6 | 129.9 | 2.94× faster |
| bitwise xor: rank 2, same shape, in-place | 2,048 × 3, int64 | 3,036.0 | 1,030.0 | 2.95× faster |
| Arguments: tile reps | 512 × 3, float64 | 12,690.0 | 4,305.0 | 2.95× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 13,265.0 | 4,500.0 | 2.95× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,344.1 | 455.9 | 2.95× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 23,143.5 | 7,847.5 | 2.95× faster |
| Contour: multiply row | 40 × 2, float64 | 1,311.0 | 444.5 | 2.95× faster |
| logical xor | 3 elements | 412.2 | 139.7 | 2.95× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,307.4 | 443.0 | 2.95× faster |
| negative | 3 elements | 389.6 | 132.0 | 2.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,376.0 | 466.2 | 2.95× faster |
| eye | 2 × 2 | 1,125.0 | 381.0 | 2.95× faster |
| Contour: multiply row | 31 × 3, float64 | 1,304.0 | 441.5 | 2.95× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 5,471.9 | 1,852.6 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,008.6 | 1,694.9 | 2.96× faster |
| nonzero | 3 elements | 604.5 | 204.5 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,025.8 | 347.0 | 2.96× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,412.1 | 477.3 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,125.8 | 380.5 | 2.96× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,064,780.0 | 359,680.0 | 2.96× faster |
| integer operator.greater equal | 1,024 elements, int64 | 827.4 | 279.5 | 2.96× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,108.2 | 374.2 | 2.96× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 19,916.9 | 6,723.4 | 2.96× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,214.1 | 409.8 | 2.96× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,273.0 | 14,263.5 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,600.0 | 8,299.9 | 2.96× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 404.7 | 2.97× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,203.9 | 405.5 | 2.97× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,225.8 | 1,759.4 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,750.0 | 2.97× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 185,749.5 | 62,484.0 | 2.97× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 28,062.3 | 9,437.0 | 2.97× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 5,457.9 | 1,835.1 | 2.97× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,075.0 | 1,370.0 | 2.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 920.8 | 309.5 | 2.97× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,324.0 | 2,125.2 | 2.98× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,476.6 | 1,168.0 | 2.98× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 152,333.3 | 51,166.7 | 2.98× faster |
| Contour: multiply row | 32 × 3, float64 | 1,295.5 | 435.0 | 2.98× faster |
| abs | 3 elements | 393.2 | 131.9 | 2.98× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,499.5 | 1,172.5 | 2.98× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,892.2 | 1,639.1 | 2.98× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 48,025.0 | 16,087.5 | 2.99× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 791,900.0 | 265,220.0 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,070.7 | 358.6 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 967.5 | 324.0 | 2.99× faster |
| integer operator.less | 1,024 elements, int64 | 818.7 | 273.7 | 2.99× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 653,541.3 | 218,439.5 | 2.99× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,083.6 | 362.1 | 2.99× faster |
| absolute | 3 elements | 388.4 | 129.7 | 2.99× faster |
| 3D vector absolute value | pre-existing rows | 376.4 | 125.6 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,830.9 | 1,612.1 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,093.8 | 364.8 | 3.00× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 433,180.0 | 144,420.0 | 3.00× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,920.0 | 640.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,500.0 | 500.0 | 3.00× faster |
| in-place multiply | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,026.0 | 342.0 | 3.00× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,103,440.0 | 367,600.0 | 3.00× faster |
| 2D vector absolute value | pre-existing rows | 375.9 | 125.2 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,519.1 | 1,838.3 | 3.00× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 11,847.4 | 3,945.3 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,332.8 | 443.7 | 3.00× faster |
| Contour: fill rows | 40 × 2, float64 | 749.5 | 249.5 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,096.1 | 364.8 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,121.5 | 1,371.5 | 3.01× faster |
| Output reuse: signbit | 8 × 3, float64 | 368.3 | 122.5 | 3.01× faster |
| integer equal | 1,024 elements, int64 | 718.6 | 239.0 | 3.01× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,956.7 | 3,309.3 | 3.01× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 14,731.2 | 4,892.5 | 3.01× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 652,903.5 | 216,792.0 | 3.01× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 7, float64 | 787,738.0 | 261,512.0 | 3.01× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,312.1 | 435.2 | 3.02× faster |
| divide | 3 elements | 413.4 | 137.1 | 3.02× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 186,074.5 | 61,697.5 | 3.02× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 2,971.0 | 985.0 | 3.02× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,179.0 | 1,385.3 | 3.02× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 423,280.0 | 140,220.0 | 3.02× faster |
| Output reuse: abs | 8 × 3, float64 | 403.0 | 133.5 | 3.02× faster |
| where | 1,024 elements | 2,098.5 | 694.7 | 3.02× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 998.4 | 330.5 | 3.02× faster |
| integer positive | 3 elements, int64 | 377.0 | 124.7 | 3.02× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 9,913.3 | 3,277.8 | 3.02× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 20,880.1 | 6,903.1 | 3.02× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,370.7 | 453.1 | 3.03× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 908,508.0 | 300,113.7 | 3.03× faster |
| integer not equal | 1,024 elements, int64 | 752.9 | 248.7 | 3.03× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,575.0 | 520.0 | 3.03× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,790.5 | 3,232.4 | 3.03× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,028,780.0 | 339,480.0 | 3.03× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 6,200.0 | 2,045.8 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,700.0 | 8,150.0 | 3.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,226.6 | 404.7 | 3.03× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,160.2 | 1,042.2 | 3.03× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 20,844.5 | 6,873.4 | 3.03× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,262.9 | 1,735.2 | 3.03× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,354.3 | 1,434.8 | 3.03× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 433,400.0 | 142,700.0 | 3.04× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 159,666.7 | 52,566.7 | 3.04× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 37,600.0 | 12,375.0 | 3.04× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,301.7 | 2,073.7 | 3.04× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 165,270.3 | 54,384.5 | 3.04× faster |
| Contour: multiply row | 48 × 2, float64 | 1,353.0 | 445.0 | 3.04× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 3,006.0 | 988.0 | 3.04× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 9,856.6 | 3,239.1 | 3.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 986.5 | 324.0 | 3.04× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 21,709.1 | 7,127.3 | 3.05× faster |
| Output reuse: positive | 8 × 3, float64 | 387.8 | 127.3 | 3.05× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,324.6 | 434.4 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,074.6 | 352.0 | 3.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,346.1 | 440.6 | 3.05× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 9,826.4 | 3,216.2 | 3.06× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,041.4 | 340.6 | 3.06× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 37,475.0 | 12,250.0 | 3.06× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 38,587.5 | 12,612.5 | 3.06× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 982.8 | 321.1 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,100.0 | 8,200.0 | 3.06× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 36,233.3 | 11,833.3 | 3.06× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 3,151.0 | 1,029.0 | 3.06× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 391.8 | 3.06× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 9,903.7 | 3,230.3 | 3.07× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 9,865.1 | 3,216.5 | 3.07× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,242,120.0 | 404,840.0 | 3.07× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 3,152.0 | 1,027.0 | 3.07× faster |
| Arguments: array dtype | 512 × 3, int64 | 123,015.0 | 40,070.0 | 3.07× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 993,740.0 | 323,620.0 | 3.07× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 36,966.7 | 12,033.3 | 3.07× faster |
| logical not | 3 elements | 381.2 | 124.1 | 3.07× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,102.2 | 358.5 | 3.07× faster |
| Column-major output: less | 99 × 331, float64, transposed | 9,859.8 | 3,205.3 | 3.08× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,005.0 | 8,125.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,100.8 | 1,007.4 | 3.08× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,991.7 | 1,945.8 | 3.08× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,250.0 | 5,600.0 | 3.08× faster |
| column stack | 3 elements | 2,048.5 | 665.0 | 3.08× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 413,255.8 | 134,112.8 | 3.08× faster |
| Contour: column slice add | 40 × 2, float64 | 1,021.5 | 331.5 | 3.08× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,083.5 | 351.5 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,005.5 | 326.2 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,580.9 | 512.1 | 3.09× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,841,320.0 | 919,840.0 | 3.09× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 12,676.5 | 4,102.8 | 3.09× faster |
| positive | 3 elements | 386.3 | 124.8 | 3.09× faster |
| Output reuse: isnan | 8 × 3, float64 | 368.2 | 119.0 | 3.09× faster |
| Output reuse: isfinite | 8 × 3, float64 | 360.8 | 116.5 | 3.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,224.2 | 395.3 | 3.10× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 686.0 | 221.5 | 3.10× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,855,720.0 | 921,800.0 | 3.10× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,000.7 | 1,936.5 | 3.10× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,034,240.0 | 333,740.0 | 3.10× faster |
| Arguments: interp boundaries | 8 elements | 1,651.8 | 533.0 | 3.10× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 37,150.0 | 11,975.0 | 3.10× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,004.3 | 1,934.5 | 3.10× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,567.8 | 3,726.3 | 3.10× faster |
| integer operator.greater | 1,024 elements, int64 | 854.3 | 275.1 | 3.11× faster |
| argmin | 1,024 elements | 1,325.5 | 426.8 | 3.11× faster |
| flip | 3 elements | 477.0 | 153.5 | 3.11× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.2 | 391.4 | 3.11× faster |
| frombuffer.offset | 3 elements | 594.8 | 191.3 | 3.11× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 22,990.9 | 7,390.9 | 3.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 24,941.8 | 8,018.0 | 3.11× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,216.8 | 391.0 | 3.11× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,429.7 | 3,028.8 | 3.11× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,223.8 | 393.0 | 3.11× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 30,636.2 | 9,836.8 | 3.11× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,084.8 | 669.2 | 3.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,073.2 | 665.5 | 3.12× faster |
| integer operator.less equal | 1,024 elements, int64 | 857.7 | 275.3 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,093.4 | 350.8 | 3.12× faster |
| equal | 3 elements | 420.1 | 134.8 | 3.12× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,938.5 | 5,433.2 | 3.12× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,707.5 | 547.5 | 3.12× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,213.7 | 389.1 | 3.12× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 873,490.5 | 279,951.5 | 3.12× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,620.0 | 8,210.0 | 3.12× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 947.2 | 303.5 | 3.12× faster |
| Output reuse: invert | 8 × 3, int64 | 365.2 | 117.0 | 3.12× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,237.1 | 396.1 | 3.12× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 398,004.5 | 127,363.8 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,600.0 | 3.13× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,306.2 | 418.0 | 3.13× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,108.6 | 1,314.1 | 3.13× faster |
| squeeze | 1 × 3 | 375.2 | 120.0 | 3.13× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,286.3 | 411.3 | 3.13× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,102.3 | 352.3 | 3.13× faster |
| flip | 1,024 elements | 478.0 | 152.7 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,350.0 | 8,100.1 | 3.13× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 7, float64 | 444,380.0 | 141,942.0 | 3.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,600.0 | 3,700.0 | 3.14× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,082.8 | 345.3 | 3.14× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 157,000.0 | 50,066.7 | 3.14× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 989.8 | 315.6 | 3.14× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,945,860.0 | 939,080.0 | 3.14× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,214.3 | 1,980.2 | 3.14× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,282.0 | 408.5 | 3.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 988.7 | 314.8 | 3.14× faster |
| integer operator.invert | 3 elements, int64 | 403.5 | 128.5 | 3.14× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 431,780.0 | 137,420.0 | 3.14× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,065.0 | 2,885.0 | 3.14× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.2 | 419.1 | 3.14× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,200.0 | 700.0 | 3.14× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,407.0 | 447.7 | 3.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,216.0 | 386.7 | 3.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,403.9 | 1,082.4 | 3.14× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 160,033.3 | 50,833.3 | 3.15× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,587.3 | 2,726.0 | 3.15× faster |
| logical or | 3 elements | 428.9 | 136.1 | 3.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,125.0 | 8,290.0 | 3.15× faster |
| frombuffer.offset | 1,024 elements | 599.2 | 190.0 | 3.15× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,089.5 | 345.3 | 3.15× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,974.8 | 2,527.2 | 3.16× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,163.7 | 368.8 | 3.16× faster |
| Arguments: diag offset | 512 × 3, float64 | 1,105.0 | 350.0 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,245.7 | 394.5 | 3.16× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 21,179.7 | 6,707.0 | 3.16× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 12,544.3 | 3,972.0 | 3.16× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,478.5 | 2,050.5 | 3.16× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 177,670.8 | 56,233.8 | 3.16× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,700.0 | 5,600.0 | 3.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,334.4 | 421.9 | 3.16× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,163.5 | 683.5 | 3.17× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,209.2 | 382.0 | 3.17× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 22,854.5 | 7,218.2 | 3.17× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 14,900.0 | 4,700.0 | 3.17× faster |
| fliplr | 3 elements | 412.5 | 130.0 | 3.17× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,049,920.0 | 330,800.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,020.3 | 321.1 | 3.18× faster |
| vecdot | 1,024 elements | 955.0 | 300.5 | 3.18× faster |
| Array method: prod | 1,024 elements | 1,866.5 | 586.7 | 3.18× faster |
| round.decimals | 1,024 elements | 4,082.2 | 1,283.0 | 3.18× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,607,420.0 | 1,760,940.0 | 3.18× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,941.8 | 3,436.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,447.3 | 454.3 | 3.19× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,244.9 | 390.6 | 3.19× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| divide: rank 2, column divisor, allocate | 2,048 × 3, float64 | 21,584.0 | 6,770.0 | 3.19× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,216.0 | 381.3 | 3.19× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 3,959.2 | 1,241.2 | 3.19× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 3,020,100.0 | 946,820.0 | 3.19× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 4,852.0 | 1,520.7 | 3.19× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,379.3 | 432.0 | 3.19× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 468,241.3 | 146,576.7 | 3.19× faster |
| Output reuse: concatenate | 8 × 3, float64 | 927.3 | 290.2 | 3.19× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 852.6 | 266.8 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,071.9 | 335.2 | 3.20× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,430.0 | 2,010.0 | 3.20× faster |
| Arguments: bincount minlength | 512 elements | 1,120.0 | 350.0 | 3.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 357,165.7 | 111,548.3 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.1 | 441.4 | 3.20× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,614,840.0 | 1,752,100.0 | 3.20× faster |
| integer operator.negative | 3 elements, int64 | 416.2 | 129.8 | 3.21× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,237.5 | 385.9 | 3.21× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,326.2 | 413.3 | 3.21× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 468,347.7 | 145,856.5 | 3.21× faster |
| Output reuse: divide: rank 2, column divisor, separate | 2,048 × 3, float64 | 21,480.0 | 6,688.0 | 3.21× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 6,533.3 | 2,033.3 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 1,400.0 | 3.21× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 845.3 | 262.5 | 3.22× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 802,360.0 | 248,820.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,539.1 | 1,717.6 | 3.22× faster |
| Output reuse: fabs | 8 × 3, float64 | 388.8 | 120.5 | 3.23× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,742.2 | 539.8 | 3.23× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,323.8 | 410.2 | 3.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,171.1 | 982.0 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,950.0 | 3,699.9 | 3.23× faster |
| operator.divmod | 1,024 elements | 8,914.8 | 2,757.6 | 3.23× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,201,400.0 | 371,480.0 | 3.23× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,894.7 | 4,914.6 | 3.23× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,800.0 | 4,571.4 | 3.24× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,168.8 | 1,287.3 | 3.24× faster |
| around.decimals | 1,024 elements | 4,122.8 | 1,273.0 | 3.24× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 418,530.3 | 129,043.3 | 3.24× faster |
| bitwise and | 3 elements | 402.5 | 124.0 | 3.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,355.9 | 417.2 | 3.25× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| bitwise xor | 3 elements | 404.8 | 124.5 | 3.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,722.7 | 1,452.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,110.9 | 341.4 | 3.25× faster |
| integer equal | 3 elements, int64 | 408.9 | 125.7 | 3.25× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 21,736.4 | 6,672.7 | 3.26× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,210.9 | 984.0 | 3.26× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 457,900.0 | 140,320.0 | 3.26× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,550.5 | 1,087.5 | 3.26× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,426,215.5 | 436,444.5 | 3.27× faster |
| fliplr | 1,024 elements | 417.5 | 127.8 | 3.27× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 8, float64 | 458,790.0 | 140,350.0 | 3.27× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 9,212.2 | 2,817.5 | 3.27× faster |
| Output reuse: isinf | 8 × 3, float64 | 378.5 | 115.8 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,100.0 | 3,700.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| integer divmod | 1,024 elements, int64 | 8,900.0 | 2,719.2 | 3.27× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,953.5 | 902.0 | 3.27× faster |
| not equal | 3 elements | 420.2 | 128.3 | 3.27× faster |
| Contour: flatnonzero sparse | 4,096 elements | 1,733.3 | 529.2 | 3.28× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,413.3 | 431.3 | 3.28× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,526,051.0 | 465,570.8 | 3.28× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,006.2 | 3,357.5 | 3.28× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,114.1 | 339.8 | 3.28× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,321.9 | 403.1 | 3.28× faster |
| integer multiply | 3 elements, int64 | 404.3 | 123.2 | 3.28× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,833.6 | 1,168.0 | 3.28× faster |
| integer subtract | 3 elements, int64 | 402.8 | 122.6 | 3.29× faster |
| integer add | 3 elements, int64 | 396.7 | 120.7 | 3.29× faster |
| Output reuse: square | 99 × 331, float64, column-major input and output | 9,515.6 | 2,894.9 | 3.29× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 24,300.0 | 7,390.9 | 3.29× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,393.5 | 423.8 | 3.29× faster |
| greater equal | 3 elements | 438.9 | 133.4 | 3.29× faster |
| integer not equal | 3 elements, int64 | 411.7 | 125.1 | 3.29× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,950.0 | 1,200.0 | 3.29× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,440,489.7 | 437,447.0 | 3.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,392.6 | 422.7 | 3.29× faster |
| integer greater equal | 3 elements, int64 | 411.6 | 124.9 | 3.30× faster |
| Output reuse: sum | 512 × 3, float64 | 7,284.5 | 2,210.5 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,174.2 | 356.2 | 3.30× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 11,858.6 | 3,597.7 | 3.30× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,776.5 | 2,660.5 | 3.30× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,503.1 | 1,364.8 | 3.30× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 6,654.2 | 2,016.7 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,900.0 | 3,600.0 | 3.31× faster |
| integer greater | 3 elements, int64 | 411.7 | 124.5 | 3.31× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,306.2 | 394.9 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| eye | 32 × 32 | 1,592.5 | 481.0 | 3.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,393.7 | 1,025.0 | 3.31× faster |
| nanmax | 1,024 elements, finite/NaN | 3,442.8 | 1,039.0 | 3.31× faster |
| less | 3 elements | 419.1 | 126.5 | 3.31× faster |
| greater | 3 elements | 436.6 | 131.7 | 3.32× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,299.9 | 1,900.0 | 3.32× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,299.9 | 1,900.0 | 3.32× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 3, float64 | 356,950.0 | 107,596.0 | 3.32× faster |
| diag | 3 elements | 1,168.8 | 352.3 | 3.32× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 20,709.1 | 6,236.4 | 3.32× faster |
| right shift | 3 elements | 406.2 | 122.3 | 3.32× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,326.2 | 399.2 | 3.32× faster |
| less equal | 3 elements | 420.6 | 126.6 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,344.5 | 404.7 | 3.32× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,316.4 | 396.1 | 3.32× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,300.0 | 4,000.0 | 3.32× faster |
| bool | scalar 1,024 | 297.0 | 89.3 | 3.33× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 24,081.8 | 7,236.4 | 3.33× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,090.0 | 2,130.0 | 3.33× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,424,073.5 | 427,402.5 | 3.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 449.9 | 3.33× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 108,600.0 | 32,566.7 | 3.33× faster |
| Output reuse: divide: rank 2, column divisor, separate | 100,000 × 3, float64 | 998,712.0 | 299,410.0 | 3.34× faster |
| bool | scalar 3 | 303.0 | 90.8 | 3.34× faster |
| Output reuse: sqrt | 99 × 331, float64, column-major input and output | 22,034.8 | 6,597.8 | 3.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,405.5 | 1,019.5 | 3.34× faster |
| Output reuse: divide: rank 3, column divisor, separate | 1,000 × 100 × 3, float64 | 999,748.0 | 299,304.0 | 3.34× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,109.4 | 332.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,700.0 | 3,500.0 | 3.34× faster |
| integer less equal | 3 elements, int64 | 420.0 | 125.7 | 3.34× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,228.8 | 2,160.2 | 3.35× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,046.2 | 312.3 | 3.35× faster |
| logical and: int64 / int scalar | 10,000 elements | 16,726.5 | 4,989.8 | 3.35× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 16,066.0 | 4,791.5 | 3.35× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,331.0 | 695.0 | 3.35× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,749.3 | 1,117.5 | 3.36× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 9,397.5 | 2,800.8 | 3.36× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 9,646.9 | 2,873.9 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,900.0 | 3.36× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,823.5 | 1,138.2 | 3.36× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 41,697.2 | 12,411.7 | 3.36× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,195.5 | 1,248.3 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 74,875.7 | 22,243.7 | 3.37× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,222.0 | 363.0 | 3.37× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 356,764.8 | 105,920.5 | 3.37× faster |
| integer pow | 3 elements, int64 | 411.9 | 122.3 | 3.37× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,785.8 | 1,123.5 | 3.37× faster |
| integer power | 3 elements, int64 | 412.1 | 122.3 | 3.37× faster |
| integer less | 3 elements, int64 | 422.7 | 125.4 | 3.37× faster |
| left shift | 3 elements | 408.9 | 121.2 | 3.37× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,226.5 | 363.0 | 3.38× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 177,666.7 | 52,566.6 | 3.38× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 11,834.5 | 3,500.5 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,450.0 | 428.1 | 3.39× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 22,233.9 | 6,564.7 | 3.39× faster |
| diff | 3 elements | 2,072.2 | 611.5 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,900.0 | 4,100.0 | 3.39× faster |
| divmod | 1,024 elements | 14,342.0 | 4,230.4 | 3.39× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,332.4 | 393.0 | 3.39× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.5 | 396.5 | 3.39× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 21,777.5 | 6,418.7 | 3.39× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,960.5 | 1,165.6 | 3.40× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 6, float64 | 683,996.0 | 201,212.0 | 3.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| logical and: int64 / int scalar first | 10,000 elements | 16,309.8 | 4,795.7 | 3.40× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 9,466.9 | 2,782.4 | 3.40× faster |
| integer operator.not equal | 1,024 elements, int64 | 805.5 | 236.7 | 3.40× faster |
| bitwise or | 3 elements | 424.7 | 124.8 | 3.40× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 153,886.5 | 45,214.3 | 3.40× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,445,290.0 | 424,580.0 | 3.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,778.5 | 1,697.3 | 3.40× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 852.3 | 250.2 | 3.41× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,157.8 | 339.8 | 3.41× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,560.3 | 2,219.0 | 3.41× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,560,500.0 | 457,760.0 | 3.41× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 3,329.8 | 976.0 | 3.41× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 6,958.5 | 2,038.0 | 3.41× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 8,757.8 | 2,559.0 | 3.42× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 510.9 | 149.2 | 3.42× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,150.0 | 5,300.0 | 3.42× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 699.9 | 3.43× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 34,300.0 | 10,000.0 | 3.43× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 498.4 | 145.3 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,550.0 | 3,950.0 | 3.43× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 9,727.0 | 2,835.5 | 3.43× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 21,418.2 | 6,236.4 | 3.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,172.7 | 341.4 | 3.43× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 17,838.0 | 5,192.5 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,400.0 | 3,900.0 | 3.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 647.8 | 188.3 | 3.44× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,644.0 | 1,930.5 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,397.3 | 405.5 | 3.45× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,576.3 | 2,487.8 | 3.45× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,100.0 | 5,250.0 | 3.45× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 22,804.4 | 6,604.3 | 3.45× faster |
| Output reuse: fmin | 8 × 3, float64 | 656.3 | 190.0 | 3.45× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,417.0 | 699.0 | 3.46× faster |
| integer multiply | 1,024 elements, int64 | 1,094.7 | 316.6 | 3.46× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,075.8 | 2,623.3 | 3.46× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,369.5 | 395.7 | 3.46× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,335.9 | 385.9 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| Output reuse: argmin | 8 × 3, float64 | 993.5 | 286.5 | 3.47× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 16,632.7 | 4,795.3 | 3.47× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,319.5 | 380.2 | 3.47× faster |
| Output reuse: add | 99 × 331, float64, column-major input and output | 12,106.4 | 3,488.2 | 3.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,281.2 | 1,232.8 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,599.9 | 1,900.0 | 3.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,050.0 | 590.0 | 3.47× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 11,891.0 | 3,419.7 | 3.48× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 920.9 | 264.8 | 3.48× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,116.8 | 321.1 | 3.48× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,709.0 | 1,639.8 | 3.48× faster |
| 2D vector addition | indexed row, tuple as right operand | 948.2 | 272.3 | 3.48× faster |
| integer floor divide | 1,024 elements, int64 | 7,775.8 | 2,229.9 | 3.49× faster |
| isneginf | 1,024 elements | 2,375.8 | 681.2 | 3.49× faster |
| count nonzero | 1,024 elements | 1,029.0 | 295.0 | 3.49× faster |
| random.rand | 3 elements | 715.3 | 205.0 | 3.49× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 3,973.7 | 1,138.6 | 3.49× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,283.5 | 2,085.3 | 3.49× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.8 | 386.7 | 3.49× faster |
| mod | 3 elements | 465.1 | 133.1 | 3.49× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 912.4 | 260.9 | 3.50× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 381.2 | 109.0 | 3.50× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,370.0 | 391.5 | 3.50× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| divide: rank 1, same shape, allocate | 300,000, float64 | 548,798.0 | 156,804.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,550.0 | 3,300.0 | 3.50× faster |
| in-place left shift | 1,024 elements | 1,400.0 | 400.0 | 3.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 514.1 | 146.9 | 3.50× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 56,855.2 | 16,228.8 | 3.50× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,846.6 | 2,810.5 | 3.50× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 9,632.1 | 2,746.8 | 3.51× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,700.2 | 2,193.5 | 3.51× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 8,049.2 | 2,292.0 | 3.51× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,499.9 | 1,850.0 | 3.51× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,160.5 | 330.2 | 3.51× faster |
| integer operator.positive | 3 elements, int64 | 406.4 | 115.6 | 3.51× faster |
| sort | 3 elements, non-monotonic | 1,036.0 | 294.7 | 3.51× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,450.0 | 3.52× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 9,939.8 | 2,825.1 | 3.52× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,124.6 | 319.5 | 3.52× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,445.0 | 3,535.0 | 3.52× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 5,043.9 | 1,431.6 | 3.52× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 542,780.0 | 154,020.0 | 3.52× faster |
| random.uniform | 1,024 elements | 9,480.5 | 2,690.0 | 3.52× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 166,315.0 | 47,189.7 | 3.52× faster |
| Array method: prod | 3 elements | 791.3 | 224.5 | 3.52× faster |
| divide: rank 3, same shape, allocate | 1,000 × 100 × 3, float64 | 552,180.0 | 156,570.0 | 3.53× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,788.0 | 2,208.0 | 3.53× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,471.5 | 1,834.5 | 3.53× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,789.0 | 1,639.0 | 3.53× faster |
| Column-major output: square | 128 × 256, float64, transposed | 11,388.2 | 3,222.7 | 3.53× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,949.9 | 1,400.0 | 3.54× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,450.0 | 410.0 | 3.54× faster |
| 3D vector addition | indexed row, tuple as right operand | 991.0 | 280.2 | 3.54× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,393.5 | 393.7 | 3.54× faster |
| bitwise invert | 1,024 elements | 973.8 | 275.0 | 3.54× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,665.7 | 2,727.9 | 3.54× faster |
| diag | 32 elements | 1,601.0 | 451.2 | 3.55× faster |
| 2D vector addition | indexed row, tuple as left operand | 930.4 | 262.1 | 3.55× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,467.2 | 413.3 | 3.55× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,685.5 | 1,319.5 | 3.55× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,400.0 | 4,900.0 | 3.55× faster |
| integer operator.absolute | 3 elements, int64 | 422.5 | 118.9 | 3.55× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,101,880.0 | 309,920.0 | 3.56× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,089.8 | 306.3 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 954.9 | 268.3 | 3.56× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,450.0 | 4,899.9 | 3.56× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,581.5 | 1,286.2 | 3.56× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 478,120.0 | 134,200.0 | 3.56× faster |
| invert | 1,024 elements | 991.1 | 278.1 | 3.56× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,408.8 | 956.1 | 3.57× faster |
| bincount | 1,024 elements | 1,537.3 | 431.0 | 3.57× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,010.7 | 283.3 | 3.57× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,726.8 | 1,885.0 | 3.57× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,537.8 | 3,513.2 | 3.57× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 166,765.3 | 46,717.7 | 3.57× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,389.5 | 949.1 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,500.0 | 980.0 | 3.57× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,062,200.0 | 297,260.0 | 3.57× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 1,650.0 | 3.58× faster |
| cumsum | 1,024 elements | 4,010.5 | 1,121.5 | 3.58× faster |
| ptp | 1,024 elements | 2,850.0 | 796.5 | 3.58× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,817.5 | 1,625.0 | 3.58× faster |
| integer subtract | 1,024 elements, int64 | 1,081.5 | 301.9 | 3.58× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,579.3 | 440.8 | 3.58× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,675.7 | 2,142.0 | 3.58× faster |
| Array method: max | 3 elements | 662.4 | 184.8 | 3.58× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 940.8 | 262.4 | 3.58× faster |
| operator.floordiv | 1,024 elements | 7,878.7 | 2,197.3 | 3.59× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 4,008.8 | 1,117.5 | 3.59× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 960.7 | 267.7 | 3.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,200.0 | 3,950.0 | 3.59× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,731.6 | 1,316.0 | 3.60× faster |
| 3D vector unary plus | pre-existing rows | 394.6 | 109.7 | 3.60× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 511,040.0 | 142,120.0 | 3.60× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,168.0 | 881.0 | 3.60× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,157.3 | 1,155.3 | 3.60× faster |
| remainder | 3 elements | 455.6 | 126.6 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| in-place right shift | 1,024 elements | 1,800.0 | 500.0 | 3.60× faster |
| ix | 1,024 elements | 2,078.4 | 577.2 | 3.60× faster |
| 2D vector unary plus | pre-existing rows | 395.3 | 109.7 | 3.60× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 168,815.7 | 46,846.3 | 3.60× faster |
| bitwise not | 1,024 elements | 991.1 | 274.6 | 3.61× faster |
| Array method: sum | 1,024 elements | 914.8 | 253.4 | 3.61× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,292.0 | 910.0 | 3.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,870.5 | 1,346.3 | 3.62× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 5,951.6 | 1,643.8 | 3.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,793.8 | 495.3 | 3.62× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,920.0 | 530.0 | 3.62× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 5, float64 | 390,634.0 | 107,786.0 | 3.62× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,205.0 | 883.0 | 3.63× faster |
| Array method: min | 3 elements | 665.5 | 183.3 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,800.0 | 3,800.0 | 3.63× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 27,280.8 | 7,511.2 | 3.63× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 976.8 | 268.9 | 3.63× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,357.0 | 924.0 | 3.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,510.5 | 1,241.4 | 3.63× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,068.0 | 293.7 | 3.64× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,253.5 | 344.5 | 3.64× faster |
| distance | 1,024 elements | 2,625.4 | 721.4 | 3.64× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,251.6 | 343.7 | 3.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,200.0 | 3,900.0 | 3.64× faster |
| integer add | 1,024 elements, int64 | 1,098.9 | 301.8 | 3.64× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,181,937.5 | 324,529.5 | 3.64× faster |
| bitwise xor | 1,024 elements | 1,008.2 | 276.7 | 3.64× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 11,731.4 | 3,218.4 | 3.65× faster |
| 3D vector addition | indexed row, tuple as left operand | 963.6 | 264.3 | 3.65× faster |
| sign | 1,024 elements | 1,486.5 | 407.7 | 3.65× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 1,700.0 | 3.65× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 5,150.9 | 1,412.3 | 3.65× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,124.3 | 308.0 | 3.65× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,390.7 | 5,306.5 | 3.65× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,919.0 | 1,615.5 | 3.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 900.0 | 3.67× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 900.0 | 3.67× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,300.0 | 900.0 | 3.67× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,994.7 | 1,361.5 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 936.7 | 255.3 | 3.67× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,325.4 | 360.9 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 971.9 | 264.3 | 3.68× faster |
| bitwise and | 1,024 elements | 1,003.8 | 272.9 | 3.68× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 154,684.0 | 42,055.8 | 3.68× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,228.5 | 333.7 | 3.68× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,004.3 | 272.8 | 3.68× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,030.0 | 823.0 | 3.68× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,942.7 | 2,156.7 | 3.68× faster |
| 2D vector negation | pre-existing rows | 407.9 | 110.8 | 3.68× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,230.8 | 334.0 | 3.68× faster |
| vstack | 1,024 elements | 2,912.5 | 790.2 | 3.69× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,800.0 | 3,200.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,600.0 | 3.69× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,685.5 | 457.0 | 3.69× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,477.5 | 3,382.1 | 3.69× faster |
| count nonzero | 128 values, packed bool | 267.5 | 72.5 | 3.69× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,087.2 | 294.7 | 3.69× faster |
| ix | 3 elements | 2,064.7 | 559.4 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,550.0 | 3,400.0 | 3.69× faster |
| array equiv | 3 elements | 1,941.2 | 525.2 | 3.70× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 3,046.0 | 824.0 | 3.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,330.0 | 900.0 | 3.70× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,161.4 | 1,124.6 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,600.0 | 3,400.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 12,600.0 | 3,400.0 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,500.0 | 3,099.9 | 3.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,049.2 | 282.8 | 3.71× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 514,532.0 | 138,637.0 | 3.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,267.6 | 341.4 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,184.4 | 588.3 | 3.71× faster |
| 3D vector negation | pre-existing rows | 406.3 | 109.4 | 3.71× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 350.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,507,800.0 | 674,900.0 | 3.72× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 13,402.4 | 3,606.6 | 3.72× faster |
| rollaxis | 16 × 64 | 715.8 | 192.5 | 3.72× faster |
| broadcast arrays | 3 elements | 1,290.2 | 347.0 | 3.72× faster |
| integer operator.equal | 1,024 elements, int64 | 834.3 | 224.1 | 3.72× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,675.0 | 450.0 | 3.72× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,954.4 | 1,061.4 | 3.73× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,550.0 | 3,100.0 | 3.73× faster |
| broadcast arrays | 1,024 elements | 1,330.0 | 356.3 | 3.73× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 548.4 | 146.9 | 3.73× faster |
| Array protocol: reversed | 1,024 int64 elements | 30,764.0 | 8,237.5 | 3.73× faster |
| array equiv | 1,024 elements | 2,664.5 | 713.0 | 3.74× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,070.8 | 1,356.0 | 3.74× faster |
| array equal | 1,024 elements | 2,101.0 | 561.2 | 3.74× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,023,799.7 | 273,474.5 | 3.74× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 5, float64 | 627,188.0 | 167,524.0 | 3.74× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,183,500.0 | 850,040.0 | 3.75× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,080.0 | 822.0 | 3.75× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,048.0 | 279.7 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 1,600.0 | 3.75× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,015.0 | 270.3 | 3.75× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,289.0 | 876.0 | 3.75× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,369.5 | 364.7 | 3.75× faster |
| Output reuse: divide: rank 2, column divisor, left | 2,048 × 3, float64 | 21,476.0 | 5,718.0 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,650.0 | 3.76× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 34,200.0 | 9,087.5 | 3.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,133.6 | 831.6 | 3.77× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,224.6 | 1,121.1 | 3.77× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| divide: rank 2, same shape, allocate | 100,000 × 3, float64 | 557,834.0 | 147,986.0 | 3.77× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 34,475.0 | 9,137.5 | 3.77× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 3,196.0 | 847.0 | 3.77× faster |
| intp | scalar 1,024 | 341.5 | 90.5 | 3.77× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 972.3 | 257.6 | 3.77× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 10,545.2 | 2,793.3 | 3.78× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,059,054.0 | 280,440.0 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,181.6 | 312.5 | 3.78× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 26,066.2 | 6,879.7 | 3.79× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,286.0 | 867.0 | 3.79× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,607.0 | 951.6 | 3.79× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,033.2 | 1,590.5 | 3.79× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 551,980.0 | 145,400.0 | 3.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,112.9 | 1,082.8 | 3.80× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,599.7 | 2,264.0 | 3.80× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 7,760.5 | 2,043.0 | 3.80× faster |
| sort | 64 × 64, bool, strided axis 0 | 24,870.0 | 6,540.5 | 3.80× faster |
| arange | 1,024 elements | 809.6 | 212.8 | 3.80× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 51,980.0 | 13,640.0 | 3.81× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,099.9 | 1,600.0 | 3.81× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,562.5 | 934.4 | 3.81× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,191.8 | 1,099.2 | 3.81× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 6, float64 | 420,632.0 | 110,300.0 | 3.81× faster |
| Output reuse: invert | 512 × 3, int64 | 1,150.0 | 301.5 | 3.81× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,170.5 | 2,661.7 | 3.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,328.1 | 869.9 | 3.83× faster |
| Arguments: take clip | 8 × 3, float64 | 1,148.0 | 300.0 | 3.83× faster |
| rollaxis | 1 × 3 | 727.3 | 190.0 | 3.83× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 34,362.5 | 8,975.0 | 3.83× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,878.9 | 2,056.1 | 3.83× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 162,080.2 | 42,293.0 | 3.83× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,333.2 | 1,912.5 | 3.83× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 7,349.5 | 1,916.5 | 3.83× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 4,010.5 | 1,045.6 | 3.84× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,328.0 | 867.0 | 3.84× faster |
| Output reuse: add | 8 × 3, float64 | 652.7 | 170.0 | 3.84× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,943.9 | 2,068.4 | 3.84× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 7,370.5 | 1,918.0 | 3.84× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,755.2 | 2,017.3 | 3.84× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,088.0 | 803.0 | 3.85× faster |
| Arguments: full dtype | 8 × 3, int64 | 1,054.0 | 274.0 | 3.85× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,117.0 | 810.0 | 3.85× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,080.5 | 280.5 | 3.85× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,005.0 | 780.0 | 3.85× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,580.0 | 410.0 | 3.85× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,060.5 | 1,053.5 | 3.85× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 180,154.5 | 46,734.0 | 3.85× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,972.2 | 770.5 | 3.86× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,361.0 | 871.0 | 3.86× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 560.9 | 145.3 | 3.86× faster |
| Column-major output: square | 99 × 331, float64, transposed | 11,171.4 | 2,891.2 | 3.86× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,119.3 | 2,100.8 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,213.3 | 572.7 | 3.86× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 4,983.1 | 1,289.2 | 3.87× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 3,212.0 | 831.0 | 3.87× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 61,240.5 | 15,843.5 | 3.87× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,513.5 | 391.5 | 3.87× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 3, float64 | 355,844.0 | 92,004.0 | 3.87× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,642.1 | 1,200.0 | 3.87× faster |
| int64 | scalar 3 | 339.7 | 87.7 | 3.87× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,165.0 | 2,623.5 | 3.87× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 182,264.5 | 47,037.5 | 3.87× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,118.8 | 804.7 | 3.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,300.0 | 3.88× faster |
| int64 | scalar 1,024 | 338.5 | 87.2 | 3.88× faster |
| amax | 1,024 elements | 1,540.5 | 397.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 11,650.0 | 3,000.0 | 3.88× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,499.2 | 900.4 | 3.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,309.0 | 336.7 | 3.89× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 813,353.5 | 209,199.2 | 3.89× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,147.4 | 3,123.6 | 3.89× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,269.0 | 326.2 | 3.89× faster |
| 2D vector addition | existing row, tuple as right operand | 750.7 | 193.0 | 3.89× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,731.6 | 959.0 | 3.89× faster |
| intp | scalar 3 | 350.2 | 90.0 | 3.89× faster |
| Output reuse: divide | 8 × 3, float64 | 605.5 | 155.5 | 3.89× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 5,939.8 | 1,524.0 | 3.90× faster |
| Array method: all | 1,024 elements | 2,439.3 | 625.6 | 3.90× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 1,950.0 | 500.0 | 3.90× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 7,320.0 | 1,876.0 | 3.90× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,226.2 | 314.1 | 3.90× faster |
| copy | 3 elements | 532.0 | 136.3 | 3.90× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 158,732.7 | 40,616.0 | 3.91× faster |
| operator.left shift | 3 elements | 453.4 | 116.0 | 3.91× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,631.6 | 1,184.2 | 3.91× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 4, float64 | 557,044.0 | 142,164.0 | 3.92× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,501.0 | 2,169.5 | 3.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 843.7 | 215.1 | 3.92× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 46,700.0 | 11,900.0 | 3.92× faster |
| searchsorted | 1,024 elements | 16,010.7 | 4,077.8 | 3.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,898.0 | 1,245.7 | 3.93× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,740.0 | 2,731.3 | 3.93× faster |
| Output reuse: divide: rank 3, column divisor, left | 1,000 × 100 × 3, float64 | 994,340.0 | 252,738.0 | 3.93× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,120.5 | 2,064.0 | 3.93× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,847.4 | 1,993.0 | 3.94× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,300.0 | 1,600.0 | 3.94× faster |
| Column-major output: add | 99 × 331, float64, transposed | 13,295.2 | 3,375.3 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 13,400.0 | 3,400.0 | 3.94× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,052,360.0 | 1,279,960.0 | 3.95× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,282.0 | 831.0 | 3.95× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,280.0 | 830.0 | 3.95× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 893,502.5 | 226,097.3 | 3.95× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 36,312.5 | 9,175.0 | 3.96× faster |
| Output reuse: subtract | 8 × 3, float64 | 612.5 | 154.8 | 3.96× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 8,303.5 | 2,096.5 | 3.96× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,257.7 | 2,588.0 | 3.96× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 8,033.3 | 2,026.3 | 3.96× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,789.5 | 1,963.2 | 3.97× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,277.3 | 321.9 | 3.97× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,148.0 | 2,554.2 | 3.97× faster |
| Output reuse: multiply | 8 × 3, float64 | 604.2 | 152.0 | 3.98× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 469,000.0 | 117,900.0 | 3.98× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 571.9 | 143.7 | 3.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,394.5 | 1,355.0 | 3.98× faster |
| Output reuse: divide: rank 2, column divisor, left | 100,000 × 3, float64 | 1,008,554.0 | 253,272.0 | 3.98× faster |
| Array protocol: iter | 1,024 int64 elements | 31,505.0 | 7,896.9 | 3.99× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 868.5 | 217.5 | 3.99× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,488.3 | 873.2 | 3.99× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,371.1 | 1,093.8 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,920.0 | 480.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 300.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 699.9 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 699.9 | 4.00× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,525,420.0 | 630,540.0 | 4.01× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 7,264.9 | 1,810.5 | 4.01× faster |
| Output reuse: maximum | 8 × 3, float64 | 628.0 | 156.5 | 4.01× faster |
| allclose | 1,024 elements | 22,180.0 | 5,516.8 | 4.02× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,545.0 | 881.0 | 4.02× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 8,419.3 | 2,091.2 | 4.03× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 7,224.6 | 1,793.0 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,700.0 | 3,400.0 | 4.03× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,870.2 | 712.3 | 4.03× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 466,580.0 | 115,760.0 | 4.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,191.4 | 295.6 | 4.03× faster |
| integer operator.invert | 1,024 elements, int64 | 1,035.2 | 256.8 | 4.03× faster |
| bitwise or | 1,024 elements | 1,096.4 | 271.9 | 4.03× faster |
| positive | 1,024 elements | 787.4 | 195.3 | 4.03× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 60,850.3 | 15,090.5 | 4.03× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,855.0 | 460.0 | 4.03× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 8,336.8 | 2,066.7 | 4.03× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 60,401.8 | 14,968.7 | 4.04× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,380.0 | 1,085.0 | 4.04× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 818,035.7 | 202,483.5 | 4.04× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,998.5 | 1,979.2 | 4.04× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,254.7 | 310.2 | 4.05× faster |
| integer operator.add | 1,024 elements, int64 | 1,170.9 | 289.4 | 4.05× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 11,196.7 | 2,767.4 | 4.05× faster |
| amin | 1,024 elements | 1,540.1 | 379.8 | 4.06× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 5,168.5 | 1,273.5 | 4.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,899.9 | 1,700.0 | 4.06× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 36,687.5 | 9,025.0 | 4.07× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,042,620.0 | 1,240,280.0 | 4.07× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,100.0 | 1,500.0 | 4.07× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,172.2 | 288.3 | 4.07× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,945.6 | 970.2 | 4.07× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,180.7 | 290.0 | 4.07× faster |
| Array method: any | 3 elements | 1,541.5 | 378.0 | 4.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,057.8 | 259.4 | 4.08× faster |
| divmod | 3 elements | 1,124.3 | 275.2 | 4.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 640.5 | 156.8 | 4.09× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 13,500.0 | 3,300.0 | 4.09× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 515,785.2 | 126,029.0 | 4.09× faster |
| Output reuse: round | 512 × 3, float64 | 1,599.8 | 390.8 | 4.09× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,478.2 | 2,069.7 | 4.10× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,680.0 | 410.0 | 4.10× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,240.0 | 790.0 | 4.10× faster |
| isposinf | 1,024 elements | 2,955.0 | 719.7 | 4.11× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 532.5 | 129.5 | 4.11× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 250,180.0 | 60,780.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.1 | 1,700.0 | 4.12× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,200.0 | 1,020.0 | 4.12× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 604,479.5 | 146,794.5 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,272.7 | 309.0 | 4.12× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,154.7 | 1,736.7 | 4.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,600.0 | 3,300.0 | 4.12× faster |
| array equal | 3 elements | 1,565.2 | 379.7 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,214.5 | 537.1 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,257.8 | 304.7 | 4.13× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 36,900.0 | 8,937.5 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,150.0 | 2,700.0 | 4.13× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,166.0 | 2,461.0 | 4.13× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 624,620.0 | 151,200.0 | 4.13× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,265.2 | 306.2 | 4.13× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,190.0 | 530.0 | 4.13× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,257.4 | 304.3 | 4.13× faster |
| squared length | 128 values, stepped bool | 326.5 | 79.0 | 4.13× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 1,500.0 | 4.13× faster |
| Array protocol: iter | 3 int64 elements | 585.7 | 141.7 | 4.13× faster |
| vstack | 3 elements | 2,246.7 | 543.5 | 4.13× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,241.0 | 300.0 | 4.14× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 904,966.7 | 218,761.7 | 4.14× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,557.0 | 1,100.8 | 4.14× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 752.5 | 181.8 | 4.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| integer operator.add | 3 elements, int64 | 449.6 | 108.5 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,276.2 | 307.8 | 4.15× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 86,742.3 | 20,889.8 | 4.15× faster |
| Output reuse: positive | 512 × 3, float64 | 957.3 | 230.5 | 4.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 10,800.0 | 2,600.0 | 4.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 760.9 | 183.1 | 4.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,079.3 | 259.4 | 4.16× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,079.7 | 259.4 | 4.16× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,507.8 | 1,082.8 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,706.5 | 889.5 | 4.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,043.0 | 1,210.2 | 4.17× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 573,525.5 | 137,546.8 | 4.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,600.0 | 2,300.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,150.0 | 4.17× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,119.2 | 2,423.5 | 4.18× faster |
| operator.xor | 3 elements | 454.7 | 108.9 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,099.9 | 1,700.0 | 4.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.1 | 1,700.0 | 4.18× faster |
| integer operator.less equal | 3 elements, int64 | 459.6 | 110.0 | 4.18× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 865.8 | 207.2 | 4.18× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,400.0 | 2,250.0 | 4.18× faster |
| integer operator.less | 3 elements, int64 | 459.9 | 110.1 | 4.18× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,281.6 | 306.3 | 4.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,390.0 | 810.0 | 4.19× faster |
| integer operator.equal | 3 elements, int64 | 460.2 | 109.9 | 4.19× faster |
| integer operator.greater | 3 elements, int64 | 463.6 | 110.7 | 4.19× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 786,585.5 | 187,865.5 | 4.19× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 570,927.5 | 136,344.3 | 4.19× faster |
| trace | 32 × 32 | 1,298.7 | 310.0 | 4.19× faster |
| integer operator.not equal | 3 elements, int64 | 459.5 | 109.7 | 4.19× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,827.7 | 1,389.8 | 4.19× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,620.8 | 625.0 | 4.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,300.0 | 310.0 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 752.7 | 179.5 | 4.19× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,787.8 | 903.0 | 4.19× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,440.0 | 2,250.0 | 4.20× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 836,180.0 | 199,180.0 | 4.20× faster |
| integer divide | 3 elements, int64 | 951.9 | 226.7 | 4.20× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 575,130.0 | 136,960.5 | 4.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,299.9 | 1,500.0 | 4.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 782.1 | 186.2 | 4.20× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,295.7 | 5,067.6 | 4.20× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 574,610.5 | 136,735.2 | 4.20× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,993.0 | 4,994.9 | 4.20× faster |
| integer operator.greater equal | 3 elements, int64 | 462.1 | 109.9 | 4.20× faster |
| integer operator.bitwise and | 3 elements, int64 | 462.1 | 109.9 | 4.20× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,724.3 | 410.0 | 4.21× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,760.5 | 893.7 | 4.21× faster |
| copy | 1,024 elements | 889.5 | 211.0 | 4.22× faster |
| integer operator.subtract | 3 elements, int64 | 455.1 | 107.9 | 4.22× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,750.0 | 1,600.0 | 4.22× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,469.9 | 5,087.1 | 4.22× faster |
| identity | 2 × 2 | 1,629.2 | 386.0 | 4.22× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 3,567.0 | 845.0 | 4.22× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,690.0 | 400.0 | 4.22× faster |
| Output reuse: not equal | 8 × 3, float64 | 626.5 | 148.2 | 4.23× faster |
| integer operator.multiply | 3 elements, int64 | 454.4 | 107.5 | 4.23× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,650.0 | 1,100.0 | 4.23× faster |
| 3D vector addition | existing row, tuple as right operand | 787.9 | 186.2 | 4.23× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,014.7 | 1,893.3 | 4.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 469.1 | 110.7 | 4.24× faster |
| interp.unordered | 3 elements | 1,075.8 | 253.8 | 4.24× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 42,467.0 | 10,014.0 | 4.24× faster |
| arange: float dtype | 576 elements | 746.0 | 175.8 | 4.24× faster |
| 2D vector subtraction | existing row, tuple as left operand | 754.3 | 177.6 | 4.25× faster |
| linalg.det | 32 × 32 | 10,745.0 | 2,525.1 | 4.26× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,260.0 | 1,000.0 | 4.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,065.6 | 250.0 | 4.26× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,194.1 | 4,971.9 | 4.26× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,109.8 | 1,667.7 | 4.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 678.2 | 159.0 | 4.27× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,500.0 | 4.27× faster |
| integer true divide | 3 elements, int64 | 1,017.5 | 238.5 | 4.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,100.0 | 2,600.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,699.9 | 1,100.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,112.1 | 260.2 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 314.1 | 73.4 | 4.28× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 89,694.8 | 20,960.5 | 4.28× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,616.0 | 611.3 | 4.28× faster |
| operator.xor | 1,024 elements | 1,120.0 | 261.7 | 4.28× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 307.8 | 71.9 | 4.28× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,081.3 | 252.3 | 4.28× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 2, float64 | 334,898.0 | 78,158.0 | 4.28× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 5,999.9 | 1,400.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,500.0 | 350.0 | 4.29× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 470,362.3 | 109,740.5 | 4.29× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,317.6 | 307.0 | 4.29× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,505.2 | 1,980.7 | 4.29× faster |
| identity | 32 × 32 | 2,137.7 | 497.8 | 4.29× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 11,514.3 | 2,681.0 | 4.29× faster |
| Output reuse: equal | 8 × 3, float64 | 654.2 | 152.2 | 4.30× faster |
| divide: rank 2, column divisor, in-place | 35,937 × 2, float64 | 338,064.0 | 78,666.0 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 315.6 | 73.4 | 4.30× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,079.7 | 251.2 | 4.30× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,954.7 | 5,106.6 | 4.30× faster |
| determinant | 32 × 32 | 10,350.5 | 2,406.2 | 4.30× faster |
| Arguments: searchsorted right | 8 elements | 1,058.8 | 246.0 | 4.30× faster |
| interp | 3 elements | 1,076.0 | 250.0 | 4.30× faster |
| Contour: flatnonzero sparse | 2,048 elements | 1,473.2 | 342.3 | 4.30× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,159.5 | 1,894.7 | 4.31× faster |
| 2D vector addition | existing row, tuple as left operand | 752.3 | 174.7 | 4.31× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,437.2 | 1,726.7 | 4.31× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,275.0 | 760.0 | 4.31× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,583.5 | 599.5 | 4.31× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 303.1 | 70.3 | 4.31× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,075.0 | 249.2 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as right operand | 775.0 | 179.6 | 4.32× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,579.3 | 596.9 | 4.32× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 471,916.0 | 109,184.0 | 4.32× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,881.5 | 2,513.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 599.9 | 4.33× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,310,995.5 | 302,484.0 | 4.33× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,256.5 | 289.5 | 4.34× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,667.3 | 384.0 | 4.34× faster |
| copysign | 1,024 elements | 2,894.7 | 666.5 | 4.34× faster |
| bitwise or: rank 1, same shape, allocate | 300,000, int64 | 638,278.0 | 146,900.0 | 4.34× faster |
| 3D vector addition | existing row, tuple as left operand | 784.8 | 180.6 | 4.35× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,570.0 | 3,120.0 | 4.35× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 405,989.0 | 93,327.0 | 4.35× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,438.8 | 560.5 | 4.35× faster |
| cross | 1,024 × 3 | 26,257.5 | 6,028.6 | 4.36× faster |
| ravel multi index | 3 elements | 1,174.0 | 269.5 | 4.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.9 | 291.4 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 789.6 | 181.1 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 812.4 | 186.2 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,525.4 | 4,933.2 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,799.9 | 1,100.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 405,323.2 | 92,880.5 | 4.36× faster |
| equal | 1,024 elements | 1,317.0 | 301.6 | 4.37× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,386.8 | 317.5 | 4.37× faster |
| Output reuse: less | 8 × 3, float64 | 632.5 | 144.7 | 4.37× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,383.0 | 316.5 | 4.37× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 11,681.0 | 2,671.4 | 4.37× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,963.0 | 2,734.8 | 4.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,900.1 | 5,000.0 | 4.38× faster |
| Output reuse: less equal | 8 × 3, float64 | 643.0 | 146.7 | 4.38× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,127.8 | 257.0 | 4.39× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,630.0 | 827.0 | 4.39× faster |
| clip | 1,024 elements | 2,661.8 | 605.8 | 4.39× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 309.4 | 70.3 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.1 | 1,500.0 | 4.40× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,061.7 | 5,010.5 | 4.40× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,108.2 | 251.6 | 4.41× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,105.5 | 250.8 | 4.41× faster |
| bitwise xor: rank 1, same shape, allocate | 300,000, int64 | 662,686.0 | 150,308.0 | 4.41× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,700.1 | 2,200.0 | 4.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,344.9 | 1,211.3 | 4.41× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,940.4 | 893.0 | 4.41× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,729.0 | 2,429.2 | 4.42× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,865.0 | 1,780.0 | 4.42× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 725,219.5 | 164,103.2 | 4.42× faster |
| operator.right shift | 3 elements | 482.1 | 109.0 | 4.42× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,240.6 | 280.5 | 4.42× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,087.5 | 923.8 | 4.42× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,070.7 | 919.5 | 4.43× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,092.2 | 246.5 | 4.43× faster |
| rad2deg | 1,024 elements | 1,878.9 | 423.7 | 4.44× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,326.5 | 299.0 | 4.44× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 25,300.0 | 5,700.0 | 4.44× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,145.0 | 2,060.0 | 4.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,143.0 | 257.4 | 4.44× faster |
| diff | 1,024 elements | 2,943.0 | 662.7 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 312.5 | 70.3 | 4.44× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 616,814.5 | 138,697.7 | 4.45× faster |
| 3D vector subtraction | existing row, tuple as left operand | 798.4 | 179.4 | 4.45× faster |
| Output reuse: greater equal | 8 × 3, float64 | 636.5 | 143.0 | 4.45× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 816,714.3 | 183,384.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,500.0 | 1,010.0 | 4.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,400.0 | 4,800.0 | 4.46× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 63,867.5 | 14,320.5 | 4.46× faster |
| stack | 1,024 elements | 3,073.3 | 689.1 | 4.46× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,112.5 | 249.2 | 4.46× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 328,581.0 | 73,588.8 | 4.47× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,403.0 | 314.0 | 4.47× faster |
| 3D vector subtraction | existing row, tuple as right operand | 819.6 | 183.3 | 4.47× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,499.9 | 1,900.0 | 4.47× faster |
| Output reuse: greater | 8 × 3, float64 | 638.7 | 142.7 | 4.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,400.0 | 2,100.0 | 4.48× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,400.1 | 2,100.0 | 4.48× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,474.5 | 1,892.0 | 4.48× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 64,357.0 | 14,367.0 | 4.48× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,375.7 | 307.0 | 4.48× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,089.1 | 243.0 | 4.48× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 622,040.8 | 138,725.5 | 4.48× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,327.0 | 1,410.2 | 4.49× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 755.2 | 168.3 | 4.49× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,560.0 | 570.0 | 4.49× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 23,907.5 | 5,320.0 | 4.49× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 7,821.1 | 1,740.3 | 4.49× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,385.3 | 308.0 | 4.50× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 499,169.0 | 110,949.3 | 4.50× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 4,050.0 | 900.0 | 4.50× faster |
| full | 3 elements | 801.0 | 178.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| in-place subtract | 3 elements | 900.0 | 200.0 | 4.50× faster |
| in-place bitwise xor | 3 elements | 900.0 | 200.0 | 4.50× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,561.0 | 2,122.5 | 4.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,769.5 | 836.7 | 4.51× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,112.5 | 246.9 | 4.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,650.0 | 4,800.0 | 4.51× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,199.9 | 4,700.0 | 4.51× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 41,562.5 | 9,212.5 | 4.51× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,431.5 | 1,646.3 | 4.51× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 327,519.0 | 72,509.0 | 4.52× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,108.2 | 245.3 | 4.52× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,171.3 | 259.3 | 4.52× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,045.7 | 1,779.5 | 4.52× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 328,294.2 | 72,596.3 | 4.52× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 891,405.8 | 197,086.2 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,123.8 | 248.4 | 4.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,251.2 | 276.6 | 4.52× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,322.5 | 2,942.8 | 4.53× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,280.7 | 2,049.5 | 4.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,473.8 | 1,207.0 | 4.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,313.7 | 1,391.8 | 4.54× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 10,005.2 | 2,204.2 | 4.54× faster |
| divide: rank 3, column divisor, allocate | 1,000 × 100 × 3, float64 | 1,363,088.0 | 300,090.0 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,096.9 | 241.4 | 4.54× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,367.6 | 4,702.0 | 4.54× faster |
| integer positive | 1,024 elements, int64 | 882.9 | 194.2 | 4.55× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,600.0 | 4,750.0 | 4.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,400.0 | 4,700.0 | 4.55× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,546.8 | 1,872.3 | 4.56× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 162,785.5 | 35,641.3 | 4.57× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 327,963.8 | 71,783.3 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 24,060.3 | 5,261.3 | 4.57× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 13,587.5 | 2,969.0 | 4.58× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 40,625.0 | 8,875.0 | 4.58× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 530,720.0 | 115,920.0 | 4.58× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 499,328.3 | 108,961.0 | 4.58× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 164,389.5 | 35,806.0 | 4.59× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,755.3 | 2,339.5 | 4.60× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 428,553.5 | 93,215.0 | 4.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,391.3 | 302.5 | 4.60× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 431,665.7 | 93,735.0 | 4.61× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 749,449.5 | 162,682.5 | 4.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,700.0 | 4,700.0 | 4.62× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,357.5 | 1,376.3 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,250.0 | 4,600.0 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,250.0 | 4,600.0 | 4.62× faster |
| bitwise or: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 582,456.0 | 125,928.0 | 4.63× faster |
| bitwise and: rank 1, same shape, allocate | 300,000, int64 | 584,496.0 | 126,326.0 | 4.63× faster |
| trace | 1 × 3 | 1,291.0 | 279.0 | 4.63× faster |
| around | 1,024 elements | 1,703.8 | 368.0 | 4.63× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 547,300.0 | 118,100.0 | 4.63× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,714.0 | 2,311.3 | 4.64× faster |
| isclose | 1,024 elements | 19,824.5 | 4,274.0 | 4.64× faster |
| Output reuse: hypot | 8 × 3, float64 | 729.0 | 157.0 | 4.64× faster |
| divide: rank 2, column divisor, allocate | 100,000 × 3, float64 | 1,435,612.0 | 309,150.0 | 4.64× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 9, float64 | 913,568.0 | 196,612.0 | 4.65× faster |
| round | 1,024 elements | 1,515.8 | 326.2 | 4.65× faster |
| vecdot | 3 elements | 891.5 | 191.7 | 4.65× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,281.5 | 1,778.2 | 4.66× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,203.7 | 258.4 | 4.66× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 478,118.5 | 102,619.5 | 4.66× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,877.0 | 1,260.5 | 4.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| in-place add | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| in-place subtract | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| in-place bitwise xor | 1,024 elements | 1,400.0 | 300.0 | 4.67× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 469,472.5 | 100,584.5 | 4.67× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,548.5 | 2,044.5 | 4.67× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 12,105.0 | 2,591.0 | 4.67× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 25,775.5 | 5,514.7 | 4.67× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,005.0 | 1,712.2 | 4.68× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,565.2 | 548.4 | 4.68× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 5,966.5 | 1,275.0 | 4.68× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,999.9 | 4,700.0 | 4.68× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 161,960.0 | 34,600.0 | 4.68× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 468,864.0 | 100,163.5 | 4.68× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 10,022.8 | 2,141.0 | 4.68× faster |
| prod | 1,024 elements | 2,531.7 | 540.5 | 4.68× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,492.3 | 318.2 | 4.69× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,727.0 | 1,859.5 | 4.69× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 34,614.0 | 7,371.5 | 4.70× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,303.0 | 1,766.8 | 4.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 999.9 | 4.70× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 51,101.5 | 10,869.5 | 4.70× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 807.3 | 171.6 | 4.70× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 71,620.0 | 15,220.5 | 4.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,600.0 | 4,800.0 | 4.71× faster |
| meshgrid | two 32-element vectors | 13,482.0 | 2,859.7 | 4.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.3 | 278.1 | 4.71× faster |
| full like | 3 elements | 1,112.7 | 236.0 | 4.72× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,023.0 | 1,701.2 | 4.72× faster |
| moveaxis | 16 × 64 | 2,375.0 | 502.5 | 4.73× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,435.0 | 515.0 | 4.73× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,500.0 | 740.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,190.6 | 251.6 | 4.73× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,619.0 | 553.0 | 4.74× faster |
| full | 1,024 elements | 1,083.0 | 228.5 | 4.74× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 139,986.0 | 29,510.5 | 4.74× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 1,900.0 | 400.0 | 4.75× faster |
| bitwise xor: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 573,554.0 | 120,748.0 | 4.75× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,759.6 | 1,633.3 | 4.75× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 549,277.5 | 115,439.2 | 4.76× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 51,081.5 | 10,724.0 | 4.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,400.0 | 4,700.0 | 4.77× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 764,041.5 | 160,305.5 | 4.77× faster |
| all | 1,024 elements | 3,190.0 | 668.8 | 4.77× faster |
| flatnonzero | 3 elements | 1,122.0 | 235.0 | 4.77× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,309.0 | 693.0 | 4.77× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 13,482.0 | 2,822.0 | 4.78× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 58,156.5 | 12,171.0 | 4.78× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,602.5 | 1,591.0 | 4.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,468.4 | 4,700.8 | 4.78× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,652.6 | 1,600.0 | 4.78× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 478,122.3 | 99,942.5 | 4.78× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,100.0 | 1,900.0 | 4.79× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,396.5 | 1,543.9 | 4.79× faster |
| bitwise or: rank 2, same shape, allocate | 100,000 × 3, int64 | 576,950.0 | 120,316.0 | 4.80× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 601,879.5 | 125,438.2 | 4.80× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 27,650.0 | 5,762.5 | 4.80× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 1,000.0 | 4.80× faster |
| coplanar: integer points | 10,000 elements | 111,435.8 | 23,215.5 | 4.80× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,061.5 | 6,054.0 | 4.80× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,391.5 | 2,372.3 | 4.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 27,425.0 | 5,700.0 | 4.81× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,650.0 | 4,700.0 | 4.82× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 773,971.7 | 160,486.2 | 4.82× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,159.0 | 655.0 | 4.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,789.8 | 785.2 | 4.83× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,244.5 | 1,708.0 | 4.83× faster |
| bitwise xor: rank 2, same shape, allocate | 100,000 × 3, int64 | 575,302.0 | 119,178.0 | 4.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,725.0 | 1,185.9 | 4.83× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,304.0 | 684.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,166.0 | 655.0 | 4.83× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,158.0 | 653.0 | 4.84× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,654.5 | 1,582.5 | 4.84× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 35,207.5 | 7,275.5 | 4.84× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,321.5 | 2,750.7 | 4.84× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 3,163.0 | 652.0 | 4.85× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 6,041.5 | 1,243.5 | 4.86× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,131.5 | 2,904.7 | 4.86× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,223.0 | 4,353.5 | 4.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,825.2 | 1,810.0 | 4.88× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,356.0 | 2,123.5 | 4.88× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,192.0 | 654.0 | 4.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,411.7 | 4,591.0 | 4.88× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,482.8 | 713.2 | 4.88× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 155,239.5 | 31,764.0 | 4.89× faster |
| unique: return index | 512 elements | 15,080.0 | 3,085.0 | 4.89× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,261.0 | 667.0 | 4.89× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,413.0 | 698.0 | 4.89× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 4, float64 | 374,246.0 | 76,492.0 | 4.89× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,474.3 | 1,118.8 | 4.89× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 69,279.8 | 14,154.0 | 4.89× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,489.5 | 1,529.8 | 4.90× faster |
| moveaxis | 1 × 3 | 2,470.5 | 504.3 | 4.90× faster |
| Arguments: index memoryview | 512 × 3, float64 | 8,330.0 | 1,700.0 | 4.90× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,800.1 | 2,000.0 | 4.90× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 37,187.5 | 7,587.5 | 4.90× faster |
| full like | 1,024 elements | 1,408.0 | 287.3 | 4.90× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,419.0 | 697.0 | 4.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,100.0 | 4,299.9 | 4.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,599.9 | 4,400.0 | 4.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,600.0 | 4,400.0 | 4.91× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 308,400.0 | 62,740.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,900.0 | 1,200.0 | 4.92× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 479,180.0 | 97,440.0 | 4.92× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 15,812.3 | 3,214.5 | 4.92× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 79,533.3 | 16,166.7 | 4.92× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,481.8 | 706.8 | 4.93× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,218.3 | 2,274.7 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,400.1 | 1,500.0 | 4.93× faster |
| matmul | 3 elements | 889.8 | 180.3 | 4.93× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,904.0 | 2,614.8 | 4.94× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 300,700.0 | 60,900.0 | 4.94× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 17,219.4 | 3,486.2 | 4.94× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 156,419.0 | 31,668.5 | 4.94× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 78,100.0 | 15,800.0 | 4.94× faster |
| outer | 1,024 elements | 16,879.3 | 3,412.0 | 4.95× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,458.0 | 699.0 | 4.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 690.3 | 139.5 | 4.95× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 39,287.5 | 7,937.5 | 4.95× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 39,750.0 | 8,025.0 | 4.95× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,645,940.0 | 937,680.0 | 4.95× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,829.7 | 369.2 | 4.96× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,464.0 | 699.0 | 4.96× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 148,374.0 | 29,919.5 | 4.96× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 17,349.1 | 3,495.6 | 4.96× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 550,277.0 | 110,812.5 | 4.97× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,210.0 | 1,250.0 | 4.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,807.7 | 363.5 | 4.97× faster |
| nonzero | 1,024 elements | 4,452.5 | 893.7 | 4.98× faster |
| bitwise and: rank 2, same shape, allocate | 100,000 × 3, int64 | 589,728.0 | 118,344.0 | 4.98× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 17,355.2 | 3,477.7 | 4.99× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 37,800.0 | 7,562.5 | 5.00× faster |
| in-place multiply | 3 elements | 999.9 | 200.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,999.9 | 800.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,999.9 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,000.0 | 1,200.0 | 5.00× faster |
| in-place add | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place true divide | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place mod | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,890.2 | 2,178.0 | 5.00× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,054.0 | 1,808.0 | 5.01× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 221,580.0 | 44,240.0 | 5.01× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,058.5 | 211.0 | 5.02× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,917.0 | 2,175.5 | 5.02× faster |
| integer operator.positive | 1,024 elements, int64 | 916.3 | 182.5 | 5.02× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 3,248.0 | 647.0 | 5.02× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 28,187.5 | 5,609.0 | 5.03× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,313.0 | 659.0 | 5.03× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,536.2 | 2,095.5 | 5.03× faster |
| bitwise and: rank 3, same shape, allocate | 1,000 × 100 × 3, int64 | 580,638.0 | 115,472.0 | 5.03× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,324.0 | 661.0 | 5.03× faster |
| Arguments: fromiter count | 512 Python integers | 8,725.0 | 1,735.0 | 5.03× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 3,231.0 | 642.0 | 5.03× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 704.7 | 139.8 | 5.04× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,825.0 | 560.0 | 5.04× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,408.0 | 1,666.5 | 5.05× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 3,352.0 | 663.0 | 5.06× faster |
| Arguments: ones dtype | 8 × 3, int64 | 1,021.7 | 202.0 | 5.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,398.4 | 1,066.8 | 5.06× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 8,398.2 | 1,656.1 | 5.07× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 569,477.5 | 112,207.5 | 5.08× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,690.0 | 2,106.0 | 5.08× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,300.0 | 650.0 | 5.08× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 377,746.5 | 74,391.3 | 5.08× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,593,640.0 | 1,887,560.0 | 5.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 700,803.7 | 137,743.0 | 5.09× faster |
| fromiter | 1,024 elements | 18,112.2 | 3,559.8 | 5.09× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,019.0 | 2,754.5 | 5.09× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 28,148.5 | 5,520.0 | 5.10× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 3,261.5 | 639.5 | 5.10× faster |
| Column-major output: add | 99 × 331, int64, transposed | 17,683.7 | 3,455.9 | 5.12× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 815,483.3 | 159,307.0 | 5.12× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,818.8 | 1,721.5 | 5.12× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,963.0 | 578.0 | 5.13× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 90,999.7 | 17,735.0 | 5.13× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,870.0 | 559.0 | 5.13× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,956.0 | 1,546.8 | 5.14× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 92,588.8 | 17,996.3 | 5.14× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,110.5 | 215.6 | 5.15× faster |
| Output reuse: bitwise and | 99 × 331, int64, column-major input and output | 18,164.6 | 3,514.0 | 5.17× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 153,274.5 | 29,641.0 | 5.17× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,182.5 | 1,582.0 | 5.17× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,372.0 | 458.5 | 5.17× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 570,576.8 | 110,105.0 | 5.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,324.2 | 1,220.3 | 5.18× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,101.2 | 2,527.0 | 5.18× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 233,665.5 | 45,056.7 | 5.19× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 3,041.0 | 586.0 | 5.19× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,900.0 | 1,521.5 | 5.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,627.5 | 1,083.5 | 5.19× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,972.0 | 572.0 | 5.20× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,243.5 | 1,585.8 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,599.9 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,630.1 | 1,080.9 | 5.21× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,410.0 | 1,230.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,300.1 | 1,400.0 | 5.21× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 460,000.0 | 88,200.0 | 5.22× faster |
| Output reuse: bitwise or | 99 × 331, int64, column-major input and output | 18,623.1 | 3,568.2 | 5.22× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,807.2 | 1,495.3 | 5.22× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,110.8 | 2,702.0 | 5.22× faster |
| searchsorted | 3 elements | 1,031.7 | 197.5 | 5.22× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 502,638.0 | 96,111.0 | 5.23× faster |
| argmin | 3 elements | 1,027.7 | 196.5 | 5.23× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 500,194.2 | 95,625.0 | 5.23× faster |
| Output reuse: right shift | 8 × 3, int64 | 700.3 | 133.5 | 5.25× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,210.2 | 1,755.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 8,482.5 | 1,614.0 | 5.26× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,352.5 | 1,587.8 | 5.26× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,287.5 | 1,572.2 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,799.9 | 1,100.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,800.0 | 1,100.0 | 5.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,800.0 | 1,100.0 | 5.27× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 606,081.5 | 114,946.2 | 5.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,682.8 | 1,077.8 | 5.27× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,530.0 | 290.0 | 5.28× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 150,768.8 | 28,577.2 | 5.28× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,056.2 | 3,611.0 | 5.28× faster |
| flatnonzero | 1,024 elements | 4,973.5 | 941.8 | 5.28× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 79,332.5 | 15,021.0 | 5.28× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,752.7 | 2,793.0 | 5.28× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,129.5 | 1,538.8 | 5.28× faster |
| broadcast shapes | 3 elements | 1,363.2 | 258.0 | 5.28× faster |
| broadcast shapes | 1,024 elements | 1,371.0 | 259.3 | 5.29× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 605,698.8 | 114,476.0 | 5.29× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 73,866.0 | 13,958.0 | 5.29× faster |
| argmax | 3 elements | 1,070.8 | 202.2 | 5.29× faster |
| Array method: mean | 1,024 elements | 2,808.5 | 530.2 | 5.30× faster |
| Output reuse: mean | 512 × 3, float64 | 9,988.0 | 1,885.3 | 5.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,598.8 | 301.6 | 5.30× faster |
| fabs | 1,024 elements | 2,588.2 | 488.0 | 5.30× faster |
| Array protocol: repr | 1,024 int64 elements | 31,464.0 | 5,930.0 | 5.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 703.2 | 132.5 | 5.31× faster |
| degrees | 1,024 elements | 2,226.7 | 419.0 | 5.31× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,862.0 | 538.0 | 5.32× faster |
| repeat | 3 elements | 1,055.0 | 198.3 | 5.32× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 18,473.4 | 3,471.3 | 5.32× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,155,460.0 | 968,340.0 | 5.32× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 482,460.0 | 90,600.0 | 5.33× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 757.8 | 142.0 | 5.34× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,969.0 | 556.0 | 5.34× faster |
| divide: rank 2, column divisor, allocate | 35,937 × 8, float64 | 822,758.0 | 153,792.0 | 5.35× faster |
| where | 3 elements | 931.6 | 174.1 | 5.35× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 7,969.8 | 1,488.3 | 5.36× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,865.8 | 348.3 | 5.36× faster |
| integer operator.true divide | 3 elements, int64 | 1,011.3 | 188.7 | 5.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,899.9 | 1,100.0 | 5.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,900.0 | 1,100.0 | 5.36× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,557.0 | 476.5 | 5.37× faster |
| indices | 32 × 32 | 4,032.8 | 750.0 | 5.38× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 237,960.0 | 44,240.0 | 5.38× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 2,099.9 | 5.38× faster |
| logical and: int64 / int scalar | 576 elements | 2,210.5 | 410.7 | 5.38× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,272.5 | 422.3 | 5.38× faster |
| logical and: int64 / int scalar first | 576 elements | 2,226.3 | 413.5 | 5.38× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 650.0 | 5.38× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 18,575.3 | 3,449.3 | 5.39× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 18,825.3 | 3,495.2 | 5.39× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 18,380.6 | 3,405.6 | 5.40× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,877.0 | 533.0 | 5.40× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,500.0 | 2,500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,767.0 | 512.0 | 5.40× faster |
| Output reuse: bitwise xor | 99 × 331, int64, column-major input and output | 18,830.5 | 3,481.7 | 5.41× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,950.0 | 1,100.0 | 5.41× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 172,660.0 | 31,920.0 | 5.41× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,104.3 | 1,679.0 | 5.42× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,181.5 | 3,166.0 | 5.43× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,897.5 | 1,454.8 | 5.43× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 822,844.0 | 151,533.5 | 5.43× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 23,833.7 | 4,388.2 | 5.43× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,296.5 | 1,525.2 | 5.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,077.3 | 4,053.9 | 5.45× faster |
| Arguments: index range | 8 × 3, float64 | 2,292.7 | 420.8 | 5.45× faster |
| hypot | 1,024 elements | 5,138.8 | 942.7 | 5.45× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 64,429.5 | 11,805.0 | 5.46× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 145,828.5 | 26,709.0 | 5.46× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,200.0 | 2,600.0 | 5.46× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,442,240.0 | 1,910,800.0 | 5.46× faster |
| Output reuse: add | 99 × 331, int64, column-major input and output | 19,138.7 | 3,496.8 | 5.47× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,004.5 | 2,558.5 | 5.47× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,644.5 | 300.4 | 5.47× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,233.0 | 1,137.0 | 5.48× faster |
| broadcast to | 3 elements | 2,399.7 | 437.8 | 5.48× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 14,052.0 | 2,560.5 | 5.49× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,356.0 | 429.3 | 5.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,668.7 | 1,032.8 | 5.49× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 13,019.2 | 2,368.0 | 5.50× faster |
| stack | 3 elements | 2,308.5 | 419.3 | 5.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,916.4 | 3,978.9 | 5.51× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,028.0 | 1,456.8 | 5.51× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,104.5 | 1,464.5 | 5.53× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,099.8 | 2,005.5 | 5.53× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 19,695.2 | 3,557.8 | 5.54× faster |
| linspace: dtype=int64 | 512 samples | 7,530.0 | 1,360.0 | 5.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,958.6 | 3,962.5 | 5.54× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 10,157.3 | 1,831.0 | 5.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,849.2 | 693.8 | 5.55× faster |
| Column-major output: add | 128 × 256, int64, transposed | 20,014.9 | 3,606.8 | 5.55× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,235.3 | 222.5 | 5.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,999.9 | 900.0 | 5.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 900.0 | 5.56× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,482.5 | 1,165.5 | 5.56× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,900.0 | 1,600.0 | 5.56× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 75,384.0 | 13,550.5 | 5.56× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 19,876.5 | 3,572.1 | 5.56× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,365.8 | 1,682.0 | 5.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,023.4 | 1,081.6 | 5.57× faster |
| integer operator.matmul | 3 elements, int64 | 893.7 | 160.4 | 5.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,010.5 | 1,077.3 | 5.58× faster |
| broadcast to | 1,024 elements | 2,383.0 | 427.0 | 5.58× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,734.0 | 668.8 | 5.58× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 650.5 | 116.5 | 5.58× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 20,010.7 | 3,581.3 | 5.59× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 700,971.0 | 125,194.5 | 5.60× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,799.9 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,053.3 | 1,969.2 | 5.61× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,618.4 | 4,020.3 | 5.63× faster |
| random.randint | 1,024 elements | 12,228.7 | 2,173.2 | 5.63× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,892.2 | 1,757.5 | 5.63× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,961.0 | 525.0 | 5.64× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,269.0 | 1,110.5 | 5.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,278.8 | 3,414.5 | 5.65× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,112.0 | 1,967.0 | 5.65× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,225.0 | 570.0 | 5.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,111.0 | 1,963.5 | 5.66× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,547.5 | 447.0 | 5.70× faster |
| zeros like: dtype=bool | 8 elements | 1,140.0 | 200.0 | 5.70× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,880.0 | 505.0 | 5.70× faster |
| take | 3 elements | 1,076.0 | 188.5 | 5.71× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,656.5 | 1,166.0 | 5.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,738.3 | 654.7 | 5.71× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,813.7 | 3,817.6 | 5.71× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,334.0 | 3,906.2 | 5.72× faster |
| interp | 1,024 elements | 8,416.5 | 1,471.5 | 5.72× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,591.5 | 453.0 | 5.72× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 20,050.0 | 3,500.0 | 5.73× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,997.2 | 1,046.8 | 5.73× faster |
| left shift | 1,024 elements | 1,530.4 | 266.8 | 5.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,789.8 | 3,795.7 | 5.74× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 815.2 | 142.0 | 5.74× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 15,777.3 | 2,746.0 | 5.75× faster |
| right shift | 1,024 elements | 1,870.4 | 325.3 | 5.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 855,795.0 | 148,391.5 | 5.77× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,000.0 | 2,600.0 | 5.77× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 450.0 | 5.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 449.9 | 5.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,699.9 | 1,500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,899.9 | 499.9 | 5.80× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,328.7 | 1,435.5 | 5.80× faster |
| Arguments: index range | 512 × 3, float64 | 28,855.0 | 4,970.0 | 5.81× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,084.5 | 1,047.7 | 5.81× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,425.8 | 244.1 | 5.84× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 523,578.5 | 89,590.7 | 5.84× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 834.5 | 142.5 | 5.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,928.1 | 670.3 | 5.86× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,559.8 | 1,455.8 | 5.88× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 157,208.5 | 26,714.5 | 5.88× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 8,301.8 | 1,410.5 | 5.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,899.9 | 2,700.0 | 5.89× faster |
| hstack | 1,024 elements | 2,502.6 | 424.8 | 5.89× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,150.0 | 2,400.0 | 5.90× faster |
| argsort | 3 elements, non-monotonic | 1,347.8 | 228.0 | 5.91× faster |
| 2D vector cross product | pre-existing rows | 458.4 | 77.5 | 5.92× faster |
| sum | 1,024 elements | 1,637.9 | 276.7 | 5.92× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 12,740.0 | 2,150.0 | 5.93× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,579,940.0 | 435,300.0 | 5.93× faster |
| Arguments: unique equal nan | 512 elements | 14,640.0 | 2,470.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,900.0 | 1,500.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,900.0 | 1,500.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,900.0 | 1,500.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,900.0 | 1,500.0 | 5.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,900.0 | 1,500.0 | 5.93× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,972.3 | 1,005.8 | 5.94× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,402.2 | 2,087.7 | 5.94× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,919.5 | 1,332.7 | 5.94× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 521,827.2 | 87,802.8 | 5.94× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 182,347.0 | 30,616.8 | 5.96× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,911.7 | 1,327.5 | 5.96× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,034.0 | 509.0 | 5.96× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,203.9 | 368.0 | 5.99× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,172.5 | 696.5 | 5.99× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,182.5 | 13,549.5 | 5.99× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 8,468.4 | 1,412.3 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,599.9 | 1,100.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 2,500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,400.0 | 400.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.0 | 400.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,400.0 | 400.0 | 6.00× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,401.5 | 1,066.7 | 6.00× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,990.5 | 995.8 | 6.02× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 8,077.2 | 1,342.1 | 6.02× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,511.7 | 915.2 | 6.02× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,904,380.0 | 315,540.0 | 6.04× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,026.0 | 667.0 | 6.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,700.0 | 2,600.0 | 6.04× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,977.2 | 1,321.1 | 6.04× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 11,672.5 | 1,933.0 | 6.04× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 16,754.4 | 2,774.5 | 6.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,100.0 | 2,500.0 | 6.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 540,449.0 | 89,473.7 | 6.04× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 10,401.0 | 1,721.7 | 6.04× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,404.7 | 728.9 | 6.04× faster |
| zeros like: dtype=bool | 512 elements | 1,210.0 | 200.0 | 6.05× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,485.2 | 245.3 | 6.05× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,262.2 | 1,364.5 | 6.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,202.3 | 363.3 | 6.06× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,850.0 | 800.0 | 6.06× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 17,078.8 | 2,806.3 | 6.09× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,283,380.0 | 866,780.0 | 6.10× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 157,522.8 | 25,804.5 | 6.10× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,105.0 | 12,300.0 | 6.11× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 12,149.0 | 1,988.0 | 6.11× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 538,665.5 | 88,029.0 | 6.12× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 753,004.0 | 123,029.3 | 6.12× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,881.0 | 1,286.2 | 6.13× faster |
| Output reuse: stack | 8 × 3, float64 | 2,664.2 | 434.7 | 6.13× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 479,923.8 | 78,223.5 | 6.14× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,013.0 | 980.0 | 6.14× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,495.0 | 2,035.0 | 6.14× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 16,600.0 | 2,700.0 | 6.15× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,505.1 | 244.5 | 6.15× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 405,033.0 | 65,724.8 | 6.16× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,989.8 | 1,295.5 | 6.17× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,643.7 | 914.8 | 6.17× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,814,760.0 | 618,280.0 | 6.17× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 405,918.5 | 65,787.0 | 6.17× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,870.0 | 465.0 | 6.17× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,059.0 | 495.5 | 6.17× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 11,666.3 | 1,888.5 | 6.18× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,350.0 | 1,670.0 | 6.20× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,458.3 | 1,364.7 | 6.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,880.0 | 947.5 | 6.21× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,356.7 | 1,345.8 | 6.21× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,881.2 | 1,430.0 | 6.21× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,513.0 | 1,369.0 | 6.22× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,532.8 | 246.1 | 6.23× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,514.8 | 243.0 | 6.23× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,750.0 | 1,400.0 | 6.25× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,000.0 | 800.0 | 6.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 800.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,820.0 | 1,090.0 | 6.26× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,199.2 | 830.9 | 6.26× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,920.3 | 1,265.5 | 6.26× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 481,014.0 | 76,798.5 | 6.26× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 17,267.3 | 2,755.4 | 6.27× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 9,463.6 | 1,509.1 | 6.27× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 779,206.8 | 124,252.5 | 6.27× faster |
| around | 3 elements | 1,173.2 | 187.0 | 6.27× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,131.3 | 1,295.5 | 6.28× faster |
| mean: empty rows | 10,000 elements | 13,995.3 | 2,226.5 | 6.29× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 22,770.0 | 3,620.0 | 6.29× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,350.0 | 850.0 | 6.29× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,800.7 | 1,238.7 | 6.30× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 11,953.0 | 1,898.0 | 6.30× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,542.7 | 1,196.8 | 6.30× faster |
| array | 1,024 elements | 34,933.5 | 5,523.1 | 6.32× faster |
| zeros like: dtype=int | 8 elements | 1,140.0 | 180.0 | 6.33× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 1,951.5 | 308.0 | 6.34× faster |
| linspace: dtype=bool | 512 samples | 6,910.0 | 1,090.0 | 6.34× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 69,255.0 | 10,900.0 | 6.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,739.5 | 1,214.0 | 6.38× faster |
| Output reuse: stack | 512 × 3, float64 | 7,213.0 | 1,131.2 | 6.38× faster |
| zeros like: dtype=float | 8 elements | 1,150.0 | 180.0 | 6.39× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,833.5 | 1,225.0 | 6.39× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,815.5 | 1,221.7 | 6.40× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 12,408.0 | 1,939.5 | 6.40× faster |
| expand dims | 1,024 elements | 1,502.5 | 234.8 | 6.40× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,885,880.0 | 1,695,060.0 | 6.42× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,535.0 | 1,950.0 | 6.43× faster |
| zeros like: dtype=int | 512 elements | 1,350.0 | 210.0 | 6.43× faster |
| Array method: sum | 3 elements | 631.0 | 98.1 | 6.43× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 608,181.5 | 94,517.0 | 6.43× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 8,836.4 | 1,372.7 | 6.44× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 620,154.8 | 96,329.5 | 6.44× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 603,656.2 | 93,722.0 | 6.44× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 12,463.5 | 1,935.0 | 6.44× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,644,740.0 | 876,040.0 | 6.44× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 551,487.2 | 85,423.0 | 6.46× faster |
| expand dims | 3 elements | 1,530.3 | 237.0 | 6.46× faster |
| zeros like: dtype=float | 512 elements | 1,360.0 | 210.0 | 6.48× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,520.0 | 10,730.0 | 6.48× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,800.0 | 2,900.0 | 6.48× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,672,040.0 | 874,360.0 | 6.49× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,065.8 | 1,396.2 | 6.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 687,156.8 | 105,670.5 | 6.50× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,700.0 | 4,100.0 | 6.51× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 551,514.0 | 84,659.5 | 6.51× faster |
| Arguments: flip axis | 8 × 3, float64 | 1,372.5 | 210.5 | 6.52× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 2,600.0 | 6.54× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 6,155.0 | 940.0 | 6.55× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 605,990.3 | 92,531.5 | 6.55× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,060.8 | 924.8 | 6.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,700.0 | 2,700.0 | 6.56× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,548.5 | 2,063.0 | 6.57× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 18,241.0 | 2,766.3 | 6.59× faster |
| operator.right shift | 1,024 elements | 2,055.8 | 311.7 | 6.59× faster |
| operator.left shift | 1,024 elements | 1,767.4 | 268.0 | 6.60× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,674,640.0 | 860,400.0 | 6.60× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,308.2 | 500.8 | 6.61× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,534.0 | 685.2 | 6.62× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 889,776.0 | 134,466.0 | 6.62× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,900.0 | 2,100.0 | 6.62× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,860,440.0 | 432,140.0 | 6.62× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 894,465.2 | 135,082.5 | 6.62× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 457,293.3 | 69,052.5 | 6.62× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,650.0 | 400.0 | 6.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,322,600.0 | 349,540.0 | 6.64× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,780.0 | 568.2 | 6.65× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,999.9 | 449.9 | 6.67× faster |
| Array method: any | 1,024 elements | 2,540.7 | 380.5 | 6.68× faster |
| ravel multi index | 1,024 elements | 6,353.7 | 951.2 | 6.68× faster |
| radians | 1,024 elements | 1,955.9 | 292.7 | 6.68× faster |
| ones | 1,024 elements | 1,191.9 | 178.3 | 6.69× faster |
| Output reuse: radians | 512 × 3, float64 | 2,632.5 | 393.8 | 6.69× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,094.5 | 911.5 | 6.69× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 22,680.0 | 3,390.0 | 6.69× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,059.0 | 307.5 | 6.70× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 890,809.2 | 133,012.0 | 6.70× faster |
| meshgrid | two 3-element vectors | 12,030.7 | 1,796.2 | 6.70× faster |
| Arguments: randint dtype | 512 Boolean elements | 6,765.0 | 1,010.0 | 6.70× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,507.2 | 225.0 | 6.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.1 | 1,000.0 | 6.70× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,087.7 | 1,206.0 | 6.71× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 684,703.8 | 101,990.5 | 6.71× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 460,249.0 | 68,483.5 | 6.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,580.0 | 4,100.0 | 6.73× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,885.0 | 280.0 | 6.73× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,199.9 | 2,700.0 | 6.74× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| argwhere | 1,024 elements | 7,259.0 | 1,072.5 | 6.77× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 340,570.7 | 50,278.0 | 6.77× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 340,821.5 | 50,292.0 | 6.78× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 459,201.0 | 67,732.0 | 6.78× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,552,460.0 | 1,703,020.0 | 6.78× faster |
| Output reuse: prod | 512 × 3, float64 | 6,478.2 | 954.3 | 6.79× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,860.2 | 1,157.3 | 6.79× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,352.5 | 199.0 | 6.80× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 461,538.7 | 67,847.0 | 6.80× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,540.0 | 520.0 | 6.81× faster |
| operator.matmul | 3 elements | 1,004.5 | 147.5 | 6.81× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,750.0 | 2,900.0 | 6.81× faster |
| Array method: mean | 3 elements | 2,379.3 | 349.2 | 6.81× faster |
| take | 1,024 elements | 4,637.5 | 680.5 | 6.81× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,903.5 | 1,158.5 | 6.82× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,800.0 | 700.0 | 6.86× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,185.0 | 9,360.0 | 6.86× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,498.7 | 218.5 | 6.86× faster |
| split | 3 elements | 6,440.5 | 938.0 | 6.87× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,500.0 | 2,400.0 | 6.87× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,034,047.7 | 150,294.5 | 6.88× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,937.7 | 861.2 | 6.89× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 340,536.3 | 49,185.0 | 6.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,700.0 | 1,400.0 | 6.93× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,479.3 | 213.3 | 6.94× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 853,677.5 | 123,038.3 | 6.94× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 340,758.5 | 49,059.3 | 6.95× faster |
| split | 1,024 elements | 7,342.0 | 1,056.0 | 6.95× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,750.0 | 2,695.0 | 6.96× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,455.0 | 640.0 | 6.96× faster |
| Arguments: split axis | 8 × 3, float64 | 6,343.2 | 908.5 | 6.98× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,748.3 | 1,107.2 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 11,987.5 | 1,712.5 | 7.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,421.1 | 202.7 | 7.01× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,384.4 | 768.0 | 7.01× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,620.3 | 944.1 | 7.01× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,748.7 | 1,104.5 | 7.02× faster |
| inner | 3 elements | 965.7 | 136.8 | 7.06× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,520.0 | 215.0 | 7.07× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 892,766.7 | 125,725.5 | 7.10× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 135,400.0 | 19,066.7 | 7.10× faster |
| indices | 2 × 2 | 2,572.0 | 362.0 | 7.10× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| array split | 1,024 elements | 6,636.0 | 931.0 | 7.13× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,500.0 | 350.0 | 7.14× faster |
| Arguments: take clip | 512 × 3, float64 | 6,080.0 | 850.0 | 7.15× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 17,200.0 | 2,400.0 | 7.17× faster |
| cos | 1,024 elements | 4,139.7 | 577.5 | 7.17× faster |
| sin | 1,024 elements | 4,105.7 | 572.4 | 7.17× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 14,576.0 | 2,030.5 | 7.18× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 11,525.0 | 1,600.0 | 7.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,636.7 | 920.3 | 7.21× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 456,099.5 | 63,226.8 | 7.21× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,700.1 | 4,100.0 | 7.24× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,837.3 | 1,081.3 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 839,720.0 | 115,760.0 | 7.25× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 456,539.5 | 62,846.8 | 7.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,030.0 | 7,430.0 | 7.27× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,864,000.0 | 668,280.0 | 7.28× faster |
| Output reuse: amin | 8 × 3, float64 | 2,165.2 | 296.5 | 7.30× faster |
| ones like | 1,024 elements | 1,581.0 | 216.3 | 7.31× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,905.5 | 1,079.7 | 7.32× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,373.0 | 870.2 | 7.32× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,685.0 | 230.0 | 7.33× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,864,680.0 | 661,600.0 | 7.35× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 134,933.4 | 18,333.3 | 7.36× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,002.0 | 950.8 | 7.36× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,191.2 | 1,112.0 | 7.37× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 6,490.0 | 880.0 | 7.37× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,680.0 | 1,715.5 | 7.39× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 457,245.5 | 61,783.3 | 7.40× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 20,200.0 | 2,727.3 | 7.41× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 3,403.5 | 459.0 | 7.42× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 350.0 | 7.43× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,250.0 | 840.0 | 7.44× faster |
| Output reuse: divide: rank 2, column divisor, left | 35,937 × 2, float64 | 336,980.0 | 45,284.0 | 7.44× faster |
| Arguments: split axis | 512 × 3, float64 | 7,035.0 | 945.0 | 7.44× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 3,002.8 | 403.2 | 7.45× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 698.4 | 93.8 | 7.45× faster |
| Output reuse: amax | 8 × 3, float64 | 2,262.3 | 303.5 | 7.45× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 456,401.7 | 61,206.5 | 7.46× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,524.5 | 338.5 | 7.46× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 480,801.3 | 64,449.8 | 7.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,965.7 | 1,067.7 | 7.46× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,033.3 | 1,076.3 | 7.46× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,603,120.0 | 348,520.0 | 7.47× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 700.8 | 93.7 | 7.48× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 724.2 | 96.9 | 7.48× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 21,136.4 | 2,827.3 | 7.48× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 338,621.5 | 45,206.3 | 7.49× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 537,880.0 | 71,800.0 | 7.49× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,253.5 | 966.8 | 7.50× faster |
| array split | 3 elements | 5,934.3 | 790.5 | 7.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,440.6 | 989.1 | 7.52× faster |
| round | 3 elements | 1,027.4 | 136.5 | 7.53× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 731.3 | 96.9 | 7.55× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,399.9 | 3,100.0 | 7.55× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 482,203.0 | 63,864.7 | 7.55× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 746.9 | 98.4 | 7.59× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 339,498.0 | 44,690.3 | 7.60× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 23,600.1 | 3,099.9 | 7.61× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,880.0 | 770.0 | 7.64× faster |
| cumsum | 3 elements | 1,507.2 | 197.3 | 7.64× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,970.0 | 650.0 | 7.65× faster |
| ones like | 3 elements | 1,278.0 | 167.0 | 7.65× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 4,617.0 | 603.2 | 7.65× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,305.5 | 300.8 | 7.66× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,300.0 | 300.0 | 7.67× faster |
| Output reuse: floor divide | 512 × 3, float64 | 22,800.5 | 2,968.5 | 7.68× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,472.0 | 1,746.8 | 7.71× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 17,265.8 | 2,238.5 | 7.71× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 494,300.0 | 63,940.0 | 7.73× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,170.0 | 410.0 | 7.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,938.7 | 766.0 | 7.75× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 3,451.0 | 444.5 | 7.76× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,376.5 | 820.5 | 7.77× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 136,233.3 | 17,466.7 | 7.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 13,905.1 | 1,776.2 | 7.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,350.0 | 300.0 | 7.83× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 734.4 | 93.8 | 7.83× faster |
| zeros like | 1,024 elements | 1,341.7 | 171.3 | 7.83× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 341,003.0 | 43,506.8 | 7.84× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,390.0 | 560.0 | 7.84× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 22,254.5 | 2,836.4 | 7.85× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 833,740.0 | 106,200.0 | 7.85× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,455.0 | 440.0 | 7.85× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 490,842.8 | 62,498.8 | 7.85× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,560.0 | 580.0 | 7.86× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,955.8 | 248.5 | 7.87× faster |
| prod | 3 elements | 1,354.8 | 172.0 | 7.88× faster |
| ones | 3 elements | 897.5 | 113.9 | 7.88× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 2,014.5 | 255.3 | 7.89× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,048,115.2 | 132,301.5 | 7.92× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 17,090.0 | 2,156.8 | 7.92× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 542,040.0 | 68,320.0 | 7.93× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 139,400.0 | 17,533.4 | 7.95× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 497,300.0 | 62,320.0 | 7.98× faster |
| deg2rad | 1,024 elements | 2,599.4 | 325.7 | 7.98× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 340,093.7 | 42,594.5 | 7.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 24,800.0 | 3,100.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,000.0 | 500.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,000.0 | 500.0 | 8.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 322,245.0 | 40,220.0 | 8.01× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 489,477.3 | 61,026.5 | 8.02× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,337,029.5 | 166,099.7 | 8.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,220.0 | 400.0 | 8.05× faster |
| Output reuse: std | 512 × 3, float64 | 30,772.8 | 3,818.2 | 8.06× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 22,090.9 | 2,736.4 | 8.07× faster |
| Output reuse: round | 8 × 3, float64 | 1,056.7 | 130.8 | 8.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,934.0 | 1,723.4 | 8.08× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,981.5 | 3,323.0 | 8.12× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 16,222.8 | 1,994.8 | 8.13× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 501,458.2 | 61,563.0 | 8.15× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,500.0 | 3,000.0 | 8.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,450.0 | 300.0 | 8.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 504,779.5 | 61,481.8 | 8.21× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,441.7 | 1,756.0 | 8.22× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,095.0 | 376.3 | 8.23× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 453,163.5 | 55,010.5 | 8.24× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,590.0 | 6,620.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 456,455.5 | 55,303.2 | 8.25× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 453,440.0 | 54,924.0 | 8.26× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,123.0 | 256.5 | 8.28× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 457,406.5 | 55,250.5 | 8.28× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,450.0 | 6,575.0 | 8.28× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 350.0 | 8.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 349.9 | 8.29× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,740.0 | 930.0 | 8.32× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| random.uniform | 3 elements | 2,092.2 | 251.0 | 8.34× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 153,140.0 | 18,280.0 | 8.38× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,506,540.0 | 179,800.0 | 8.38× faster |
| linspace | 1,024 elements | 6,060.1 | 722.4 | 8.39× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,915.0 | 7,260.0 | 8.39× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,130.0 | 610.0 | 8.41× faster |
| Arguments: interp period | 8 elements | 11,842.3 | 1,398.7 | 8.47× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,397.3 | 1,936.5 | 8.47× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,175.0 | 7,220.0 | 8.47× faster |
| linspace: endpoint=False | 512 samples | 4,830.0 | 570.0 | 8.47× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,279.2 | 1,684.5 | 8.48× faster |
| isneginf | 3 elements | 1,527.0 | 180.0 | 8.48× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 17,917.5 | 2,108.5 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 600.0 | 8.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 600.0 | 8.50× faster |
| repeat | 1,024 elements | 6,709.5 | 789.0 | 8.50× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 54,845.0 | 6,445.0 | 8.51× faster |
| 2D vector dot product | pre-existing rows | 658.5 | 77.4 | 8.51× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,715.0 | 670.0 | 8.53× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 27,261.8 | 3,188.5 | 8.55× faster |
| clip | 3 elements | 2,007.7 | 234.6 | 8.56× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,110.0 | 480.0 | 8.56× faster |
| mean: empty rows | 576 elements | 8,350.5 | 971.8 | 8.59× faster |
| dot | 3 elements | 683.9 | 79.5 | 8.60× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,425.0 | 3,300.0 | 8.61× faster |
| 3D vector dot product | pre-existing rows | 666.4 | 77.3 | 8.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,100.0 | 6,510.0 | 8.62× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 11,255.2 | 1,305.8 | 8.62× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,699.8 | 892.8 | 8.62× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 400.0 | 8.62× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,961.7 | 918.8 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,599.9 | 300.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 599.9 | 8.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,035.3 | 234.5 | 8.68× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,650.0 | 190.0 | 8.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,170.0 | 480.0 | 8.69× faster |
| Output reuse: prod | 8 × 3, float64 | 1,941.0 | 222.5 | 8.72× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,124.5 | 1,389.0 | 8.73× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,024,480.0 | 346,140.0 | 8.74× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,218.2 | 1,510.5 | 8.75× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,049,514.0 | 119,912.3 | 8.75× faster |
| mean | 1,024 elements | 3,130.5 | 357.2 | 8.76× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,053,551.5 | 120,026.5 | 8.78× faster |
| Output reuse: var | 512 × 3, float64 | 28,969.2 | 3,299.8 | 8.78× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 56,725.0 | 6,460.0 | 8.78× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,768.2 | 883.8 | 8.79× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,119.0 | 1,490.2 | 8.80× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,732.5 | 878.2 | 8.80× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 48,000.0 | 5,433.3 | 8.83× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,092.0 | 1,362.5 | 8.87× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,431,949.0 | 161,259.8 | 8.88× faster |
| Arguments: std correction | 512 × 3, float64 | 28,825.0 | 3,240.0 | 8.90× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,660.0 | 3,220.0 | 8.90× faster |
| zeros like | 3 elements | 1,050.7 | 117.0 | 8.98× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,555.0 | 3,180.0 | 8.98× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 500.0 | 9.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 700.0 | 9.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 100.0 | 9.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 492,198.0 | 54,507.2 | 9.03× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,835.0 | 203.0 | 9.04× faster |
| Output reuse: sum | 8 × 3, float64 | 2,077.8 | 229.8 | 9.04× faster |
| linspace: retstep=True | 512 samples | 5,480.0 | 605.0 | 9.06× faster |
| hstack | 3 elements | 1,740.1 | 191.7 | 9.08× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,160.2 | 237.7 | 9.09× faster |
| ptp | 3 elements | 2,336.8 | 256.8 | 9.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,110.0 | 450.0 | 9.13× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,120.0 | 450.0 | 9.16× faster |
| tile | 1,024 elements | 3,351.0 | 366.0 | 9.16× faster |
| linspace: dtype=int64 | 8 samples | 6,045.0 | 660.0 | 9.16× faster |
| interp.periodic | 3 elements | 11,771.5 | 1,284.5 | 9.16× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,018.5 | 110.7 | 9.20× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 45,166.7 | 4,900.0 | 9.22× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 18,868.0 | 2,041.3 | 9.24× faster |
| unique: return index | 8 elements | 5,190.0 | 560.0 | 9.27× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 550.0 | 9.27× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,499.9 | 700.0 | 9.29× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 489,922.0 | 52,649.2 | 9.31× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 18,948.2 | 2,036.0 | 9.31× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,010.0 | 3,330.0 | 9.31× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 12,755.0 | 1,369.5 | 9.31× faster |
| outer | 3 elements | 2,205.5 | 236.8 | 9.32× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 475,190.3 | 50,980.5 | 9.32× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 474,053.5 | 50,852.5 | 9.32× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 11,095.0 | 1,190.0 | 9.32× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,331,981.5 | 141,864.8 | 9.39× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 500.0 | 9.40× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 12,802.5 | 1,360.0 | 9.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,850.0 | 300.0 | 9.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,650.1 | 700.0 | 9.50× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,864.5 | 405.5 | 9.53× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 34,847.0 | 3,652.2 | 9.54× faster |
| Arguments: identity dtype | 512 × 512, int64 | 315,330.0 | 32,985.0 | 9.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,699.9 | 700.0 | 9.57× faster |
| diagflat | 32 elements | 5,027.0 | 524.5 | 9.58× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 500.0 | 9.60× faster |
| Arguments: var dtype | 512 × 3, float64 | 26,245.0 | 2,730.0 | 9.61× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,736.5 | 180.5 | 9.62× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,031,610.3 | 107,166.2 | 9.63× faster |
| tan | 1,024 elements | 5,964.6 | 619.2 | 9.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,013,624.5 | 104,591.8 | 9.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.1 | 700.0 | 9.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.1 | 700.0 | 9.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.1 | 700.0 | 9.71× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,809.5 | 185.8 | 9.74× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,387.2 | 245.0 | 9.74× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 763,236.5 | 78,260.7 | 9.75× faster |
| cumprod | 3 elements | 1,415.1 | 144.8 | 9.78× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,279.0 | 233.0 | 9.78× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 762,387.7 | 77,916.5 | 9.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 500.0 | 9.80× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,105.0 | 520.0 | 9.82× faster |
| Arguments: var correction | 512 × 3, float64 | 28,405.0 | 2,890.0 | 9.83× faster |
| any | 3 elements | 2,193.0 | 223.0 | 9.83× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,274.2 | 230.8 | 9.86× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,470.0 | 2,875.0 | 9.90× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,805.0 | 180.7 | 9.99× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,380.0 | 238.3 | 9.99× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 1,858.2 | 186.0 | 9.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 500.0 | 10.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 500.0 | 10.00× faster |
| squared length | 16,384 values, stepped bool | 7,237.2 | 720.2 | 10.05× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 500.0 | 10.10× faster |
| var | 1,024 elements | 11,794.3 | 1,165.3 | 10.12× faster |
| std | 1,024 elements | 12,496.0 | 1,232.5 | 10.14× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,085.0 | 600.0 | 10.14× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,905.0 | 680.0 | 10.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 500.0 | 10.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,950.0 | 190.0 | 10.26× faster |
| amin | 3 elements | 1,291.1 | 125.7 | 10.27× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 342,670.0 | 33,360.0 | 10.27× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,297,704.7 | 125,887.5 | 10.31× faster |
| diagflat | 3 elements | 4,403.0 | 426.8 | 10.32× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,275,394.0 | 123,476.5 | 10.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,837.5 | 273.8 | 10.36× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,722.0 | 357.3 | 10.42× faster |
| linspace: dtype=float64 | 512 samples | 5,945.0 | 570.0 | 10.43× faster |
| Output reuse: clip | 8 × 3, float64 | 2,164.2 | 207.5 | 10.43× faster |
| amax | 3 elements | 1,299.0 | 124.2 | 10.46× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,299.9 | 600.0 | 10.50× faster |
| Arguments: unique options | 512 elements | 32,170.0 | 3,050.0 | 10.55× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 1,840.0 | 172.7 | 10.65× faster |
| Output reuse: take | 512 × 3, float64 | 5,964.5 | 559.2 | 10.67× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 889,601.0 | 83,054.2 | 10.71× faster |
| Contour: bound column add | 40 × 2, float64 | 692.0 | 64.5 | 10.73× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,177,616.0 | 109,748.5 | 10.73× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,700.0 | 2,300.0 | 10.74× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 892,952.0 | 83,108.5 | 10.74× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,180,435.7 | 109,632.0 | 10.77× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 447,440.7 | 41,517.2 | 10.78× faster |
| 3D vector squared length | pre-existing rows | 737.8 | 68.3 | 10.79× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 447,418.7 | 41,399.0 | 10.81× faster |
| arccos | 1,024 elements | 6,678.5 | 617.9 | 10.81× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,010.0 | 370.0 | 10.84× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,839.1 | 261.7 | 10.85× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,045,350.8 | 96,325.5 | 10.85× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 447,135.5 | 41,145.5 | 10.87× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,110.0 | 470.0 | 10.87× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,300.0 | 2,500.0 | 10.92× faster |
| Output reuse: all | 8 × 3, float64 | 2,212.3 | 202.2 | 10.94× faster |
| 2D vector squared length | pre-existing rows | 743.4 | 67.9 | 10.95× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 446,045.2 | 40,731.2 | 10.95× faster |
| Output reuse: all | 512 × 3, float64 | 9,288.5 | 846.3 | 10.98× faster |
| sum | 3 elements | 1,332.9 | 121.3 | 10.99× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,029,658.8 | 93,647.7 | 11.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,080.0 | 370.0 | 11.03× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,059,564.3 | 96,011.7 | 11.04× faster |
| isposinf | 3 elements | 2,011.7 | 182.3 | 11.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,700.0 | 1,150.0 | 11.04× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,353,850.8 | 122,485.0 | 11.05× faster |
| squared length | 3 elements | 772.6 | 69.9 | 11.06× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,063,653.5 | 95,913.0 | 11.09× faster |
| nansum | 1,024 elements, finite/NaN | 9,540.7 | 856.8 | 11.14× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,933.5 | 263.2 | 11.14× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 2,200.0 | 11.18× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 3,790.8 | 338.5 | 11.20× faster |
| Output reuse: any | 8 × 3, float64 | 2,247.2 | 199.3 | 11.28× faster |
| Output reuse: take | 8 × 3, float64 | 1,767.0 | 155.3 | 11.38× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 176,580.0 | 15,500.0 | 11.39× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 797,931.7 | 70,039.0 | 11.39× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 801,745.3 | 70,220.0 | 11.42× faster |
| unique: axis=0, return counts | 512 × 2 | 222,510.0 | 19,480.0 | 11.42× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 3,833.8 | 335.2 | 11.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,512.9 | 218.7 | 11.49× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 51,700.0 | 4,500.0 | 11.49× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,661.5 | 404.0 | 11.54× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,000.0 | 2,600.0 | 11.54× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 462,409.3 | 39,756.5 | 11.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,800.0 | 1,100.0 | 11.64× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,800.0 | 1,100.0 | 11.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,500.0 | 300.0 | 11.67× faster |
| unique: axis=0, return index | 512 × 2 | 233,655.0 | 19,950.0 | 11.71× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 465,064.7 | 39,706.2 | 11.71× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 465,888.0 | 39,763.8 | 11.72× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 481,203.7 | 41,061.8 | 11.72× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 481,986.3 | 41,124.7 | 11.72× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 464,622.8 | 39,444.2 | 11.78× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,809.3 | 238.3 | 11.79× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 52,100.0 | 4,400.0 | 11.84× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 168,100.0 | 14,160.0 | 11.87× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,833.0 | 238.5 | 11.88× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,495.0 | 210.0 | 11.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,100.0 | 1,100.0 | 11.91× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 462,544.5 | 38,767.0 | 11.93× faster |
| linspace: dtype=bool | 8 samples | 6,100.0 | 510.0 | 11.96× faster |
| Arguments: tile reps | 8 × 3, float64 | 3,248.8 | 271.5 | 11.97× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 634,500.0 | 53,020.0 | 11.97× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,895.0 | 158.0 | 11.99× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 462,810.0 | 38,507.7 | 12.02× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 148,329.0 | 12,276.0 | 12.08× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,973.7 | 244.3 | 12.18× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 77,076.0 | 6,307.5 | 12.22× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,598.0 | 293.7 | 12.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,707.0 | 300.8 | 12.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,415.0 | 1,650.0 | 12.37× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,526.5 | 123.2 | 12.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 400.0 | 12.50× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,825.0 | 1,580.0 | 12.55× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,585.3 | 206.0 | 12.55× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,760.0 | 1,570.0 | 12.59× faster |
| linspace: subnormal scalar endpoints | 8 samples | 5,925.0 | 470.0 | 12.61× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,753.1 | 296.9 | 12.64× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 252,895.0 | 19,910.0 | 12.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,000.0 | 1,100.0 | 12.73× faster |
| Array method: all | 3 elements | 1,251.9 | 98.3 | 12.74× faster |
| linspace: endpoint=False | 8 samples | 4,340.0 | 340.0 | 12.76× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 31,230.0 | 2,445.0 | 12.77× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 707,894.0 | 55,249.8 | 12.81× faster |
| linspace: retstep=True | 8 samples | 4,615.0 | 360.0 | 12.82× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,150.0 | 1,100.0 | 12.86× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 4,137.5 | 321.5 | 12.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,200.0 | 1,100.0 | 12.91× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 697,771.5 | 54,021.5 | 12.92× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,177.3 | 244.5 | 12.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,300.0 | 1,100.0 | 13.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,675.8 | 2,354.2 | 13.03× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 239,445.5 | 18,346.5 | 13.05× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 758,138.7 | 58,015.2 | 13.07× faster |
| sum | 128 values, packed bool | 2,393.5 | 183.0 | 13.08× faster |
| Arguments: randint dtype | 8 Boolean elements | 5,417.2 | 413.8 | 13.09× faster |
| unravel index | 1,024 elements | 15,981.0 | 1,214.0 | 13.16× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 83,372.5 | 6,299.5 | 13.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 18,263.7 | 1,378.9 | 13.25× faster |
| Arguments: size axis | 8 × 3, float64 | 2,080.8 | 157.0 | 13.25× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 164,702.0 | 12,365.0 | 13.32× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 679,791.0 | 50,869.3 | 13.36× faster |
| mean | 3 elements | 2,706.0 | 201.5 | 13.43× faster |
| tile | 3 elements | 2,581.7 | 191.5 | 13.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,697.3 | 867.2 | 13.49× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,080.1 | 1,262.9 | 13.52× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 684,773.8 | 50,488.5 | 13.56× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 744,481.0 | 54,839.7 | 13.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,525.0 | 1,210.0 | 13.66× faster |
| any | 1,024 elements | 3,161.7 | 230.5 | 13.72× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,372.7 | 245.5 | 13.74× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,320,340.0 | 387,200.0 | 13.74× faster |
| random.seed | seed value | 1,443.2 | 104.8 | 13.78× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,100.1 | 1,600.0 | 13.81× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,775.0 | 490.0 | 13.83× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 8,760.0 | 627.5 | 13.96× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,254.5 | 160.0 | 14.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,700.0 | 900.0 | 14.11× faster |
| Arguments: size axis | 512 × 3, float64 | 2,270.0 | 160.0 | 14.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 11,757.0 | 824.2 | 14.26× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 9,086.5 | 636.7 | 14.27× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,768,560.0 | 753,060.0 | 14.30× faster |
| 2D vector distance | pre-existing rows | 1,874.7 | 130.5 | 14.37× faster |
| mean method: out | 512 × 4 × 3, float64 | 55,260.0 | 3,830.0 | 14.43× faster |
| linalg.norm | 3 elements | 1,278.9 | 88.4 | 14.47× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,480.8 | 240.5 | 14.47× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,675.0 | 4,190.0 | 14.48× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,765.0 | 190.0 | 14.55× faster |
| 3D vector distance | pre-existing rows | 1,909.3 | 130.6 | 14.61× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,399.9 | 1,600.0 | 14.62× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,609,540.0 | 383,520.0 | 14.63× faster |
| distance | 3 elements | 1,972.5 | 134.2 | 14.70× faster |
| linspace: array endpoints, axis=1 | 512 samples | 24,990.0 | 1,700.0 | 14.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,899.9 | 400.0 | 14.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 400.0 | 14.75× faster |
| 2D vector length (norm) | pre-existing rows | 1,268.7 | 84.7 | 14.98× faster |
| all | 3 elements | 2,047.0 | 136.2 | 15.03× faster |
| Output reuse: nanmin | 8 × 3, float64 | 4,415.5 | 291.2 | 15.16× faster |
| 3D vector squared distance | pre-existing rows | 1,256.5 | 82.8 | 15.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,845.5 | 120.2 | 15.35× faster |
| squared distance | 3 elements | 1,303.4 | 84.9 | 15.36× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,562,620.0 | 752,440.0 | 15.37× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 57,420.0 | 3,730.0 | 15.39× faster |
| 3D vector length (norm) | pre-existing rows | 1,323.0 | 85.9 | 15.40× faster |
| linspace: dtype=float64 | 8 samples | 5,390.0 | 350.0 | 15.40× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,569.3 | 231.8 | 15.40× faster |
| 2D vector squared distance | pre-existing rows | 1,255.1 | 81.3 | 15.44× faster |
| argwhere | 3 elements | 2,298.7 | 148.2 | 15.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 12,550.0 | 800.0 | 15.69× faster |
| roll | 1,024 elements | 7,551.2 | 481.2 | 15.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 12,600.0 | 800.0 | 15.75× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,425.0 | 3,740.0 | 15.89× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 195,343.0 | 12,240.8 | 15.96× faster |
| random.randint | 3 elements | 4,876.5 | 304.5 | 16.01× faster |
| linalg.det | 3 × 3 | 2,764.3 | 172.4 | 16.04× faster |
| determinant | 3 × 3 | 2,766.9 | 172.4 | 16.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,900.0 | 800.0 | 16.12× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 451,362.3 | 27,766.2 | 16.26× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 455,973.7 | 28,036.5 | 16.26× faster |
| in-place mod | 1,024 elements | 8,150.0 | 500.0 | 16.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 300.0 | 16.33× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 13,100.0 | 800.0 | 16.37× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 449,525.8 | 27,376.0 | 16.42× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 470,168.8 | 28,592.8 | 16.44× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,290.0 | 200.0 | 16.45× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 447,978.5 | 27,059.0 | 16.56× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 453,093.0 | 27,047.2 | 16.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 450,662.3 | 26,799.0 | 16.82× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 469,160.0 | 27,850.2 | 16.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,850.0 | 800.0 | 17.31× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,199.2 | 240.6 | 17.45× faster |
| unique | 1,024 elements | 12,984.5 | 732.2 | 17.73× faster |
| normalize | 3 elements | 2,133.6 | 120.0 | 17.78× faster |
| roll | 3 elements | 7,165.2 | 402.3 | 17.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,852.0 | 941.8 | 17.89× faster |
| nanmax | 3 elements, finite/NaN | 3,042.5 | 169.5 | 17.95× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,665.2 | 924.2 | 18.03× faster |
| nanmin | 3 elements, finite/NaN | 3,012.3 | 167.0 | 18.04× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 5,793.5 | 320.0 | 18.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,950.0 | 600.0 | 18.25× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,947.3 | 325.5 | 18.27× faster |
| 3D vector normalization | pre-existing rows | 2,154.6 | 116.5 | 18.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,121.5 | 221.9 | 18.58× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,320.8 | 232.1 | 18.62× faster |
| Output reuse: mean | 8 × 3, float64 | 4,310.7 | 231.0 | 18.66× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,416.0 | 343.5 | 18.68× faster |
| 2D vector normalization | pre-existing rows | 2,112.3 | 112.0 | 18.86× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,459.8 | 235.5 | 18.93× faster |
| unique: return counts | 8 elements | 9,330.0 | 490.0 | 19.04× faster |
| Output reuse: any | 512 × 3, float64 | 8,985.5 | 458.0 | 19.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,394.5 | 223.4 | 19.67× faster |
| linspace | 3 elements | 4,712.6 | 239.2 | 19.70× faster |
| Output reuse: var | 8 × 3, float64 | 10,462.3 | 523.2 | 19.99× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 600.0 | 20.00× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 70,155.0 | 3,460.0 | 20.28× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,110.0 | 730.0 | 20.70× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,186.8 | 682.5 | 20.79× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,210.0 | 2,490.0 | 21.37× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 70,085.0 | 3,240.0 | 21.63× faster |
| Output reuse: std | 8 × 3, float64 | 12,340.5 | 560.0 | 22.04× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,940.0 | 2,435.0 | 22.15× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 50,740.0 | 2,270.0 | 22.35× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,275.2 | 279.0 | 22.49× faster |
| unique: return index, return counts, return inverse | 8 elements | 17,790.0 | 790.0 | 22.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,300.0 | 500.0 | 22.60× faster |
| sum function: out | 512 × 4 × 3, float64 | 53,235.0 | 2,350.0 | 22.65× faster |
| allclose | 16 × 16, strided float64, broadcast column | 24,340.5 | 1,066.2 | 22.83× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,700.0 | 600.0 | 22.83× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,870.3 | 474.2 | 22.92× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 78,025.0 | 3,370.0 | 23.15× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,345.7 | 229.8 | 23.27× faster |
| Array protocol: contains | 3 int64 elements | 1,571.8 | 67.4 | 23.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,100.0 | 600.0 | 23.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,800.0 | 500.0 | 23.60× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 38,421.0 | 1,607.5 | 23.90× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,800.0 | 3,330.0 | 24.56× faster |
| Arguments: unique equal nan | 8 elements | 9,581.0 | 389.5 | 24.60× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,200.0 | 600.0 | 25.33× faster |
| nansum | 3 elements, finite/NaN | 4,171.5 | 163.8 | 25.47× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,400.0 | 600.0 | 25.67× faster |
| Arguments: var correction | 8 × 3, float64 | 10,670.2 | 404.0 | 26.41× faster |
| coplanar: integer points | 576 elements | 36,052.5 | 1,362.0 | 26.47× faster |
| unique: return counts | 512 elements | 12,530.0 | 470.0 | 26.66× faster |
| isclose | 16 × 16, strided float64, broadcast column | 21,990.5 | 818.7 | 26.86× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,448.0 | 162.0 | 27.46× faster |
| Arguments: isclose atol | 8 × 3, float64 | 15,057.8 | 524.2 | 28.72× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,395.0 | 393.5 | 28.96× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 15,075.5 | 516.0 | 29.22× faster |
| Arguments: unique options | 8 elements | 20,326.2 | 688.5 | 29.52× faster |
| isclose | 16 × 16, strided int64, broadcast column | 23,063.0 | 757.7 | 30.44× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,813.3 | 354.5 | 30.50× faster |
| Arguments: std correction | 8 × 3, float64 | 11,135.8 | 356.5 | 31.24× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,222.5 | 355.3 | 31.59× faster |
| unique | 3 elements | 7,499.9 | 232.1 | 32.31× faster |
| isclose | 3 elements | 15,079.3 | 388.0 | 38.86× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 17,139.2 | 430.0 | 39.86× faster |
| sum | 16,384 values, packed bool | 15,053.2 | 377.0 | 39.93× faster |
| Arguments: allclose atol | 8 × 3, float64 | 17,175.5 | 411.5 | 41.74× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 16,989.2 | 391.3 | 43.42× faster |
| std | 3 elements | 10,414.3 | 235.5 | 44.22× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 42,016.3 | 896.7 | 46.85× faster |
| unique: axis=0, return index | 8 × 2 | 31,180.0 | 610.0 | 51.12× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 131,711.0 | 2,478.0 | 53.15× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 48,150.0 | 860.0 | 55.99× faster |
| var | 3 elements | 9,711.3 | 169.0 | 57.46× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 19,013.0 | 319.5 | 59.51× faster |
| unique: axis=0, return counts | 8 × 2 | 37,605.0 | 610.0 | 61.65× faster |
| allclose | 3 elements | 18,093.3 | 272.8 | 66.34× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 34,740.2 | 299.5 | 115.99× faster |
| cross | 3 elements | 16,994.0 | 128.9 | 131.87× faster |
| 3D vector cross product | pre-existing rows | 16,708.0 | 126.5 | 132.13× faster |
| Array protocol: repr | 3 int64 elements | 20,414.5 | 103.1 | 198.01× faster |
| coplanar | 4 points | 23,418.0 | 73.0 | 320.79× faster |
| coplanar | 1,024 points | 1,470,433.7 | 2,295.8 | 640.50× faster |
| get vector math | Python setting | — | 64.3 | — |
| set vector math | Python setting | — | 58.1 | — |
| vector math | Python setting | — | 1,266.5 | — |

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
