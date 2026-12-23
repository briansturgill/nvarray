# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-22 15:39 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**9005 benchmark measurements** · **4501 NumPy comparisons**

nvarray faster than NumPy: **4219/4501**
Output reuse at or above 2.0× NumPy: **905/1118**
Median nvarray vs NumPy: **3.07× faster** · Average nvarray vs NumPy: **4.61× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 6,466.7 | 54,933.4 | 8.49× slower |
| stack: rank 3, bool, contiguous, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 7,500.0 | 56,233.3 | 7.50× slower |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 3,625.0 | 12,150.0 | 3.35× slower |
| stack: rank 2, bool, contiguous, axis=0 **NumPy wins** | 4,097 × 3 | 3,937.5 | 11,662.5 | 2.96× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 7,091.7 | 18,791.7 | 2.65× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 3,290.9 | 8,627.3 | 2.62× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 6,866.7 | 17,675.0 | 2.57× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 9,987.5 | 25,700.0 | 2.57× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,727.3 | 22,163.6 | 2.54× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 9,090.9 | 22,754.5 | 2.50× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 6,866.7 | 17,183.3 | 2.50× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,183.3 | 32,866.7 | 2.49× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,533.3 | 33,716.7 | 2.49× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,000.0 | 24,900.0 | 2.49× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,050.0 | 24,962.5 | 2.48× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,990.9 | 22,272.7 | 2.48× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 4,097 × 4 | 13,283.3 | 32,883.3 | 2.48× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,050.0 | 24,862.5 | 2.47× slower |
| stack: rank 2, bool, column, axis=0 **NumPy wins** | 4,097 × 3 | 4,000.0 | 9,825.0 | 2.46× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,600.0 | 33,300.0 | 2.45× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,350.0 | 32,666.7 | 2.45× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 4,097 × 4 | 13,716.7 | 33,466.7 | 2.44× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 7,025.0 | 17,058.3 | 2.43× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 4,097 × 4 | 13,800.0 | 33,183.3 | 2.40× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 4,097 × 4 | 13,866.7 | 33,250.0 | 2.40× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 4,097 × 3 | 10,375.0 | 24,862.5 | 2.40× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 9,163.6 | 21,863.6 | 2.39× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 4,097 × 2 | 6,816.7 | 16,150.0 | 2.37× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 4,097 × 2 | 7,333.3 | 17,300.0 | 2.36× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 4,097 × 3 | 10,312.5 | 24,312.5 | 2.36× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 4,097 × 2 | 7,308.3 | 17,208.3 | 2.35× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 4,097 × 3 | 10,312.5 | 24,187.5 | 2.35× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,566.7 | 17,708.3 | 2.34× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 9,127.3 | 21,309.1 | 2.33× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 4,097 × 3 | 10,287.5 | 23,925.0 | 2.33× slower |
| stack: rank 3, bool, contiguous, axis=0 **NumPy wins** | 576 × 3 × 5 | 3,781.8 | 8,700.0 | 2.30× slower |
| argmax: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 4,097 × 2 | 7,375.0 | 16,908.3 | 2.29× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 512 × 17 | 8,609.1 | 19,645.5 | 2.28× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,525.0 | 17,100.0 | 2.27× slower |
| argmax: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 18,400.0 | 41,466.7 | 2.25× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 9,381.8 | 21,081.8 | 2.25× slower |
| argmax: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 37,166.7 | 83,266.7 | 2.24× slower |
| argmax: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 18,166.7 | 40,133.3 | 2.21× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 512 × 17 | 8,718.2 | 19,236.4 | 2.21× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 512 × 17 | 8,736.4 | 19,263.6 | 2.20× slower |
| argmax: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 4,097 × 2 | 7,700.0 | 16,875.0 | 2.19× slower |
| argmax: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 4,097 × 2 | 7,866.7 | 16,975.0 | 2.16× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,448.5 | 13,795.5 | 2.14× slower |
| argmax: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 39,433.4 | 83,400.0 | 2.11× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 6,596.5 | 13,794.0 | 2.09× slower |
| argmax: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 18,833.3 | 39,316.7 | 2.09× slower |
| argmax: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,816.7 | 39,233.3 | 2.09× slower |
| Arguments: asarray copy **NumPy wins** | 512 × 3, float64 | 150.0 | 310.0 | 2.07× slower |
| Arguments: array copy **NumPy wins** | 512 × 3, float64 | 150.0 | 310.0 | 2.07× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 512 × 17 | 8,827.3 | 18,127.3 | 2.05× slower |
| argmin: axis=0, width 32, float64, reversed, periodic **NumPy wins** | 512 × 32 | 17,833.3 | 36,600.0 | 2.05× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 35,200.0 | 72,200.0 | 2.05× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 34,566.7 | 70,800.0 | 2.05× slower |
| argmin: axis=0, width 64, float64, packed, periodic **NumPy wins** | 512 × 64 | 35,766.7 | 72,933.3 | 2.04× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 12,262.5 | 24,987.5 | 2.04× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,300.0 | 71,866.7 | 2.04× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 12,325.0 | 25,050.0 | 2.03× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 36,300.0 | 73,766.6 | 2.03× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 512 × 17 | 8,972.7 | 18,218.2 | 2.03× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 512 × 17 | 8,927.3 | 18,045.5 | 2.02× slower |
| argmin: axis=0, width 32, float64, packed, periodic **NumPy wins** | 512 × 32 | 17,800.0 | 35,300.0 | 1.98× slower |
| stack: rank 3, int64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 39,733.3 | 78,633.3 | 1.98× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 4,097 × 3 | 12,350.0 | 24,350.0 | 1.97× slower |
| argmax: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 40,466.7 | 79,433.3 | 1.96× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 4,097 × 8 | 35,066.7 | 68,633.3 | 1.96× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 4,097 × 8 | 35,200.0 | 68,433.3 | 1.94× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 4,097 × 8 | 35,066.7 | 68,100.0 | 1.94× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 4,097 × 3 | 12,350.0 | 23,825.0 | 1.93× slower |
| argmax: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 41,600.0 | 79,500.0 | 1.91× slower |
| argmin: axis=0, width 64, float64, reversed, periodic **NumPy wins** | 512 × 64 | 37,766.7 | 72,166.7 | 1.91× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 4,097 × 8 | 35,900.0 | 68,166.7 | 1.90× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 42,200.0 | 79,900.0 | 1.89× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 41,300.0 | 78,000.0 | 1.89× slower |
| argmax: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 96,066.7 | 181,033.3 | 1.88× slower |
| argmin: axis=0, width 64, float64, reversed, irregular **NumPy wins** | 512 × 64 | 37,066.7 | 69,433.4 | 1.87× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 41,000.0 | 76,266.7 | 1.86× slower |
| stack: rank 3, bool, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 13,033.3 | 24,200.0 | 1.86× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 5,685.7 | 10,547.6 | 1.86× slower |
| argmax: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 512 × 32 | 21,316.7 | 39,533.3 | 1.85× slower |
| argmin: axis=0, width 32, float64, stepped, periodic **NumPy wins** | 512 × 32 | 20,183.3 | 37,350.0 | 1.85× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 43,666.7 | 80,566.7 | 1.85× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 4,097 × 9 | 41,300.0 | 75,866.7 | 1.84× slower |
| argmin: axis=0, width 64, float64, packed, irregular **NumPy wins** | 512 × 64 | 37,733.3 | 69,300.0 | 1.84× slower |
| argmax: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 95,766.7 | 175,633.4 | 1.83× slower |
| argmin: axis=0, width 32, float64, packed, irregular **NumPy wins** | 512 × 32 | 18,250.0 | 33,333.3 | 1.83× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, True | 54.6 | 99.5 | 1.82× slower |
| Array protocol: bool **NumPy wins** | single Boolean element, False | 54.4 | 98.8 | 1.82× slower |
| argmin: axis=0, width 32, float64, reversed, irregular **NumPy wins** | 512 × 32 | 18,366.7 | 33,300.0 | 1.81× slower |
| argmax: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 22,033.3 | 39,883.3 | 1.81× slower |
| argmin: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 4,097 × 9 | 41,333.3 | 74,766.7 | 1.81× slower |
| argmax: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 102,000.0 | 184,500.0 | 1.81× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 4,097 × 9 | 42,066.7 | 74,766.7 | 1.78× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 4,097 × 9 | 41,966.6 | 74,100.0 | 1.77× slower |
| argmax: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,809.5 | 10,133.3 | 1.74× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 19,033.3 | 32,766.7 | 1.72× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 19,700.0 | 33,850.0 | 1.72× slower |
| argmax: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,245.8 | 9,004.2 | 1.72× slower |
| argmax: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 107,400.0 | 184,133.3 | 1.71× slower |
| argmax: axis=0, width 9, float64, reversed, irregular **NumPy wins** | 512 × 9 | 6,009.5 | 10,257.1 | 1.71× slower |
| argmin: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,661.9 | 9,661.9 | 1.71× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 52,933.3 | 90,200.0 | 1.70× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 4,097 × 4 | 19,600.0 | 33,383.3 | 1.70× slower |
| argmax: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 97,633.3 | 166,200.0 | 1.70× slower |
| argmax: axis=0, width 9, float64, packed, periodic **NumPy wins** | 512 × 9 | 5,952.4 | 10,128.6 | 1.70× slower |
| argmax: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 6,038.1 | 10,271.4 | 1.70× slower |
| argmin: axis=0, width 128, float64, packed, periodic **NumPy wins** | 512 × 128 | 102,566.7 | 174,400.0 | 1.70× slower |
| argmin: axis=0, width 32, float64, stepped, irregular **NumPy wins** | 512 × 32 | 20,550.0 | 34,900.0 | 1.70× slower |
| argmax: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 104,900.0 | 178,100.0 | 1.70× slower |
| argmax: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,562.5 | 9,441.7 | 1.70× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 4,097 × 4 | 19,616.7 | 33,283.3 | 1.70× slower |
| argmax: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 98,433.3 | 166,466.7 | 1.69× slower |
| argmax: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 107,666.7 | 181,933.3 | 1.69× slower |
| argmin: axis=0, width 9, float64, reversed, periodic **NumPy wins** | 512 × 9 | 5,590.5 | 9,423.8 | 1.69× slower |
| argmin: axis=0, width 8, float64, reversed, irregular **NumPy wins** | 512 × 8 | 5,208.3 | 8,775.0 | 1.68× slower |
| argmax: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 5,491.7 | 9,250.0 | 1.68× slower |
| argmin: axis=0, width 9, float64, packed, irregular **NumPy wins** | 512 × 9 | 5,776.2 | 9,728.6 | 1.68× slower |
| argmin: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 110,833.3 | 185,933.4 | 1.68× slower |
| argmin: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 5,229.2 | 8,745.8 | 1.67× slower |
| argmax: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 107,300.0 | 177,633.3 | 1.66× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 6,242.9 | 10,309.5 | 1.65× slower |
| argmax: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 106,766.7 | 175,866.6 | 1.65× slower |
| argmin: axis=0, width 128, float64, stepped, periodic **NumPy wins** | 512 × 128 | 108,666.7 | 178,866.7 | 1.65× slower |
| argmax: axis=0, width 128, float64, stepped, irregular **NumPy wins** | 512 × 128 | 107,733.3 | 177,266.7 | 1.65× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 6,181.0 | 10,147.6 | 1.64× slower |
| argmin: axis=0, width 17, float64, packed, periodic **NumPy wins** | 4,097 × 17 | 97,966.7 | 160,533.3 | 1.64× slower |
| argmax: axis=0, width 8, float64, packed, periodic **NumPy wins** | 512 × 8 | 5,625.0 | 9,208.3 | 1.64× slower |
| argmin: axis=0, width 128, float64, reversed, irregular **NumPy wins** | 512 × 128 | 110,500.0 | 180,466.6 | 1.63× slower |
| argmin: axis=0, width 8, float64, packed, irregular **NumPy wins** | 512 × 8 | 5,416.7 | 8,812.5 | 1.63× slower |
| argmin: axis=0, width 128, float64, reversed, periodic **NumPy wins** | 512 × 128 | 104,000.0 | 168,600.0 | 1.62× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 54,266.7 | 87,966.7 | 1.62× slower |
| argmin: axis=0, width 8, float64, reversed, periodic **NumPy wins** | 512 × 8 | 5,420.8 | 8,700.0 | 1.60× slower |
| argmin: axis=0, width 17, float64, reversed, periodic **NumPy wins** | 4,097 × 17 | 97,733.3 | 156,200.0 | 1.60× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 4,097 × 3 × 5 | 39,733.3 | 63,333.3 | 1.59× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 512 × 64 | 53,366.7 | 84,833.3 | 1.59× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 6,025.0 | 9,483.3 | 1.57× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 512 × 9 | 6,071.4 | 9,538.1 | 1.57× slower |
| Arguments: squeeze axis **NumPy wins** | 8 × 1 × 3, float64 | 472.0 | 740.0 | 1.57× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 38,000.0 | 59,466.7 | 1.56× slower |
| argmin: axis=0, width 17, float64, stepped, periodic **NumPy wins** | 4,097 × 17 | 113,366.7 | 176,800.0 | 1.56× slower |
| argmin: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 512 × 8 | 5,600.0 | 8,720.8 | 1.56× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 512 × 9 | 6,100.0 | 9,466.7 | 1.55× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 512 × 8 | 5,945.8 | 9,204.2 | 1.55× slower |
| argmax: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 107,633.3 | 165,933.3 | 1.54× slower |
| argmin: axis=0, width 128, float64, packed, irregular **NumPy wins** | 512 × 128 | 106,233.4 | 163,200.0 | 1.54× slower |
| argmin: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 512 × 64 | 53,800.0 | 81,866.7 | 1.52× slower |
| argmax: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 55,066.7 | 82,900.0 | 1.51× slower |
| Arguments: astype copy **NumPy wins** | 512 × 3, float64 | 160.0 | 240.0 | 1.50× slower |
| stack: rank 3, float64, column, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 30,966.7 | 46,400.0 | 1.50× slower |
| linspace: subnormal scalar endpoints **NumPy wins** | 512 samples | 11,855.0 | 17,760.0 | 1.50× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 512 × 8 | 5,900.0 | 8,837.5 | 1.50× slower |
| argmax: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 52,533.3 | 78,666.7 | 1.50× slower |
| concatenate: rank 4, bool, contiguous, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 538,800.0 | 806,060.0 | 1.50× slower |
| Arguments: squeeze axis **NumPy wins** | 512 × 1 × 3, float64 | 500.0 | 740.0 | 1.48× slower |
| concatenate: rank 4, bool, stepped, axis=1 **NumPy wins** | 35,937 × 2 × 3 × 3 | 546,580.0 | 807,120.0 | 1.48× slower |
| linspace: subnormal scalar endpoints, retstep=True **NumPy wins** | 512 samples | 11,920.0 | 17,575.0 | 1.47× slower |
| argmin: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 2,968.8 | 4,350.0 | 1.47× slower |
| argmin: axis=0, width 17, float64, reversed, irregular **NumPy wins** | 4,097 × 17 | 97,866.7 | 142,566.7 | 1.46× slower |
| argmin: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 3,022.9 | 4,379.2 | 1.45× slower |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 **Below 2.0×** | 4,097 elements | 2,912.5 | 4,212.5 | 1.45× slower |
| argmin: axis=0, width 17, float64, packed, irregular **NumPy wins** | 4,097 × 17 | 98,433.3 | 141,900.0 | 1.44× slower |
| argmin: axis=0, width 9, float64, stepped, periodic **NumPy wins** | 4,097 × 9 | 54,266.7 | 78,133.3 | 1.44× slower |
| argmax: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 49,566.7 | 71,266.7 | 1.44× slower |
| argmin: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 2,997.9 | 4,293.7 | 1.43× slower |
| argmin: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 3,047.9 | 4,360.4 | 1.43× slower |
| Arguments: trace axes offset **NumPy wins** | 512 × 3 × 4, offset=1 | 8,300.0 | 11,745.0 | 1.42× slower |
| Output reuse: stack: rank 1, bool, column, axis=0 **Below 2.0×** | 4,097 elements | 2,970.8 | 4,200.0 | 1.41× slower |
| argmax: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 50,366.7 | 71,133.3 | 1.41× slower |
| stack: rank 1, bool, contiguous, axis=0 **NumPy wins** | 4,097 elements | 2,895.8 | 4,062.5 | 1.40× slower |
| argmin: axis=0, width 9, float64, stepped, irregular **NumPy wins** | 4,097 × 9 | 54,066.7 | 75,766.7 | 1.40× slower |
| Arguments: sort axis **NumPy wins** | 512 × 3, float64 | 31,445.0 | 43,985.0 | 1.40× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 63,533.4 | 87,866.7 | 1.38× slower |
| argmin: axis=0, width 8, float64, stepped, irregular **NumPy wins** | 4,097 × 8 | 50,066.7 | 69,200.0 | 1.38× slower |
| stack: rank 1, bool, column, axis=0 **NumPy wins** | 4,097 elements | 3,012.5 | 4,158.3 | 1.38× slower |
| argmin: axis=0, width 8, float64, stepped, periodic **NumPy wins** | 4,097 × 8 | 49,966.7 | 68,533.3 | 1.37× slower |
| argmax: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 32,666.6 | 44,566.7 | 1.36× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 136,500.0 | 185,966.6 | 1.36× slower |
| argmin: axis=0, width 32, float64, columns, irregular **NumPy wins** | 4,097 × 32 | 32,733.3 | 44,333.3 | 1.35× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 4,097 × 64 | 80,333.3 | 106,933.3 | 1.33× slower |
| argmax: axis=0, width 4, float64, reversed, irregular **NumPy wins** | 512 × 4 | 3,339.6 | 4,435.4 | 1.33× slower |
| argmax: axis=0, width 4, float64, packed, irregular **NumPy wins** | 512 × 4 | 3,410.4 | 4,435.4 | 1.30× slower |
| argmax: axis=0, width 4, float64, packed, periodic **NumPy wins** | 512 × 4 | 3,379.2 | 4,387.5 | 1.30× slower |
| Arguments: repeat counts **NumPy wins** | 512 × 3, float64 | 8,225.0 | 10,670.0 | 1.30× slower |
| Arguments: norm keepdims **NumPy wins** | 512 × 3, float64 | 10,240.0 | 13,245.0 | 1.29× slower |
| argmin: axis=0, width 17, float64, stepped, irregular **NumPy wins** | 4,097 × 17 | 113,333.3 | 145,966.7 | 1.29× slower |
| argmin: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 512 × 4 | 3,408.3 | 4,372.9 | 1.28× slower |
| argmax: axis=0, width 4, float64, reversed, periodic **NumPy wins** | 512 × 4 | 3,422.9 | 4,385.4 | 1.28× slower |
| argmin: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,607.7 | 3,324.6 | 1.27× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 13,829.5 | 17,553.5 | 1.27× slower |
| argmin: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,633.8 | 3,327.7 | 1.26× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 4,097 × 128 | 141,200.0 | 177,533.3 | 1.26× slower |
| argmin: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 2,655.4 | 3,336.9 | 1.26× slower |
| argmin: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 512 × 4 | 3,429.2 | 4,302.1 | 1.25× slower |
| argmin: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 18,733.3 | 23,400.0 | 1.25× slower |
| argmin: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 2,663.1 | 3,318.5 | 1.25× slower |
| argmax: axis=0, width 17, float64, columns, irregular **NumPy wins** | 4,097 × 17 | 18,666.7 | 23,233.3 | 1.24× slower |
| argmax: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 10,833.3 | 13,400.0 | 1.24× slower |
| argmax: axis=0, width 3, float64, reversed, periodic **NumPy wins** | 512 × 3 | 2,653.8 | 3,273.8 | 1.23× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 45,700.0 | 56,366.7 | 1.23× slower |
| stack: rank 3, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 × 5 | 46,000.0 | 56,600.0 | 1.23× slower |
| argmax: axis=0, width 3, float64, packed, periodic **NumPy wins** | 512 × 3 | 2,690.8 | 3,293.8 | 1.22× slower |
| argmax: axis=0, width 3, float64, packed, irregular **NumPy wins** | 512 × 3 | 2,720.0 | 3,327.7 | 1.22× slower |
| argmin: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 512 × 3 | 2,795.4 | 3,401.5 | 1.22× slower |
| argmin: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 512 × 3 | 2,749.2 | 3,338.5 | 1.21× slower |
| argmax: axis=0, width 3, float64, reversed, irregular **NumPy wins** | 512 × 3 | 2,700.0 | 3,269.2 | 1.21× slower |
| argmin: axis=0, width 9, float64, columns, irregular **NumPy wins** | 4,097 × 9 | 10,300.0 | 12,333.3 | 1.20× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=1 **Below 2.0×** | 576 × 3 × 5 | 8,318.2 | 9,872.7 | 1.19× slower |
| 2D reflected true division **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 5,850.0 | 6,900.1 | 1.18× slower |
| concatenate: rank 4, int64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 13,817.0 | 16,231.0 | 1.17× slower |
| argmax: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,933.3 | 11,633.3 | 1.17× slower |
| argmax: axis=0, width 4, float64, stepped, irregular **NumPy wins** | 512 × 4 | 3,764.6 | 4,397.9 | 1.17× slower |
| concatenate: rank 4, float64, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 13,979.5 | 16,323.5 | 1.17× slower |
| 2D reflected multiplication **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 4,200.0 | 1.17× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 35,666.7 | 41,566.6 | 1.17× slower |
| argmax: axis=0, width 4, float64, stepped, periodic **NumPy wins** | 512 × 4 | 3,795.8 | 4,408.3 | 1.16× slower |
| argmax: axis=0, width 3, float64, stepped, periodic **NumPy wins** | 512 × 3 | 2,818.5 | 3,270.8 | 1.16× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first **NumPy wins** | 4,097 × 9 | 36,266.7 | 42,033.3 | 1.16× slower |
| argmax: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 11,066.7 | 12,800.0 | 1.16× slower |
| argmax: axis=0, width 3, float64, stepped, irregular **NumPy wins** | 512 × 3 | 2,824.6 | 3,266.2 | 1.16× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first **NumPy wins** | 4,097 × 9 | 35,666.7 | 41,233.3 | 1.16× slower |
| argmin: axis=0, width 8, float64, columns, irregular **NumPy wins** | 4,097 × 8 | 9,466.7 | 10,900.0 | 1.15× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first **NumPy wins** | 4,097 × 9 | 35,333.3 | 40,200.0 | 1.14× slower |
| 2D reflected subtraction **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,699.9 | 4,200.0 | 1.14× slower |
| 2D reflected addition **NumPy wins** | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 4,200.0 | 1.14× slower |
| concatenate: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 12,489.5 | 14,098.0 | 1.13× slower |
| stack: rank 3, bool, contiguous, axis=1 **NumPy wins** | 576 × 3 × 5 | 8,590.9 | 9,690.9 | 1.13× slower |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 34,633.4 | 38,933.3 | 1.12× slower |
| Arguments: argsort axis **NumPy wins** | 512 × 3, float64 | 38,145.0 | 42,720.0 | 1.12× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,311.7 | 1,468.4 | 1.12× slower |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro **NumPy wins** | 576 × 2 × 3 × 3 | 21,202.0 | 23,671.0 | 1.12× slower |
| argmax: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 22,866.7 | 25,433.3 | 1.11× slower |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 35,700.0 | 39,633.4 | 1.11× slower |
| concatenate: rank 4, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 10,013.0 | 11,108.0 | 1.11× slower |
| concatenate: rank 4, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 × 3 | 10,016.0 | 11,110.0 | 1.11× slower |
| argmin: axis=0, width 64, float64, columns, irregular **NumPy wins** | 512 × 64 | 10,600.0 | 11,666.6 | 1.10× slower |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 34,900.0 | 38,166.7 | 1.09× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 19,507.4 | 21,305.9 | 1.09× slower |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first **NumPy wins** | 4,097 × 9 | 35,466.7 | 38,500.0 | 1.09× slower |
| argmin: axis=0, width 128, float64, columns, irregular **NumPy wins** | 512 × 128 | 21,866.7 | 23,733.4 | 1.09× slower |
| hstack: rank 4, bool, reversed, axis=1 **NumPy wins** | 576 × 2 × 3 × 3 | 13,775.5 | 14,949.5 | 1.09× slower |
| argmin: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 2,850.0 | 3,091.7 | 1.08× slower |
| argmin: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 947,466.7 | 1,027,066.7 | 1.08× slower |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 45,133.3 | 48,800.0 | 1.08× slower |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 50,066.7 | 53,833.4 | 1.08× slower |
| argmax: axis=0, width 64, float64, stepped, irregular **NumPy wins** | 4,097 × 64 | 819,266.7 | 876,700.0 | 1.07× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,592.6 | 1,703.9 | 1.07× slower |
| concatenate: rank 3, float64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 4,192.5 | 4,480.5 | 1.07× slower |
| argmax: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,216.7 | 5,566.7 | 1.07× slower |
| stack: rank 3, bool, reversed, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 44,900.0 | 47,900.0 | 1.07× slower |
| concatenate: rank 3, int64, reversed, axis=0 **NumPy wins** | 576 × 2 × 3 | 4,200.0 | 4,460.0 | 1.06× slower |
| stack: rank 3, bool, inner step, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 50,800.0 | 53,833.4 | 1.06× slower |
| Output reuse: divmod interleaved **Below 2.0×** | 10,000 elements | 78,423.0 | 83,077.5 | 1.06× slower |
| argmin: axis=0, width 4, float64, columns, irregular **NumPy wins** | 4,097 × 4 | 5,066.7 | 5,350.0 | 1.06× slower |
| argmax: axis=0, width 128, float64, columns, periodic **NumPy wins** | 4,097 × 128 | 133,366.6 | 140,133.3 | 1.05× slower |
| argmax: axis=0, width 64, float64, columns, periodic **NumPy wins** | 4,097 × 64 | 62,900.0 | 65,633.3 | 1.04× slower |
| argmin: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 512 × 2 | 2,279.4 | 2,378.4 | 1.04× slower |
| stack: rank 3, bool, contiguous, axis=3 **NumPy wins** | 4,097 × 3 × 5 | 47,266.7 | 49,300.0 | 1.04× slower |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 11,437.5 | 11,925.0 | 1.04× slower |
| argmax: axis=0, width 64, float64, stepped, periodic **NumPy wins** | 4,097 × 64 | 847,666.7 | 883,666.6 | 1.04× slower |
| argmin: axis=0, width 2, float64, packed, periodic **NumPy wins** | 512 × 2 | 2,286.6 | 2,382.5 | 1.04× slower |
| argmax: axis=0, width 3, float64, columns, irregular **NumPy wins** | 4,097 × 3 | 4,237.5 | 4,412.5 | 1.04× slower |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 86,100.0 | 89,200.0 | 1.04× slower |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 35,937 elements, float64, vector/vector | 14,335.5 | 14,830.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 80.0 | 82.5 | 1.03× slower |
| argmax: axis=0, width 2, float64, reversed, periodic **NumPy wins** | 512 × 2 | 2,278.3 | 2,337.1 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 80.5 | 82.5 | 1.02× slower |
| argmin: axis=0, width 2, float64, reversed, irregular **NumPy wins** | 512 × 2 | 2,281.4 | 2,336.1 | 1.02× slower |
| argmin: axis=0, width 2, float64, packed, irregular **NumPy wins** | 512 × 2 | 2,299.0 | 2,347.4 | 1.02× slower |
| argmax: axis=0, width 32, float64, columns, periodic **NumPy wins** | 4,097 × 32 | 32,366.6 | 33,000.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 80.3 | 81.8 | 1.02× slower |
| argmax: axis=0, width 2, float64, packed, periodic **NumPy wins** | 512 × 2 | 2,357.7 | 2,395.9 | 1.02× slower |
| argmin: axis=0, width 2, float64, stepped, irregular **NumPy wins** | 512 × 2 | 2,303.1 | 2,340.2 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 81.3 | 82.5 | 1.02× slower |
| argmin: axis=0, width 2, float64, stepped, periodic **NumPy wins** | 512 × 2 | 2,345.4 | 2,379.4 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.2 | 52.7 | 1.01× slower |
| argmax: axis=0, width 2, float64, columns, irregular **NumPy wins** | 4,097 × 2 | 2,991.7 | 3,016.7 | 1.01× slower |
| argmax: axis=0, width 2, float64, packed, irregular **NumPy wins** | 512 × 2 | 2,319.6 | 2,323.7 | 1.00× slower |
| stack: rank 2, bool, inner step, axis=0 **NumPy wins** | 4,097 × 3 | 12,537.5 | 12,550.0 | 1.00× slower |
| argmin: axis=0, width 3, float64, columns, irregular | 4,097 × 3 | 4,062.5 | 4,050.0 | 1.00× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 4,097 × 32 | 32,666.6 | 32,533.3 | 1.00× faster |
| Output reuse: Temporary arrays: add **Below 2.0×** | 9,801 × 3, float64, matrix/matrix | 11,605.0 | 11,501.0 | 1.01× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 4,097 × 64 | 81,300.0 | 80,566.7 | 1.01× faster |
| stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 9,100.0 | 8,975.0 | 1.01× faster |
| argmax: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,481.8 | 3,427.3 | 1.02× faster |
| hstack: rank 4, int64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,232.0 | 14,987.0 | 1.02× faster |
| stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 9,012.5 | 8,862.5 | 1.02× faster |
| argmax: axis=0, width 32, float64, columns, irregular | 512 × 32 | 6,316.7 | 6,200.0 | 1.02× faster |
| hstack: rank 4, float64, reversed, axis=1 | 576 × 2 × 3 × 3 | 15,406.0 | 15,116.5 | 1.02× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 18,533.3 | 18,166.7 | 1.02× faster |
| Output reuse: divmod interleaved **Below 2.0×** | 576 elements | 5,988.7 | 5,866.0 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 53.1 | 51.9 | 1.02× faster |
| argmax: axis=0, width 2, float64, stepped, periodic | 512 × 2 | 2,334.0 | 2,283.5 | 1.02× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 47,413.2 | 46,352.8 | 1.02× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 9,036.4 | 8,818.2 | 1.02× faster |
| Arguments: rollaxis start | 8 × 1 × 3, float64 | 825.7 | 799.3 | 1.03× faster |
| argmin: axis=0, width 64, float64, stepped, irregular | 4,097 × 64 | 859,866.7 | 832,000.0 | 1.03× faster |
| argmax: axis=0, width 2, float64, stepped, irregular | 512 × 2 | 2,432.0 | 2,347.4 | 1.04× faster |
| Temporary arrays: multiply | 35,937 elements, float64, vector/vector | 16,053.5 | 15,469.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 102.1 | 98.1 | 1.04× faster |
| Arguments: rollaxis start | 512 × 1 × 3, float64 | 845.0 | 810.0 | 1.04× faster |
| argmin: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,637,033.3 | 1,562,466.7 | 1.05× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 4,097 × 128 | 134,533.3 | 128,233.3 | 1.05× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 56,033.3 | 53,400.0 | 1.05× faster |
| argmax: axis=0, width 2, float64, reversed, irregular | 512 × 2 | 2,442.3 | 2,324.7 | 1.05× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 10,784.5 | 10,257.3 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 19,806.3 | 18,821.0 | 1.05× faster |
| stack: rank 3, float64, inner step, axis=0 | 4,097 × 3 × 5 | 53,366.7 | 50,366.7 | 1.06× faster |
| stack: rank 3, int64, inner step, axis=0 | 4,097 × 3 × 5 | 55,566.7 | 52,433.3 | 1.06× faster |
| stack: rank 3, bool, inner step, axis=0 | 576 × 3 × 5 | 9,654.5 | 9,081.8 | 1.06× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 26,961.2 | 25,354.5 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 12,974.7 | 12,189.7 | 1.06× faster |
| log1p | 1,024 elements | 7,127.8 | 6,679.5 | 1.07× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,512.7 | 7,018.0 | 1.07× faster |
| argmin: axis=0, width 32, float64, columns, irregular | 512 × 32 | 6,050.0 | 5,650.0 | 1.07× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 9,299.7 | 8,680.5 | 1.07× faster |
| argmin: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,637,500.0 | 1,526,400.0 | 1.07× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 4,097 × 17 | 18,800.0 | 17,433.3 | 1.08× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 53,666.6 | 49,633.3 | 1.08× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,103.0 | 7,488.5 | 1.08× faster |
| stack: rank 3, float64, contiguous, axis=0 | 4,097 × 3 × 5 | 32,200.0 | 29,733.3 | 1.08× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 35,937 elements, float64, vector/scalar | 11,414.5 | 10,525.5 | 1.08× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 13,546.0 | 12,472.0 | 1.09× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 12,464.7 | 11,460.0 | 1.09× faster |
| arcsinh | 1,024 elements | 17,338.3 | 15,917.5 | 1.09× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,800.0 | 9,900.0 | 1.09× faster |
| log | 1,024 elements | 5,277.8 | 4,828.5 | 1.09× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 27,461.0 | 25,053.2 | 1.10× faster |
| exp | 1,024 elements | 5,065.5 | 4,620.7 | 1.10× faster |
| argmin: axis=0, width 17, float64, columns, irregular | 512 × 17 | 3,363.6 | 3,063.6 | 1.10× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,870.3 | 8,978.0 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| argmax: axis=0, width 128, float64, reversed, periodic | 4,097 × 128 | 1,678,900.0 | 1,525,500.0 | 1.10× faster |
| argmax: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 782,433.3 | 709,633.3 | 1.10× faster |
| log2 | 1,024 elements | 8,515.7 | 7,711.0 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 261.6 | 236.3 | 1.11× faster |
| Temporary arrays: subtract | 35,937 elements, float64, vector/scalar | 12,152.0 | 10,950.5 | 1.11× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,487.8 | 7,633.2 | 1.11× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 298,980.0 | 268,560.0 | 1.11× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 9,700.0 | 8,700.0 | 1.11× faster |
| expm1 | 1,024 elements | 5,991.5 | 5,373.0 | 1.12× faster |
| log10 | 1,024 elements | 5,591.5 | 5,013.0 | 1.12× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 11,525.0 | 10,325.0 | 1.12× faster |
| sin out **Below 2.0×** | 512 elements | 2,960.0 | 2,640.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,048.3 | 82,085.5 | 1.12× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 4,097 × 9 | 10,400.0 | 9,266.7 | 1.12× faster |
| stack: rank 3, int64, contiguous, axis=0 | 4,097 × 3 × 5 | 30,266.7 | 26,966.6 | 1.12× faster |
| argmin: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,032,033.3 | 2,700,900.0 | 1.12× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 299,340.0 | 266,540.0 | 1.12× faster |
| concatenate: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 5,898.0 | 5,250.5 | 1.12× faster |
| sinh | 1,024 elements | 8,163.0 | 7,257.5 | 1.12× faster |
| argmax: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,657,633.3 | 1,473,300.0 | 1.13× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,681.5 | 8,594.7 | 1.13× faster |
| argmax: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,672,000.0 | 1,482,333.3 | 1.13× faster |
| Array method: tolist | 3 elements | 139.6 | 123.6 | 1.13× faster |
| argmax: axis=0, width 128, float64, packed, periodic | 4,097 × 128 | 1,789,700.0 | 1,580,566.7 | 1.13× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,696.0 | 5,913.0 | 1.13× faster |
| Arguments: nvarray dtype | 8 × 3, int64 | 282.5 | 249.0 | 1.13× faster |
| concatenate: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 5,871.0 | 5,171.5 | 1.14× faster |
| arcsin | 1,024 elements | 6,364.7 | 5,604.0 | 1.14× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 11,525.0 | 10,137.5 | 1.14× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 29,766.7 | 26,166.7 | 1.14× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 23,665.6 | 20,693.0 | 1.14× faster |
| stack: rank 2, bool, contiguous, axis=2 | 4,097 × 3 | 12,212.5 | 10,675.0 | 1.14× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 11,337.5 | 9,900.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 138.7 | 121.0 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,122.0 | 11,359.8 | 1.16× faster |
| Output reuse: negative **Below 2.0×** | 4 × 512 × 8, reversed float64 input and stepped output | 20,835.8 | 18,012.5 | 1.16× faster |
| argmin: axis=0, width 64, float64, reversed, periodic | 4,097 × 64 | 765,100.0 | 660,900.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,027.0 | 14,644.0 | 1.16× faster |
| stack: rank 2, bool, reversed, axis=2 | 4,097 × 3 | 12,162.5 | 10,450.0 | 1.16× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 80,360.0 | 68,946.0 | 1.17× faster |
| Arguments: ravel multi index order | 512 coordinates, F order | 5,540.0 | 4,750.0 | 1.17× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 30,333.3 | 25,966.7 | 1.17× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 4,097 × 3 × 9 | 144,933.4 | 124,000.0 | 1.17× faster |
| argmax: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,103,933.3 | 2,654,400.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,074.2 | 60,702.3 | 1.17× faster |
| Array method: transpose | 3 elements | 265.3 | 226.5 | 1.17× faster |
| arange: integer step float dtype | 10,000 elements | 5,096.3 | 4,347.5 | 1.17× faster |
| stack: rank 2, bool, inner step, axis=2 | 4,097 × 3 | 12,050.0 | 10,262.5 | 1.17× faster |
| argmin: axis=0, width 128, float64, packed, irregular | 4,097 × 128 | 1,654,933.3 | 1,405,633.3 | 1.18× faster |
| Array method: transpose | 1,024 elements | 265.3 | 225.2 | 1.18× faster |
| argmax: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 788,533.3 | 667,133.3 | 1.18× faster |
| Arguments: ravel multi index order | 8 coordinates, F order | 1,729.8 | 1,463.3 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 332.2 | 280.8 | 1.18× faster |
| Temporary arrays: add | 9,801 × 3, float64, matrix/matrix | 13,334.0 | 11,260.0 | 1.18× faster |
| argmax: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 789,133.3 | 666,233.3 | 1.18× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=0 **Below 2.0×** | 576 × 3 | 2,807.0 | 2,361.4 | 1.19× faster |
| arange: float stop | 10,000 elements | 5,042.5 | 4,234.7 | 1.19× faster |
| Arguments: array copy | 8 × 3, float64 | 143.5 | 120.5 | 1.19× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,522.5 | 7,148.5 | 1.19× faster |
| argmin: axis=0, width 128, float64, reversed, irregular | 4,097 × 128 | 1,678,466.7 | 1,406,233.3 | 1.19× faster |
| Arguments: array equal equal nan | 512 × 3, float64 | 6,330.0 | 5,290.0 | 1.20× faster |
| stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 7,409.1 | 6,190.9 | 1.20× faster |
| stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 7,236.4 | 6,036.4 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| arange: descending float | 10,000 elements | 5,225.5 | 4,341.5 | 1.20× faster |
| arange: fractional step | 10,000 elements | 5,223.7 | 4,327.8 | 1.21× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 32,265.4 | 26,707.9 | 1.21× faster |
| argmax: axis=0, width 128, float64, columns, periodic | 512 × 128 | 21,700.0 | 17,933.4 | 1.21× faster |
| argmax: axis=0, width 128, float64, stepped, periodic | 4,097 × 128 | 3,255,033.3 | 2,677,500.0 | 1.22× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,878.2 | 4,008.2 | 1.22× faster |
| arange: float dtype | 10,000 elements | 5,036.5 | 4,137.8 | 1.22× faster |
| argmin: axis=0, width 128, float64, columns, periodic | 512 × 128 | 21,000.0 | 17,200.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 218.7 | 178.9 | 1.22× faster |
| Arguments: ravel multi index modes | 512 elements | 4,010.0 | 3,280.0 | 1.22× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,109.1 | 7,427.3 | 1.23× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 8,945.5 | 7,290.9 | 1.23× faster |
| Output reuse: assign bool to float **Below 2.0×** | 10,000 elements | 1,900.2 | 1,548.5 | 1.23× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 4,097 × 9 | 48,933.3 | 39,866.7 | 1.23× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 61,648.2 | 50,198.5 | 1.23× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 4,097 × 3 × 9 | 148,766.7 | 121,100.0 | 1.23× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,912.5 | 11,312.5 | 1.23× faster |
| Output reuse: Temporary arrays: subtract **Below 2.0×** | 9,801 elements, float64, vector/scalar | 2,848.0 | 2,314.0 | 1.23× faster |
| argmin: axis=0, width 64, float64, reversed, irregular | 4,097 × 64 | 773,000.0 | 627,733.3 | 1.23× faster |
| Array method: tolist.rows | 3 × 3 float64 | 219.3 | 178.0 | 1.23× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,383.3 | 4,366.7 | 1.23× faster |
| Output reuse: assign float to float **Below 2.0×** | 10,000 elements | 1,885.0 | 1,528.7 | 1.23× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 9,000.0 | 7,290.9 | 1.23× faster |
| concatenate: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,019,720.0 | 825,380.0 | 1.24× faster |
| Output reuse: assign float to int **Below 2.0×** | 10,000 elements | 1,909.5 | 1,545.5 | 1.24× faster |
| Output reuse: assign int to float **Below 2.0×** | 10,000 elements | 1,893.0 | 1,530.5 | 1.24× faster |
| argmax: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 380,533.3 | 307,233.3 | 1.24× faster |
| Output reuse: Temporary arrays: multiply **Below 2.0×** | 9,801 elements, float64, vector/vector | 3,025.5 | 2,440.5 | 1.24× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 4,097 × 9 | 49,533.3 | 39,866.7 | 1.24× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 24,785.8 | 19,921.0 | 1.24× faster |
| Arguments: zeros dtype | 8 × 3, int64 | 258.2 | 207.5 | 1.24× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 512 × 9 | 7,785.7 | 6,252.4 | 1.25× faster |
| arctan | 1,024 elements | 5,667.3 | 4,550.0 | 1.25× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 4,097 × 3 × 9 | 152,666.7 | 122,533.3 | 1.25× faster |
| Output reuse: assign int to int **Below 2.0×** | 10,000 elements | 1,885.7 | 1,513.5 | 1.25× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,756.5 | 11,020.5 | 1.25× faster |
| argmax: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 373,366.7 | 298,900.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 4,053.7 | 3,239.2 | 1.25× faster |
| stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 61,100.0 | 48,800.0 | 1.25× faster |
| stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 64,166.7 | 51,233.3 | 1.25× faster |
| stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 63,633.3 | 50,733.3 | 1.25× faster |
| negative | 1,024 elements | 697.7 | 555.4 | 1.26× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 4,097 × 9 | 49,466.7 | 39,366.7 | 1.26× faster |
| stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 60,833.3 | 48,266.6 | 1.26× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,900.0 | 118,100.0 | 1.26× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 4,097 × 9 | 49,566.7 | 39,233.3 | 1.26× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,681.3 | 2,120.9 | 1.26× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 **Below 2.0×** | 4,097 × 3 | 13,500.0 | 10,662.5 | 1.27× faster |
| argmax: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,500.0 | 9,066.7 | 1.27× faster |
| argmax: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 792,366.7 | 624,366.6 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 4,097 × 3 × 9 | 149,533.3 | 117,800.0 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 4,097 × 3 × 9 | 150,466.6 | 118,500.0 | 1.27× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 4,097 × 8 | 10,333.3 | 8,133.4 | 1.27× faster |
| stack: rank 3, bool, contiguous, axis=3 | 576 × 3 × 5 | 9,554.5 | 7,518.2 | 1.27× faster |
| argmin: axis=0, width 64, float64, packed, periodic | 4,097 × 64 | 798,566.7 | 627,866.7 | 1.27× faster |
| Output reuse: subtract **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,653.3 | 9,159.5 | 1.27× faster |
| stack: rank 3, bool, reversed, axis=1 | 4,097 × 3 × 5 | 81,866.7 | 64,300.0 | 1.27× faster |
| argmin: axis=0, width 64, float64, columns, periodic | 512 × 64 | 11,166.7 | 8,766.7 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,364.5 | 11,275.0 | 1.27× faster |
| Output reuse: assign bool to int **Below 2.0×** | 10,000 elements | 1,978.2 | 1,552.8 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 4,097 × 3 × 9 | 150,866.7 | 118,400.0 | 1.27× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, array first | 512 × 3 × 9 | 20,042.9 | 15,714.3 | 1.28× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 81,366.7 | 63,566.7 | 1.28× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 725.8 | 566.7 | 1.28× faster |
| argmax: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 387,166.7 | 302,066.7 | 1.28× faster |
| stack: rank 3, bool, reversed, axis=3 | 576 × 3 × 5 | 9,654.5 | 7,527.3 | 1.28× faster |
| stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 60,500.0 | 47,133.3 | 1.28× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 30,800.3 | 23,976.1 | 1.28× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 4,097 × 9 | 50,733.4 | 39,466.7 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| argmin: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,133.3 | 1,658.3 | 1.29× faster |
| stack: rank 2, int64, inner step, axis=0 | 4,097 × 3 | 14,962.5 | 11,612.5 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,508.7 | 11,258.8 | 1.29× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 4,097 × 9 | 49,300.0 | 38,066.7 | 1.30× faster |
| argmax: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 405,300.0 | 312,900.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, array first | 512 × 3 × 9 | 20,371.4 | 15,685.7 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, array first | 512 × 3 × 9 | 20,557.1 | 15,828.6 | 1.30× faster |
| stack: rank 2, float64, inner step, axis=0 | 4,097 × 3 | 14,500.0 | 11,162.5 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 147.5 | 113.5 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,800.0 | 114,433.4 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, array first | 512 × 3 × 9 | 20,400.0 | 15,671.4 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,633.0 | 1,254.0 | 1.30× faster |
| stack: rank 3, bool, inner step, axis=1 | 4,097 × 3 × 5 | 81,266.7 | 62,366.7 | 1.30× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 80,733.3 | 61,933.3 | 1.30× faster |
| argmin: axis=0, width 32, float64, reversed, periodic | 4,097 × 32 | 379,466.7 | 291,033.3 | 1.30× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 4,097 × 9 | 50,166.7 | 38,466.6 | 1.30× faster |
| argmax: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 401,300.0 | 307,700.0 | 1.30× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, array first | 512 × 3 × 9 | 20,685.7 | 15,842.8 | 1.31× faster |
| stack: rank 2, bool, contiguous, axis=0 | 576 × 3 | 3,131.6 | 2,394.7 | 1.31× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, array first | 512 × 3 × 9 | 20,214.3 | 15,428.6 | 1.31× faster |
| stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 12,412.5 | 9,462.5 | 1.31× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 4,097 × 4 | 5,100.0 | 3,883.3 | 1.31× faster |
| argmax: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,338.1 | 1,776.2 | 1.32× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,287.5 | 3,250.0 | 1.32× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 776.0 | 587.8 | 1.32× faster |
| argmin: axis=0, width 32, float64, stepped, periodic | 4,097 × 32 | 416,766.7 | 314,800.0 | 1.32× faster |
| stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 62,100.0 | 46,900.0 | 1.32× faster |
| argmin: axis=0, width 9, float64, columns, irregular | 512 × 9 | 2,457.1 | 1,852.4 | 1.33× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 4,097 × 9 | 49,700.0 | 37,466.6 | 1.33× faster |
| argmax: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 398,900.0 | 300,700.0 | 1.33× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,253.5 | 3,958.2 | 1.33× faster |
| logical and: int64 / float scalar first | 10,000 elements | 15,859.5 | 11,924.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Output reuse: divide **Below 2.0×** | 99 × 331, float64, column-major input and output | 15,061.9 | 11,287.2 | 1.33× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 149,733.3 | 112,166.7 | 1.33× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 776.5 | 581.5 | 1.34× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 4,097 × 9 | 50,166.7 | 37,566.7 | 1.34× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, array first | 512 × 9 | 8,747.6 | 6,542.9 | 1.34× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 815.0 | 609.5 | 1.34× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, array first | 512 × 9 | 7,576.2 | 5,661.9 | 1.34× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 81,700.0 | 61,000.0 | 1.34× faster |
| Temporary arrays: multiply | 9,801 elements, float64, vector/vector | 3,878.5 | 2,890.5 | 1.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 834,252.7 | 621,262.5 | 1.34× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 11,163.6 | 8,309.1 | 1.34× faster |
| arange: integer step | 10,000 elements | 3,651.7 | 2,717.2 | 1.34× faster |
| stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 12,650.0 | 9,412.5 | 1.34× faster |
| pow | 3 elements | 497.6 | 370.1 | 1.34× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,031,880.0 | 767,440.0 | 1.34× faster |
| stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 3,618.2 | 2,690.9 | 1.34× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 4,097 × 9 | 48,233.4 | 35,866.7 | 1.34× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=0 **Below 2.0×** | 576 × 3 × 5 | 11,136.4 | 8,272.7 | 1.35× faster |
| Column-major output: logical and | 99 × 331, float64, transposed | 33,339.2 | 24,730.7 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 180.0 | 133.5 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 4,097 × 3 × 9 | 148,433.3 | 109,800.0 | 1.35× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 4,097 × 3 × 9 | 143,466.7 | 106,033.3 | 1.35× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 4,097 × 9 | 47,466.7 | 35,066.7 | 1.35× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 885,937.2 | 654,323.0 | 1.35× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 **Below 2.0×** | 4,097 elements | 5,737.5 | 4,233.3 | 1.36× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, packed, scalar first | 4,097 × 9 | 49,633.3 | 36,600.0 | 1.36× faster |
| stack: rank 1, bool, reversed, axis=0 | 4,097 elements | 5,666.7 | 4,175.0 | 1.36× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,796.2 | 7,949.8 | 1.36× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 4,097 × 3 × 9 | 149,533.3 | 109,966.7 | 1.36× faster |
| power | 3 elements | 501.8 | 368.9 | 1.36× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 58,166.7 | 42,766.7 | 1.36× faster |
| stack: rank 1, bool, inner step, axis=0 | 4,097 elements | 5,691.7 | 4,183.3 | 1.36× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 2,958.0 | 2,171.2 | 1.36× faster |
| argmin: axis=0, width 128, float64, stepped, irregular | 4,097 × 128 | 3,312,266.7 | 2,430,833.3 | 1.36× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 771.3 | 565.0 | 1.37× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 125,695.8 | 91,858.0 | 1.37× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, array first | 512 × 9 | 7,728.6 | 5,647.6 | 1.37× faster |
| Arguments: empty dtype | 8 × 3, int64 | 284.0 | 207.5 | 1.37× faster |
| stack: rank 3, int64, inner step, axis=1 | 4,097 × 3 × 5 | 81,666.7 | 59,666.7 | 1.37× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 17 by 17, float64/float64, strided output | 871,085.5 | 636,015.0 | 1.37× faster |
| stack: rank 3, bool, inner step, axis=3 | 576 × 3 × 5 | 10,272.7 | 7,481.8 | 1.37× faster |
| Array method: reshape | 3 elements | 218.7 | 159.3 | 1.37× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 4,097 × 3 × 9 | 147,666.7 | 107,533.3 | 1.37× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 2,152,360.0 | 1,567,080.0 | 1.37× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, array first | 512 × 9 | 7,704.8 | 5,609.5 | 1.37× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 **Below 2.0×** | 4,097 elements | 5,791.7 | 4,216.7 | 1.37× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, stepped, scalar first | 512 × 3 × 9 | 20,071.4 | 14,600.0 | 1.37× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| logical and: int64 / float scalar | 10,000 elements | 16,411.3 | 11,928.5 | 1.38× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, scalar first | 512 × 9 | 6,252.4 | 4,542.9 | 1.38× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,596.5 | 12,056.5 | 1.38× faster |
| Temporary arrays: subtract | 9,801 elements, float64, vector/scalar | 3,200.0 | 2,324.0 | 1.38× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 126,152.3 | 91,602.2 | 1.38× faster |
| argmax: axis=0, width 8, float64, columns, irregular | 512 × 8 | 2,266.7 | 1,645.8 | 1.38× faster |
| stack: rank 3, float64, inner step, axis=0 | 576 × 3 × 5 | 11,572.7 | 8,400.0 | 1.38× faster |
| argmin: axis=0, width 32, float64, stepped, irregular | 4,097 × 32 | 409,100.0 | 296,766.6 | 1.38× faster |
| stack: rank 3, int64, inner step, axis=0 | 576 × 3 × 5 | 11,590.9 | 8,400.0 | 1.38× faster |
| hstack: rank 4, bool, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 1,320,400.0 | 955,500.0 | 1.38× faster |
| Output reuse: logical and: int64 / float scalar first **Below 2.0×** | 10,000 elements | 16,410.7 | 11,871.7 | 1.38× faster |
| argmax: axis=0, width 32, float64, columns, periodic | 512 × 32 | 6,083.3 | 4,400.0 | 1.38× faster |
| argmin: axis=0, width 32, float64, packed, periodic | 4,097 × 32 | 406,500.0 | 293,933.4 | 1.38× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, array first | 512 × 9 | 6,152.4 | 4,447.6 | 1.38× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,459.5 | 23,427.7 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, packed, scalar first | 512 × 3 × 9 | 19,971.4 | 14,414.3 | 1.39× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 4,097 × 3 | 4,162.5 | 3,000.0 | 1.39× faster |
| argmin: axis=0, width 32, float64, columns, periodic | 512 × 32 | 5,783.3 | 4,166.7 | 1.39× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 4,097 × 9 | 50,300.0 | 36,233.3 | 1.39× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,643.5 | 12,691.5 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, reversed, scalar first | 512 × 3 × 9 | 19,900.0 | 14,314.3 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, packed, scalar first | 512 × 3 × 9 | 20,614.3 | 14,800.0 | 1.39× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 4,097 × 3 × 9 | 145,166.6 | 104,166.6 | 1.39× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 146,433.3 | 105,000.0 | 1.39× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,314.3 | 14,528.6 | 1.40× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 80,700.0 | 57,666.7 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 1,999.9 | 1.40× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 4,097 × 3 × 9 | 145,233.4 | 103,366.7 | 1.41× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,091.7 | 2,200.0 | 1.41× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,431.5 | 8,842.0 | 1.41× faster |
| Output reuse: logical and: int64 / float scalar **Below 2.0×** | 10,000 elements | 16,736.2 | 11,902.5 | 1.41× faster |
| stack: rank 3, int64, inner step, axis=3 | 4,097 × 3 × 5 | 68,633.3 | 48,800.0 | 1.41× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 32,625.7 | 23,173.8 | 1.41× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, array first | 512 × 9 | 8,023.8 | 5,685.7 | 1.41× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 17 by 35,937 × 17, float64/float64, strided output | 873,781.3 | 619,099.7 | 1.41× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 4,097 × 9 | 49,266.7 | 34,866.7 | 1.41× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 4,097 × 9 | 49,466.7 | 34,966.7 | 1.41× faster |
| argmin: axis=0, width 17, float64, columns, periodic | 512 × 17 | 3,318.2 | 2,345.5 | 1.41× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,743.0 | 18,898.5 | 1.42× faster |
| stack: rank 3, float64, contiguous, axis=3 | 4,097 × 3 × 5 | 58,033.3 | 40,966.7 | 1.42× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 86,133.3 | 60,766.7 | 1.42× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,912.5 | 11,902.5 | 1.42× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, array first | 512 × 9 | 8,004.8 | 5,628.6 | 1.42× faster |
| 2D reflected power | 48 × 64 int64, contiguous, scalar 17 | 7,400.0 | 5,200.0 | 1.42× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 4,097 × 3 × 9 | 143,100.0 | 100,533.3 | 1.42× faster |
| 2D reflected power | 48 × 64 int64, reversed, scalar 17 | 8,400.0 | 5,899.9 | 1.42× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 116,333.3 | 81,700.0 | 1.42× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 4,097 × 9 | 47,633.3 | 33,433.3 | 1.42× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,300.0 | 14,242.9 | 1.43× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 4,097 × 3 × 9 | 149,433.3 | 104,833.4 | 1.43× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 4,097 × 9 | 47,566.7 | 33,366.6 | 1.43× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, array first | 512 × 3 × 9 | 19,085.7 | 13,385.7 | 1.43× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 4,097 × 3 × 9 | 146,100.0 | 102,466.6 | 1.43× faster |
| stack: rank 3, float64, reversed, axis=1 | 4,097 × 3 × 5 | 78,066.7 | 54,733.4 | 1.43× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,233.3 | 103,866.7 | 1.43× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, columns, scalar first | 512 × 9 | 5,990.5 | 4,195.2 | 1.43× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 817.8 | 572.3 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 4,097 × 9 | 49,866.7 | 34,866.7 | 1.43× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 4,097 × 9 | 47,566.7 | 33,200.0 | 1.43× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, array first | 512 × 3 × 9 | 19,571.4 | 13,657.1 | 1.43× faster |
| stack: rank 3, int64, reversed, axis=1 | 4,097 × 3 × 5 | 78,733.4 | 54,933.3 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 4,097 × 9 | 49,266.7 | 34,366.7 | 1.43× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, array first | 512 × 3 × 9 | 19,642.9 | 13,700.0 | 1.43× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 4,097 × 9 | 49,966.7 | 34,766.7 | 1.44× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 81,600.0 | 56,633.3 | 1.44× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 12,669.0 | 8,791.5 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,700.0 | 103,166.7 | 1.44× faster |
| stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 11,227.3 | 7,781.8 | 1.44× faster |
| argmin: axis=0, width 64, float64, packed, irregular | 4,097 × 64 | 839,266.7 | 581,666.7 | 1.44× faster |
| Arguments: indices sparse | 8 × 3, sparse int64 grids | 1,888.2 | 1,308.3 | 1.44× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 512 × 3 × 9 | 20,157.1 | 13,957.1 | 1.44× faster |
| stack: rank 3, float64, reversed, axis=3 | 4,097 × 3 × 5 | 63,700.0 | 44,100.0 | 1.44× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 109,533.3 | 75,800.0 | 1.45× faster |
| stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 11,245.5 | 7,781.8 | 1.45× faster |
| 2D minimum with broadcast row | 512 × 4, float64/float64 | 3,936.5 | 2,720.3 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 4,097 × 9 | 50,200.0 | 34,633.4 | 1.45× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 7,445.5 | 5,135.5 | 1.45× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, reversed, scalar first | 512 × 9 | 7,542.9 | 5,200.0 | 1.45× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,309.1 | 9,863.6 | 1.45× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, array first | 512 × 9 | 5,976.2 | 4,119.1 | 1.45× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, array first | 512 × 3 × 9 | 20,214.3 | 13,914.3 | 1.45× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 9 | 148,433.3 | 102,066.7 | 1.45× faster |
| float64 | scalar 1,024 | 140.7 | 96.8 | 1.45× faster |
| argmin: axis=0, width 32, float64, packed, irregular | 4,097 × 32 | 395,900.0 | 272,066.7 | 1.46× faster |
| stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 11,300.0 | 7,763.6 | 1.46× faster |
| stack: rank 3, int64, reversed, axis=3 | 4,097 × 3 × 5 | 62,000.0 | 42,533.3 | 1.46× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 4,097 × 9 | 50,233.3 | 34,433.3 | 1.46× faster |
| float64 | scalar 3 | 141.2 | 96.7 | 1.46× faster |
| stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 11,300.0 | 7,736.4 | 1.46× faster |
| stack: rank 3, float64, inner step, axis=1 | 4,097 × 3 × 5 | 89,100.0 | 60,966.7 | 1.46× faster |
| Output reuse: assign int to bool **Below 2.0×** | 10,000 elements | 577.8 | 395.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, array first | 512 × 9 | 7,328.6 | 5,009.5 | 1.46× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, packed, scalar first | 512 × 3 × 9 | 19,085.7 | 13,042.9 | 1.46× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 60,333.3 | 41,200.0 | 1.46× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 4,097 × 9 | 47,666.7 | 32,533.3 | 1.47× faster |
| argmin: axis=0, width 32, float64, reversed, irregular | 4,097 × 32 | 396,100.0 | 270,233.3 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, columns, scalar first | 512 × 9 | 6,123.8 | 4,176.2 | 1.47× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 4,097 × 9 | 48,800.0 | 33,266.6 | 1.47× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 512 × 3 × 9 | 18,714.3 | 12,757.1 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, packed, scalar first | 512 × 9 | 7,671.4 | 5,228.6 | 1.47× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 4,097 × 9 | 49,466.7 | 33,700.0 | 1.47× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 9 | 49,633.4 | 33,800.0 | 1.47× faster |
| stack: rank 3, bool, inner step, axis=1 | 576 × 3 × 5 | 14,663.6 | 9,981.8 | 1.47× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, columns, array first | 512 × 9 | 6,233.3 | 4,242.9 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 4,097 × 3 × 9 | 150,300.0 | 102,300.0 | 1.47× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, array first | 512 × 3 × 9 | 20,771.4 | 14,114.3 | 1.47× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, stepped, scalar first | 512 × 3 × 9 | 19,314.3 | 13,114.3 | 1.47× faster |
| 2D reflected multiplication | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 1,900.0 | 1.47× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, array first | 512 × 9 | 7,333.3 | 4,971.4 | 1.48× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 146,900.0 | 99,533.3 | 1.48× faster |
| stack: rank 3, bool, reversed, axis=1 | 576 × 3 × 5 | 14,372.7 | 9,736.4 | 1.48× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 4,097 × 9 | 51,133.3 | 34,633.3 | 1.48× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, array first | 512 × 9 | 7,214.3 | 4,885.7 | 1.48× faster |
| stack: rank 3, int64, contiguous, axis=3 | 4,097 × 3 × 5 | 60,700.0 | 41,100.0 | 1.48× faster |
| Arguments: indices sparse | 512 × 3, sparse int64 grids | 2,250.0 | 1,520.0 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, array first | 512 × 3 × 9 | 20,800.0 | 14,014.3 | 1.48× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 512 × 3 × 9 | 20,485.7 | 13,785.7 | 1.49× faster |
| Output reuse: assign float to bool **Below 2.0×** | 10,000 elements | 578.3 | 389.0 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 4,097 × 3 × 9 | 145,766.7 | 98,033.3 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, array first | 4,097 × 3 × 9 | 149,933.3 | 100,733.3 | 1.49× faster |
| arange: integer step float dtype | 576 elements | 722.0 | 484.3 | 1.49× faster |
| stack: rank 3, float64, inner step, axis=3 | 4,097 × 3 × 5 | 71,533.3 | 47,966.7 | 1.49× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 62,600.0 | 41,966.6 | 1.49× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 4,097 × 2 | 3,008.3 | 2,016.7 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, array first | 4,097 × 3 × 9 | 149,300.0 | 100,000.0 | 1.49× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 4,097 × 9 | 51,466.7 | 34,466.7 | 1.49× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 74,633.3 | 49,933.3 | 1.49× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, stepped, scalar first | 512 × 3 × 9 | 20,285.7 | 13,571.4 | 1.49× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, reversed, scalar first | 512 × 9 | 7,952.4 | 5,309.5 | 1.50× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 4,097 × 3 × 9 | 150,800.0 | 100,666.7 | 1.50× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 4,097 × 3 × 3 | 76,333.3 | 50,933.3 | 1.50× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 4,097 × 3 × 9 | 153,166.7 | 102,200.0 | 1.50× faster |
| concatenate: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 396,460.0 | 264,460.0 | 1.50× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 4,097 × 3 × 9 | 150,366.7 | 100,300.0 | 1.50× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, reversed, scalar first | 512 × 3 × 9 | 20,542.9 | 13,700.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| sqrt | 1,024 elements | 1,139.1 | 758.6 | 1.50× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, packed, scalar first | 512 × 3 × 9 | 20,085.7 | 13,371.4 | 1.50× faster |
| stack: rank 3, bool, contiguous, axis=2 | 4,097 × 3 × 5 | 114,533.4 | 76,233.3 | 1.50× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, stepped, scalar first | 512 × 9 | 7,371.4 | 4,895.2 | 1.51× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 43,326.5 | 28,730.0 | 1.51× faster |
| Arguments: ravel multi index modes | 8 elements | 1,128.5 | 747.8 | 1.51× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, packed, scalar first | 512 × 9 | 7,195.2 | 4,766.7 | 1.51× faster |
| where: repeated mask, rank 2, width 9, float, float scalar, stepped, scalar first | 512 × 9 | 8,085.7 | 5,347.6 | 1.51× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, array first | 512 × 3 × 9 | 20,614.3 | 13,628.6 | 1.51× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, reversed, scalar first | 512 × 9 | 7,147.6 | 4,719.1 | 1.51× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,571.0 | 7,638.0 | 1.51× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 4,097 × 3 × 5 | 69,400.0 | 45,633.3 | 1.52× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 43,201.5 | 28,388.5 | 1.52× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 35,937 elements | 36,700.0 | 24,080.0 | 1.52× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 50,466.7 | 33,100.0 | 1.52× faster |
| stack: rank 3, int64, reversed, axis=0 | 4,097 × 3 × 5 | 50,533.3 | 33,133.4 | 1.53× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 579.0 | 378.7 | 1.53× faster |
| multiply | 3 elements | 441.7 | 288.8 | 1.53× faster |
| where: repeated mask, rank 2, width 9, float, int scalar, stepped, scalar first | 512 × 9 | 8,209.5 | 5,361.9 | 1.53× faster |
| add | 3 elements | 423.9 | 276.5 | 1.53× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 485,160.0 | 315,980.0 | 1.54× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 11,699.5 | 7,618.0 | 1.54× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, stepped, scalar first | 512 × 3 × 9 | 20,757.2 | 13,514.3 | 1.54× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,431.0 | 2,225.6 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, array first | 512 × 9 | 7,323.8 | 4,747.6 | 1.54× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 4,097 × 9 | 51,333.3 | 33,266.6 | 1.54× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 × 5 | 49,633.3 | 32,133.3 | 1.54× faster |
| Output reuse: assign float to bool **Below 2.0×** | 576 elements | 489.8 | 317.0 | 1.54× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,100.0 | 9,125.0 | 1.55× faster |
| argmax: axis=0, width 17, float64, columns, periodic | 512 × 17 | 4,218.2 | 2,727.3 | 1.55× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,758.3 | 1,783.0 | 1.55× faster |
| Output reuse: assign int to bool **Below 2.0×** | 576 elements | 490.0 | 316.5 | 1.55× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, reversed, scalar first | 512 × 3 × 9 | 21,014.3 | 13,571.4 | 1.55× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, array first | 512 × 9 | 7,928.6 | 5,114.3 | 1.55× faster |
| subtract | 3 elements | 440.9 | 284.0 | 1.55× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 512 × 3 | 4,453.8 | 2,869.2 | 1.55× faster |
| 2D minimum with broadcast row | 512 × 3, float64/float64 | 3,857.7 | 2,478.5 | 1.56× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,904.5 | 11,490.5 | 1.56× faster |
| stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 11,418.2 | 7,327.3 | 1.56× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,540.2 | 10,614.0 | 1.56× faster |
| floor | 1,024 elements | 712.2 | 457.0 | 1.56× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 576 × 2 × 3 × 3 | 17,865.5 | 11,461.0 | 1.56× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, array first | 512 × 9 | 6,619.0 | 4,242.9 | 1.56× faster |
| ceil | 1,024 elements | 713.9 | 457.5 | 1.56× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 621.0 | 396.2 | 1.57× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, packed, scalar first | 512 × 3 × 9 | 21,157.1 | 13,485.7 | 1.57× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 512 × 3 × 3 | 11,147.6 | 7,104.8 | 1.57× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, array first | 512 × 9 | 7,852.4 | 5,000.0 | 1.57× faster |
| stack: rank 2, bool, column, axis=0 | 576 × 3 | 2,875.4 | 1,829.8 | 1.57× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 4,097 × 3 | 26,775.0 | 16,975.0 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, array first | 4,097 × 3 × 3 | 76,700.0 | 48,566.7 | 1.58× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 4,097 × 3 × 3 | 76,500.0 | 48,366.7 | 1.58× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 47,475.0 | 29,972.0 | 1.58× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, columns, scalar first | 512 × 9 | 6,490.5 | 4,095.2 | 1.58× faster |
| 2D reflected addition | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 204,030.8 | 128,054.2 | 1.59× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 35,937 elements | 37,700.0 | 23,640.0 | 1.59× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 17,218.2 | 10,790.9 | 1.60× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 26,851.8 | 16,827.2 | 1.60× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 4,097 × 3 | 27,562.5 | 17,262.5 | 1.60× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 116,666.7 | 73,066.7 | 1.60× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 576 × 3 | 12,702.5 | 7,948.5 | 1.60× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 9,012.5 | 5,637.0 | 1.60× faster |
| Arguments: nvarray dtype | 512 × 3, int64 | 560.0 | 350.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,178.8 | 736.3 | 1.60× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 591.3 | 369.0 | 1.60× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 4,097 × 3 × 3 | 77,300.0 | 48,200.0 | 1.60× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 | 14,337.5 | 8,937.5 | 1.60× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 525.5 | 327.5 | 1.60× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 9,174.0 | 5,716.0 | 1.60× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, packed, scalar first | 512 × 9 | 7,933.3 | 4,933.3 | 1.61× faster |
| stack: rank 3, float64, reversed, axis=0 | 4,097 × 3 × 5 | 53,433.4 | 33,200.0 | 1.61× faster |
| stack: rank 3, bool, inner step, axis=2 | 4,097 × 3 × 5 | 119,233.3 | 73,966.7 | 1.61× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 519.5 | 322.0 | 1.61× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 24,904.5 | 15,426.0 | 1.61× faster |
| Output reuse: assign bool to float **Below 2.0×** | 576 elements | 527.0 | 326.3 | 1.62× faster |
| sqrt out **Below 2.0×** | 512 elements | 840.0 | 520.0 | 1.62× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 7,632.0 | 4,724.0 | 1.62× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 7,720.0 | 4,778.0 | 1.62× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,790.8 | 10,391.7 | 1.62× faster |
| Array method: ravel | 3 elements | 149.4 | 92.5 | 1.62× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 9,061.0 | 5,606.5 | 1.62× faster |
| iterable | 1,024 elements | 124.3 | 76.8 | 1.62× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 576 × 3 | 12,921.5 | 7,976.0 | 1.62× faster |
| iterable | 3 elements | 125.3 | 77.3 | 1.62× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, stepped, scalar first | 512 × 9 | 7,938.1 | 4,890.5 | 1.62× faster |
| stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 11,381.8 | 7,009.1 | 1.62× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 15,575.0 | 9,587.5 | 1.62× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, array first | 4,097 × 3 | 27,287.5 | 16,762.5 | 1.63× faster |
| Array method: ravel | 1,024 elements | 152.7 | 93.8 | 1.63× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 118,700.0 | 72,900.0 | 1.63× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 476,776.5 | 292,782.8 | 1.63× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 25,018.0 | 15,335.5 | 1.63× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 4,097 × 3 | 27,700.0 | 16,975.0 | 1.63× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, array first | 512 × 9 | 8,061.9 | 4,933.3 | 1.63× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 27,717.7 | 16,945.4 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| Arguments: empty dtype | 512 × 3, int64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: frombuffer dtype | 512 int64 elements | 360.0 | 220.0 | 1.64× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 7,900.0 | 4,825.0 | 1.64× faster |
| Output reuse: stack: rank 3, bool, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 18,254.5 | 11,109.1 | 1.64× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,668.5 | 2,229.0 | 1.65× faster |
| where: repeated mask, rank 2, width 9, int, int scalar, reversed, scalar first | 512 × 9 | 7,804.8 | 4,738.1 | 1.65× faster |
| stack: rank 2, float64, inner step, axis=2 | 4,097 × 3 | 19,587.5 | 11,887.5 | 1.65× faster |
| Output reuse: logical or **Below 2.0×** | 99 × 331, float64, column-major input and output | 26,805.1 | 16,255.0 | 1.65× faster |
| stack: rank 3, float64, inner step, axis=1 | 576 × 3 × 5 | 15,127.3 | 9,163.6 | 1.65× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, array first | 512 × 3 × 3 | 11,290.5 | 6,828.6 | 1.65× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 535.5 | 323.5 | 1.66× faster |
| stack: rank 3, int64, inner step, axis=1 | 576 × 3 × 5 | 15,245.5 | 9,209.1 | 1.66× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 16,787.5 | 10,137.5 | 1.66× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 10,000 elements | 607.5 | 366.5 | 1.66× faster |
| arange: integer step | 576 elements | 640.2 | 386.3 | 1.66× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 15,445.5 | 9,309.1 | 1.66× faster |
| stack: rank 3, bool, contiguous, axis=2 | 576 × 3 × 5 | 19,045.5 | 11,454.5 | 1.66× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 4,097 × 3 × 3 | 75,400.0 | 45,266.7 | 1.67× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=0 **Below 2.0×** | 576 × 3 | 3,882.5 | 2,329.8 | 1.67× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,309.2 | 2,585.7 | 1.67× faster |
| stack: rank 2, int64, inner step, axis=2 | 4,097 × 3 | 17,512.5 | 10,500.0 | 1.67× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 481.0 | 288.2 | 1.67× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 10,954.5 | 6,563.6 | 1.67× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 4,097 × 3 × 3 | 75,233.3 | 45,066.7 | 1.67× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 4,097 × 3 × 3 | 77,133.3 | 46,200.0 | 1.67× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 4,097 × 3 × 3 | 77,633.3 | 46,466.7 | 1.67× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 | 15,350.0 | 9,175.0 | 1.67× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,455.8 | 870.0 | 1.67× faster |
| argmax: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,319.0 | 1,385.7 | 1.67× faster |
| stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 14,925.0 | 8,912.5 | 1.67× faster |
| stack: rank 2, int64, reversed, axis=2 | 4,097 × 3 | 16,200.0 | 9,662.5 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, array first | 512 × 9 | 8,328.6 | 4,966.7 | 1.68× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,236.4 | 6,700.0 | 1.68× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 4,097 × 3 × 3 | 75,866.7 | 45,200.0 | 1.68× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 576 × 2 × 3 | 10,135.0 | 6,036.5 | 1.68× faster |
| stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 14,987.5 | 8,925.0 | 1.68× faster |
| 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,626.5 | 2,156.2 | 1.68× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,990.9 | 8,909.1 | 1.68× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, array first | 512 × 9 | 8,519.0 | 5,061.9 | 1.68× faster |
| stack: rank 2, bool, inner step, axis=0 | 576 × 3 | 4,126.3 | 2,449.1 | 1.68× faster |
| Column-major output: logical not | 99 × 331, float64, transposed | 21,470.8 | 12,733.7 | 1.69× faster |
| 2D reflected subtraction | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,090.9 | 8,336.4 | 1.69× faster |
| stack: rank 3, bool, reversed, axis=2 | 4,097 × 3 × 5 | 123,600.0 | 73,100.0 | 1.69× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, reversed, scalar first | 512 × 9 | 8,285.7 | 4,900.0 | 1.69× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 | 17,287.5 | 10,212.5 | 1.69× faster |
| Column-major output: logical or | 99 × 331, float64, transposed | 28,877.7 | 17,053.7 | 1.69× faster |
| minimum | 512 × 1, float64 | 744.8 | 439.8 | 1.69× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,437.9 | 3,799.8 | 1.69× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=1 **Below 2.0×** | 576 × 3 × 5 | 14,181.8 | 8,363.6 | 1.70× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 474.0 | 279.5 | 1.70× faster |
| trunc | 1,024 elements | 758.5 | 446.7 | 1.70× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 4,097 × 3 × 3 | 76,033.3 | 44,766.7 | 1.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, array first | 512 × 3 × 3 | 11,585.7 | 6,819.0 | 1.70× faster |
| Output reuse: square **Below 2.0×** | 15 × 9, float64, column-major input and output | 539.3 | 317.2 | 1.70× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| stack: rank 3, float64, contiguous, axis=1 | 4,097 × 3 × 5 | 71,566.7 | 42,066.7 | 1.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, array first | 512 × 3 × 3 | 11,519.0 | 6,766.7 | 1.70× faster |
| stack: rank 3, float64, contiguous, axis=3 | 576 × 3 × 5 | 11,518.2 | 6,754.5 | 1.71× faster |
| argmin: axis=0, width 9, float64, columns, periodic | 512 × 9 | 2,290.5 | 1,342.9 | 1.71× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, array first | 512 × 3 | 4,996.9 | 2,929.2 | 1.71× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, packed, scalar first | 512 × 9 | 8,195.2 | 4,800.0 | 1.71× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 502.5 | 294.0 | 1.71× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 **Below 2.0×** | 4,097 × 3 | 8,037.5 | 4,700.0 | 1.71× faster |
| stack: rank 3, int64, reversed, axis=1 | 576 × 3 × 5 | 14,618.2 | 8,536.4 | 1.71× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 22,539.8 | 13,161.5 | 1.71× faster |
| Arguments: full array fill | 8 × 3, float64 | 849.8 | 496.0 | 1.71× faster |
| linalg.norm | 1,024 elements | 1,501.7 | 875.8 | 1.71× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,003.3 | 1,168.2 | 1.71× faster |
| stack: rank 3, int64, contiguous, axis=3 | 576 × 3 × 5 | 11,636.4 | 6,781.8 | 1.72× faster |
| stack: rank 3, float64, reversed, axis=1 | 576 × 3 × 5 | 14,700.0 | 8,563.6 | 1.72× faster |
| where: repeated mask, rank 2, width 9, int, bool scalar, stepped, scalar first | 512 × 9 | 8,300.0 | 4,833.3 | 1.72× faster |
| arange: bool | 2 elements | 279.5 | 162.8 | 1.72× faster |
| stack: rank 2, float64, reversed, axis=2 | 4,097 × 3 | 16,300.0 | 9,487.5 | 1.72× faster |
| Arguments: frombuffer dtype | 8 int64 elements | 362.8 | 211.0 | 1.72× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 69,300.0 | 40,300.0 | 1.72× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=2 **Below 2.0×** | 576 × 3 × 5 | 19,500.0 | 11,336.4 | 1.72× faster |
| stack: rank 2, float64, contiguous, axis=2 | 4,097 × 3 | 14,800.0 | 8,600.0 | 1.72× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 512 × 3 × 3 | 10,942.9 | 6,357.1 | 1.72× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,780.0 | 1,030.0 | 1.73× faster |
| stack: rank 3, bool, reversed, axis=2 | 576 × 3 × 5 | 19,890.9 | 11,500.0 | 1.73× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 9,683.5 | 5,594.5 | 1.73× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 × 5 | 68,100.0 | 39,333.3 | 1.73× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 519.0 | 299.7 | 1.73× faster |
| stack: rank 3, int64, contiguous, axis=1 | 4,097 × 3 × 5 | 68,400.0 | 39,500.0 | 1.73× faster |
| Column-major output: subtract | 99 × 331, float64, transposed | 12,809.6 | 7,392.8 | 1.73× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 512 × 3 × 3 | 10,942.9 | 6,309.5 | 1.73× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 576 × 3 | 13,546.5 | 7,808.5 | 1.73× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 4,097 × 3 | 26,450.0 | 15,225.0 | 1.74× faster |
| Output reuse: logical not **Below 2.0×** | 99 × 331, float64, column-major input and output | 20,707.0 | 11,915.7 | 1.74× faster |
| stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 15,950.0 | 9,175.0 | 1.74× faster |
| argmax: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,204.2 | 1,266.7 | 1.74× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 512 × 3 × 3 | 10,366.7 | 5,942.9 | 1.74× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 576 × 3 | 13,691.5 | 7,846.0 | 1.75× faster |
| arange: descending float | 576 elements | 761.0 | 435.8 | 1.75× faster |
| stack: rank 2, int64, contiguous, axis=0 | 4,097 × 3 | 8,712.5 | 4,987.5 | 1.75× faster |
| fmax | 1,024 elements | 977.5 | 559.2 | 1.75× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 167,800.0 | 96,000.0 | 1.75× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,509.1 | 7,154.5 | 1.75× faster |
| Arguments: zeros dtype | 512 × 3, int64 | 560.0 | 320.0 | 1.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, array first | 512 × 3 | 4,769.2 | 2,724.6 | 1.75× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 | 25,775.0 | 14,725.0 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, array first | 512 × 3 | 5,120.0 | 2,924.6 | 1.75× faster |
| stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 15,187.5 | 8,675.0 | 1.75× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 × 3 | 75,633.3 | 43,133.3 | 1.75× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=3 **Below 2.0×** | 576 × 3 × 5 | 12,500.0 | 7,127.3 | 1.75× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 4,097 × 3 | 26,812.5 | 15,275.0 | 1.76× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 27,930.5 | 15,911.5 | 1.76× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 541.2 | 308.3 | 1.76× faster |
| concatenate: rank 4, bool, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 1,224,760.0 | 697,300.0 | 1.76× faster |
| Output reuse: assign bool to int **Below 2.0×** | 576 elements | 568.2 | 323.5 | 1.76× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,462.3 | 9,931.0 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 512 × 3 × 3 | 11,128.6 | 6,328.6 | 1.76× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, array first | 4,097 × 3 × 3 | 74,766.7 | 42,500.0 | 1.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 | 26,412.5 | 15,012.5 | 1.76× faster |
| minimum | 1,024 elements | 828.0 | 470.1 | 1.76× faster |
| divide | 1,024 elements | 965.0 | 547.9 | 1.76× faster |
| stack: rank 3, int64, contiguous, axis=2 | 4,097 × 3 × 5 | 160,266.6 | 90,866.7 | 1.76× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 512 × 3 × 3 | 11,128.6 | 6,309.5 | 1.76× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, array first | 512 × 3 | 4,436.9 | 2,515.4 | 1.76× faster |
| stack: rank 3, int64, inner step, axis=3 | 576 × 3 × 5 | 13,263.6 | 7,518.2 | 1.76× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 576 × 3 | 13,234.0 | 7,498.5 | 1.76× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 20,952.7 | 11,864.8 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 4,097 × 3 × 3 | 75,733.3 | 42,866.6 | 1.77× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 35,937 × 3 | 617,180.0 | 349,300.0 | 1.77× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 × 3 | 75,500.0 | 42,700.0 | 1.77× faster |
| stack: rank 3, int64, inner step, axis=2 | 4,097 × 3 × 5 | 134,266.7 | 75,933.3 | 1.77× faster |
| Output reuse: logical and **Below 2.0×** | 99 × 331, float64, column-major input and output | 30,946.2 | 17,483.0 | 1.77× faster |
| stack: rank 2, float64, contiguous, axis=0 | 4,097 × 3 | 8,987.5 | 5,075.0 | 1.77× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, array first | 512 × 3 | 4,166.2 | 2,352.3 | 1.77× faster |
| Output reuse: assign bool to bool **Below 2.0×** | 576 elements | 486.5 | 274.5 | 1.77× faster |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,630.7 | 2,046.7 | 1.77× faster |
| arange: bool | 1 elements | 287.5 | 162.0 | 1.77× faster |
| hstack: rank 4, float64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,556.5 | 7,638.0 | 1.77× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 4,097 × 3 | 27,862.5 | 15,687.5 | 1.78× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 35,937 × 3 | 821,920.0 | 462,680.0 | 1.78× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 76,233.3 | 42,900.0 | 1.78× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 899.9 | 1.78× faster |
| stack: rank 3, float64, contiguous, axis=2 | 4,097 × 3 × 5 | 161,133.3 | 90,533.3 | 1.78× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,630.5 | 7,093.7 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 4,097 × 3 | 27,425.0 | 15,387.5 | 1.78× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 4,097 × 3 | 26,937.5 | 15,112.5 | 1.78× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, stepped, scalar first | 512 × 3 × 3 | 11,257.1 | 6,314.3 | 1.78× faster |
| stack: rank 2, int64, contiguous, axis=2 | 4,097 × 3 | 15,362.5 | 8,612.5 | 1.78× faster |
| stack: rank 3, bool, inner step, axis=2 | 576 × 3 × 5 | 25,500.0 | 14,281.8 | 1.79× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, array first | 4,097 × 3 × 3 | 76,033.3 | 42,533.3 | 1.79× faster |
| true divide | 1,024 elements | 1,008.1 | 563.9 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, stepped, scalar first | 512 × 3 | 4,935.4 | 2,758.5 | 1.79× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 576 × 3 | 13,225.5 | 7,385.5 | 1.79× faster |
| Output reuse: stack: rank 3, bool, inner step, axis=2 **Below 2.0×** | 576 × 3 × 5 | 19,472.7 | 10,872.7 | 1.79× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 380,634.7 | 212,383.7 | 1.79× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 4,113.5 | 2,293.5 | 1.79× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 4,097 × 3 | 27,362.5 | 15,250.0 | 1.79× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 | 27,687.5 | 15,425.0 | 1.79× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 576 × 2 × 3 | 10,540.5 | 5,869.5 | 1.80× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, array first | 4,097 × 3 × 3 | 76,100.0 | 42,366.7 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 512 × 3 | 4,544.6 | 2,527.7 | 1.80× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 439,014.3 | 244,072.5 | 1.80× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,097.7 | 610.0 | 1.80× faster |
| fmin.different | 1,024 elements | 912.0 | 506.7 | 1.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| nvarray | 3 elements | 191.4 | 106.2 | 1.80× faster |
| stack: rank 3, float64, reversed, axis=2 | 4,097 × 3 × 5 | 127,866.7 | 70,966.7 | 1.80× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, array first | 512 × 3 × 3 | 11,328.6 | 6,285.7 | 1.80× faster |
| Output reuse: assign float to int **Below 2.0×** | 576 elements | 597.5 | 331.5 | 1.80× faster |
| stack: rank 3, float64, inner step, axis=3 | 576 × 3 × 5 | 13,536.4 | 7,509.1 | 1.80× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, scalar first | 512 × 3 | 4,912.3 | 2,724.6 | 1.80× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 576 × 2 × 3 × 3 | 28,669.5 | 15,901.0 | 1.80× faster |
| Output reuse: 2D less with matrix and column broadcast **Below 2.0×** | 35,937 × 1 by 35,937 × 9, float64/float64 | 407,502.2 | 225,962.7 | 1.80× faster |
| maximum | 1,024 elements | 835.4 | 463.2 | 1.80× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, array first | 512 × 3 | 5,006.2 | 2,775.4 | 1.80× faster |
| arange: fractional step | 576 elements | 786.5 | 436.0 | 1.80× faster |
| norm: rank 2, int64, reversed, axis=None, ord=inf | 35,937 × 3 | 925,320.0 | 512,280.0 | 1.81× faster |
| integer divide | 1,024 elements, int64 | 2,668.5 | 1,477.3 | 1.81× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, array first | 512 × 3 × 3 | 11,338.1 | 6,276.2 | 1.81× faster |
| argmin: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,595.8 | 883.3 | 1.81× faster |
| empty | 3 elements | 187.6 | 103.8 | 1.81× faster |
| fmin | 1,024 elements | 989.2 | 547.3 | 1.81× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 166,733.3 | 92,200.0 | 1.81× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 4,097 × 3 | 28,125.0 | 15,550.0 | 1.81× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, scalar first | 4,097 × 3 × 3 | 77,566.7 | 42,866.6 | 1.81× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, array first | 512 × 3 × 3 | 11,476.2 | 6,338.1 | 1.81× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, array first | 512 × 3 | 4,826.2 | 2,664.6 | 1.81× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 4,097 × 3 | 26,837.5 | 14,812.5 | 1.81× faster |
| integer true divide | 1,024 elements, int64 | 2,678.5 | 1,477.6 | 1.81× faster |
| Array method: max | 1,024 elements | 918.1 | 506.4 | 1.81× faster |
| Output reuse: add **Below 2.0×** | 99 × 331, float64, column-major input and output | 11,556.3 | 6,374.6 | 1.81× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,990.9 | 6,600.0 | 1.82× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 389,072.8 | 214,107.8 | 1.82× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=3 **Below 2.0×** | 576 × 3 × 5 | 11,972.7 | 6,581.8 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,610.5 | 1,984.4 | 1.82× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 25,981.8 | 14,254.5 | 1.82× faster |
| hstack: rank 4, int64, stepped, axis=1 | 576 × 2 × 3 × 3 | 13,733.5 | 7,533.0 | 1.82× faster |
| integer remainder | 1,024 elements, int64 | 7,957.1 | 4,361.0 | 1.82× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 576 × 2 × 3 | 10,565.5 | 5,779.5 | 1.83× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 35,937 × 3 | 175,060.0 | 95,760.0 | 1.83× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 84,333.4 | 46,100.0 | 1.83× faster |
| zeros | 3 elements | 180.6 | 98.7 | 1.83× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-inf | 35,937 × 3 | 793,640.0 | 433,660.0 | 1.83× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 4,097 × 3 | 27,650.0 | 15,087.5 | 1.83× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,381.0 | 6,200.0 | 1.84× faster |
| Output reuse: assign int to float **Below 2.0×** | 576 elements | 584.8 | 318.3 | 1.84× faster |
| Output reuse: multiply **Below 2.0×** | 15 × 9, float64, column-major input and output | 597.3 | 324.7 | 1.84× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 137,633.3 | 74,800.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 512 × 3 | 4,747.7 | 2,578.5 | 1.84× faster |
| logical and | 1,024 elements | 1,452.8 | 788.8 | 1.84× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 38,006.0 | 20,622.5 | 1.84× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 4,097 × 3 | 27,300.0 | 14,800.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 4,097 × 3 | 27,212.5 | 14,750.0 | 1.84× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 | 4,523.1 | 2,450.8 | 1.85× faster |
| interp.periodic | 1,024 elements | 52,182.5 | 28,267.0 | 1.85× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,800,380.0 | 2,057,400.0 | 1.85× faster |
| Output reuse: assign float to float **Below 2.0×** | 576 elements | 531.7 | 287.7 | 1.85× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, reversed, scalar first | 512 × 3 | 4,695.4 | 2,540.0 | 1.85× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-inf | 35,937 × 3 | 870,200.0 | 470,280.0 | 1.85× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 8,446.3 | 4,563.3 | 1.85× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 32,168.2 | 17,366.0 | 1.85× faster |
| Output reuse: sqrt **Below 2.0×** | 15 × 9, float64, column-major input and output | 544.8 | 294.0 | 1.85× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, reversed, scalar first | 4,097 × 3 | 27,187.5 | 14,662.5 | 1.85× faster |
| stack: rank 3, float64, reversed, axis=3 | 576 × 3 × 5 | 12,754.5 | 6,872.7 | 1.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 | 26,400.0 | 14,225.0 | 1.86× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 136,233.4 | 73,400.0 | 1.86× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=inf | 35,937 × 3 | 920,620.0 | 495,780.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| stack: rank 3, int64, reversed, axis=3 | 576 × 3 × 5 | 12,700.0 | 6,836.4 | 1.86× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=2 **Below 2.0×** | 576 × 3 × 5 | 25,945.5 | 13,963.6 | 1.86× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,962.5 | 6,975.0 | 1.86× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 × 3 | 10,819.0 | 5,819.0 | 1.86× faster |
| integer mod | 1,024 elements, int64 | 8,020.6 | 4,312.4 | 1.86× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, array first | 512 × 3 | 5,007.7 | 2,692.3 | 1.86× faster |
| stack: rank 3, int64, reversed, axis=2 | 4,097 × 3 × 5 | 133,133.3 | 71,533.3 | 1.86× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 512 × 3 × 3 | 10,781.0 | 5,790.5 | 1.86× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, stepped, scalar first | 512 × 3 | 4,346.2 | 2,333.8 | 1.86× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, scalar first | 512 × 3 × 3 | 11,628.6 | 6,242.9 | 1.86× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 512 × 3 × 3 | 10,557.1 | 5,657.1 | 1.87× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 132,266.7 | 70,866.7 | 1.87× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,320.6 | 6,598.9 | 1.87× faster |
| hstack: rank 3, bool, stepped, axis=1 | 35,937 × 2 × 3 | 307,060.0 | 164,460.0 | 1.87× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 | 25,875.0 | 13,850.0 | 1.87× faster |
| 3D vector addition | pre-existing rows | 466.8 | 249.8 | 1.87× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,290.0 | 690.0 | 1.87× faster |
| hstack: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 309,180.0 | 165,240.0 | 1.87× faster |
| zeros | 1,024 elements | 315.8 | 168.7 | 1.87× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 74,733.4 | 39,900.0 | 1.87× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,740.2 | 928.8 | 1.87× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 76,333.3 | 40,733.3 | 1.87× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| argmin: axis=0, width 8, float64, columns, periodic | 512 × 8 | 2,258.3 | 1,204.2 | 1.88× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, stepped, scalar first | 512 × 3 × 3 | 11,633.3 | 6,200.0 | 1.88× faster |
| Arguments: add casting unsafe **Below 2.0×** | 512 × 3, float64 | 3,060.0 | 1,630.0 | 1.88× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 76,466.7 | 40,700.0 | 1.88× faster |
| Output reuse: 2D divide with matrix and column broadcast **Below 2.0×** | 512 × 1 by 512 × 9, float64/float64 | 8,950.3 | 4,759.7 | 1.88× faster |
| Output reuse: floor **Below 2.0×** | 15 × 9, float64, column-major input and output | 548.5 | 291.5 | 1.88× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 | 27,525.0 | 14,625.0 | 1.88× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, reversed, scalar first | 4,097 × 3 | 27,137.5 | 14,412.5 | 1.88× faster |
| integer abs | 1,024 elements, int64 | 1,123.8 | 596.6 | 1.88× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 × 3 | 77,233.3 | 41,000.0 | 1.88× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, array first | 512 × 3 | 4,686.2 | 2,486.2 | 1.88× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 307,900.0 | 163,340.0 | 1.89× faster |
| Array method: min | 1,024 elements | 921.1 | 488.2 | 1.89× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, stepped, scalar first | 512 × 3 | 5,149.2 | 2,729.2 | 1.89× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 35,937 × 2 × 3 | 308,880.0 | 163,540.0 | 1.89× faster |
| 2D reflected multiplication | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| integer absolute | 1,024 elements, int64 | 1,075.1 | 569.2 | 1.89× faster |
| Output reuse: 2D maximum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 428,669.2 | 226,871.0 | 1.89× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 × 3 | 72,900.0 | 38,566.6 | 1.89× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 4,097 × 3 | 26,787.5 | 14,162.5 | 1.89× faster |
| stack: rank 3, float64, inner step, axis=2 | 4,097 × 3 × 5 | 136,166.7 | 71,966.7 | 1.89× faster |
| isfinite | 1,024 elements | 736.5 | 389.0 | 1.89× faster |
| stack: rank 3, int64, contiguous, axis=2 | 576 × 3 × 5 | 26,718.2 | 14,109.1 | 1.89× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 576 × 3 | 13,953.5 | 7,362.0 | 1.90× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 677.8 | 357.5 | 1.90× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,894,400.0 | 998,540.0 | 1.90× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 178,597.5 | 94,079.2 | 1.90× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 4,097 × 3 × 3 | 78,800.0 | 41,500.0 | 1.90× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 4,097 × 3 | 26,812.5 | 14,112.5 | 1.90× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 4,097 × 3 × 3 | 73,666.6 | 38,733.3 | 1.90× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 535.8 | 281.0 | 1.91× faster |
| size | 3 elements | 235.0 | 123.3 | 1.91× faster |
| mod | 1,024 elements | 14,802.5 | 7,763.2 | 1.91× faster |
| 2D vector addition | pre-existing rows | 474.8 | 248.7 | 1.91× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 430,457.8 | 225,421.0 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,165.0 | 610.0 | 1.91× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, array first | 512 × 3 × 3 | 12,023.8 | 6,295.2 | 1.91× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, scalar first | 512 × 3 | 5,147.7 | 2,693.8 | 1.91× faster |
| stack: rank 3, float64, contiguous, axis=2 | 576 × 3 × 5 | 26,727.3 | 13,981.8 | 1.91× faster |
| floor divide | 3 elements | 473.6 | 247.5 | 1.91× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 4,097 × 3 | 28,100.0 | 14,675.0 | 1.91× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 41,464.2 | 21,650.5 | 1.92× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 **Below 2.0×** | 4,097 × 3 | 34,375.0 | 17,937.5 | 1.92× faster |
| concatenate: rank 3, bool, reversed, axis=2 | 35,937 × 2 × 3 | 555,880.0 | 289,900.0 | 1.92× faster |
| size | 1,024 elements | 236.0 | 123.0 | 1.92× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,517.5 | 1,312.0 | 1.92× faster |
| remainder | 1,024 elements | 14,867.0 | 7,740.7 | 1.92× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, array first | 512 × 3 × 3 | 12,009.5 | 6,252.4 | 1.92× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 35,937 × 9 by 9, float64/float64, strided output | 423,127.8 | 220,254.5 | 1.92× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 **Below 2.0×** | 4,097 × 3 | 12,275.0 | 6,387.5 | 1.92× faster |
| Output reuse: assign int to int **Below 2.0×** | 576 elements | 566.0 | 294.5 | 1.92× faster |
| subtract | 1,024 elements | 800.2 | 416.1 | 1.92× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 **Below 2.0×** | 4,097 elements | 5,641.7 | 2,933.3 | 1.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,151.2 | 4,237.2 | 1.92× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 512 × 3 | 2,972.3 | 1,543.1 | 1.93× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 96,719.5 | 50,208.0 | 1.93× faster |
| isscalar | 3 elements | 680.2 | 353.0 | 1.93× faster |
| isscalar | 1,024 elements | 696.3 | 361.0 | 1.93× faster |
| abs | 1,024 elements | 748.1 | 387.8 | 1.93× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, array first | 512 × 3 × 3 | 12,119.1 | 6,281.0 | 1.93× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 421,431.0 | 218,184.8 | 1.93× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,110.0 | 1,610.0 | 1.93× faster |
| stack: rank 2, float64, reversed, axis=0 | 4,097 × 3 | 12,637.5 | 6,537.5 | 1.93× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, packed, scalar first | 512 × 3 × 3 | 11,038.1 | 5,709.5 | 1.93× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 **Below 2.0×** | 4,097 elements | 5,679.2 | 2,937.5 | 1.93× faster |
| frombuffer.writable | 3 elements | 278.3 | 143.7 | 1.94× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 **Below 2.0×** | 4,097 elements | 5,662.5 | 2,925.0 | 1.94× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=inf | 576 × 3 | 13,963.0 | 7,211.0 | 1.94× faster |
| Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 84,416.5 | 43,585.0 | 1.94× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 503,486.5 | 259,922.8 | 1.94× faster |
| hstack: rank 3, bool, reversed, axis=1 | 35,937 × 2 × 3 | 413,060.0 | 213,080.0 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,648.4 | 8,067.9 | 1.94× faster |
| Output reuse: 2D minimum with matrix and column broadcast **Below 2.0×** | 35,937 × 9 by 35,937 × 1, float64/float64 | 424,036.5 | 218,583.3 | 1.94× faster |
| Arguments: round negative decimals | 8 × 3, float64 | 2,539.8 | 1,308.8 | 1.94× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 **Below 2.0×** | 4,097 × 3 | 34,812.5 | 17,912.5 | 1.94× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 512 × 9 | 5,447.6 | 2,800.0 | 1.95× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 512 × 3 | 2,980.0 | 1,530.8 | 1.95× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 × 3 | 78,000.0 | 40,066.7 | 1.95× faster |
| normalize | 1,024 elements | 3,235.2 | 1,660.4 | 1.95× faster |
| Output reuse: add **Below 2.0×** | 15 × 9, float64, column-major input and output | 613.8 | 315.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 558.2 | 285.8 | 1.95× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, stepped, scalar first | 512 × 3 | 5,023.1 | 2,569.2 | 1.96× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 576 × 2 × 3 × 3 | 29,923.0 | 15,297.0 | 1.96× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,795.1 | 1,428.7 | 1.96× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 512 × 9 | 5,609.5 | 2,866.7 | 1.96× faster |
| stack: rank 2, int64, reversed, axis=0 | 4,097 × 3 | 13,437.5 | 6,862.5 | 1.96× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 | 12,537.5 | 6,400.0 | 1.96× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row **Below 2.0×** | 9 by 35,937 × 9, float64/float64, strided output | 431,673.7 | 220,126.5 | 1.96× faster |
| stack: rank 2, bool, reversed, axis=1 | 4,097 × 3 | 35,012.5 | 17,850.0 | 1.96× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=0 **Below 2.0×** | 576 × 3 × 5 | 6,536.4 | 3,327.3 | 1.96× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 188,760.5 | 96,037.5 | 1.97× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, array first | 512 × 3 | 5,443.1 | 2,767.7 | 1.97× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 775.0 | 394.0 | 1.97× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 | 28,475.0 | 14,462.5 | 1.97× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 43,265.8 | 21,970.0 | 1.97× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 575.2 | 292.0 | 1.97× faster |
| where: repeated mask, rank 2, width 3, bool, bool scalar, columns, array first | 4,097 × 3 | 12,587.5 | 6,387.5 | 1.97× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 4,097 × 3 | 28,050.0 | 14,225.0 | 1.97× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 3,857.0 | 1,953.5 | 1.97× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, packed, scalar first | 512 × 3 | 5,000.0 | 2,532.3 | 1.97× faster |
| stack: rank 2, bool, inner step, axis=1 | 4,097 × 3 | 34,537.5 | 17,487.5 | 1.97× faster |
| argmin: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,464.6 | 741.5 | 1.98× faster |
| Arguments: empty like shape | 8 × 3, float64 | 416.2 | 210.5 | 1.98× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,758.3 | 3,416.7 | 1.98× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,138.7 | 3,607.8 | 1.98× faster |
| Output reuse: dot **Below 2.0×** | 512 × 3, float64 and 3 × 1 | 1,197.3 | 605.0 | 1.98× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,989.0 | 8,077.3 | 1.98× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 **Below 2.0×** | 4,097 × 3 | 35,475.0 | 17,887.5 | 1.98× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 **Below 2.0×** | 4,097 elements | 6,795.8 | 3,425.0 | 1.98× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,598.4 | 1,813.3 | 1.98× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 10,312.8 | 5,195.2 | 1.99× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, reversed, scalar first | 512 × 3 | 4,612.3 | 2,323.1 | 1.99× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 **Below 2.0×** | 4,097 × 3 × 5 | 128,066.7 | 64,500.0 | 1.99× faster |
| argmax: axis=0, width 4, float64, columns, irregular | 512 × 4 | 1,652.1 | 831.2 | 1.99× faster |
| Output reuse: negative **Below 2.0×** | 15 × 9, float64, column-major input and output | 491.5 | 247.3 | 1.99× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, reversed, scalar first | 512 × 3 × 3 | 11,257.1 | 5,661.9 | 1.99× faster |
| stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,418.2 | 11,254.5 | 1.99× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, array first | 512 × 3 | 4,946.2 | 2,481.5 | 1.99× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 26,528.0 | 13,308.0 | 1.99× faster |
| 3D vector component-wise multiplication | pre-existing rows | 477.6 | 239.4 | 1.99× faster |
| Output reuse: absolute **Below 2.0×** | 15 × 9, float64, column-major input and output | 497.8 | 249.3 | 2.00× faster |
| nvarray | 1,024 elements | 334.9 | 167.6 | 2.00× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 **Below 2.0×** | 4,097 elements | 5,862.5 | 2,933.3 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,599.9 | 800.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| sin out | 8 elements | 440.0 | 220.0 | 2.00× faster |
| 2D reflected power | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,362.8 | 2,181.2 | 2.00× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, array first | 4,097 × 9 | 33,966.7 | 16,966.6 | 2.00× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 20,872.7 | 10,418.2 | 2.00× faster |
| Output reuse: isfinite | 512 × 3, float64 | 684.0 | 341.3 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 680.0 | 339.2 | 2.00× faster |
| Column-major output: divide | 99 × 331, float64, transposed | 16,232.4 | 8,093.7 | 2.01× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, stepped, scalar first | 512 × 3 × 3 | 11,533.3 | 5,747.6 | 2.01× faster |
| 2D reflected remainder | 48 × 64 int64, reversed, scalar 17 | 25,500.0 | 12,700.1 | 2.01× faster |
| 2D reflected remainder | 48 × 64 int64, contiguous, scalar 17 | 24,600.0 | 12,250.0 | 2.01× faster |
| norm: rank 2, float64, reversed, axis=(1,), ord=None | 576 × 3 | 11,477.5 | 5,713.0 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,464.5 | 1,724.2 | 2.01× faster |
| Output reuse: floor divide | 8 × 3, float64 | 951.0 | 473.3 | 2.01× faster |
| stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 7,200.0 | 3,581.8 | 2.01× faster |
| integer maximum | 1,024 elements, int64 | 852.3 | 423.6 | 2.01× faster |
| where: repeated mask, rank 2, width 9, bool, bool scalar, columns, scalar first | 4,097 × 9 | 36,166.7 | 17,966.6 | 2.01× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 512 × 3 × 3 | 11,419.0 | 5,671.4 | 2.01× faster |
| stack: rank 2, bool, contiguous, axis=1 | 4,097 × 3 | 36,200.0 | 17,975.0 | 2.01× faster |
| norm: rank 2, float64, contiguous, axis=(1,), ord=None | 576 × 3 | 10,142.5 | 5,034.0 | 2.01× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 447,846.5 | 222,227.5 | 2.02× faster |
| empty | 1,024 elements | 234.3 | 116.2 | 2.02× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 576 × 2 × 3 × 3 | 30,319.5 | 15,039.0 | 2.02× faster |
| stack: rank 1, int64, inner step, axis=0 | 4,097 elements | 7,025.0 | 3,483.3 | 2.02× faster |
| Output reuse: logical not | 15 × 9, float64, column-major input and output | 597.2 | 296.0 | 2.02× faster |
| Output reuse: logical xor | 99 × 331, float64, column-major input and output | 43,554.2 | 21,566.0 | 2.02× faster |
| 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,612.8 | 3,769.2 | 2.02× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=0 | 576 × 3 × 5 | 6,600.0 | 3,263.6 | 2.02× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, packed, scalar first | 512 × 3 × 3 | 11,442.9 | 5,657.1 | 2.02× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 570.5 | 281.8 | 2.02× faster |
| 3D vector subtraction | pre-existing rows | 486.0 | 240.0 | 2.03× faster |
| stack: rank 3, float64, contiguous, axis=0 | 576 × 3 × 5 | 7,254.5 | 3,581.8 | 2.03× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 596.9 | 294.5 | 2.03× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,026.4 | 3,464.2 | 2.03× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,126.3 | 554.9 | 2.03× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 622.5 | 306.3 | 2.03× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,381.5 | 11,480.8 | 2.04× faster |
| stack: rank 1, float64, inner step, axis=0 | 4,097 elements | 7,041.7 | 3,454.2 | 2.04× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,883.0 | 6,319.5 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,846.9 | 1,885.9 | 2.04× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 545.8 | 267.5 | 2.04× faster |
| Output reuse: Temporary arrays: stack | 35,937 elements, float64, two vectors, strided third column | 88,101.5 | 43,174.0 | 2.04× faster |
| stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 22,300.0 | 10,927.3 | 2.04× faster |
| 2D vector component-wise multiplication | pre-existing rows | 478.7 | 234.6 | 2.04× faster |
| Arguments: empty like dtype | 8 × 3, int64 | 372.0 | 182.2 | 2.04× faster |
| power | 1,024 elements | 17,527.0 | 8,586.6 | 2.04× faster |
| frombuffer.writable | 1,024 elements | 280.7 | 137.5 | 2.04× faster |
| Output reuse: stack: rank 3, float64, inner step, axis=2 | 576 × 3 × 5 | 21,872.7 | 10,709.1 | 2.04× faster |
| 2D vector subtraction | pre-existing rows | 483.4 | 236.1 | 2.05× faster |
| 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 379,989.0 | 185,601.0 | 2.05× faster |
| Column-major output: logical xor | 99 × 331, float64, transposed | 44,723.1 | 21,833.9 | 2.05× faster |
| stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,618.2 | 10,545.5 | 2.05× faster |
| pow | 1,024 elements | 17,768.5 | 8,665.3 | 2.05× faster |
| Output reuse: stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,681.8 | 6,181.8 | 2.05× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 428,725.7 | 208,829.0 | 2.05× faster |
| Arguments: diagonal axes offset | 8 × 3 × 4, offset=1 | 850.0 | 413.5 | 2.06× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, array first | 512 × 3 | 5,410.8 | 2,626.2 | 2.06× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-inf | 35,937 × 3 | 875,560.0 | 424,940.0 | 2.06× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 379,711.2 | 184,208.0 | 2.06× faster |
| Output reuse: stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,672.7 | 6,145.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,950.0 | 2,400.0 | 2.06× faster |
| stack: rank 3, float64, reversed, axis=2 | 576 × 3 × 5 | 21,736.4 | 10,536.4 | 2.06× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 576 × 2 × 3 × 3 | 12,965.0 | 6,283.0 | 2.06× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=2 | 576 × 3 × 5 | 21,727.3 | 10,518.2 | 2.07× faster |
| stack: rank 3, float64, contiguous, axis=1 | 576 × 3 × 5 | 12,563.6 | 6,081.8 | 2.07× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, stepped, scalar first | 512 × 3 × 3 | 12,081.0 | 5,847.6 | 2.07× faster |
| hstack: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 257,620.0 | 124,660.0 | 2.07× faster |
| norm: rank 2, bool, reversed, axis=None, ord=inf | 35,937 × 3 | 965,500.0 | 466,920.0 | 2.07× faster |
| Column-major output: add | 15 × 9, float64, transposed | 643.5 | 311.0 | 2.07× faster |
| Output reuse: 2D minimum with broadcast row | 512 × 2, float64/float64 | 3,446.0 | 1,664.0 | 2.07× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,333.0 | 10,753.3 | 2.08× faster |
| arcsin | 3 elements | 455.0 | 219.0 | 2.08× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 69,722.0 | 33,558.0 | 2.08× faster |
| 2D less with broadcast row | 512 × 4, float64/float64 | 3,714.5 | 1,787.3 | 2.08× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-inf | 35,937 × 3 | 888,460.0 | 427,460.0 | 2.08× faster |
| stack: rank 1, bool, contiguous, axis=1 | 4,097 elements | 5,733.3 | 2,758.3 | 2.08× faster |
| arcsinh | 3 elements | 489.0 | 235.3 | 2.08× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 589.5 | 283.5 | 2.08× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,294.5 | 1,583.6 | 2.08× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 21,914.0 | 10,523.5 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 69,593.0 | 33,390.0 | 2.08× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, reversed, scalar first | 4,097 × 3 × 3 | 81,733.3 | 39,200.0 | 2.09× faster |
| Output reuse: stack: rank 3, int64, inner step, axis=2 | 576 × 3 × 5 | 22,509.1 | 10,790.9 | 2.09× faster |
| stack: rank 1, bool, column, axis=1 | 4,097 elements | 5,629.2 | 2,695.8 | 2.09× faster |
| frombuffer | 1,024 elements | 288.2 | 138.0 | 2.09× faster |
| Output reuse: Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 25,537.5 | 12,219.5 | 2.09× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,013.3 | 3,355.2 | 2.09× faster |
| stack: rank 3, int64, contiguous, axis=1 | 576 × 3 × 5 | 12,618.2 | 6,036.4 | 2.09× faster |
| Output reuse: tan | 8 × 3, float64 | 507.0 | 242.5 | 2.09× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 698.5 | 334.0 | 2.09× faster |
| Column-major output: logical and | 15 × 9, float64, transposed | 703.7 | 336.5 | 2.09× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 594.3 | 284.0 | 2.09× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 125,311.0 | 59,830.8 | 2.09× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 126,230.2 | 60,248.5 | 2.10× faster |
| 2D less with broadcast row | 512 × 2, float64/float64 | 3,467.0 | 1,654.0 | 2.10× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,502.8 | 1,670.5 | 2.10× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 4,254.4 | 2,028.1 | 2.10× faster |
| Output reuse: subtract | 15 × 9, float64, column-major input and output | 577.5 | 275.2 | 2.10× faster |
| hstack: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 3,323,440.0 | 1,583,000.0 | 2.10× faster |
| stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 4,105.3 | 1,952.6 | 2.10× faster |
| arctan2 | 1,024 elements | 12,957.5 | 6,161.8 | 2.10× faster |
| absolute | 1,024 elements | 747.0 | 355.1 | 2.10× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 948.8 | 451.0 | 2.10× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 512 × 3 | 3,098.5 | 1,470.8 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,471.5 | 1,647.7 | 2.11× faster |
| 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,255.8 | 3,442.3 | 2.11× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 35,937 × 3 | 192,300.0 | 91,200.0 | 2.11× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,064,260.0 | 1,925,740.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,419.9 | 671.1 | 2.12× faster |
| stack: rank 1, bool, inner step, axis=1 | 4,097 elements | 5,841.7 | 2,758.3 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,300.0 | 2,500.0 | 2.12× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,221.1 | 1,989.5 | 2.12× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,359.4 | 3,468.3 | 2.12× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 7,179.2 | 3,383.3 | 2.12× faster |
| concatenate: rank 4, bool, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 1,898,760.0 | 894,800.0 | 2.12× faster |
| Arguments: unravel index order | 8 coordinates, F order | 1,232.5 | 580.5 | 2.12× faster |
| 2D reflected addition | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 800.0 | 2.12× faster |
| arctan | 3 elements | 432.5 | 203.5 | 2.13× faster |
| arctan2 | 3 elements | 456.1 | 214.6 | 2.13× faster |
| Output reuse: divide | 15 × 9, float64, column-major input and output | 685.0 | 322.2 | 2.13× faster |
| Temporary arrays: stack | 9,801 elements, float64, two vectors, strided third column | 25,619.5 | 12,045.5 | 2.13× faster |
| Temporary arrays: Weave field evaluation | 35,937 × 3, float64, repeated bent rounded boxes | 206,453,166.7 | 97,020,583.3 | 2.13× faster |
| argmax | 1,024 elements | 1,328.5 | 622.8 | 2.13× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,921.0 | 1,835.8 | 2.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,076.0 | 2,376.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| Array method: astype | 1,024 elements | 1,052.0 | 490.7 | 2.14× faster |
| signbit | 1,024 elements | 715.7 | 333.0 | 2.15× faster |
| Arguments: empty like dtype | 512 × 3, int64 | 430.0 | 200.0 | 2.15× faster |
| norm: rank 2, int64, reversed, axis=None, ord=fro | 576 × 3 | 3,432.0 | 1,595.5 | 2.15× faster |
| norm: rank 4, float64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,171,360.0 | 1,938,660.0 | 2.15× faster |
| exp | 3 elements | 443.2 | 206.0 | 2.15× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 7,087.5 | 3,291.7 | 2.15× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 661.5 | 306.8 | 2.16× faster |
| stack: rank 1, bool, reversed, axis=1 | 4,097 elements | 5,950.0 | 2,758.3 | 2.16× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,233.3 | 2,887.5 | 2.16× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 7,091.7 | 3,275.0 | 2.17× faster |
| integer remainder | 3 elements, int64 | 464.8 | 214.7 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,400.0 | 2.17× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,430.0 | 660.0 | 2.17× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,769.0 | 3,584.7 | 2.17× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 7,125.0 | 3,287.5 | 2.17× faster |
| 2D less with broadcast row | 512 × 3, float64/float64 | 3,822.8 | 1,763.5 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,084.7 | 2,345.0 | 2.17× faster |
| integer floor divide | 3 elements, int64 | 469.0 | 216.3 | 2.17× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,540.0 | 710.0 | 2.17× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, stepped, scalar first | 512 × 3 | 5,007.7 | 2,306.2 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,299.9 | 2,900.0 | 2.17× faster |
| Arguments: repeat counts | 8 × 3, float64 | 1,052.3 | 484.2 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,485.5 | 683.6 | 2.17× faster |
| integer mod | 3 elements, int64 | 466.1 | 214.4 | 2.17× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,021.5 | 3,228.5 | 2.17× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, array first | 4,097 × 3 | 13,812.5 | 6,350.0 | 2.18× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, reversed, scalar first | 512 × 3 | 5,001.5 | 2,298.5 | 2.18× faster |
| stack: rank 2, int64, inner step, axis=0 | 576 × 3 | 4,875.4 | 2,240.4 | 2.18× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,237.5 | 2,862.5 | 2.18× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,166.7 | 2,829.2 | 2.18× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,311.7 | 601.6 | 2.18× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 220.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| Column-major output: logical not | 15 × 9, float64, transposed | 619.8 | 284.0 | 2.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,550.8 | 1,626.2 | 2.18× faster |
| Output reuse: sin | 8 × 3, float64 | 467.0 | 213.5 | 2.19× faster |
| Arguments: diagonal axes offset | 512 × 3 × 4, offset=1 | 875.0 | 400.0 | 2.19× faster |
| frombuffer | 3 elements | 288.2 | 131.7 | 2.19× faster |
| concatenate: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,936,040.0 | 1,341,900.0 | 2.19× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, packed, scalar first | 512 × 3 | 5,535.4 | 2,529.2 | 2.19× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,940.3 | 2,256.3 | 2.19× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,304.2 | 2,875.0 | 2.19× faster |
| expm1 | 3 elements | 450.5 | 205.2 | 2.19× faster |
| argmax: axis=0, width 3, float64, columns, irregular | 512 × 3 | 1,536.9 | 700.0 | 2.20× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,078,720.0 | 946,560.0 | 2.20× faster |
| log10 | 3 elements | 446.0 | 203.0 | 2.20× faster |
| Arguments: allclose atol | 512 × 3, float64 | 23,235.0 | 10,565.0 | 2.20× faster |
| concatenate: rank 4, int64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,969,320.0 | 1,349,560.0 | 2.20× faster |
| Column-major output: less equal | 15 × 9, float64, transposed | 606.2 | 275.5 | 2.20× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.4 | 1,635.9 | 2.20× faster |
| sinh | 3 elements | 464.5 | 211.0 | 2.20× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 60,039.0 | 27,209.5 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,889.8 | 1,760.9 | 2.21× faster |
| stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 4,317.5 | 1,954.4 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,250.0 | 1,470.3 | 2.21× faster |
| sqrt out | 8 elements | 420.0 | 190.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,812.1 | 1,723.4 | 2.21× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,518.0 | 1,138.0 | 2.21× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=fro | 576 × 3 | 3,526.5 | 1,593.0 | 2.21× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=2 | 576 × 3 | 4,047.4 | 1,828.1 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,199.9 | 2,800.0 | 2.21× faster |
| concatenate: rank 4, float64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,466,440.0 | 1,113,740.0 | 2.21× faster |
| norm: rank 3, float64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,062,060.0 | 930,740.0 | 2.22× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 4,097 × 3 | 13,525.0 | 6,100.0 | 2.22× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,530.0 | 690.0 | 2.22× faster |
| Column-major output: multiply | 15 × 9, float64, transposed | 711.8 | 320.8 | 2.22× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 19,942.5 | 8,986.0 | 2.22× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,510.0 | 680.0 | 2.22× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 39,195.0 | 17,650.0 | 2.22× faster |
| multiply | 1,024 elements | 814.6 | 366.8 | 2.22× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 39,228.5 | 17,663.5 | 2.22× faster |
| argmin: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,335.1 | 601.0 | 2.22× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 4,097 × 3 | 13,412.5 | 6,037.5 | 2.22× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 11,096.8 | 4,995.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,999.9 | 2,700.0 | 2.22× faster |
| stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 4,324.6 | 1,945.6 | 2.22× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 576 × 2 × 3 | 10,145.0 | 4,562.5 | 2.22× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 60,148.0 | 27,042.5 | 2.22× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,968.0 | 5,380.8 | 2.22× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 576 × 2 × 3 | 10,128.5 | 4,552.5 | 2.22× faster |
| hstack: rank 3, float64, stepped, axis=1 | 576 × 2 × 3 | 10,262.0 | 4,611.0 | 2.23× faster |
| Column-major output: less | 15 × 9, float64, transposed | 552.5 | 248.3 | 2.23× faster |
| stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,419.3 | 3,331.6 | 2.23× faster |
| Output reuse: Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 41,224.5 | 18,508.5 | 2.23× faster |
| hstack: rank 4, float64, reversed, axis=1 | 35,937 × 2 × 3 × 3 | 2,994,400.0 | 1,344,260.0 | 2.23× faster |
| count nonzero | 16,384 values, packed bool | 872.3 | 391.5 | 2.23× faster |
| concatenate: rank 4, int64, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 2,470,160.0 | 1,107,800.0 | 2.23× faster |
| log1p | 3 elements | 443.8 | 199.0 | 2.23× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 4,097 × 3 × 9 | 100,600.0 | 45,066.7 | 2.23× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 4,097 × 3 | 13,787.5 | 6,175.0 | 2.23× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64, strided output | 11,943.7 | 5,345.7 | 2.23× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=2 | 576 × 3 | 3,970.2 | 1,775.4 | 2.24× faster |
| Column-major output: equal | 15 × 9, float64, transposed | 602.5 | 269.0 | 2.24× faster |
| Output reuse: stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 7,564.9 | 3,377.2 | 2.24× faster |
| Arguments: interp boundaries | 512 elements | 3,540.0 | 1,580.0 | 2.24× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,803.8 | 805.0 | 2.24× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, array first | 512 × 3 | 3,232.3 | 1,441.5 | 2.24× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=1 | 576 × 3 | 7,382.5 | 3,291.2 | 2.24× faster |
| argmax: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,702.1 | 758.3 | 2.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,522.3 | 1,569.1 | 2.24× faster |
| stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,494.7 | 3,336.8 | 2.25× faster |
| log | 3 elements | 455.0 | 202.5 | 2.25× faster |
| Column-major output: greater | 15 × 9, float64, transposed | 606.7 | 270.0 | 2.25× faster |
| Column-major output: greater equal | 15 × 9, float64, transposed | 612.3 | 272.3 | 2.25× faster |
| Column-major output: less | 16 × 8, float64, transposed | 598.8 | 266.0 | 2.25× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 512 × 3 | 3,072.3 | 1,364.6 | 2.25× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 600.8 | 266.8 | 2.25× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 4,097 × 3 × 9 | 103,200.0 | 45,800.0 | 2.25× faster |
| isclose | 128 × 128, strided float64, broadcast column | 68,807.8 | 30,533.2 | 2.25× faster |
| Column-major output: add | 16 × 8, float64, transposed | 683.2 | 303.0 | 2.25× faster |
| Column-major output: not equal | 15 × 9, float64, transposed | 609.7 | 270.3 | 2.26× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 4,097 × 3 × 9 | 98,900.0 | 43,833.3 | 2.26× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 595.7 | 264.0 | 2.26× faster |
| hstack: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,454,520.0 | 1,529,240.0 | 2.26× faster |
| matmul | 1,024 elements | 1,059.2 | 468.5 | 2.26× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,470.0 | 650.0 | 2.26× faster |
| hstack: rank 3, int64, stepped, axis=1 | 576 × 2 × 3 | 10,357.5 | 4,577.5 | 2.26× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 676.0 | 298.7 | 2.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: stack: rank 2, bool, inner step, axis=1 | 576 × 3 | 7,435.1 | 3,284.2 | 2.26× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,260.5 | 1,440.2 | 2.26× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64 | 11,253.0 | 4,969.0 | 2.26× faster |
| 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,169.3 | 3,165.2 | 2.26× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, array first | 512 × 3 | 3,286.2 | 1,450.8 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,750.0 | 9,600.1 | 2.27× faster |
| Output reuse: cos | 8 × 3, float64 | 471.2 | 208.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 225.0 | 2.27× faster |
| 2D reflected subtraction | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 749.9 | 2.27× faster |
| empty like | 3 elements | 300.0 | 132.3 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,750.0 | 8,699.9 | 2.27× faster |
| cumprod | 1,024 elements | 4,999.0 | 2,201.4 | 2.27× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 601.2 | 264.7 | 2.27× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,352.5 | 3,236.0 | 2.27× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 705.5 | 310.3 | 2.27× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=2 | 576 × 3 | 4,159.6 | 1,828.1 | 2.28× faster |
| concatenate: rank 4, float64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,503,860.0 | 1,536,900.0 | 2.28× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,568.4 | 687.5 | 2.28× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 4,097 × 3 × 9 | 108,166.7 | 47,400.0 | 2.28× faster |
| 2D reflected remainder | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 700.0 | 2.29× faster |
| concatenate: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,464,240.0 | 1,515,160.0 | 2.29× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 604.2 | 264.3 | 2.29× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 99,633.4 | 43,566.6 | 2.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,606.6 | 1,576.6 | 2.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,297.3 | 1,440.6 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,839.1 | 1,676.6 | 2.29× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,664.5 | 5,093.5 | 2.29× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 606.5 | 264.5 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,961.7 | 1,727.7 | 2.29× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 6,429.3 | 2,801.9 | 2.29× faster |
| log2 | 3 elements | 477.5 | 208.0 | 2.30× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 4,097 × 3 × 3 | 35,300.0 | 15,366.7 | 2.30× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 4,097 × 3 × 9 | 100,033.3 | 43,533.4 | 2.30× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| allclose | 128 × 128, strided float64, broadcast column | 71,214.8 | 30,947.5 | 2.30× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,440.5 | 5,405.0 | 2.30× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 4,097 × 3 × 9 | 99,933.4 | 43,400.0 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 608.6 | 264.1 | 2.30× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 592.5 | 257.0 | 2.31× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 696.2 | 302.0 | 2.31× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 12,083.5 | 5,241.0 | 2.31× faster |
| hstack: rank 4, int64, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 3,481,880.0 | 1,509,240.0 | 2.31× faster |
| Arguments: isclose atol | 512 × 3, float64 | 20,880.0 | 9,045.0 | 2.31× faster |
| Column-major output: logical or | 15 × 9, float64, transposed | 692.3 | 299.7 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,622.7 | 1,567.6 | 2.31× faster |
| stack: rank 2, float64, inner step, axis=0 | 576 × 3 | 5,126.3 | 2,214.0 | 2.32× faster |
| where(condition): 1d | 8 elements | 440.0 | 190.0 | 2.32× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 512 × 3 | 3,161.5 | 1,364.6 | 2.32× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,897.7 | 1,682.0 | 2.32× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 655.5 | 282.5 | 2.32× faster |
| Arguments: astype dtype | 8 × 3, float64 | 393.5 | 169.5 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,271.9 | 1,839.5 | 2.32× faster |
| Arguments: transpose axes | 8 × 3, float64 | 523.7 | 225.5 | 2.32× faster |
| Output reuse: logical or | 15 × 9, float64, column-major input and output | 654.5 | 281.7 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,980.9 | 1,712.9 | 2.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,339.1 | 1,435.9 | 2.33× faster |
| argmin: axis=0, width 4, float64, columns, periodic | 512 × 4 | 1,668.8 | 716.7 | 2.33× faster |
| Output reuse: greater equal | 512 × 3, float64 | 876.7 | 376.5 | 2.33× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,662.0 | 2,428.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| dot | 1,024 elements | 843.4 | 361.4 | 2.33× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,842.0 | 3,360.2 | 2.33× faster |
| rint | 1,024 elements | 836.2 | 358.3 | 2.33× faster |
| stack: rank 2, bool, column, axis=1 | 576 × 3 | 4,200.0 | 1,796.5 | 2.34× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 5,182.2 | 2,216.2 | 2.34× faster |
| Arguments: allclose rtol | 512 × 3, float64 | 23,465.0 | 10,035.0 | 2.34× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 17 by 512 × 17, float64/float64, strided output | 12,317.2 | 5,263.5 | 2.34× faster |
| Output reuse: logical and | 15 × 9, float64, column-major input and output | 644.8 | 275.5 | 2.34× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 4,097 × 3 × 9 | 105,200.0 | 44,933.3 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,600.1 | 4,100.0 | 2.34× faster |
| Arguments: sort axis | 8 × 3, float64 | 1,275.7 | 544.5 | 2.34× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 4,097 × 3 × 3 | 36,233.3 | 15,433.3 | 2.35× faster |
| floor divide | 1,024 elements | 13,362.0 | 5,690.8 | 2.35× faster |
| stack: rank 2, bool, column, axis=2 | 576 × 3 | 4,229.8 | 1,800.0 | 2.35× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 4,097 × 3 × 3 | 36,366.6 | 15,466.7 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,300.0 | 8,200.1 | 2.35× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, columns, scalar first | 4,097 × 3 | 13,362.5 | 5,675.0 | 2.35× faster |
| integer operator.power | 1,024 elements, int64 | 2,272.0 | 964.9 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 21,200.0 | 9,000.0 | 2.36× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,490.5 | 1,906.3 | 2.36× faster |
| stack: rank 2, bool, contiguous, axis=1 | 576 × 3 | 7,903.5 | 3,352.6 | 2.36× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 16,003.5 | 6,784.5 | 2.36× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,220.7 | 8,992.3 | 2.36× faster |
| integer operator.power | 3 elements, int64 | 485.6 | 205.7 | 2.36× faster |
| Arguments: fromiter count | 8 Python integers | 740.0 | 313.5 | 2.36× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 608.6 | 257.8 | 2.36× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,580.9 | 669.5 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,800.0 | 4,150.0 | 2.36× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 182,871.8 | 77,299.5 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 4,100.0 | 2.37× faster |
| Output reuse: degrees | 8 × 3, float64 | 392.3 | 165.7 | 2.37× faster |
| Column-major output: sqrt | 15 × 9, float64, transposed | 772.2 | 326.0 | 2.37× faster |
| Column-major output: subtract | 15 × 9, float64, transposed | 715.7 | 301.7 | 2.37× faster |
| Output reuse: bitwise or | 15 × 9, int64, column-major input and output | 578.8 | 243.8 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,455.5 | 612.1 | 2.38× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64 | 7,363.2 | 3,096.5 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,500.0 | 8,200.1 | 2.38× faster |
| arccos | 3 elements | 397.5 | 167.0 | 2.38× faster |
| Output reuse: bitwise xor | 15 × 9, int64, column-major input and output | 633.8 | 266.2 | 2.38× faster |
| Output reuse: add | 15 × 9, int64, column-major input and output | 639.8 | 268.7 | 2.38× faster |
| where(condition): 2d | 8 × 2 | 750.0 | 315.0 | 2.38× faster |
| Output reuse: add | 1,024 elements, packed float64 | 810.7 | 340.2 | 2.38× faster |
| Output reuse: not equal | 15 × 9, float64, column-major input and output | 610.3 | 256.0 | 2.38× faster |
| Output reuse: amax | 512 × 3, float64 | 16,328.0 | 6,844.8 | 2.39× faster |
| stack: rank 1, int64, inner step, axis=1 | 4,097 elements | 7,783.3 | 3,262.5 | 2.39× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 4,097 × 3 × 3 | 36,833.3 | 15,433.3 | 2.39× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 790.0 | 331.0 | 2.39× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,990.0 | 4,602.0 | 2.39× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,493.0 | 625.0 | 2.39× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 576.5 | 241.3 | 2.39× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 583.5 | 244.0 | 2.39× faster |
| argmax: axis=0, width 2, float64, columns, irregular | 512 × 2 | 1,309.3 | 547.4 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,350.0 | 1,400.0 | 2.39× faster |
| stack: rank 1, float64, reversed, axis=1 | 4,097 elements | 7,458.3 | 3,116.7 | 2.39× faster |
| isinf | 1,024 elements | 736.0 | 307.5 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 11,250.0 | 4,700.0 | 2.39× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 32,722.0 | 13,669.5 | 2.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,360.2 | 1,403.1 | 2.39× faster |
| square | 3 elements | 431.7 | 180.3 | 2.40× faster |
| Column-major output: logical xor | 15 × 9, float64, transposed | 827.0 | 345.0 | 2.40× faster |
| Array method: astype | 3 elements | 377.7 | 157.5 | 2.40× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,380.7 | 2,660.1 | 2.40× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,696.7 | 4,457.3 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 696.5 | 290.0 | 2.40× faster |
| Array method: copy | 3 elements | 277.7 | 115.6 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,373.8 | 1,819.9 | 2.40× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 632.3 | 263.0 | 2.40× faster |
| hstack: rank 3, bool, reversed, axis=1 | 576 × 2 × 3 | 8,562.0 | 3,561.5 | 2.40× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 757.5 | 315.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 7,900.1 | 2.41× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 719.7 | 299.2 | 2.41× faster |
| Array method: flatten | 3 elements | 280.1 | 116.5 | 2.41× faster |
| Output reuse: equal | 15 × 9, float64, column-major input and output | 622.5 | 258.7 | 2.41× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,444.5 | 1,846.9 | 2.41× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 32,831.0 | 13,636.5 | 2.41× faster |
| where: repeated mask, rank 2, width 3, int, int scalar, columns, scalar first | 4,097 × 3 | 13,275.0 | 5,512.5 | 2.41× faster |
| Output reuse: equal | 99 × 331, float64, column-major input and output | 7,903.8 | 3,281.1 | 2.41× faster |
| Output reuse: logical xor | 15 × 9, float64, column-major input and output | 813.7 | 337.7 | 2.41× faster |
| Output reuse: add | 512 × 3, float64 | 1,020.7 | 423.5 | 2.41× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,313.3 | 1,788.7 | 2.41× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,430.1 | 593.0 | 2.41× faster |
| where(condition): 2d | 512 × 2 | 6,610.0 | 2,740.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,450.0 | 2.41× faster |
| Output reuse: bitwise and | 15 × 9, int64, column-major input and output | 620.5 | 257.0 | 2.41× faster |
| hstack: rank 3, int64, reversed, axis=1 | 576 × 2 × 3 | 8,948.0 | 3,706.0 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,350.0 | 7,600.0 | 2.41× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,733.7 | 1,546.0 | 2.42× faster |
| stack: rank 1, int64, reversed, axis=1 | 4,097 elements | 7,508.3 | 3,108.3 | 2.42× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 17 by 17, float64/float64 | 10,629.0 | 4,399.8 | 2.42× faster |
| Output reuse: greater | 512 × 3, float64 | 907.7 | 375.7 | 2.42× faster |
| Output reuse: isnan | 512 × 3, float64 | 636.2 | 263.2 | 2.42× faster |
| ndim | 1,024 elements | 202.5 | 83.8 | 2.42× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,246.0 | 515.2 | 2.42× faster |
| integer pow | 1,024 elements, int64 | 2,154.4 | 890.1 | 2.42× faster |
| Output reuse: trunc | 8 × 3, float64 | 382.5 | 158.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,957.4 | 1,634.4 | 2.42× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 512 × 3 | 3,270.8 | 1,350.8 | 2.42× faster |
| floor | 3 elements | 395.0 | 163.1 | 2.42× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,660.8 | 685.5 | 2.42× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 767.0 | 316.5 | 2.42× faster |
| hstack: rank 3, float64, reversed, axis=1 | 576 × 2 × 3 | 9,007.0 | 3,715.5 | 2.42× faster |
| Output reuse: not equal | 99 × 331, float64, column-major input and output | 8,107.3 | 3,342.6 | 2.43× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 655.9 | 270.3 | 2.43× faster |
| Output reuse: less | 99 × 331, float64, column-major input and output | 8,046.2 | 3,313.2 | 2.43× faster |
| Output reuse: less equal | 99 × 331, float64, column-major input and output | 7,982.7 | 3,285.9 | 2.43× faster |
| Arguments: full like array fill | 8 × 3, float64 | 1,114.3 | 458.5 | 2.43× faster |
| integer power | 1,024 elements, int64 | 2,155.2 | 886.4 | 2.43× faster |
| Output reuse: square | 512 × 3, float64 | 769.0 | 316.3 | 2.43× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,358.6 | 558.6 | 2.43× faster |
| concatenate: rank 4, float64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,173,340.0 | 1,304,180.0 | 2.43× faster |
| Output reuse: square | 8 × 3, float64 | 378.5 | 155.5 | 2.43× faster |
| Output reuse: amin | 512 × 3, float64 | 16,151.5 | 6,635.5 | 2.43× faster |
| Column-major output: negative | 15 × 9, float64, transposed | 657.2 | 270.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,447.3 | 594.5 | 2.43× faster |
| Column-major output: absolute | 15 × 9, float64, transposed | 678.2 | 278.5 | 2.44× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,417.6 | 582.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,979.7 | 812.5 | 2.44× faster |
| Output reuse: greater equal | 99 × 331, float64, column-major input and output | 8,033.3 | 3,295.2 | 2.44× faster |
| stack: rank 1, float64, inner step, axis=1 | 4,097 elements | 7,741.7 | 3,175.0 | 2.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 561.0 | 230.0 | 2.44× faster |
| ndim | 3 elements | 202.0 | 82.8 | 2.44× faster |
| 2D divide with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,090.8 | 4,539.2 | 2.44× faster |
| argmax: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,526.2 | 624.6 | 2.44× faster |
| Output reuse: greater | 99 × 331, float64, column-major input and output | 8,054.8 | 3,296.4 | 2.44× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,800.0 | 2.44× faster |
| column stack | 1,024 elements | 3,180.5 | 1,300.5 | 2.45× faster |
| Temporary arrays: Weave field evaluation | 9,801 × 3, float64, repeated bent rounded boxes | 56,015,950.0 | 22,875,816.7 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,543.8 | 1,446.1 | 2.45× faster |
| 3D vector component-wise division | pre-existing rows | 474.5 | 193.5 | 2.45× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 617.0 | 251.5 | 2.45× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,581.3 | 644.5 | 2.45× faster |
| less | 1,024 elements | 674.6 | 274.9 | 2.45× faster |
| tan | 3 elements | 396.3 | 161.4 | 2.46× faster |
| Output reuse: less equal | 15 × 9, float64, column-major input and output | 630.5 | 256.8 | 2.46× faster |
| integer negative | 1,024 elements, int64 | 729.0 | 296.8 | 2.46× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, columns, scalar first | 4,097 × 3 | 13,125.0 | 5,337.5 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,875.8 | 1,575.8 | 2.46× faster |
| cos | 3 elements | 390.9 | 158.9 | 2.46× faster |
| squared length | 128 values, packed bool | 271.5 | 110.3 | 2.46× faster |
| integer minimum | 1,024 elements, int64 | 915.1 | 371.5 | 2.46× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,893.8 | 1,580.5 | 2.46× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 497.7 | 202.0 | 2.46× faster |
| sin | 3 elements | 388.3 | 157.6 | 2.46× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,426.6 | 578.9 | 2.46× faster |
| concatenate: rank 4, int64, reversed, axis=2 | 35,937 × 2 × 3 × 3 | 3,118,280.0 | 1,264,660.0 | 2.47× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,355.9 | 549.6 | 2.47× faster |
| Output reuse: less | 15 × 9, float64, column-major input and output | 637.8 | 258.5 | 2.47× faster |
| greater equal | 1,024 elements | 675.8 | 273.9 | 2.47× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 628.2 | 254.5 | 2.47× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,621,180.0 | 2,276,500.0 | 2.47× faster |
| Arguments: trace dtype | 8 × 3 × 3, int64 result | 2,875.3 | 1,164.3 | 2.47× faster |
| not equal | 1,024 elements | 722.4 | 292.5 | 2.47× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 576 × 2 | 5,405.0 | 2,186.5 | 2.47× faster |
| signbit | 3 elements | 421.0 | 170.2 | 2.47× faster |
| stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 10,500.0 | 4,245.5 | 2.47× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 663.3 | 268.0 | 2.47× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 631.2 | 255.0 | 2.48× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 4,097 × 3 × 3 | 35,333.3 | 14,266.7 | 2.48× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 4,097 × 3 × 3 | 36,000.0 | 14,533.3 | 2.48× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,151.6 | 2,078.1 | 2.48× faster |
| norm: rank 4, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,695,160.0 | 2,293,520.0 | 2.48× faster |
| stack: rank 1, int64, column, axis=1 | 4,097 elements | 6,466.7 | 2,604.2 | 2.48× faster |
| Column-major output: square | 15 × 9, float64, transposed | 656.5 | 264.3 | 2.48× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 628.0 | 252.8 | 2.48× faster |
| Arguments: interp period | 512 elements | 21,545.0 | 8,670.0 | 2.49× faster |
| less equal | 1,024 elements | 676.1 | 272.0 | 2.49× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 629.5 | 253.3 | 2.49× faster |
| Output reuse: 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 649,074.7 | 261,121.3 | 2.49× faster |
| Output reuse: greater | 15 × 9, float64, column-major input and output | 634.5 | 255.3 | 2.49× faster |
| Array protocol: pickle | 3 int64 elements | 5,823.5 | 2,340.5 | 2.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,480.5 | 1,398.4 | 2.49× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, array first | 512 × 3 × 9 | 15,628.6 | 6,271.4 | 2.49× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,810.5 | 1,528.9 | 2.49× faster |
| stack: rank 1, float64, contiguous, axis=1 | 4,097 elements | 6,516.7 | 2,612.5 | 2.49× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 32,151.0 | 12,888.3 | 2.49× faster |
| greater | 1,024 elements | 678.6 | 271.8 | 2.50× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 4,097 × 3 × 3 | 35,533.3 | 14,233.3 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,855.1 | 1,543.7 | 2.50× faster |
| squeeze | 1 × 16 × 64 | 354.0 | 141.7 | 2.50× faster |
| Column-major output: divide | 15 × 9, float64, transposed | 806.5 | 322.8 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,829.3 | 1,532.4 | 2.50× faster |
| 2D reflected addition | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected subtraction | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected multiplication | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected OR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D reflected AND | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 399.9 | 2.50× faster |
| stack: rank 1, int64, contiguous, axis=1 | 4,097 elements | 6,470.8 | 2,587.5 | 2.50× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,042.8 | 416.8 | 2.50× faster |
| Column-major output: floor | 15 × 9, float64, transposed | 669.5 | 267.5 | 2.50× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 | 13,737.5 | 5,487.5 | 2.50× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 9,545.8 | 3,813.1 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,427.0 | 569.5 | 2.51× faster |
| Output reuse: invert | 15 × 9, int64, column-major input and output | 605.8 | 241.8 | 2.51× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 48,935.0 | 19,529.0 | 2.51× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,862.2 | 743.0 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,800.0 | 7,500.0 | 2.51× faster |
| Output reuse: greater equal | 15 × 9, float64, column-major input and output | 590.0 | 235.2 | 2.51× faster |
| argmin: axis=0, width 3, float64, columns, periodic | 512 × 3 | 1,486.2 | 592.3 | 2.51× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 36,733.3 | 14,633.3 | 2.51× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 475.7 | 189.5 | 2.51× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,058.0 | 4,404.0 | 2.51× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 731.5 | 291.2 | 2.51× faster |
| Output reuse: stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 10,390.9 | 4,136.4 | 2.51× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,390.6 | 553.1 | 2.51× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,394.9 | 554.7 | 2.51× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 596.7 | 237.3 | 2.52× faster |
| Output reuse: stack: rank 3, int64, reversed, axis=0 | 576 × 3 × 5 | 10,200.0 | 4,054.5 | 2.52× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, array first | 512 × 3 | 3,590.8 | 1,424.6 | 2.52× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 649.7 | 257.7 | 2.52× faster |
| Output reuse: not equal | 512 × 3, float64 | 821.2 | 325.7 | 2.52× faster |
| stack: rank 2, int64, column, axis=0 | 576 × 3 | 3,921.1 | 1,554.4 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,996.1 | 1,584.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,000.0 | 10,700.0 | 2.52× faster |
| stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 44,833.3 | 17,766.7 | 2.52× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 48,679.0 | 19,287.5 | 2.52× faster |
| stack: rank 1, float64, column, axis=1 | 4,097 elements | 6,604.2 | 2,616.7 | 2.52× faster |
| ceil | 3 elements | 397.0 | 157.1 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,439.8 | 1,360.9 | 2.53× faster |
| equal | 1,024 elements | 699.3 | 276.6 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,700.0 | 2.53× faster |
| isfinite | 3 elements | 428.8 | 169.5 | 2.53× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 666.0 | 263.3 | 2.53× faster |
| unravel index | 3 elements | 957.5 | 378.5 | 2.53× faster |
| Arguments: bincount minlength | 8 elements | 545.3 | 215.5 | 2.53× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 576 × 2 | 5,533.0 | 2,185.0 | 2.53× faster |
| Arguments: bincount weights | 512 elements | 1,165.0 | 460.0 | 2.53× faster |
| interp.unordered | 1,024 elements | 40,018.5 | 15,793.5 | 2.53× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, array first | 512 × 3 × 9 | 15,171.4 | 5,985.7 | 2.53× faster |
| 2D divide with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,084.0 | 4,372.5 | 2.53× faster |
| where: repeated mask, rank 3, width 9, float, float scalar, columns, scalar first | 512 × 3 × 9 | 15,542.9 | 6,128.6 | 2.54× faster |
| Array protocol: unpickle | 3 int64 elements | 3,889.1 | 1,532.6 | 2.54× faster |
| 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,428.8 | 2,532.3 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,886.7 | 1,530.9 | 2.54× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,337.5 | 1,708.3 | 2.54× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,380.0 | 937.3 | 2.54× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 576 × 3 | 12,234.5 | 4,811.0 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,297.3 | 1,689.5 | 2.54× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,156.3 | 1,633.5 | 2.54× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,054.2 | 3,164.3 | 2.55× faster |
| 2D vector component-wise division | pre-existing rows | 478.7 | 188.0 | 2.55× faster |
| stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 46,166.7 | 18,133.4 | 2.55× faster |
| fromiter | 3 elements | 686.0 | 269.3 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,605.9 | 1,807.0 | 2.55× faster |
| Arguments: isclose rtol | 512 × 3, float64 | 21,175.0 | 8,305.0 | 2.55× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 781.5 | 306.5 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,000.0 | 2.55× faster |
| Output reuse: floor | 99 × 331, float64, column-major input and output | 9,615.4 | 3,770.0 | 2.55× faster |
| Arguments: array dtype | 8 × 3, int64 | 2,490.5 | 976.3 | 2.55× faster |
| logical not | 1,024 elements | 1,144.5 | 448.3 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 672.3 | 263.3 | 2.55× faster |
| logical and | 3 elements | 413.8 | 162.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.1 | 1,721.1 | 2.55× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 30,150.0 | 11,800.0 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,342.2 | 524.6 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 30,200.0 | 11,800.1 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,012.1 | 1,567.6 | 2.56× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, array first | 512 × 3 × 3 | 6,252.4 | 2,442.9 | 2.56× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,416.7 | 1,725.0 | 2.56× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 14,363.0 | 5,605.5 | 2.56× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,602.3 | 1,795.7 | 2.56× faster |
| isinf | 3 elements | 434.5 | 169.5 | 2.56× faster |
| hstack: rank 3, bool, stepped, axis=1 | 576 × 2 × 3 | 7,085.5 | 2,763.5 | 2.56× faster |
| squared length | 1,024 elements | 885.0 | 345.2 | 2.56× faster |
| invert | 3 elements | 394.2 | 153.7 | 2.56× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 476,072.8 | 185,627.8 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,676.2 | 1,822.7 | 2.57× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,126.3 | 3,165.3 | 2.57× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 700.5 | 272.8 | 2.57× faster |
| transpose | 1 × 3 | 385.3 | 150.0 | 2.57× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,400.0 | 1,712.5 | 2.57× faster |
| hstack: rank 3, bool, contiguous, axis=1 | 576 × 2 × 3 | 7,132.0 | 2,775.5 | 2.57× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,007.0 | 2,726.8 | 2.57× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, array first | 512 × 3 × 9 | 15,214.3 | 5,914.3 | 2.57× faster |
| Output reuse: equal | 512 × 3, float64 | 865.8 | 336.5 | 2.57× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 3,966.0 | 1,541.4 | 2.57× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,000.0 | 10,100.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 1,999.9 | 2.58× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,114.7 | 3,149.1 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.1 | 2,600.0 | 2.58× faster |
| 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,235.3 | 2,419.3 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,429.7 | 554.7 | 2.58× faster |
| empty like | 1,024 elements | 341.2 | 132.2 | 2.58× faster |
| Output reuse: subtract | 512 × 3, float64 | 991.5 | 384.3 | 2.58× faster |
| radians | 3 elements | 386.2 | 149.3 | 2.59× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,258.3 | 1,645.8 | 2.59× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 621.0 | 240.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 929.0 | 359.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| Output reuse: 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 770,775.7 | 297,406.3 | 2.59× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 48,479.5 | 18,699.0 | 2.59× faster |
| where: repeated mask, rank 3, width 9, float, int scalar, columns, scalar first | 512 × 3 × 9 | 15,185.7 | 5,857.2 | 2.59× faster |
| hstack: rank 2, bool, stepped, axis=1 | 576 × 2 | 6,911.5 | 2,665.5 | 2.59× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,571.5 | 605.5 | 2.60× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,604.9 | 3,314.5 | 2.60× faster |
| operator.matmul | 1,024 elements | 1,090.7 | 420.0 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,542.2 | 1,747.3 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 169,012.5 | 64,998.5 | 2.60× faster |
| logical or | 1,024 elements | 1,548.1 | 595.3 | 2.60× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,400.4 | 3,228.5 | 2.60× faster |
| deg2rad | 3 elements | 386.8 | 148.6 | 2.60× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,138.7 | 3,125.0 | 2.60× faster |
| hstack: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 490,280.0 | 188,240.0 | 2.60× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,299.2 | 498.4 | 2.61× faster |
| stack: rank 2, float64, column, axis=0 | 576 × 3 | 4,019.3 | 1,540.4 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,271.1 | 1,253.5 | 2.61× faster |
| where: repeated mask, rank 3, width 9, int, int scalar, columns, scalar first | 512 × 3 × 9 | 15,471.4 | 5,928.6 | 2.61× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 169,529.7 | 64,962.3 | 2.61× faster |
| stack: rank 3, float64, reversed, axis=0 | 576 × 3 × 5 | 11,418.2 | 4,372.7 | 2.61× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,265.9 | 8,908.8 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,900.1 | 10,300.1 | 2.61× faster |
| Output reuse: radians | 8 × 3, float64 | 400.0 | 153.0 | 2.61× faster |
| isnan | 3 elements | 444.2 | 169.8 | 2.62× faster |
| 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 6,823.2 | 2,606.7 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.8 | 496.9 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,850.0 | 11,400.1 | 2.62× faster |
| hstack: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,189,460.0 | 453,980.0 | 2.62× faster |
| reshape | 1,024 elements | 703.5 | 268.5 | 2.62× faster |
| concatenate: rank 4, float64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,675,800.0 | 1,402,680.0 | 2.62× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,909,920.0 | 1,110,240.0 | 2.62× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 652,003.0 | 248,660.7 | 2.62× faster |
| norm: rank 3, float64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,935,700.0 | 1,119,080.0 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,537.1 | 585.9 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,111.3 | 423.4 | 2.62× faster |
| Column-major output: square | 16 × 8, float64, transposed | 659.5 | 251.2 | 2.62× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 509.5 | 194.0 | 2.63× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, columns, scalar first | 512 × 3 × 3 | 6,004.8 | 2,285.7 | 2.63× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,740.6 | 1,423.4 | 2.63× faster |
| stack: rank 1, float64, column, axis=0 | 4,097 elements | 4,829.2 | 1,837.5 | 2.63× faster |
| shape | 3 elements | 217.5 | 82.8 | 2.63× faster |
| hstack: rank 2, bool, contiguous, axis=1 | 576 × 2 | 7,001.0 | 2,663.5 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 936.0 | 356.0 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,113.7 | 423.4 | 2.63× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,348.2 | 3,931.7 | 2.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 911.0 | 346.0 | 2.63× faster |
| reshape | 3 elements | 712.3 | 270.5 | 2.63× faster |
| degrees | 3 elements | 393.8 | 149.5 | 2.63× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, array first | 512 × 3 × 9 | 16,028.6 | 6,085.7 | 2.63× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,953.9 | 1,500.8 | 2.63× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 463.6 | 175.9 | 2.64× faster |
| result type | 1,024 elements | 217.1 | 82.3 | 2.64× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 481.5 | 182.5 | 2.64× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 8,676.9 | 3,287.8 | 2.64× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 26,991.0 | 10,226.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,699.2 | 1,778.5 | 2.64× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 563,377.0 | 213,175.0 | 2.64× faster |
| Column-major output: floor | 99 × 331, float64, transposed | 10,217.7 | 3,864.9 | 2.64× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 563,703.5 | 213,133.5 | 2.64× faster |
| 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64 | 7,084.3 | 2,677.8 | 2.65× faster |
| Arguments: argsort axis | 8 × 3, float64 | 1,472.7 | 556.0 | 2.65× faster |
| result type | 3 elements | 217.2 | 82.0 | 2.65× faster |
| where(condition): 1d | 512 elements | 2,040.0 | 770.0 | 2.65× faster |
| Output reuse: logical not | 8 × 3, float64 | 379.0 | 143.0 | 2.65× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,406.3 | 2,417.0 | 2.65× faster |
| add | 1,024 elements | 770.4 | 290.6 | 2.65× faster |
| shape | 1,024 elements | 217.5 | 82.0 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,950.1 | 8,650.0 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,766.8 | 1,796.1 | 2.65× faster |
| integer less | 1,024 elements, int64 | 832.8 | 313.8 | 2.65× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,726.5 | 3,286.6 | 2.66× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,681.9 | 3,268.8 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,612.3 | 607.0 | 2.66× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,713.2 | 3,279.7 | 2.66× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,316.0 | 495.3 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,500.0 | 11,100.0 | 2.66× faster |
| integer less equal | 1,024 elements, int64 | 843.1 | 317.2 | 2.66× faster |
| Arguments: eye dtype | 8 × 3, int64 | 1,193.5 | 449.0 | 2.66× faster |
| Output reuse: logical and: int64 / float scalar | 576 elements | 2,226.0 | 837.0 | 2.66× faster |
| logical and: int64 / float scalar | 576 elements | 2,207.0 | 829.2 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,279.7 | 1,607.4 | 2.66× faster |
| hypot | 3 elements | 421.3 | 158.2 | 2.66× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,557.0 | 584.8 | 2.66× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 3,815.7 | 1,432.7 | 2.66× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 615.5 | 231.0 | 2.66× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, array first | 512 × 3 × 3 | 6,133.3 | 2,300.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 600.0 | 2.67× faster |
| in-place multiply | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,864,040.0 | 698,860.0 | 2.67× faster |
| integer greater | 1,024 elements, int64 | 834.6 | 312.7 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,922.3 | 1,469.5 | 2.67× faster |
| concatenate: rank 4, int64, reversed, axis=3 | 35,937 × 2 × 3 × 3 | 3,702,060.0 | 1,385,960.0 | 2.67× faster |
| Output reuse: less equal | 512 × 3, float64 | 896.3 | 335.5 | 2.67× faster |
| 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,418.3 | 3,151.2 | 2.67× faster |
| rad2deg | 3 elements | 402.3 | 150.5 | 2.67× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 8,727.3 | 3,264.2 | 2.67× faster |
| 2D floor divide with broadcast row | 512 × 3, int64/int64 | 14,415.8 | 5,388.5 | 2.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 22,162.5 | 8,278.1 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,168.8 | 1,557.0 | 2.68× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,289.5 | 1,601.8 | 2.68× faster |
| concatenate: rank 3, int64, stepped, axis=1 | 35,937 × 2 × 3 | 1,215,900.0 | 453,980.0 | 2.68× faster |
| transpose | 16 × 64 | 409.5 | 152.7 | 2.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 22,140.6 | 8,258.2 | 2.68× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,340.4 | 1,617.5 | 2.68× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| Arguments: roll axes shift | 512 × 3, float64 | 13,395.0 | 4,990.0 | 2.68× faster |
| integer greater equal | 1,024 elements, int64 | 841.6 | 313.5 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,180.9 | 1,556.3 | 2.69× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,748.1 | 3,255.9 | 2.69× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,090.2 | 1,522.3 | 2.69× faster |
| logical and: int64 / float scalar first | 576 elements | 2,291.5 | 852.3 | 2.69× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,406.6 | 523.0 | 2.69× faster |
| Output reuse: logical and: int64 / float scalar first | 576 elements | 2,263.8 | 841.8 | 2.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,357.4 | 504.7 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,493.8 | 1,298.0 | 2.69× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 3,034.8 | 1,127.5 | 2.69× faster |
| Output reuse: less | 512 × 3, float64 | 893.3 | 331.8 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,122.7 | 1,530.5 | 2.69× faster |
| inner | 1,024 elements | 1,148.0 | 426.0 | 2.69× faster |
| Arguments: tobytes order | 8 × 3, float64 | 411.0 | 152.5 | 2.70× faster |
| Arguments: trace axes offset | 8 × 3 × 4, offset=1 | 2,383.8 | 884.3 | 2.70× faster |
| hstack: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,212,140.0 | 449,260.0 | 2.70× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,494.5 | 553.9 | 2.70× faster |
| around.decimals | 3 elements | 2,947.3 | 1,092.2 | 2.70× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,354.0 | 2,724.8 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,284.4 | 1,585.9 | 2.70× faster |
| bitwise invert | 3 elements | 385.8 | 142.8 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,310.5 | 1,595.3 | 2.70× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,388.3 | 513.3 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,300.0 | 7,500.1 | 2.71× faster |
| stack: rank 1, bool, column, axis=0 | 576 elements | 2,659.0 | 982.0 | 2.71× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,578.7 | 3,900.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,400.0 | 10,100.0 | 2.71× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,075.0 | 396.1 | 2.71× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,109.4 | 1,882.4 | 2.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,268.4 | 1,203.5 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,899.6 | 1,435.9 | 2.72× faster |
| stack: rank 1, int64, column, axis=0 | 4,097 elements | 4,850.0 | 1,783.3 | 2.72× faster |
| 2D mod with broadcast output | 8 × 3, float64/float64, contiguous | 1,420.3 | 521.9 | 2.72× faster |
| stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,670.0 | 981.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,799.9 | 2.72× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 576 × 2 × 3 | 3,598.0 | 1,321.5 | 2.72× faster |
| atleast 1d | 3 elements | 275.0 | 101.0 | 2.72× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 352,698.7 | 129,488.5 | 2.72× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 367,635.8 | 134,972.0 | 2.72× faster |
| where: repeated mask, rank 2, width 3, int, bool scalar, columns, scalar first | 512 × 3 | 3,604.6 | 1,323.1 | 2.72× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,018.4 | 740.6 | 2.73× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 27,050.5 | 9,926.0 | 2.73× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,666.0 | 611.3 | 2.73× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 352,919.0 | 129,451.5 | 2.73× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, array first | 512 × 3 × 3 | 6,361.9 | 2,333.3 | 2.73× faster |
| round.decimals | 3 elements | 2,980.2 | 1,093.0 | 2.73× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 31,560.7 | 11,573.8 | 2.73× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,405.8 | 2,715.4 | 2.73× faster |
| integer operator.negative | 1,024 elements, int64 | 739.4 | 271.0 | 2.73× faster |
| bitwise not | 3 elements | 386.7 | 141.6 | 2.73× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,592.2 | 1,314.0 | 2.73× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,607.3 | 2,782.5 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,199.9 | 1,900.0 | 2.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,628.7 | 595.0 | 2.74× faster |
| 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,281.7 | 2,294.8 | 2.74× faster |
| where: repeated mask, rank 3, width 9, int, bool scalar, columns, scalar first | 512 × 3 × 9 | 15,642.9 | 5,714.3 | 2.74× faster |
| Array method: copy | 1,024 elements | 530.6 | 193.8 | 2.74× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 964,487.5 | 352,191.0 | 2.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,092.6 | 1,127.0 | 2.74× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 512 × 3 × 3 | 5,671.4 | 2,066.7 | 2.74× faster |
| operator.floordiv | 3 elements | 512.1 | 186.6 | 2.75× faster |
| atleast 1d | 1,024 elements | 275.3 | 100.2 | 2.75× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,332.8 | 485.2 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,650.4 | 1,328.5 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,517.6 | 1,643.4 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,548.8 | 563.3 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,989.1 | 1,450.4 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 716.4 | 260.2 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,349.2 | 489.8 | 2.75× faster |
| Column-major output: equal | 99 × 331, float64, transposed | 9,187.0 | 3,334.7 | 2.75× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 512 × 3 × 3 | 5,628.6 | 2,042.9 | 2.76× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,316.4 | 477.7 | 2.76× faster |
| stack: rank 1, float64, contiguous, axis=0 | 4,097 elements | 4,845.8 | 1,758.3 | 2.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 21,782.0 | 7,903.5 | 2.76× faster |
| integer negative | 3 elements, int64 | 426.8 | 154.8 | 2.76× faster |
| argmax: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,324.7 | 480.4 | 2.76× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 368,056.0 | 133,433.8 | 2.76× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,553.2 | 925.3 | 2.76× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 576 × 3 | 15,665.0 | 5,675.5 | 2.76× faster |
| Output reuse: stack: rank 1, bool, column, axis=0 | 576 elements | 2,615.0 | 947.0 | 2.76× faster |
| hstack: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 455,640.0 | 164,960.0 | 2.76× faster |
| where: repeated mask, rank 3, width 3, int, int scalar, columns, scalar first | 512 × 3 × 3 | 6,209.5 | 2,247.6 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,900.0 | 7,200.1 | 2.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,699.9 | 1,700.0 | 2.76× faster |
| array | 3 elements | 375.2 | 135.7 | 2.76× faster |
| Output reuse: 2D maximum with irregular reversed broadcast row | 9 by 512 × 9, float64/float64, strided output | 7,508.8 | 2,715.5 | 2.77× faster |
| Column-major output: greater | 99 × 331, float64, transposed | 9,206.3 | 3,327.3 | 2.77× faster |
| hstack: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 496,900.0 | 179,580.0 | 2.77× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 44,348.8 | 16,022.5 | 2.77× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,353.9 | 489.1 | 2.77× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 423,725.2 | 153,046.3 | 2.77× faster |
| count nonzero | 3 elements | 296.2 | 107.0 | 2.77× faster |
| atleast 2d | 3 elements | 499.8 | 180.5 | 2.77× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,781.0 | 1,365.0 | 2.77× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, columns, scalar first | 512 × 3 × 3 | 6,319.0 | 2,281.0 | 2.77× faster |
| Output reuse: floor | 8 × 3, float64 | 382.8 | 138.0 | 2.77× faster |
| atleast 2d | 1,024 elements | 499.3 | 180.0 | 2.77× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 421,019.3 | 151,661.7 | 2.78× faster |
| Column-major output: not equal | 99 × 331, float64, transposed | 9,252.0 | 3,331.8 | 2.78× faster |
| 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,437.2 | 2,678.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,449.6 | 521.9 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 498.8 | 179.5 | 2.78× faster |
| Output reuse: 2D less with broadcast row | 512 × 4, float64/float64 | 3,587.7 | 1,290.5 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 881.7 | 317.0 | 2.78× faster |
| Output reuse: sqrt | 8 × 3, float64 | 395.5 | 142.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 945.2 | 339.2 | 2.79× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=0 | 576 elements | 2,632.0 | 944.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| Column-major output: less equal | 99 × 331, float64, transposed | 9,236.3 | 3,309.2 | 2.79× faster |
| Array method: flatten | 1,024 elements | 528.8 | 189.4 | 2.79× faster |
| hstack: rank 4, bool, stepped, axis=1 | 576 × 2 × 3 × 3 | 7,461.5 | 2,670.5 | 2.79× faster |
| stack: rank 1, int64, contiguous, axis=0 | 4,097 elements | 4,925.0 | 1,762.5 | 2.79× faster |
| 2D less with broadcast row | 35,937 × 4, float64/float64 | 163,671.0 | 58,568.0 | 2.79× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 397,369.3 | 142,084.8 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,697.7 | 1,679.7 | 2.80× faster |
| Output reuse: sign | 512 × 3, float64 | 1,537.5 | 549.3 | 2.80× faster |
| arange: float stop | 576 elements | 758.5 | 270.7 | 2.80× faster |
| Column-major output: greater equal | 99 × 331, float64, transposed | 9,152.8 | 3,265.7 | 2.80× faster |
| arange | 3 elements | 435.2 | 155.3 | 2.80× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 3,321.2 | 1,184.7 | 2.80× faster |
| concatenate: rank 3, float64, stepped, axis=1 | 35,937 × 2 × 3 | 1,232,360.0 | 439,460.0 | 2.80× faster |
| Output reuse: sign | 8 × 3, float64 | 380.0 | 135.5 | 2.80× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,890.0 | 1,030.0 | 2.81× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,982.5 | 3,201.3 | 2.81× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,401.2 | 499.2 | 2.81× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 623.4 | 2.81× faster |
| diagonal | 32 × 32 | 669.5 | 238.5 | 2.81× faster |
| rint | 3 elements | 474.5 | 169.0 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,264.5 | 1,518.4 | 2.81× faster |
| hstack: rank 2, bool, reversed, axis=1 | 576 × 2 | 6,104.0 | 2,172.5 | 2.81× faster |
| stack: rank 2, int64, column, axis=1 | 576 × 3 | 4,717.5 | 1,678.9 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,382.4 | 1,559.0 | 2.81× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 576 × 2 × 3 × 3 | 7,427.0 | 2,641.5 | 2.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 876.7 | 311.8 | 2.81× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 755,174.5 | 268,498.7 | 2.81× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,435.2 | 510.2 | 2.81× faster |
| Column-major output: bitwise xor | 15 × 9, int64, transposed | 737.0 | 261.8 | 2.82× faster |
| concatenate | 3 elements | 730.0 | 259.2 | 2.82× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,481.6 | 525.8 | 2.82× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,193.7 | 423.4 | 2.82× faster |
| Column-major output: less | 99 × 331, float64, transposed | 9,228.5 | 3,271.8 | 2.82× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 736.3 | 260.9 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,600.0 | 7,300.1 | 2.82× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,394.9 | 494.1 | 2.82× faster |
| Arguments: eye diagonal | 8 × 3, float64 | 1,163.5 | 412.0 | 2.82× faster |
| stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 48,400.0 | 17,133.3 | 2.82× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,706.7 | 603.5 | 2.83× faster |
| Column-major output: add | 15 × 9, int64, transposed | 702.3 | 248.3 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,600.0 | 4,100.0 | 2.83× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 757,757.5 | 267,466.7 | 2.83× faster |
| Output reuse: 2D minimum with irregular reversed broadcast row | 512 × 9 by 9, float64/float64, strided output | 7,662.2 | 2,704.5 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| stack: rank 2, float64, column, axis=2 | 576 × 3 | 4,871.9 | 1,719.3 | 2.83× faster |
| 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,729.5 | 3,432.8 | 2.83× faster |
| stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 5,149.1 | 1,815.8 | 2.84× faster |
| maximum | 3 elements | 457.8 | 161.4 | 2.84× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 4, float64/float64 | 163,676.3 | 57,689.5 | 2.84× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,089.5 | 384.0 | 2.84× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 173,459.0 | 61,112.5 | 2.84× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,228.9 | 432.8 | 2.84× faster |
| diagonal | 1 × 3 | 681.5 | 240.0 | 2.84× faster |
| Arguments: trace dtype | 512 × 3 × 3, int64 result | 10,570.0 | 3,720.0 | 2.84× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 36,925.0 | 12,975.0 | 2.85× faster |
| minimum | 3 elements | 458.7 | 161.1 | 2.85× faster |
| squared length | 16,384 values, packed bool | 908.5 | 319.0 | 2.85× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,128.1 | 396.1 | 2.85× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,565.6 | 549.2 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,336.3 | 468.8 | 2.85× faster |
| squared distance | 1,024 elements | 1,985.6 | 696.1 | 2.85× faster |
| stack: rank 2, int64, inner step, axis=1 | 4,097 × 3 | 37,350.0 | 13,075.0 | 2.86× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,129.3 | 395.3 | 2.86× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, array first | 512 × 3 × 3 | 6,723.8 | 2,352.4 | 2.86× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 1,001.3 | 350.2 | 2.86× faster |
| argmin: axis=0, width 2, float64, columns, periodic | 512 × 2 | 1,361.9 | 476.3 | 2.86× faster |
| stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,977.2 | 1,740.3 | 2.86× faster |
| 2D remainder with broadcast output | 8 × 3, float64/float64, contiguous | 1,414.8 | 494.5 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,352.7 | 472.7 | 2.86× faster |
| stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 5,314.0 | 1,856.1 | 2.86× faster |
| Arguments: bincount minlength | 512 elements | 1,160.0 | 405.0 | 2.86× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 179,987.8 | 62,838.8 | 2.86× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,649.3 | 575.8 | 2.86× faster |
| Column-major output: add | 16 × 8, int64, transposed | 702.0 | 245.0 | 2.87× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 181,043.0 | 63,145.5 | 2.87× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,453.9 | 507.0 | 2.87× faster |
| copysign | 3 elements | 520.5 | 181.5 | 2.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,108.7 | 386.5 | 2.87× faster |
| logical xor | 1,024 elements | 2,106.1 | 733.4 | 2.87× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,722.3 | 598.8 | 2.88× faster |
| isclose | 128 × 128, strided int64, broadcast column | 69,649.3 | 24,216.7 | 2.88× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=2 | 576 × 3 | 4,705.3 | 1,635.1 | 2.88× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,296.3 | 2,535.3 | 2.88× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,210.5 | 420.3 | 2.88× faster |
| Output reuse: rint | 8 × 3, float64 | 373.7 | 129.8 | 2.88× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=2 | 576 × 3 | 4,666.7 | 1,619.3 | 2.88× faster |
| concatenate: rank 2, int64, reversed, axis=1 | 35,937 × 2 | 446,060.0 | 154,740.0 | 2.88× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 21,050.0 | 7,299.9 | 2.88× faster |
| concatenate: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 435,680.0 | 151,020.0 | 2.88× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 576 × 3 | 13,665.0 | 4,735.0 | 2.89× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,350.8 | 468.0 | 2.89× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,503.1 | 520.7 | 2.89× faster |
| Arguments: tile reps | 512 × 3, float64 | 12,685.0 | 4,390.0 | 2.89× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 727.0 | 251.5 | 2.89× faster |
| concatenate | 1,024 elements | 1,233.3 | 426.5 | 2.89× faster |
| concatenate: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,063,580.0 | 367,760.0 | 2.89× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,373.8 | 475.0 | 2.89× faster |
| isnan | 1,024 elements | 715.3 | 247.2 | 2.89× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,362.1 | 470.7 | 2.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,407.0 | 1,177.0 | 2.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,187.1 | 1,791.8 | 2.89× faster |
| integer operator.remainder | 3 elements, int64 | 503.7 | 173.9 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,838.7 | 1,668.7 | 2.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,104.3 | 1,760.2 | 2.90× faster |
| norm: rank 2, float64, stepped, axis=(1,), ord=None | 35,937 × 3 | 1,064,460.0 | 367,060.0 | 2.90× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 37,675.0 | 12,987.5 | 2.90× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,149.8 | 396.3 | 2.90× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 3,476.5 | 1,198.0 | 2.90× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,843.7 | 1,324.5 | 2.90× faster |
| Arguments: searchsorted right | 512 elements | 1,190.0 | 410.0 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,184.4 | 1,785.9 | 2.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,448.0 | 498.8 | 2.90× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=2 | 576 × 3 | 4,736.8 | 1,631.6 | 2.90× faster |
| Arguments: eye dtype | 512 × 3, int64 | 1,510.0 | 520.0 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,766.0 | 1,640.6 | 2.91× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,137.1 | 391.4 | 2.91× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 4,731.6 | 1,628.1 | 2.91× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 680.7 | 234.0 | 2.91× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,295.0 | 1,820.0 | 2.91× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 576 × 3 × 5 | 22,218.2 | 7,636.4 | 2.91× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 907.5 | 311.7 | 2.91× faster |
| stack: rank 2, float64, column, axis=1 | 576 × 3 | 4,971.9 | 1,707.0 | 2.91× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 171,974.8 | 58,968.8 | 2.92× faster |
| Column-major output: bitwise and | 15 × 9, int64, transposed | 724.0 | 248.3 | 2.92× faster |
| 2D divide with column and row broadcast | 9 by 512 × 1, float64/float64 | 14,324.5 | 4,908.8 | 2.92× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 755.3 | 258.5 | 2.92× faster |
| Output reuse: ceil | 8 × 3, float64 | 382.8 | 131.0 | 2.92× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,910.2 | 1,680.1 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,448.4 | 495.3 | 2.92× faster |
| stack: rank 2, int64, reversed, axis=2 | 576 × 3 | 5,159.6 | 1,763.2 | 2.93× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,399.2 | 478.1 | 2.93× faster |
| concatenate: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,829,020.0 | 966,220.0 | 2.93× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 11,349.1 | 3,872.8 | 2.93× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 21,100.0 | 7,200.1 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,068.8 | 1,728.5 | 2.93× faster |
| Column-major output: bitwise or | 15 × 9, int64, transposed | 765.0 | 260.7 | 2.93× faster |
| hstack: rank 4, float64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,835,960.0 | 966,440.0 | 2.93× faster |
| stack: rank 2, int64, column, axis=2 | 576 × 3 | 5,156.1 | 1,756.1 | 2.94× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,923.0 | 1,335.3 | 2.94× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 766.8 | 260.9 | 2.94× faster |
| 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 12,204.0 | 4,152.7 | 2.94× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 338,269.8 | 115,028.8 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,455.1 | 1,174.2 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,080.5 | 1,726.6 | 2.94× faster |
| bincount | 3 elements | 471.0 | 160.0 | 2.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,423.3 | 483.3 | 2.94× faster |
| integer not equal | 1,024 elements, int64 | 770.8 | 261.7 | 2.94× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 19,561.3 | 6,639.8 | 2.95× faster |
| Output reuse: negative | 8 × 3, float64 | 406.0 | 137.7 | 2.95× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,360.9 | 461.7 | 2.95× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 22,894.0 | 7,766.8 | 2.95× faster |
| sign | 3 elements | 398.1 | 135.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 29,800.0 | 10,100.0 | 2.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,546.9 | 524.2 | 2.95× faster |
| integer abs | 3 elements, int64 | 420.1 | 142.3 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,079.7 | 1,720.7 | 2.95× faster |
| square | 1,024 elements | 750.7 | 254.3 | 2.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 896.5 | 303.5 | 2.95× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 9,735.2 | 3,295.8 | 2.95× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 576 × 3 × 5 | 22,290.9 | 7,545.4 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 3,169.1 | 1,072.7 | 2.95× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,355.1 | 458.6 | 2.95× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 341,735.5 | 115,648.5 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,900.0 | 9,100.0 | 2.96× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,033.6 | 349.6 | 2.96× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,430.1 | 483.6 | 2.96× faster |
| Output reuse: abs | 8 × 3, float64 | 403.8 | 136.5 | 2.96× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,745.3 | 589.8 | 2.96× faster |
| 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,419.2 | 2,168.5 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,433.2 | 483.6 | 2.96× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,138.2 | 383.8 | 2.97× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,493.8 | 1,177.7 | 2.97× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,183.2 | 1,072.7 | 2.97× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 28,525.7 | 9,612.3 | 2.97× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 576 × 3 × 5 | 20,818.2 | 7,009.1 | 2.97× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,754.7 | 590.6 | 2.97× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,750.0 | 2.97× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,300.0 | 8,850.0 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,600.0 | 3,900.0 | 2.97× faster |
| trunc | 3 elements | 439.0 | 147.5 | 2.98× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,438.7 | 14,258.7 | 2.98× faster |
| concatenate: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,087,040.0 | 365,100.0 | 2.98× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,759.0 | 1,262.5 | 2.98× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.4 | 416.8 | 2.98× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 652,590.5 | 219,011.0 | 2.98× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,245.7 | 417.6 | 2.98× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 432,313.8 | 144,846.3 | 2.98× faster |
| stack: rank 2, float64, inner step, axis=1 | 4,097 × 3 | 36,912.5 | 12,362.5 | 2.99× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,381.6 | 462.5 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,414.5 | 473.4 | 2.99× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,041.8 | 348.5 | 2.99× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 651,230.3 | 217,817.5 | 2.99× faster |
| fabs | 3 elements | 421.8 | 141.0 | 2.99× faster |
| hstack: rank 3, float64, reversed, axis=1 | 35,937 × 2 × 3 | 1,039,860.0 | 347,320.0 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 3,511.3 | 1,172.7 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 30,250.0 | 10,100.1 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,505.9 | 1,837.9 | 3.00× faster |
| Arguments: bincount weights | 8 elements | 619.5 | 206.8 | 3.00× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,165.0 | 1,390.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,493.4 | 1,833.2 | 3.00× faster |
| sqrt | 3 elements | 386.8 | 129.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D reflected remainder | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected power | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| in-place true divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 400.0 | 3.00× faster |
| fmin | 3 elements | 544.8 | 181.5 | 3.00× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 29,366.0 | 9,782.0 | 3.00× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,675.0 | 1,888.7 | 3.00× faster |
| random.rand | 1,024 elements | 7,484.0 | 2,484.5 | 3.01× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 576 × 3 × 5 | 21,363.6 | 7,090.9 | 3.01× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,137.5 | 377.3 | 3.01× faster |
| where: repeated mask, rank 3, width 3, int, bool scalar, columns, scalar first | 512 × 3 × 3 | 6,561.9 | 2,176.2 | 3.02× faster |
| concatenate: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,834,160.0 | 939,740.0 | 3.02× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 4,102,780.0 | 1,360,220.0 | 3.02× faster |
| flip | 3 elements | 439.0 | 145.5 | 3.02× faster |
| flip | 1,024 elements | 438.5 | 145.2 | 3.02× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,046.1 | 346.5 | 3.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 959.7 | 317.8 | 3.02× faster |
| hstack: rank 4, int64, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 2,904,780.0 | 960,900.0 | 3.02× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,091.8 | 360.9 | 3.02× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 3,483.2 | 1,150.8 | 3.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 944.0 | 311.8 | 3.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,529.7 | 1,495.7 | 3.03× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,138.3 | 375.8 | 3.03× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 5,933.3 | 1,958.3 | 3.03× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,741.3 | 2,884.8 | 3.03× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,670.3 | 1,539.5 | 3.03× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, array first | 4,097 × 3 × 3 | 35,400.0 | 11,666.6 | 3.03× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.5 | 374.2 | 3.03× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 36,537.5 | 12,037.5 | 3.04× faster |
| Arguments: round negative decimals | 512 × 3, float64 | 4,190.0 | 1,380.0 | 3.04× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,756.6 | 1,565.6 | 3.04× faster |
| Output reuse: 2D maximum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,280.0 | 2,066.5 | 3.04× faster |
| nonzero | 3 elements | 608.7 | 200.3 | 3.04× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,501.6 | 493.8 | 3.04× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 24,950.0 | 8,200.0 | 3.04× faster |
| Output reuse: sum | 512 × 3, float64 | 7,462.3 | 2,452.3 | 3.04× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,766.0 | 5,179.8 | 3.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,666.8 | 1,860.9 | 3.05× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 4,097 × 3 × 5 | 150,733.4 | 49,466.7 | 3.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 885.3 | 290.5 | 3.05× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 519.5 | 170.3 | 3.05× faster |
| divide | 3 elements | 409.1 | 134.1 | 3.05× faster |
| Output reuse: stack: rank 3, int64, column, axis=1 | 4,097 × 3 × 5 | 149,866.6 | 49,066.7 | 3.05× faster |
| hstack: rank 2, float64, reversed, axis=1 | 576 × 2 | 6,504.0 | 2,125.5 | 3.06× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 4,097 × 3 × 5 | 154,866.6 | 50,566.7 | 3.06× faster |
| 2D divide with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 895,853.7 | 292,500.3 | 3.06× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,364.1 | 445.3 | 3.06× faster |
| 2D remainder with broadcast output | 512 × 3, float64/float64, contiguous | 21,580.1 | 7,044.1 | 3.06× faster |
| 2D divide with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,418.8 | 4,705.5 | 3.06× faster |
| integer operator.less | 1,024 elements, int64 | 868.5 | 283.4 | 3.06× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 24,515.0 | 8,000.0 | 3.06× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,760.9 | 574.6 | 3.06× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 35,250.0 | 11,500.0 | 3.07× faster |
| stack: rank 2, int64, reversed, axis=1 | 4,097 × 3 | 36,862.5 | 12,025.0 | 3.07× faster |
| Output reuse: positive | 8 × 3, float64 | 396.3 | 129.3 | 3.07× faster |
| hstack: rank 3, float64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,045,180.0 | 340,920.0 | 3.07× faster |
| hstack: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,095,640.0 | 357,360.0 | 3.07× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,124.0 | 366.5 | 3.07× faster |
| Column-major output: invert | 15 × 9, int64, transposed | 664.8 | 216.8 | 3.07× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,110.9 | 362.1 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,409.4 | 459.4 | 3.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,800.0 | 5,800.0 | 3.07× faster |
| fmax | 3 elements | 555.8 | 181.0 | 3.07× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 4,097 × 3 × 5 | 154,466.7 | 50,300.0 | 3.07× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 6,183.3 | 2,012.5 | 3.07× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,450.0 | 6,000.0 | 3.07× faster |
| stack: rank 1, bool, reversed, axis=0 | 576 elements | 3,085.0 | 1,003.0 | 3.08× faster |
| concatenate: rank 3, float64, reversed, axis=2 | 35,937 × 2 × 3 | 1,257,260.0 | 408,620.0 | 3.08× faster |
| Output reuse: signbit | 8 × 3, float64 | 378.5 | 123.0 | 3.08× faster |
| integer minimum | 3 elements, int64 | 473.7 | 153.9 | 3.08× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,187.9 | 385.9 | 3.08× faster |
| Output reuse: isnan | 8 × 3, float64 | 390.3 | 126.7 | 3.08× faster |
| logical or | 3 elements | 421.9 | 137.0 | 3.08× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,800.0 | 8,699.9 | 3.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,497.7 | 1,459.8 | 3.08× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,025.0 | 8,770.0 | 3.08× faster |
| concatenate: rank 3, int64, reversed, axis=2 | 35,937 × 2 × 3 | 1,148,120.0 | 372,540.0 | 3.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,699.9 | 1,200.0 | 3.08× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 867,653.5 | 281,259.7 | 3.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/float64, contiguous | 22,268.7 | 7,215.6 | 3.09× faster |
| negative | 3 elements | 399.8 | 129.5 | 3.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,306.6 | 1,069.5 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,600.0 | 8,599.9 | 3.09× faster |
| logical xor | 3 elements | 441.5 | 142.6 | 3.10× faster |
| absolute | 3 elements | 415.7 | 134.3 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,134.4 | 366.4 | 3.10× faster |
| true divide | 3 elements | 434.3 | 140.1 | 3.10× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 662.7 | 213.7 | 3.10× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,159.4 | 373.4 | 3.10× faster |
| abs | 3 elements | 417.0 | 134.3 | 3.10× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 709.5 | 228.5 | 3.11× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,400.0 | 8,500.1 | 3.11× faster |
| stack: rank 1, bool, inner step, axis=0 | 576 elements | 3,097.0 | 997.0 | 3.11× faster |
| hstack: rank 2, int64, reversed, axis=1 | 576 × 2 | 6,594.5 | 2,122.5 | 3.11× faster |
| where: repeated mask, rank 3, width 3, bool, bool scalar, columns, scalar first | 4,097 × 3 × 3 | 35,333.3 | 11,366.7 | 3.11× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 881.8 | 283.5 | 3.11× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,914.8 | 1,580.1 | 3.11× faster |
| 2D reflected true division | 48 × 64 int64, contiguous, scalar 17 | 5,600.0 | 1,800.0 | 3.11× faster |
| integer absolute | 3 elements, int64 | 417.0 | 134.0 | 3.11× faster |
| Output reuse: negative | 99 × 331, float64, column-major input and output | 8,875.7 | 2,850.6 | 3.11× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,142.6 | 366.8 | 3.12× faster |
| Output reuse: stack: rank 3, int64, column, axis=2 | 4,097 × 3 × 5 | 149,433.3 | 47,966.7 | 3.12× faster |
| integer equal | 1,024 elements, int64 | 772.3 | 247.8 | 3.12× faster |
| integer operator.greater | 1,024 elements, int64 | 899.5 | 288.4 | 3.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,452.0 | 1,106.6 | 3.12× faster |
| 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 10,940.8 | 3,505.2 | 3.12× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,102.3 | 353.1 | 3.12× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,151.2 | 368.8 | 3.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,166.2 | 693.8 | 3.12× faster |
| Output reuse: 2D divide with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,360.5 | 2,035.5 | 3.12× faster |
| frombuffer.offset | 3 elements | 600.7 | 192.3 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,600.0 | 3.12× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,018.7 | 325.5 | 3.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,167.2 | 1,649.2 | 3.13× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,358.6 | 433.2 | 3.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,133.2 | 361.3 | 3.14× faster |
| stack: rank 2, float64, reversed, axis=1 | 4,097 × 3 | 37,012.5 | 11,787.5 | 3.14× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,057.4 | 336.7 | 3.14× faster |
| Output reuse: stack: rank 3, float64, column, axis=3 | 576 × 3 × 5 | 23,527.3 | 7,490.9 | 3.14× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 4,484.8 | 1,427.7 | 3.14× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,031.6 | 328.1 | 3.14× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=0 | 576 elements | 3,025.0 | 962.0 | 3.14× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,103.5 | 350.8 | 3.15× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,914.8 | 1,243.8 | 3.15× faster |
| Output reuse: stack: rank 3, int64, column, axis=3 | 576 × 3 × 5 | 23,609.1 | 7,500.0 | 3.15× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,755,600.0 | 1,828,380.0 | 3.15× faster |
| Output reuse: 2D minimum with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,929.7 | 1,883.0 | 3.15× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,452.0 | 460.9 | 3.15× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,650.0 | 3.15× faster |
| Arguments: array equal equal nan | 8 × 3, float64 | 4,184.5 | 1,327.5 | 3.15× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,541.3 | 1,123.2 | 3.15× faster |
| concatenate: rank 3, int64, reversed, axis=0 | 35,937 × 2 × 3 | 799,880.0 | 253,560.0 | 3.15× faster |
| Output reuse: stack: rank 3, float64, column, axis=1 | 4,097 × 3 × 5 | 147,300.0 | 46,666.7 | 3.16× faster |
| 2D power with broadcast row | 512 × 3, int64/int64 | 6,821.0 | 2,160.7 | 3.16× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 12,381.5 | 3,922.0 | 3.16× faster |
| Output reuse: stack: rank 3, float64, column, axis=2 | 4,097 × 3 × 5 | 155,800.0 | 49,333.4 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.0 | 364.1 | 3.16× faster |
| Output reuse: isfinite | 8 × 3, float64 | 391.0 | 123.8 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,062.5 | 335.9 | 3.16× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,074.0 | 339.5 | 3.16× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 373,330.8 | 117,986.2 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,137.5 | 359.4 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,373.4 | 433.6 | 3.17× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/float64, contiguous | 21,894.9 | 6,910.5 | 3.17× faster |
| hstack: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,072,200.0 | 338,380.0 | 3.17× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 403,795.7 | 127,372.5 | 3.17× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,050.0 | 3.17× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,334.3 | 2,311.3 | 3.17× faster |
| concatenate: rank 3, float64, reversed, axis=0 | 35,937 × 2 × 3 | 834,180.0 | 262,860.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,369.9 | 431.3 | 3.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,544.1 | 1,115.6 | 3.18× faster |
| 3D vector absolute value | pre-existing rows | 417.1 | 131.2 | 3.18× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,522.5 | 3,625.4 | 3.18× faster |
| 2D vector absolute value | pre-existing rows | 415.2 | 130.6 | 3.18× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=0 | 576 elements | 3,071.0 | 966.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,406.3 | 1,070.3 | 3.18× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,532.7 | 9,906.8 | 3.18× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,114.1 | 350.0 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,107.0 | 347.7 | 3.18× faster |
| fliplr | 3 elements | 383.0 | 120.2 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,600.0 | 8,350.0 | 3.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,168.7 | 680.2 | 3.19× faster |
| Arguments: array dtype | 512 × 3, int64 | 127,465.0 | 39,940.0 | 3.19× faster |
| Arguments: eye diagonal | 512 × 3, float64 | 1,660.0 | 520.0 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 3,916.4 | 1,226.2 | 3.19× faster |
| integer operator.greater equal | 1,024 elements, int64 | 906.7 | 283.8 | 3.19× faster |
| Arguments: diag offset | 512 × 3, float64 | 1,150.0 | 360.0 | 3.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,808.2 | 1,817.2 | 3.20× faster |
| frombuffer.offset | 1,024 elements | 609.0 | 190.5 | 3.20× faster |
| Arguments: interp boundaries | 8 elements | 1,709.2 | 534.5 | 3.20× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| integer positive | 3 elements, int64 | 421.1 | 131.6 | 3.20× faster |
| stack: rank 1, float64, reversed, axis=0 | 4,097 elements | 6,441.7 | 2,012.5 | 3.20× faster |
| integer operator.less equal | 1,024 elements, int64 | 908.3 | 283.7 | 3.20× faster |
| Arguments: diag offset | 8 × 3, float64 | 1,114.5 | 347.5 | 3.21× faster |
| Output reuse: absolute | 99 × 331, float64, column-major input and output | 9,208.0 | 2,870.1 | 3.21× faster |
| Output reuse: concatenate | 8 × 3, float64 | 952.7 | 296.7 | 3.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 391.0 | 121.8 | 3.21× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,192.6 | 371.1 | 3.21× faster |
| integer maximum | 3 elements, int64 | 465.0 | 144.7 | 3.21× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,871,620.0 | 893,420.0 | 3.21× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,174.6 | 364.8 | 3.22× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,364.5 | 423.4 | 3.22× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 512 × 3 × 9 | 14,285.7 | 4,428.6 | 3.23× faster |
| norm: rank 2, int64, reversed, axis=(1,), ord=None | 35,937 × 3 | 925,340.0 | 286,760.0 | 3.23× faster |
| norm: rank 3, int64, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,896,160.0 | 897,120.0 | 3.23× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,116.0 | 345.2 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 4,653.5 | 1,437.5 | 3.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,151.0 | 355.5 | 3.24× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,646.5 | 508.5 | 3.24× faster |
| argmin | 1,024 elements | 1,360.5 | 419.7 | 3.24× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 738.0 | 227.5 | 3.24× faster |
| Array method: prod | 1,024 elements | 1,962.0 | 604.7 | 3.24× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,220.2 | 992.5 | 3.24× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,916.8 | 1,823.4 | 3.24× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,658.5 | 1,127.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,194.9 | 368.0 | 3.25× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 512 × 3 × 9 | 14,428.6 | 4,442.9 | 3.25× faster |
| column stack | 3 elements | 2,004.3 | 616.8 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,199.9 | 1,600.0 | 3.25× faster |
| 2D reflected AND | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| 2D reflected OR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 400.0 | 3.25× faster |
| integer divmod | 3 elements, int64 | 1,324.6 | 407.2 | 3.25× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,714.1 | 1,756.3 | 3.25× faster |
| hstack: rank 4, bool, stepped, axis=1 | 35,937 × 2 × 3 × 3 | 537,520.0 | 165,180.0 | 3.25× faster |
| Output reuse: logical and: int64 / int scalar first | 10,000 elements | 16,332.5 | 5,018.0 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,053.9 | 323.4 | 3.26× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, scalar first | 4,097 × 3 × 9 | 102,000.0 | 31,300.0 | 3.26× faster |
| Output reuse: invert | 8 × 3, int64 | 416.5 | 127.8 | 3.26× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,555.5 | 1,090.5 | 3.26× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,127.7 | 345.7 | 3.26× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,311.3 | 401.6 | 3.27× faster |
| positive | 3 elements | 404.4 | 123.8 | 3.27× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,141.4 | 349.2 | 3.27× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,501,238.3 | 459,038.0 | 3.27× faster |
| fliplr | 1,024 elements | 390.0 | 119.2 | 3.27× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.7 | 332.8 | 3.27× faster |
| stack: rank 1, int64, reversed, axis=0 | 4,097 elements | 6,570.8 | 2,008.3 | 3.27× faster |
| operator.divmod | 3 elements | 1,411.5 | 431.4 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,599.9 | 1,100.0 | 3.27× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,405.0 | 734.8 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,480.9 | 452.3 | 3.27× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 44,572.7 | 13,605.5 | 3.28× faster |
| norm: rank 4, int64, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,914,500.0 | 1,803,140.0 | 3.28× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,198.0 | 364.8 | 3.28× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,273.0 | 387.5 | 3.29× faster |
| 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,844.3 | 2,387.7 | 3.29× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 31,455.5 | 9,574.8 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: fabs | 8 × 3, float64 | 405.0 | 123.3 | 3.29× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,060.5 | 322.7 | 3.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,170.0 | 660.0 | 3.29× faster |
| where: repeated mask, rank 3, width 9, bool, bool scalar, columns, array first | 4,097 × 3 × 9 | 103,466.7 | 31,433.3 | 3.29× faster |
| round.decimals | 1,024 elements | 4,382.8 | 1,331.0 | 3.29× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,127.0 | 341.7 | 3.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,391.0 | 421.5 | 3.30× faster |
| 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,800.0 | 2,360.8 | 3.30× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 1,300.0 | 3.31× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 11,051.7 | 3,340.0 | 3.31× faster |
| sort | 3 elements, non-monotonic | 1,029.3 | 311.0 | 3.31× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,423.0 | 429.8 | 3.31× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,298.8 | 392.2 | 3.31× faster |
| integer operator.invert | 3 elements, int64 | 437.9 | 132.2 | 3.31× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,169.9 | 353.1 | 3.31× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,265.6 | 381.3 | 3.32× faster |
| Arguments: argmax keepdims | 8 × 3, float64 | 1,256.7 | 378.5 | 3.32× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.2 | 340.6 | 3.32× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,193.7 | 359.4 | 3.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,868.8 | 562.5 | 3.32× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,131.6 | 340.6 | 3.32× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,633.7 | 2,598.7 | 3.32× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,389.1 | 418.0 | 3.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,378.5 | 1,016.4 | 3.32× faster |
| Output reuse: square | 99 × 331, float64, column-major input and output | 9,426.8 | 2,834.6 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,019.0 | 306.3 | 3.33× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,315.6 | 395.3 | 3.33× faster |
| norm: rank 2, int64, stepped, axis=(1,), ord=None | 35,937 × 3 | 996,520.0 | 299,380.0 | 3.33× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 76,986.8 | 23,125.3 | 3.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,306.2 | 392.2 | 3.33× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,800.0 | 2,040.0 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,271.1 | 381.3 | 3.33× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,421.0 | 1,325.2 | 3.34× faster |
| 2D divide with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,632.5 | 2,587.0 | 3.34× faster |
| divmod | 1,024 elements | 13,728.0 | 4,112.8 | 3.34× faster |
| 2D maximum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,450,256.3 | 434,286.0 | 3.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,511.3 | 452.3 | 3.34× faster |
| integer divmod | 1,024 elements, int64 | 9,279.0 | 2,776.8 | 3.34× faster |
| vecdot | 1,024 elements | 1,033.5 | 309.3 | 3.34× faster |
| around.decimals | 1,024 elements | 4,373.5 | 1,308.0 | 3.34× faster |
| Column-major output: multiply | 99 × 331, float64, transposed | 12,932.6 | 3,866.7 | 3.34× faster |
| Output reuse: logical and: int64 / int scalar | 10,000 elements | 16,671.3 | 4,981.0 | 3.35× faster |
| 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,054.7 | 1,808.5 | 3.35× faster |
| integer operator.negative | 3 elements, int64 | 444.2 | 132.7 | 3.35× faster |
| bitwise xor | 3 elements | 420.7 | 125.6 | 3.35× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,458,242.0 | 435,302.8 | 3.35× faster |
| where | 1,024 elements | 2,324.1 | 693.6 | 3.35× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 10,203.4 | 3,044.3 | 3.35× faster |
| Output reuse: 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 365,810.8 | 109,124.3 | 3.35× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,690.0 | 2,890.0 | 3.35× faster |
| operator.divmod | 1,024 elements | 9,420.9 | 2,807.7 | 3.36× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 576 × 2 | 7,263.0 | 2,163.0 | 3.36× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,639.0 | 1,082.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,504.3 | 446.9 | 3.37× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,102.0 | 327.3 | 3.37× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,157.8 | 343.7 | 3.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,452.7 | 431.2 | 3.37× faster |
| Output reuse: sqrt | 99 × 331, float64, column-major input and output | 22,051.7 | 6,544.5 | 3.37× faster |
| Arguments: norm keepdims | 8 × 3, float64 | 3,550.0 | 1,052.7 | 3.37× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,381.0 | 1,296.7 | 3.38× faster |
| stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 9,645.5 | 2,854.5 | 3.38× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 17 by 17, float64/float64 | 1,447,514.0 | 428,277.8 | 3.38× faster |
| Arguments: argmin keepdims | 8 × 3, float64 | 1,261.0 | 373.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 14,200.0 | 4,200.0 | 3.38× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 16,822.1 | 4,965.9 | 3.39× faster |
| concatenate: rank 3, int64, contiguous, axis=1 | 35,937 × 2 × 3 | 1,072,200.0 | 316,400.0 | 3.39× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,159.8 | 342.2 | 3.39× faster |
| 2D minimum with irregular reversed broadcast row | 17 by 35,937 × 17, float64/float64 | 1,430,957.5 | 422,080.5 | 3.39× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,750.0 | 1,400.0 | 3.39× faster |
| bitwise and | 3 elements | 427.1 | 125.7 | 3.40× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 8,648.8 | 2,545.7 | 3.40× faster |
| logical and: int64 / int scalar first | 10,000 elements | 16,823.0 | 4,950.2 | 3.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,800.1 | 2,000.0 | 3.40× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 22,125.6 | 6,506.3 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,586.7 | 466.4 | 3.40× faster |
| logical and: int64 / int scalar | 10,000 elements | 17,084.2 | 5,020.5 | 3.40× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 18,576.6 | 5,457.7 | 3.40× faster |
| not equal | 3 elements | 454.1 | 133.4 | 3.40× faster |
| 2D divide with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 366,489.8 | 107,630.0 | 3.41× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 4,097 × 3 × 5 | 273,700.0 | 80,366.7 | 3.41× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,314.5 | 385.9 | 3.41× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 576 × 3 | 11,574.0 | 3,393.0 | 3.41× faster |
| diag | 3 elements | 1,144.7 | 335.5 | 3.41× faster |
| less equal | 3 elements | 419.9 | 123.0 | 3.41× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,491.0 | 436.7 | 3.41× faster |
| integer multiply | 1,024 elements, int64 | 1,106.7 | 324.2 | 3.41× faster |
| 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,187.5 | 2,105.0 | 3.41× faster |
| stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 9,690.9 | 2,836.4 | 3.42× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/float64, contiguous | 5,240.2 | 1,533.6 | 3.42× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,304.3 | 381.6 | 3.42× faster |
| nanmax | 1,024 elements, finite/NaN | 3,730.7 | 1,091.2 | 3.42× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,592.6 | 1,050.8 | 3.42× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,368.8 | 1,568.8 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,500.0 | 3,650.0 | 3.42× faster |
| integer power | 3 elements, int64 | 447.8 | 130.5 | 3.43× faster |
| bitwise or | 3 elements | 430.0 | 125.3 | 3.43× faster |
| Array method: prod | 3 elements | 800.2 | 233.3 | 3.43× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 942.7 | 274.8 | 3.43× faster |
| eye | 2 × 2 | 1,086.2 | 316.5 | 3.43× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 520.3 | 151.6 | 3.43× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 9,506.5 | 2,769.0 | 3.43× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 1,500.0 | 3.43× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 531.3 | 154.7 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 15,800.0 | 4,600.0 | 3.43× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 9,867.3 | 2,872.3 | 3.44× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,364.6 | 2,724.4 | 3.44× faster |
| 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,026.0 | 2,334.8 | 3.44× faster |
| integer subtract | 3 elements, int64 | 440.2 | 128.1 | 3.44× faster |
| Output reuse: stack: rank 3, float64, column, axis=0 | 576 × 3 × 5 | 20,409.1 | 5,936.4 | 3.44× faster |
| squeeze | 1 × 3 | 361.0 | 105.0 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 14,100.0 | 4,100.0 | 3.44× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,152.0 | 334.4 | 3.45× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,928.3 | 2,880.9 | 3.45× faster |
| integer less | 3 elements, int64 | 456.9 | 132.5 | 3.45× faster |
| stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 9,936.4 | 2,881.8 | 3.45× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,210.5 | 350.8 | 3.45× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,461.0 | 423.0 | 3.45× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 391.3 | 113.2 | 3.45× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 461,096.5 | 133,390.2 | 3.46× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,329.3 | 384.4 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,499.9 | 1,300.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 1,300.0 | 3.46× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,661,220.0 | 479,780.0 | 3.46× faster |
| 2D logical xor with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 461,510.3 | 133,288.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 14,200.0 | 4,100.0 | 3.46× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,632.8 | 2,491.8 | 3.46× faster |
| count nonzero | 1,024 elements | 961.0 | 277.3 | 3.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,220.0 | 640.0 | 3.47× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 22,552.0 | 6,495.5 | 3.47× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,637.9 | 1,046.9 | 3.48× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,036.7 | 1,448.8 | 3.48× faster |
| integer multiply | 3 elements, int64 | 446.3 | 128.4 | 3.48× faster |
| hstack: rank 2, float64, stepped, axis=1 | 576 × 2 | 7,365.5 | 2,118.5 | 3.48× faster |
| Output reuse: argmin | 8 × 3, float64 | 998.5 | 287.0 | 3.48× faster |
| integer floor divide | 1,024 elements, int64 | 8,008.7 | 2,300.8 | 3.48× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,109.8 | 318.8 | 3.48× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 4,097 × 3 | 34,037.5 | 9,775.0 | 3.48× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,048.8 | 1,449.6 | 3.48× faster |
| stack: rank 2, float64, contiguous, axis=2 | 576 × 3 | 4,791.2 | 1,375.4 | 3.48× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 9, float64/float64 | 7,656.2 | 2,196.5 | 3.49× faster |
| Output reuse: multiply | 99 × 331, float64, column-major input and output | 12,152.7 | 3,482.7 | 3.49× faster |
| integer greater equal | 3 elements, int64 | 460.8 | 131.9 | 3.49× faster |
| integer not equal | 3 elements, int64 | 451.6 | 129.2 | 3.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,297.7 | 371.1 | 3.50× faster |
| integer greater | 3 elements, int64 | 459.4 | 131.3 | 3.50× faster |
| integer add | 3 elements, int64 | 443.4 | 126.6 | 3.50× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,816.2 | 3,657.1 | 3.50× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,848.8 | 6,519.8 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,224.2 | 349.2 | 3.51× faster |
| right shift | 3 elements | 437.9 | 124.8 | 3.51× faster |
| integer equal | 3 elements, int64 | 448.5 | 127.8 | 3.51× faster |
| stack: rank 2, int64, contiguous, axis=2 | 576 × 3 | 4,796.5 | 1,366.7 | 3.51× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 160,082.5 | 45,596.0 | 3.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,800.0 | 4,500.0 | 3.51× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,415.6 | 403.1 | 3.51× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,148.5 | 326.7 | 3.51× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,477.7 | 420.3 | 3.52× faster |
| integer operator.not equal | 1,024 elements, int64 | 847.4 | 241.0 | 3.52× faster |
| equal | 3 elements | 446.5 | 127.0 | 3.52× faster |
| 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,036.5 | 1,714.5 | 3.52× faster |
| left shift | 3 elements | 407.5 | 115.5 | 3.53× faster |
| hstack: rank 4, bool, contiguous, axis=1 | 35,937 × 2 × 3 × 3 | 535,320.0 | 151,640.0 | 3.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,470.3 | 416.4 | 3.53× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 576 × 2 | 7,283.0 | 2,062.5 | 3.53× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 15,550.0 | 4,400.0 | 3.53× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 576 elements | 2,502.5 | 708.0 | 3.53× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,380.9 | 1,239.1 | 3.54× faster |
| isneginf | 1,024 elements | 2,235.3 | 631.8 | 3.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,900.0 | 3.54× faster |
| greater | 3 elements | 425.1 | 120.1 | 3.54× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,784.0 | 1,352.0 | 3.54× faster |
| less | 3 elements | 428.7 | 121.1 | 3.54× faster |
| arange | 1,024 elements | 776.8 | 219.4 | 3.54× faster |
| hstack: rank 2, int64, stepped, axis=1 | 576 × 2 | 7,377.5 | 2,081.5 | 3.54× faster |
| eye | 32 × 32 | 1,528.5 | 431.3 | 3.54× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 158,183.8 | 44,621.8 | 3.54× faster |
| Column-major output: square | 128 × 256, float64, transposed | 9,984.8 | 2,816.3 | 3.55× faster |
| concatenate: rank 3, int64, reversed, axis=1 | 35,937 × 2 × 3 | 1,061,240.0 | 299,320.0 | 3.55× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,392.6 | 1,237.9 | 3.55× faster |
| ix | 1,024 elements | 2,115.9 | 595.9 | 3.55× faster |
| greater equal | 3 elements | 430.0 | 121.0 | 3.55× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 916.5 | 257.8 | 3.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 533.6 | 150.0 | 3.56× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,405.3 | 395.0 | 3.56× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,491.0 | 418.7 | 3.56× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 576 elements | 2,580.5 | 724.5 | 3.56× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,255.1 | 352.3 | 3.56× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,258.7 | 1,195.5 | 3.56× faster |
| Column-major output: negative | 99 × 331, float64, transposed | 10,212.1 | 2,865.7 | 3.56× faster |
| integer less equal | 3 elements, int64 | 468.0 | 131.3 | 3.56× faster |
| integer pow | 3 elements, int64 | 456.1 | 127.8 | 3.57× faster |
| random.uniform | 1,024 elements | 9,745.5 | 2,729.0 | 3.57× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,451.2 | 406.3 | 3.57× faster |
| Output reuse: stack: rank 3, int64, column, axis=0 | 576 × 3 × 5 | 21,227.3 | 5,936.4 | 3.58× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 169,652.5 | 47,421.0 | 3.58× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 6,285.0 | 1,756.0 | 3.58× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 171,060.8 | 47,769.5 | 3.58× faster |
| Column-major output: sqrt | 99 × 331, float64, transposed | 23,241.7 | 6,489.2 | 3.58× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,404.0 | 392.0 | 3.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,399.6 | 390.6 | 3.58× faster |
| fmin.different | 3 elements | 516.0 | 144.0 | 3.58× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,310.5 | 365.6 | 3.58× faster |
| stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,982.5 | 2,226.3 | 3.59× faster |
| operator.floordiv | 1,024 elements | 8,135.9 | 2,268.4 | 3.59× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,099.9 | 1,700.0 | 3.59× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,800.0 | 4,400.0 | 3.59× faster |
| integer subtract | 1,024 elements, int64 | 1,149.1 | 319.7 | 3.59× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 10,664.8 | 2,966.0 | 3.60× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,246.1 | 346.5 | 3.60× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,641.0 | 1,846.5 | 3.60× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,164.8 | 1,714.1 | 3.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,407.8 | 391.4 | 3.60× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 163,973.0 | 45,588.5 | 3.60× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D reflected OR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 999.9 | 3.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,414.8 | 393.0 | 3.60× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.5 | 191.8 | 3.60× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 9,826.7 | 2,725.2 | 3.61× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 60,404.5 | 16,747.0 | 3.61× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,414.8 | 392.2 | 3.61× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,329.8 | 922.8 | 3.61× faster |
| Output reuse: fmin | 8 × 3, float64 | 682.0 | 189.0 | 3.61× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 163,142.0 | 45,194.8 | 3.61× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| diag | 32 elements | 1,509.8 | 418.0 | 3.61× faster |
| logical not | 3 elements | 432.1 | 119.6 | 3.61× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 512 × 3 | 4,907.7 | 1,358.5 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,914.8 | 1,359.8 | 3.61× faster |
| Output reuse: stack: rank 2, int64, inner step, axis=1 | 576 × 3 | 7,666.7 | 2,121.1 | 3.61× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 170,305.7 | 47,091.7 | 3.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,150.0 | 1,700.0 | 3.62× faster |
| integer add | 1,024 elements, int64 | 1,153.6 | 318.8 | 3.62× faster |
| Output reuse: 2D logical xor with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,882.8 | 2,177.0 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,950.0 | 4,400.0 | 3.62× faster |
| bincount | 1,024 elements | 1,556.5 | 429.3 | 3.63× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,230.0 | 890.0 | 3.63× faster |
| Arguments: full dtype | 512 × 3, int64 | 1,525.0 | 420.0 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.1 | 1,900.0 | 3.63× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,331.2 | 366.4 | 3.63× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,398.2 | 935.1 | 3.63× faster |
| stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,936.8 | 2,182.5 | 3.64× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,670.0 | 2,108.2 | 3.64× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,641.8 | 1,275.0 | 3.64× faster |
| cumsum | 1,024 elements | 3,780.8 | 1,038.0 | 3.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,426.5 | 391.5 | 3.64× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,120.0 | 855.0 | 3.65× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,895.5 | 5,176.5 | 3.65× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,289.8 | 353.1 | 3.65× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 8,005.0 | 2,191.3 | 3.65× faster |
| ix | 3 elements | 2,099.3 | 574.5 | 3.65× faster |
| stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,246.0 | 888.0 | 3.66× faster |
| Array method: min | 3 elements | 689.9 | 188.6 | 3.66× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,362.1 | 1,738.3 | 3.66× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.1 | 342.2 | 3.66× faster |
| Output reuse: 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 508,687.7 | 138,891.2 | 3.66× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,349.0 | 1,733.0 | 3.66× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,913.3 | 1,341.0 | 3.66× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,253.1 | 341.8 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Output reuse: stack: rank 2, float64, inner step, axis=1 | 576 × 3 | 7,778.9 | 2,119.3 | 3.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,292.2 | 351.6 | 3.68× faster |
| bool | scalar 3 | 325.5 | 88.5 | 3.68× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=0 | 576 elements | 3,154.0 | 857.0 | 3.68× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,439.1 | 1,205.9 | 3.68× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,439.5 | 391.0 | 3.68× faster |
| sign | 1,024 elements | 1,491.9 | 405.1 | 3.68× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,205.9 | 327.3 | 3.68× faster |
| invert | 1,024 elements | 1,076.7 | 292.2 | 3.68× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,426.2 | 386.7 | 3.69× faster |
| bitwise invert | 1,024 elements | 1,004.3 | 272.3 | 3.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,894.5 | 1,326.0 | 3.69× faster |
| Array method: sum | 1,024 elements | 974.0 | 263.8 | 3.69× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,407.2 | 2,818.8 | 3.69× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,272.0 | 1,964.5 | 3.70× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 10,591.0 | 2,860.0 | 3.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,299.9 | 1,700.0 | 3.71× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,194.0 | 1,401.2 | 3.71× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 4,100.0 | 3.71× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,200.0 | 4,100.0 | 3.71× faster |
| stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,242.0 | 874.0 | 3.71× faster |
| bitwise not | 1,024 elements | 1,005.7 | 271.1 | 3.71× faster |
| nanmin | 1,024 elements, finite/NaN | 3,732.5 | 1,004.0 | 3.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,441.8 | 387.5 | 3.72× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,100.0 | 3,250.0 | 3.72× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,285.2 | 344.5 | 3.73× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,409.8 | 2,254.0 | 3.73× faster |
| random.rand | 3 elements | 729.5 | 195.5 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 930.7 | 249.3 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 3,400.0 | 3.74× faster |
| integer operator.absolute | 3 elements, int64 | 440.8 | 117.9 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,850.0 | 4,500.0 | 3.74× faster |
| diff | 3 elements | 1,964.0 | 524.2 | 3.75× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 4,097 × 3 | 33,487.5 | 8,937.5 | 3.75× faster |
| integer operator.equal | 1,024 elements, int64 | 871.6 | 232.6 | 3.75× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 967.0 | 257.7 | 3.75× faster |
| bool | scalar 1,024 | 331.5 | 88.2 | 3.76× faster |
| 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 159,566.5 | 42,428.0 | 3.76× faster |
| Column-major output: absolute | 99 × 331, float64, transposed | 10,885.0 | 2,893.3 | 3.76× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,559.6 | 2,008.8 | 3.76× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,399.9 | 1,700.0 | 3.76× faster |
| hstack: rank 2, float64, reversed, axis=1 | 35,937 × 2 | 468,700.0 | 124,440.0 | 3.77× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 4,097 × 3 | 33,912.5 | 9,000.0 | 3.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,902.0 | 504.7 | 3.77× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,180.5 | 312.9 | 3.77× faster |
| stack: rank 2, int64, contiguous, axis=0 | 576 × 3 | 3,873.7 | 1,026.3 | 3.77× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,210.0 | 1,910.0 | 3.77× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,190.0 | 580.0 | 3.78× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,344.7 | 1,415.3 | 3.78× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,185.0 | 3,490.0 | 3.78× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,636.7 | 433.0 | 3.78× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,449.6 | 382.8 | 3.79× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 9 by 512 × 1, float64/float64 | 7,630.0 | 2,013.2 | 3.79× faster |
| ptp | 1,024 elements | 2,809.7 | 741.3 | 3.79× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,467.6 | 914.5 | 3.79× faster |
| 3D vector unary plus | pre-existing rows | 432.7 | 114.1 | 3.79× faster |
| rollaxis | 16 × 64 | 658.3 | 173.5 | 3.79× faster |
| 2D vector unary plus | pre-existing rows | 433.8 | 114.2 | 3.80× faster |
| 2D vector addition | indexed row, tuple as right operand | 991.0 | 260.9 | 3.80× faster |
| 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,751.5 | 2,040.5 | 3.80× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,619.7 | 426.3 | 3.80× faster |
| stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,794.7 | 2,050.9 | 3.80× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,291.5 | 339.7 | 3.80× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 10,612.7 | 2,789.3 | 3.80× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,139.1 | 299.2 | 3.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 1,300.0 | 3.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,850.0 | 3,900.0 | 3.81× faster |
| Output reuse: stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,012.0 | 791.0 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 14,100.0 | 3,700.0 | 3.81× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,172.1 | 307.6 | 3.81× faster |
| count nonzero | 128 values, packed bool | 277.3 | 72.7 | 3.81× faster |
| Output reuse: stack: rank 1, bool, column, axis=1 | 576 elements | 3,061.0 | 803.0 | 3.81× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,238.5 | 324.8 | 3.81× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,602.7 | 1,993.5 | 3.81× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 12,871.8 | 3,374.8 | 3.81× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,348.7 | 353.5 | 3.82× faster |
| remainder | 3 elements | 481.8 | 126.3 | 3.82× faster |
| broadcast arrays | 3 elements | 1,227.0 | 321.5 | 3.82× faster |
| Column-major output: square | 99 × 331, float64, transposed | 10,963.2 | 2,871.2 | 3.82× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 991.7 | 259.6 | 3.82× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 25,509.5 | 6,677.8 | 3.82× faster |
| Output reuse: stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,069.0 | 803.0 | 3.82× faster |
| 2D divide with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,011,880.7 | 264,677.8 | 3.82× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,487.7 | 912.2 | 3.82× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,434.2 | 897.5 | 3.83× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,923.0 | 8,601.0 | 3.83× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,600.0 | 3,550.0 | 3.83× faster |
| 2D reflected true division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 600.0 | 3.83× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 512 × 1, float64/float64 | 7,921.2 | 2,066.0 | 3.83× faster |
| 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,300.5 | 2,685.7 | 3.84× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 35,937 elements | 48,600.0 | 12,660.0 | 3.84× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 512 × 3 | 5,123.1 | 1,333.8 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 16,900.0 | 4,400.0 | 3.84× faster |
| sort | 64 × 64, bool, strided axis 0 | 23,897.0 | 6,219.0 | 3.84× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=1 | 576 × 3 | 7,673.7 | 1,994.7 | 3.85× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=0 | 576 elements | 3,306.0 | 859.0 | 3.85× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,815.0 | 990.0 | 3.85× faster |
| broadcast arrays | 1,024 elements | 1,241.0 | 322.0 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 984.7 | 255.4 | 3.86× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,478.0 | 902.0 | 3.86× faster |
| integer operator.positive | 3 elements, int64 | 449.8 | 116.6 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,030.4 | 267.0 | 3.86× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 12,352.4 | 3,197.7 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 750.0 | 3.87× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,170.0 | 302.2 | 3.87× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,203.3 | 310.5 | 3.88× faster |
| stack: rank 2, int64, reversed, axis=1 | 576 × 3 | 7,821.1 | 2,017.5 | 3.88× faster |
| Output reuse: stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,113.0 | 803.0 | 3.88× faster |
| Array method: max | 3 elements | 726.8 | 187.2 | 3.88× faster |
| 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,384.5 | 2,673.5 | 3.88× faster |
| distance | 1,024 elements | 2,911.0 | 749.1 | 3.89× faster |
| array equal | 1,024 elements | 2,059.8 | 529.7 | 3.89× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 5,811.7 | 1,493.8 | 3.89× faster |
| Column-major output: add | 99 × 331, float64, transposed | 12,902.7 | 3,310.7 | 3.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,340.6 | 1,113.3 | 3.90× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,660.2 | 425.8 | 3.90× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,940.5 | 3,318.5 | 3.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,599.9 | 4,000.0 | 3.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 999.9 | 3.90× faster |
| stack: rank 2, float64, contiguous, axis=0 | 576 × 3 | 3,928.1 | 1,007.0 | 3.90× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,170.0 | 812.0 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 996.6 | 255.1 | 3.91× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,595.0 | 920.0 | 3.91× faster |
| Output reuse: stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,229.8 | 1,082.5 | 3.91× faster |
| searchsorted | 1,024 elements | 15,631.2 | 3,999.3 | 3.91× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,416.0 | 362.3 | 3.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,300.0 | 3,400.0 | 3.91× faster |
| mod | 3 elements | 492.6 | 125.9 | 3.91× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 2,300.0 | 3.91× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,323.0 | 849.0 | 3.91× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,184.4 | 302.3 | 3.92× faster |
| Output reuse: stack: rank 1, float64, column, axis=1 | 576 elements | 3,252.0 | 830.0 | 3.92× faster |
| stack: rank 2, float64, reversed, axis=0 | 576 × 3 | 4,461.4 | 1,138.6 | 3.92× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 995.3 | 253.9 | 3.92× faster |
| Output reuse: add | 8 × 3, float64 | 671.2 | 171.3 | 3.92× faster |
| Output reuse: stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,182.5 | 1,066.7 | 3.92× faster |
| rollaxis | 1 × 3 | 696.5 | 177.5 | 3.92× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,026.6 | 261.6 | 3.92× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 65,103.0 | 16,583.8 | 3.93× faster |
| hstack: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 505,260.0 | 128,700.0 | 3.93× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,212.0 | 2,855.8 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 981.1 | 249.9 | 3.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 35,937 × 2 | 487,500.0 | 124,060.0 | 3.93× faster |
| Output reuse: divide | 8 × 3, float64 | 640.7 | 163.0 | 3.93× faster |
| Arguments: full like dtype | 512 × 3, int64 | 1,850.0 | 470.0 | 3.94× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 578.1 | 146.9 | 3.94× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,208.0 | 815.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,600.0 | 3.94× faster |
| bitwise or | 1,024 elements | 1,074.6 | 272.9 | 3.94× faster |
| Array method: all | 1,024 elements | 2,569.4 | 651.7 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,033.6 | 262.0 | 3.94× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,154.5 | 292.5 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 967.5 | 245.1 | 3.95× faster |
| Array protocol: iter | 1,024 int64 elements | 32,729.0 | 8,284.6 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,602.3 | 911.7 | 3.95× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,313.0 | 2,103.5 | 3.95× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,488.8 | 882.8 | 3.95× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,154.0 | 798.0 | 3.95× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,372.5 | 852.8 | 3.95× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,027.0 | 259.7 | 3.95× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,128.1 | 285.2 | 3.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,850.0 | 3,500.0 | 3.96× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 4,097 × 3 | 35,325.0 | 8,925.0 | 3.96× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,018.7 | 257.3 | 3.96× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,961.0 | 2,768.0 | 3.96× faster |
| copy | 3 elements | 520.7 | 131.5 | 3.96× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,157,880.0 | 1,301,480.0 | 3.96× faster |
| Output reuse: stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,361.0 | 848.0 | 3.96× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,034.9 | 260.7 | 3.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 904.1 | 227.8 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,900.0 | 3,500.0 | 3.97× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,163.5 | 3,060.6 | 3.97× faster |
| stack: rank 2, int64, reversed, axis=0 | 576 × 3 | 4,501.8 | 1,131.6 | 3.98× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,162.9 | 292.2 | 3.98× faster |
| 2D maximum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 918,666.2 | 230,760.5 | 3.98× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,513.3 | 882.0 | 3.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,385.3 | 1,351.7 | 3.98× faster |
| 2D maximum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 806,170.8 | 202,294.0 | 3.99× faster |
| 2D minimum with irregular reversed broadcast row | 35,937 × 9 by 9, float64/float64 | 809,017.8 | 202,877.2 | 3.99× faster |
| 2D divide with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,172,190.0 | 293,855.0 | 3.99× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,439.8 | 360.9 | 3.99× faster |
| 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,131.5 | 1,786.0 | 3.99× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,508.6 | 878.5 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,182.8 | 296.1 | 3.99× faster |
| Arguments: take clip | 8 × 3, float64 | 1,210.2 | 302.7 | 4.00× faster |
| Output reuse: 2D minimum with broadcast row | 35,937 × 2, float64/float64 | 157,362.8 | 39,346.8 | 4.00× faster |
| norm: rank 4, int64, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,179,360.0 | 1,294,980.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,799.9 | 1,700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.1 | 1,800.0 | 4.00× faster |
| 2D reflected AND | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 900.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: full array fill | 512 × 3, float64 | 3,280.0 | 820.0 | 4.00× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,300.0 | 325.0 | 4.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,150.0 | 4.00× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,640.0 | 410.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 999.9 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,162.9 | 290.6 | 4.00× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,668.8 | 916.8 | 4.00× faster |
| amax | 1,024 elements | 1,666.3 | 416.2 | 4.00× faster |
| 2D vector negation | pre-existing rows | 445.8 | 111.0 | 4.01× faster |
| Output reuse: stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,345.0 | 833.0 | 4.02× faster |
| bitwise and | 1,024 elements | 1,109.0 | 276.1 | 4.02× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,584,940.0 | 643,280.0 | 4.02× faster |
| flatnonzero | 3 elements | 1,076.0 | 267.8 | 4.02× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,771.7 | 2,679.5 | 4.02× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 584.4 | 145.3 | 4.02× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 4,097 × 3 | 36,250.0 | 9,012.5 | 4.02× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 520.0 | 129.3 | 4.02× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 604.7 | 150.0 | 4.03× faster |
| 2D less with column and row broadcast | 9 by 512 × 1, float64/float64 | 12,315.0 | 3,054.0 | 4.03× faster |
| norm: rank 3, int64, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,618,760.0 | 649,380.0 | 4.03× faster |
| bitwise xor | 1,024 elements | 1,101.8 | 273.1 | 4.03× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 35,937 elements | 48,900.0 | 12,120.0 | 4.03× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,450.8 | 359.4 | 4.04× faster |
| Output reuse: positive | 512 × 3, float64 | 974.0 | 241.3 | 4.04× faster |
| 2D minimum with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 908,237.5 | 224,959.5 | 4.04× faster |
| Arguments: full dtype | 8 × 3, int64 | 1,113.7 | 275.8 | 4.04× faster |
| Output reuse: stack: rank 1, int64, column, axis=1 | 576 elements | 3,288.0 | 814.0 | 4.04× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,372.7 | 5,043.4 | 4.04× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 61,712.8 | 15,267.7 | 4.04× faster |
| array equal | 3 elements | 1,449.5 | 358.3 | 4.05× faster |
| Output reuse: stack: rank 2, bool, column, axis=0 | 576 × 3 | 7,326.3 | 1,810.5 | 4.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,543.4 | 1,122.7 | 4.05× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,296.5 | 1,307.8 | 4.05× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 61,288.0 | 15,124.8 | 4.05× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 507,763.0 | 125,256.3 | 4.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,654.7 | 1,146.9 | 4.06× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,400.0 | 4.06× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,005.5 | 1,972.0 | 4.06× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,354.0 | 825.7 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,499.9 | 1,600.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| Output reuse: multiply | 8 × 3, float64 | 654.3 | 161.0 | 4.06× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,278.2 | 2,529.2 | 4.06× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 4, float64/float64 | 10,819.0 | 2,662.0 | 4.06× faster |
| arange: float dtype | 576 elements | 700.0 | 172.0 | 4.07× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,016,509.0 | 249,602.2 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,362.5 | 580.1 | 4.07× faster |
| amin | 1,024 elements | 1,576.0 | 386.8 | 4.07× faster |
| Output reuse: invert | 512 × 3, int64 | 1,319.2 | 323.7 | 4.07× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,008.4 | 247.4 | 4.08× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,457,040.0 | 848,180.0 | 4.08× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,422.7 | 348.4 | 4.08× faster |
| 2D less with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,128.3 | 2,970.2 | 4.08× faster |
| Output reuse: subtract | 8 × 3, float64 | 657.5 | 161.0 | 4.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,423.8 | 348.4 | 4.09× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 88,511.7 | 21,648.5 | 4.09× faster |
| integer operator.add | 1,024 elements, int64 | 1,225.6 | 299.8 | 4.09× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,631.7 | 399.0 | 4.09× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,344.8 | 817.5 | 4.09× faster |
| integer operator.invert | 1,024 elements, int64 | 1,091.8 | 266.4 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,920.0 | 2,420.0 | 4.10× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,244.9 | 1,279.3 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,300.0 | 3,000.0 | 4.10× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 576 × 2 | 5,129.0 | 1,250.5 | 4.10× faster |
| concatenate: rank 2, bool, reversed, axis=1 | 35,937 × 2 | 256,080.0 | 62,420.0 | 4.10× faster |
| Array protocol: iter | 3 int64 elements | 597.3 | 145.3 | 4.11× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,277.0 | 2,013.7 | 4.11× faster |
| determinant | 32 × 32 | 10,846.0 | 2,637.9 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.1 | 1,700.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.1 | 1,700.0 | 4.12× faster |
| 3D vector negation | pre-existing rows | 458.0 | 111.2 | 4.12× faster |
| diff | 1,024 elements | 2,707.0 | 657.0 | 4.12× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 4,097 × 3 | 35,187.5 | 8,537.5 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,360.2 | 572.3 | 4.12× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,650.0 | 400.0 | 4.12× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,567.6 | 864.8 | 4.13× faster |
| Array protocol: contains | 1,024 int64 elements | 2,231.4 | 540.7 | 4.13× faster |
| 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 671,399.5 | 162,551.5 | 4.13× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,695.7 | 1,136.7 | 4.13× faster |
| Arguments: searchsorted right | 8 elements | 1,122.7 | 271.7 | 4.13× faster |
| 2D divide with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,032.8 | 1,943.8 | 4.13× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 42,027.5 | 10,159.5 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.0 | 3,600.0 | 4.14× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 632,424.0 | 152,728.2 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,245.0 | 1,990.0 | 4.14× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,915.6 | 5,289.5 | 4.14× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 907.2 | 218.7 | 4.15× faster |
| array equiv | 1,024 elements | 2,439.5 | 587.7 | 4.15× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 4,097 × 3 | 35,587.5 | 8,562.5 | 4.16× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,877.7 | 1,173.0 | 4.16× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,400.0 | 4.17× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.0 | 1,800.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 402,200.7 | 96,515.0 | 4.17× faster |
| Output reuse: minimum | 8 × 3, float64 | 675.3 | 162.0 | 4.17× faster |
| intp | scalar 1,024 | 362.8 | 87.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.0 | 3,500.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.1 | 1,750.0 | 4.17× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,643.0 | 5,427.0 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,100.0 | 2,900.0 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,100.0 | 2,900.0 | 4.17× faster |
| 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,927.0 | 1,899.5 | 4.17× faster |
| isposinf | 1,024 elements | 2,830.0 | 678.0 | 4.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,380.0 | 570.0 | 4.18× faster |
| vstack | 1,024 elements | 2,882.5 | 690.3 | 4.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,200.0 | 3,400.0 | 4.18× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 11,134.5 | 2,662.5 | 4.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,080.5 | 974.6 | 4.19× faster |
| Arguments: identity dtype | 8 × 8, int64 | 1,788.8 | 426.8 | 4.19× faster |
| array equiv | 3 elements | 1,863.2 | 444.3 | 4.19× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 22,339.1 | 5,322.7 | 4.20× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,908.8 | 1,883.7 | 4.20× faster |
| hstack: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 509,440.0 | 121,300.0 | 4.20× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,244.9 | 5,296.5 | 4.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 999.9 | 4.20× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,395.0 | 2,235.0 | 4.20× faster |
| Output reuse: equal | 8 × 3, float64 | 663.2 | 157.8 | 4.20× faster |
| 3D vector addition | existing row, tuple as right operand | 749.3 | 178.0 | 4.21× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 607,107.8 | 144,198.8 | 4.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,372.7 | 325.8 | 4.21× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,418.5 | 2,471.5 | 4.22× faster |
| positive | 1,024 elements | 810.7 | 192.2 | 4.22× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 491,551.5 | 116,506.7 | 4.22× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 2,200.0 | 4.23× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 3,500.0 | 4.23× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 587,158.0 | 138,596.8 | 4.24× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 587,129.2 | 138,573.8 | 4.24× faster |
| squared length | 128 values, stepped bool | 351.0 | 82.8 | 4.24× faster |
| integer true divide | 3 elements, int64 | 1,028.8 | 242.4 | 4.24× faster |
| Output reuse: maximum | 8 × 3, float64 | 655.7 | 154.5 | 4.24× faster |
| int64 | scalar 3 | 377.0 | 88.8 | 4.25× faster |
| Output reuse: copysign | 8 × 3, float64 | 687.2 | 161.8 | 4.25× faster |
| 2D reflected OR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,640.8 | 2,265.0 | 4.26× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,800.1 | 2,300.0 | 4.26× faster |
| interp.unordered | 3 elements | 1,068.2 | 250.5 | 4.26× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,690.0 | 2,270.0 | 4.27× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,100.0 | 2,600.0 | 4.27× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 22,707.8 | 5,318.4 | 4.27× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,234.0 | 289.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,654.3 | 1,087.9 | 4.28× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,325.5 | 309.8 | 4.28× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 490,324.5 | 114,577.0 | 4.28× faster |
| linalg.det | 32 × 32 | 11,275.0 | 2,632.8 | 4.28× faster |
| trace | 32 × 32 | 1,239.0 | 289.2 | 4.28× faster |
| stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,931.6 | 917.5 | 4.28× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Output reuse: round | 512 × 3, float64 | 1,756.3 | 409.0 | 4.29× faster |
| divmod | 3 elements | 1,160.5 | 270.2 | 4.29× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 576 × 3 | 3,714.0 | 864.0 | 4.30× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 335.9 | 78.1 | 4.30× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,694.3 | 626.3 | 4.30× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.5 | 155.8 | 4.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,480.0 | 1,040.0 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as right operand | 740.2 | 171.7 | 4.31× faster |
| Arguments: unravel index order | 512 coordinates, F order | 13,580.0 | 3,150.0 | 4.31× faster |
| Output reuse: bitwise xor | 99 × 331, int64, column-major input and output | 17,338.3 | 4,018.5 | 4.31× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 493,939.8 | 114,456.0 | 4.32× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 480,491.8 | 111,329.2 | 4.32× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 576 × 3 | 3,736.5 | 865.5 | 4.32× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,729.5 | 863.3 | 4.32× faster |
| operator.right shift | 3 elements | 489.7 | 113.3 | 4.32× faster |
| 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 585,240.5 | 135,306.7 | 4.33× faster |
| integer operator.add | 3 elements, int64 | 479.5 | 110.8 | 4.33× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,359.2 | 314.0 | 4.33× faster |
| clip | 1,024 elements | 2,817.8 | 650.9 | 4.33× faster |
| Arguments: full like dtype | 8 × 3, int64 | 1,442.7 | 333.3 | 4.33× faster |
| cross | 1,024 × 3 | 26,627.5 | 6,147.1 | 4.33× faster |
| integer divide | 3 elements, int64 | 1,048.0 | 241.9 | 4.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 345.3 | 79.7 | 4.33× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 600.0 | 4.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 91,079.2 | 21,004.7 | 4.34× faster |
| 3D vector subtraction | existing row, tuple as right operand | 779.4 | 179.7 | 4.34× faster |
| Output reuse: 2D less with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 584,660.7 | 134,786.2 | 4.34× faster |
| integer operator.bitwise and | 3 elements, int64 | 493.2 | 113.7 | 4.34× faster |
| Output reuse: 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 463,080.7 | 106,670.0 | 4.34× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 402,911.0 | 92,793.2 | 4.34× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,403.1 | 323.0 | 4.34× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,127.7 | 259.4 | 4.35× faster |
| Output reuse: 2D logical or with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,061.5 | 1,624.0 | 4.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 739.9 | 170.1 | 4.35× faster |
| Output reuse: bitwise or | 99 × 331, int64, column-major input and output | 17,341.9 | 3,985.5 | 4.35× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 346.9 | 79.7 | 4.35× faster |
| 2D minimum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 800,444.5 | 183,848.5 | 4.35× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,318.8 | 302.7 | 4.36× faster |
| vstack | 3 elements | 2,156.0 | 494.7 | 4.36× faster |
| 2D divide with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 463,930.2 | 106,386.3 | 4.36× faster |
| operator.xor | 3 elements | 494.9 | 113.4 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,799.9 | 1,100.0 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 512 × 3 × 3 | 11,395.2 | 2,609.5 | 4.37× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,044.5 | 2,527.3 | 4.37× faster |
| Output reuse: bitwise and | 99 × 331, int64, column-major input and output | 17,402.9 | 3,980.5 | 4.37× faster |
| 2D reflected AND | 8 × 12 int64, reversed, scalar 17 | 1,750.0 | 400.0 | 4.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.1 | 1,600.0 | 4.38× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,795.0 | 410.0 | 4.38× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,491.3 | 340.5 | 4.38× faster |
| 2D vector addition | existing row, tuple as right operand | 778.7 | 177.8 | 4.38× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,766.8 | 403.0 | 4.38× faster |
| copysign | 1,024 elements | 2,945.0 | 671.5 | 4.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,100.0 | 2,300.0 | 4.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 1,229.7 | 4.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,412.5 | 321.5 | 4.39× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 329.7 | 75.0 | 4.40× faster |
| Output reuse: 2D less with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 728,789.7 | 165,666.3 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D reflected true division | 8 × 12 int64, contiguous, scalar 17 | 2,200.0 | 500.0 | 4.40× faster |
| coplanar: integer points | 10,000 elements | 114,675.2 | 26,060.5 | 4.40× faster |
| Output reuse: stack: rank 2, bool, column, axis=1 | 576 × 3 | 7,419.3 | 1,686.0 | 4.40× faster |
| integer operator.multiply | 3 elements, int64 | 487.1 | 110.7 | 4.40× faster |
| operator.left shift | 3 elements | 495.0 | 112.5 | 4.40× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 576 × 3 | 3,900.0 | 886.0 | 4.40× faster |
| 2D maximum with irregular reversed broadcast row | 9 by 35,937 × 9, float64/float64 | 802,011.8 | 182,174.0 | 4.40× faster |
| Output reuse: less equal | 8 × 3, float64 | 676.0 | 153.5 | 4.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,850.0 | 1,100.0 | 4.41× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,850.0 | 1,100.0 | 4.41× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,970.0 | 900.0 | 4.41× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,413.7 | 320.3 | 4.41× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,600.0 | 2,400.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| Column-major output: bitwise and | 99 × 331, int64, transposed | 18,008.0 | 4,076.1 | 4.42× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 650,162.3 | 147,009.8 | 4.42× faster |
| operator.xor | 1,024 elements | 1,183.1 | 267.4 | 4.42× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,372.7 | 1,892.0 | 4.43× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 325.0 | 73.4 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: full like array fill | 512 × 3, float64 | 3,500.0 | 790.0 | 4.43× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 649,693.5 | 146,618.5 | 4.43× faster |
| Output reuse: add | 99 × 331, int64, column-major input and output | 17,757.5 | 4,007.3 | 4.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,750.0 | 2,200.0 | 4.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,750.0 | 2,200.0 | 4.43× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,132.0 | 2,511.0 | 4.43× faster |
| integer operator.bitwise or | 3 elements, int64 | 503.9 | 113.6 | 4.43× faster |
| rad2deg | 1,024 elements | 1,970.8 | 444.4 | 4.43× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,517.0 | 567.5 | 4.44× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,160.3 | 2,064.8 | 4.44× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,385.5 | 312.3 | 4.44× faster |
| ravel multi index | 3 elements | 1,219.7 | 274.8 | 4.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 780.6 | 175.7 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| integer operator.less equal | 3 elements, int64 | 488.6 | 109.9 | 4.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 682.5 | 153.5 | 4.45× faster |
| degrees | 1,024 elements | 1,972.9 | 443.4 | 4.45× faster |
| integer operator.subtract | 3 elements, int64 | 487.7 | 109.5 | 4.45× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,354.3 | 303.9 | 4.46× faster |
| norm: rank 2, int64, contiguous, axis=(1,), ord=None | 35,937 × 3 | 914,580.0 | 204,880.0 | 4.46× faster |
| integer operator.less | 3 elements, int64 | 491.4 | 110.0 | 4.47× faster |
| interp | 3 elements | 1,095.8 | 245.3 | 4.47× faster |
| identity | 2 × 2 | 1,599.5 | 357.8 | 4.47× faster |
| 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 338,145.5 | 75,614.0 | 4.47× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,790.0 | 400.0 | 4.47× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,474.7 | 329.5 | 4.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,711.7 | 1,275.8 | 4.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,891.8 | 1,315.6 | 4.48× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 63,960.0 | 14,278.0 | 4.48× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 336,684.0 | 75,094.5 | 4.48× faster |
| Output reuse: 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 338,317.0 | 75,455.3 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,145.7 | 255.5 | 4.48× faster |
| Column-major output: bitwise xor | 99 × 331, int64, transposed | 18,741.1 | 4,177.8 | 4.49× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,755.0 | 1,060.0 | 4.49× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,417.2 | 538.7 | 4.49× faster |
| Column-major output: bitwise or | 99 × 331, int64, transposed | 17,657.1 | 3,931.3 | 4.49× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 7,369.2 | 1,640.8 | 4.49× faster |
| identity | 32 × 32 | 2,074.7 | 461.8 | 4.49× faster |
| Output reuse: stack: rank 2, bool, column, axis=2 | 576 × 3 | 7,540.4 | 1,677.2 | 4.50× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,215.6 | 270.3 | 4.50× faster |
| allclose | 1,024 elements | 23,036.2 | 5,121.3 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,200.1 | 1,600.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,427.3 | 983.2 | 4.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,143.4 | 253.9 | 4.50× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 936.5 | 207.8 | 4.51× faster |
| copy | 1,024 elements | 913.7 | 202.5 | 4.51× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,170.7 | 259.4 | 4.51× faster |
| intp | scalar 3 | 381.5 | 84.5 | 4.51× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,750.0 | 830.0 | 4.52× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,485.0 | 550.0 | 4.52× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,745.0 | 1,050.0 | 4.52× faster |
| Output reuse: greater | 8 × 3, float64 | 676.7 | 149.7 | 4.52× faster |
| integer operator.equal | 3 elements, int64 | 498.1 | 110.1 | 4.53× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,152.7 | 254.7 | 4.53× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,310.0 | 2,940.0 | 4.53× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,256.5 | 1,823.0 | 4.53× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,560.7 | 1,890.0 | 4.53× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,415.6 | 312.5 | 4.53× faster |
| 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 442,372.5 | 97,638.8 | 4.53× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 4,097 × 3 | 40,550.0 | 8,950.0 | 4.53× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 64,203.5 | 14,168.0 | 4.53× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 26,117.4 | 5,762.3 | 4.53× faster |
| integer operator.not equal | 3 elements, int64 | 496.5 | 109.5 | 4.53× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 10,188.8 | 2,244.2 | 4.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,932.4 | 4,387.9 | 4.54× faster |
| Output reuse: less | 8 × 3, float64 | 690.5 | 152.0 | 4.54× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 19,633.2 | 4,321.5 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,150.0 | 253.1 | 4.54× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,435.5 | 315.6 | 4.55× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 25,168.0 | 5,531.0 | 4.55× faster |
| integer operator.greater | 3 elements, int64 | 497.7 | 109.4 | 4.55× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,442.0 | 316.5 | 4.56× faster |
| integer operator.greater equal | 3 elements, int64 | 499.6 | 109.4 | 4.57× faster |
| 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,010.0 | 1,753.2 | 4.57× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,039.3 | 1,321.2 | 4.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,400.1 | 4,900.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D less with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 335,805.7 | 73,417.5 | 4.57× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 4,097 × 3 | 40,675.0 | 8,887.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,155.5 | 252.3 | 4.58× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,760.0 | 820.0 | 4.59× faster |
| Output reuse: 2D logical and with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 431,446.0 | 94,064.7 | 4.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,462.9 | 318.8 | 4.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,487.5 | 977.7 | 4.59× faster |
| Array method: any | 3 elements | 1,695.3 | 368.8 | 4.60× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 348.4 | 75.8 | 4.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,446.2 | 314.5 | 4.60× faster |
| 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,752.5 | 2,772.0 | 4.60× faster |
| around | 1,024 elements | 1,747.5 | 379.7 | 4.60× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,210.0 | 2,870.0 | 4.60× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 18,248.0 | 3,964.2 | 4.60× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,847.8 | 1,704.0 | 4.61× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,094.5 | 1,754.0 | 4.61× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,168.7 | 253.1 | 4.62× faster |
| int64 | scalar 1,024 | 407.8 | 88.2 | 4.62× faster |
| integer positive | 1,024 elements, int64 | 951.1 | 205.7 | 4.62× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 748.6 | 161.6 | 4.63× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 18,339.1 | 3,957.3 | 4.63× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,865.7 | 618.3 | 4.64× faster |
| Output reuse: 2D less with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,055.0 | 1,306.3 | 4.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,471.1 | 317.2 | 4.64× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 576 × 2 × 3 × 3 | 50,969.0 | 10,985.0 | 4.64× faster |
| 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,083.8 | 1,741.3 | 4.64× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,175.4 | 253.1 | 4.64× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,309,965.5 | 282,100.3 | 4.64× faster |
| Arguments: fromiter count | 512 Python integers | 9,010.0 | 1,940.0 | 4.64× faster |
| 2D vector addition | existing row, tuple as left operand | 772.7 | 166.4 | 4.64× faster |
| Column-major output: add | 99 × 331, int64, transposed | 19,023.3 | 4,093.3 | 4.65× faster |
| trace | 1 × 3 | 1,221.2 | 262.8 | 4.65× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 3, float64/float64 | 10,160.5 | 2,184.3 | 4.65× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,800.1 | 4,900.0 | 4.65× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 18,663.1 | 4,007.8 | 4.66× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,173.8 | 252.0 | 4.66× faster |
| round | 1,024 elements | 1,518.6 | 325.8 | 4.66× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 773.9 | 165.9 | 4.66× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,510.5 | 538.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,799.9 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,900.0 | 4,900.0 | 4.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,000.0 | 4,700.0 | 4.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,834.0 | 1,245.7 | 4.68× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,398.4 | 298.4 | 4.69× faster |
| 2D vector subtraction | existing row, tuple as left operand | 788.6 | 168.2 | 4.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,571.1 | 1,401.6 | 4.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,750.1 | 4,850.0 | 4.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,380.5 | 294.1 | 4.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,500.0 | 5,000.0 | 4.70× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,255.6 | 267.1 | 4.70× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 512 × 3 × 3 | 11,733.3 | 2,495.2 | 4.70× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 137,982.0 | 29,330.5 | 4.70× faster |
| prod | 1,024 elements | 2,347.0 | 498.7 | 4.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 784.8 | 166.7 | 4.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,177.7 | 250.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,599.9 | 1,400.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 4, float64/float64 | 9,703.5 | 2,057.0 | 4.72× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 24,611.7 | 5,215.1 | 4.72× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,449.8 | 2,213.2 | 4.72× faster |
| Output reuse: mean | 512 × 3, float64 | 10,728.5 | 2,270.5 | 4.73× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,930.0 | 620.0 | 4.73× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,651.5 | 1,825.5 | 4.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,600.0 | 5,400.0 | 4.74× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 576 × 2 | 5,927.5 | 1,250.0 | 4.74× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 488,785.2 | 103,047.5 | 4.74× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 772,257.2 | 162,760.5 | 4.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,249.9 | 4,899.9 | 4.74× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,175.4 | 247.7 | 4.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,661.7 | 1,403.5 | 4.75× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 576 × 2 | 5,926.0 | 1,248.5 | 4.75× faster |
| 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,185.0 | 2,356.2 | 4.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,223.8 | 257.8 | 4.75× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 576 × 2 × 3 × 3 | 8,689.5 | 1,830.5 | 4.75× faster |
| stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,130.0 | 659.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,650.0 | 1,400.0 | 4.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,600.0 | 1,600.0 | 4.75× faster |
| Output reuse: stack: rank 2, float64, column, axis=1 | 576 × 3 | 7,545.6 | 1,587.7 | 4.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,755.0 | 1,000.0 | 4.76× faster |
| stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,196.0 | 672.0 | 4.76× faster |
| Output reuse: stack: rank 2, int64, column, axis=1 | 576 × 3 | 7,480.7 | 1,571.9 | 4.76× faster |
| 3D vector subtraction | existing row, tuple as left operand | 827.5 | 173.8 | 4.76× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,767.0 | 3,100.8 | 4.76× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 576 × 2 × 3 × 3 | 50,996.5 | 10,704.0 | 4.76× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,807.4 | 589.1 | 4.77× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 25,750.0 | 5,400.0 | 4.77× faster |
| full | 3 elements | 795.2 | 166.8 | 4.77× faster |
| 2D divide with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,808.5 | 1,637.2 | 4.77× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 75,006.5 | 15,714.5 | 4.77× faster |
| full like | 3 elements | 1,059.5 | 221.7 | 4.78× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 576 × 3 | 12,305.0 | 2,574.5 | 4.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,572.0 | 4,094.8 | 4.78× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,801.0 | 2,257.3 | 4.79× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,178.0 | 1,917.3 | 4.79× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 792.4 | 165.5 | 4.79× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,820.0 | 380.0 | 4.79× faster |
| 2D divide with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 906,247.2 | 189,063.7 | 4.79× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 782,203.0 | 163,093.0 | 4.80× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,879.3 | 1,225.8 | 4.80× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 576 × 3 × 3 | 38,562.5 | 8,029.5 | 4.80× faster |
| Output reuse: stack: rank 2, float64, column, axis=0 | 576 × 3 | 7,217.5 | 1,501.8 | 4.81× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,980.0 | 1,660.0 | 4.81× faster |
| Arguments: ones dtype | 8 × 3, int64 | 1,077.3 | 224.0 | 4.81× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 576 × 3 × 3 | 36,688.0 | 7,627.5 | 4.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,700.1 | 1,600.0 | 4.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 26,000.0 | 5,400.0 | 4.81× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 822.4 | 170.6 | 4.82× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 559,435.3 | 115,795.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,899.9 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| where: repeated mask, rank 2, width 3, float, float scalar, packed, array first | 4,097 × 3 | 27,162.5 | 5,612.5 | 4.84× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,312.5 | 271.1 | 4.84× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 26,150.0 | 5,400.0 | 4.84× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 10,005.5 | 2,064.8 | 4.85× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 67,145.5 | 13,852.7 | 4.85× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 558,761.5 | 115,159.2 | 4.85× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,421.9 | 293.0 | 4.85× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 37,937.5 | 7,812.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,399.9 | 700.0 | 4.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 158,739.0 | 32,668.0 | 4.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 20,295.3 | 4,175.8 | 4.86× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,945.7 | 810.5 | 4.87× faster |
| Output reuse: stack: rank 2, int64, column, axis=0 | 576 × 3 | 7,261.4 | 1,491.2 | 4.87× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,584.0 | 1,557.2 | 4.87× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,323.8 | 4,170.3 | 4.87× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,578.5 | 323.8 | 4.88× faster |
| 3D vector addition | existing row, tuple as left operand | 825.2 | 169.1 | 4.88× faster |
| concatenate: rank 2, bool, stepped, axis=1 | 35,937 × 2 | 307,520.0 | 62,900.0 | 4.89× faster |
| where: repeated mask, rank 3, width 3, float, int scalar, packed, array first | 4,097 × 3 × 3 | 77,600.0 | 15,866.6 | 4.89× faster |
| stack: rank 1, bool, reversed, axis=1 | 576 elements | 3,121.0 | 638.0 | 4.89× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,868.8 | 585.9 | 4.90× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,000.0 | 4.90× faster |
| fromiter | 1,024 elements | 18,329.0 | 3,734.3 | 4.91× faster |
| 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 10,878.7 | 2,214.5 | 4.91× faster |
| Arguments: allclose equal nan | 512 × 3, float64 | 26,115.0 | 5,315.0 | 4.91× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 12,523.0 | 2,548.5 | 4.91× faster |
| stack | 1,024 elements | 3,217.9 | 654.6 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,198.4 | 243.8 | 4.92× faster |
| stack: rank 1, int64, reversed, axis=1 | 576 elements | 3,365.0 | 684.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,399.9 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| stack: rank 1, bool, contiguous, axis=1 | 576 elements | 3,141.0 | 638.0 | 4.92× faster |
| Output reuse: stack: rank 1, int64, reversed, axis=0 | 576 elements | 3,161.0 | 642.0 | 4.92× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 157,173.3 | 31,895.0 | 4.93× faster |
| where: repeated mask, rank 2, width 3, float, int scalar, packed, array first | 4,097 × 3 | 27,425.0 | 5,562.5 | 4.93× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 2 × 3 × 3 | 29,479.0 | 5,977.5 | 4.93× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 14,994.5 | 3,038.5 | 4.93× faster |
| full | 1,024 elements | 1,048.7 | 212.5 | 4.94× faster |
| concatenate: rank 2, bool, contiguous, axis=1 | 35,937 × 2 | 308,140.0 | 62,360.0 | 4.94× faster |
| 2D less with broadcast row | 35,937 × 2, float64/float64 | 149,543.5 | 30,211.2 | 4.95× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,203.1 | 243.0 | 4.95× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 157,515.5 | 31,801.0 | 4.95× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 156,262.7 | 31,508.0 | 4.96× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 2,500.0 | 4.96× faster |
| full like | 1,024 elements | 1,351.8 | 272.5 | 4.96× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,877.0 | 1,586.2 | 4.97× faster |
| isclose | 1,024 elements | 20,420.7 | 4,108.3 | 4.97× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,878.8 | 579.0 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 839.5 | 168.8 | 4.97× faster |
| stack: rank 1, bool, column, axis=1 | 576 elements | 3,175.0 | 638.0 | 4.98× faster |
| Output reuse: stack: rank 1, float64, reversed, axis=0 | 576 elements | 3,192.0 | 641.0 | 4.98× faster |
| stack: rank 1, float64, reversed, axis=1 | 576 elements | 3,413.0 | 685.0 | 4.98× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 856,696.0 | 171,926.7 | 4.98× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,257.8 | 252.3 | 4.98× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,276.2 | 2,863.5 | 4.99× faster |
| Column-major output: add | 128 × 256, int64, transposed | 19,897.7 | 3,988.3 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,999.9 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| in-place add | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place multiply | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 499.9 | 5.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,185.9 | 237.1 | 5.00× faster |
| where: repeated mask, rank 3, width 3, float, float scalar, packed, array first | 4,097 × 3 × 3 | 75,033.3 | 15,000.0 | 5.00× faster |
| 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,504.8 | 1,699.7 | 5.00× faster |
| vecdot | 3 elements | 935.8 | 187.0 | 5.00× faster |
| unique: return index | 512 elements | 16,465.0 | 3,290.0 | 5.00× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,668.8 | 1,730.0 | 5.01× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,973.8 | 792.2 | 5.02× faster |
| stack: rank 1, int64, column, axis=1 | 576 elements | 3,256.0 | 649.0 | 5.02× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 473,570.3 | 94,270.3 | 5.02× faster |
| stack: rank 1, int64, inner step, axis=1 | 576 elements | 3,445.0 | 685.0 | 5.03× faster |
| stack: rank 1, float64, inner step, axis=1 | 576 elements | 3,440.0 | 684.0 | 5.03× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,756.2 | 3,928.2 | 5.03× faster |
| norm: rank 4, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 9,913,940.0 | 1,970,200.0 | 5.03× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 473,873.5 | 94,107.0 | 5.04× faster |
| stack: rank 1, float64, contiguous, axis=1 | 576 elements | 3,255.0 | 646.0 | 5.04× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 148,776.8 | 29,523.5 | 5.04× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,257.7 | 1,440.0 | 5.04× faster |
| norm: rank 3, float64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 4,861,520.0 | 964,520.0 | 5.04× faster |
| stack: rank 1, bool, inner step, axis=1 | 576 elements | 3,227.0 | 640.0 | 5.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,700.1 | 4,700.0 | 5.04× faster |
| 2D minimum with broadcast row | 35,937 × 4, float64/float64 | 396,399.5 | 78,567.0 | 5.05× faster |
| moveaxis | 1 × 3 | 2,258.3 | 447.2 | 5.05× faster |
| moveaxis | 16 × 64 | 2,299.0 | 454.7 | 5.06× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=2 | 35,937 elements | 170,400.0 | 33,680.0 | 5.06× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,814.3 | 1,543.5 | 5.06× faster |
| stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 36,262.5 | 7,162.5 | 5.06× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,289.8 | 1,637.0 | 5.06× faster |
| integer operator.positive | 1,024 elements, int64 | 955.1 | 188.5 | 5.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,608.5 | 1,106.7 | 5.07× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 4,097 × 3 | 37,500.0 | 7,400.0 | 5.07× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 582,739.3 | 114,979.2 | 5.07× faster |
| stack: rank 1, float64, column, axis=1 | 576 elements | 3,239.0 | 639.0 | 5.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,845.7 | 1,153.1 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 650.0 | 5.08× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,200.0 | 2,600.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.1 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,600.1 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.1 | 1,300.0 | 5.08× faster |
| broadcast to | 1,024 elements | 2,229.7 | 438.8 | 5.08× faster |
| all | 1,024 elements | 3,518.2 | 692.0 | 5.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,586.5 | 1,098.7 | 5.08× faster |
| stack: rank 2, int64, contiguous, axis=1 | 4,097 × 3 | 37,262.5 | 7,325.0 | 5.09× faster |
| stack: rank 1, int64, contiguous, axis=1 | 576 elements | 3,288.0 | 645.0 | 5.10× faster |
| 2D divide with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 705,789.5 | 138,424.5 | 5.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,848.7 | 362.5 | 5.10× faster |
| nonzero | 1,024 elements | 4,345.3 | 850.3 | 5.11× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 151,019.5 | 29,541.0 | 5.11× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 576 × 3 × 3 | 28,018.0 | 5,479.5 | 5.11× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,404.5 | 1,838.0 | 5.12× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,112.0 | 217.2 | 5.12× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 242,365.5 | 47,330.5 | 5.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,877.8 | 1,535.0 | 5.13× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,099.9 | 4,500.0 | 5.13× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,495.0 | 1,265.0 | 5.13× faster |
| broadcast to | 3 elements | 2,175.2 | 423.5 | 5.14× faster |
| hstack | 1,024 elements | 2,362.7 | 459.6 | 5.14× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 734.0 | 142.7 | 5.14× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 26,000.0 | 5,050.0 | 5.15× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 582,179.7 | 113,036.0 | 5.15× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 576 × 3 × 3 | 28,196.0 | 5,472.5 | 5.15× faster |
| 2D minimum with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,041.8 | 2,723.5 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,304.5 | 4,315.7 | 5.17× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 9,059.2 | 1,752.2 | 5.17× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 2,900.0 | 5.17× faster |
| matmul | 3 elements | 963.4 | 186.2 | 5.17× faster |
| Output reuse: stack: rank 2, int64, column, axis=2 | 576 × 3 | 8,143.9 | 1,573.7 | 5.18× faster |
| flatnonzero | 1,024 elements | 4,824.8 | 932.2 | 5.18× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,521.0 | 2,804.2 | 5.18× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,500.0 | 2,800.0 | 5.18× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 611,069.3 | 117,991.3 | 5.18× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 611,841.0 | 118,060.7 | 5.18× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,099.5 | 15,838.5 | 5.18× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 25,328.2 | 4,884.5 | 5.19× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,902.0 | 1,520.7 | 5.20× faster |
| Output reuse: stack: rank 2, float64, column, axis=2 | 576 × 3 | 8,278.9 | 1,593.0 | 5.20× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 178,290.3 | 34,293.5 | 5.20× faster |
| norm: rank 1, int64, reversed, axis=None, ord=2 | 35,937 elements | 172,220.0 | 33,120.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,000.0 | 5.20× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.2 | 145.7 | 5.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,499.9 | 4,500.0 | 5.22× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 92,775.3 | 17,763.5 | 5.22× faster |
| norm: rank 1, int64, reversed, axis=None, ord=1 | 576 elements | 3,474.5 | 664.5 | 5.23× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 59,403.0 | 11,359.0 | 5.23× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,300.0 | 4,450.0 | 5.24× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 576 × 2 | 6,275.0 | 1,196.5 | 5.24× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,250.0 | 1,000.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 800.0 | 5.25× faster |
| in-place bitwise and | 3 elements | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 93,331.5 | 17,777.0 | 5.25× faster |
| Output reuse: 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,061.0 | 1,535.0 | 5.25× faster |
| 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,383.5 | 1,594.7 | 5.26× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 576 × 2 | 6,149.5 | 1,169.5 | 5.26× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,999.9 | 5.27× faster |
| outer | 1,024 elements | 15,661.3 | 2,972.3 | 5.27× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 17,828.9 | 3,382.0 | 5.27× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 9, float64/float64 | 13,000.3 | 2,465.5 | 5.27× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 18,101.7 | 3,428.8 | 5.28× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,818.0 | 533.6 | 5.28× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,156.3 | 218.7 | 5.29× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 77,347.0 | 14,616.3 | 5.29× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,900.0 | 3,000.0 | 5.30× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,068.3 | 1,520.2 | 5.31× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,654.7 | 311.7 | 5.31× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 18,322.1 | 3,449.7 | 5.31× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,947.2 | 554.2 | 5.32× faster |
| concatenate: rank 2, float64, stepped, axis=1 | 576 × 2 | 6,298.5 | 1,184.0 | 5.32× faster |
| norm: rank 3, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,317,980.0 | 999,400.0 | 5.32× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=fro | 35,937 × 3 | 231,440.0 | 43,480.0 | 5.32× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 3, float64/float64 | 9,336.8 | 1,754.0 | 5.32× faster |
| meshgrid | two 32-element vectors | 14,137.3 | 2,655.2 | 5.32× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| in-place subtract | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| broadcast shapes | 3 elements | 1,318.0 | 247.0 | 5.34× faster |
| stack: rank 1, int64, column, axis=0 | 576 elements | 2,938.0 | 550.0 | 5.34× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,390.7 | 1,757.2 | 5.34× faster |
| broadcast shapes | 1,024 elements | 1,288.2 | 241.0 | 5.35× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,737.8 | 1,072.5 | 5.35× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,690.0 | 1,250.0 | 5.35× faster |
| Arguments: unique equal nan | 512 elements | 13,920.0 | 2,600.0 | 5.35× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,530.0 | 1,590.5 | 5.36× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 796,558.5 | 148,413.2 | 5.37× faster |
| Output reuse: logical and: int64 / int scalar first | 576 elements | 2,386.8 | 444.5 | 5.37× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,951.2 | 2,970.0 | 5.37× faster |
| 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,052.2 | 1,498.5 | 5.37× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,656.5 | 1,424.8 | 5.37× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 670,894.0 | 124,742.3 | 5.38× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 2,900.0 | 5.38× faster |
| Array protocol: repr | 1,024 int64 elements | 33,021.0 | 6,136.0 | 5.38× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 576 × 2 | 6,298.5 | 1,170.0 | 5.38× faster |
| fabs | 1,024 elements | 2,393.5 | 444.5 | 5.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,828.5 | 1,081.6 | 5.39× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,084.5 | 1,499.0 | 5.39× faster |
| stack: rank 1, float64, column, axis=0 | 576 elements | 2,974.0 | 551.0 | 5.40× faster |
| Output reuse: stack: rank 1, float64, column, axis=0 | 576 elements | 2,905.0 | 538.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,699.9 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 499.9 | 5.40× faster |
| 2D divide with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,405.8 | 1,556.3 | 5.40× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 576 × 3 | 13,890.0 | 2,571.0 | 5.40× faster |
| stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,986.0 | 552.0 | 5.41× faster |
| 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,960.8 | 1,101.7 | 5.41× faster |
| 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 13,648.8 | 2,522.5 | 5.41× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 763.2 | 141.0 | 5.41× faster |
| Arguments: ones dtype | 512 × 3, int64 | 1,570.0 | 290.0 | 5.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| Arguments: index range | 512 × 3, float64 | 29,715.0 | 5,485.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,167.2 | 1,137.5 | 5.42× faster |
| Arguments: nanmin keepdims | 512 × 3, float64 | 21,100.0 | 3,890.0 | 5.42× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 2,999.9 | 5.43× faster |
| norm: rank 4, float64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,634,200.0 | 1,955,740.0 | 5.44× faster |
| logical and: int64 / int scalar first | 576 elements | 2,349.2 | 432.0 | 5.44× faster |
| Arguments: nanmax keepdims | 512 × 3, float64 | 21,190.0 | 3,890.0 | 5.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,165.0 | 580.0 | 5.46× faster |
| logical and: int64 / int scalar | 576 elements | 2,372.3 | 434.3 | 5.46× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,800.0 | 5.46× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,300.0 | 1,700.0 | 5.47× faster |
| searchsorted | 3 elements | 1,094.7 | 200.0 | 5.47× faster |
| 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,087.5 | 1,659.0 | 5.48× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 35,937 × 3 | 615,540.0 | 112,280.0 | 5.48× faster |
| hypot | 1,024 elements | 4,956.0 | 902.6 | 5.49× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,705.5 | 310.2 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,600.1 | 1,200.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.1 | 1,200.0 | 5.50× faster |
| in-place add | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place subtract | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place true divide | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place mod | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place left shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,378.9 | 1,159.8 | 5.50× faster |
| Array method: mean | 1,024 elements | 2,846.3 | 517.0 | 5.51× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 144,064.5 | 26,159.0 | 5.51× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 716.7 | 130.0 | 5.51× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 576 × 3 × 3 | 17,357.5 | 3,141.0 | 5.53× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,400.0 | 1,700.0 | 5.53× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,163.7 | 1,114.1 | 5.53× faster |
| 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,090.8 | 1,100.5 | 5.53× faster |
| stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,912.0 | 526.0 | 5.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,635.9 | 4,080.9 | 5.55× faster |
| Output reuse: right shift | 8 × 3, int64 | 796.7 | 143.0 | 5.57× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 8, float64/float64 | 11,154.7 | 2,000.2 | 5.58× faster |
| norm: rank 1, int64, contiguous, axis=None, ord=1 | 576 elements | 3,629.0 | 650.0 | 5.58× faster |
| Output reuse: stack: rank 1, float64, contiguous, axis=0 | 576 elements | 2,867.0 | 513.0 | 5.59× faster |
| integer operator.matmul | 3 elements, int64 | 924.8 | 165.2 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: index range | 8 × 3, float64 | 2,445.2 | 436.5 | 5.60× faster |
| 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,281.7 | 1,478.0 | 5.60× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,909.0 | 4,087.9 | 5.60× faster |
| repeat | 3 elements | 1,023.0 | 182.2 | 5.61× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,856.8 | 1,932.5 | 5.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 512 × 1, float64/float64 | 11,088.3 | 1,973.5 | 5.62× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,982.8 | 708.6 | 5.62× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 75,725.0 | 13,471.0 | 5.62× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 8, float64/float64 | 10,261.5 | 1,824.0 | 5.63× faster |
| integer operator.true divide | 3 elements, int64 | 1,076.3 | 191.0 | 5.64× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,695.7 | 4,026.2 | 5.64× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,088.7 | 4,085.2 | 5.65× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,978.9 | 4,061.3 | 5.66× faster |
| interp | 1,024 elements | 8,223.2 | 1,453.2 | 5.66× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 63,409.2 | 11,192.8 | 5.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,835.2 | 676.6 | 5.67× faster |
| argmin | 3 elements | 1,046.3 | 184.2 | 5.68× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 512 × 1, float64/float64 | 13,593.5 | 2,393.3 | 5.68× faster |
| zeros like: dtype=bool | 8 elements | 1,250.0 | 220.0 | 5.68× faster |
| Output reuse: stack: rank 1, int64, column, axis=0 | 576 elements | 2,856.0 | 502.0 | 5.69× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 23,028.9 | 4,046.5 | 5.69× faster |
| Output reuse: logical and: int64 / int scalar | 576 elements | 2,457.8 | 431.0 | 5.70× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,260.0 | 1,445.3 | 5.72× faster |
| argmax | 3 elements | 1,108.0 | 193.8 | 5.72× faster |
| 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,052.0 | 1,406.5 | 5.72× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 3,000.0 | 5.73× faster |
| indices | 32 × 32 | 4,384.7 | 764.2 | 5.74× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,275.0 | 570.0 | 5.75× faster |
| Output reuse: 2D maximum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,905.5 | 1,375.5 | 5.75× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 9,868.0 | 1,716.3 | 5.75× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 10,482.5 | 1,820.0 | 5.76× faster |
| Output reuse: stack: rank 1, int64, contiguous, axis=0 | 576 elements | 2,840.0 | 493.0 | 5.76× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,037.9 | 700.8 | 5.76× faster |
| Output reuse: left shift | 8 × 3, int64 | 775.0 | 134.5 | 5.76× faster |
| Arguments: nansum keepdims | 512 × 3, float64 | 12,975.0 | 2,250.0 | 5.77× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 576 elements | 2,662.5 | 461.5 | 5.77× faster |
| where | 3 elements | 1,090.7 | 188.9 | 5.77× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,080.2 | 1,399.2 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,200.0 | 900.0 | 5.78× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 9,470.8 | 1,636.7 | 5.79× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 496,927.0 | 85,800.2 | 5.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 510,196.2 | 87,956.3 | 5.80× faster |
| 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 6,207.0 | 1,068.7 | 5.81× faster |
| left shift | 1,024 elements | 1,499.9 | 258.2 | 5.81× faster |
| right shift | 1,024 elements | 1,944.2 | 334.6 | 5.81× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 511,215.3 | 87,987.5 | 5.81× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 576 elements | 2,711.0 | 466.0 | 5.82× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,262.8 | 217.0 | 5.82× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,941.8 | 677.3 | 5.82× faster |
| random.randint | 1,024 elements | 12,615.8 | 2,164.0 | 5.83× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 600.0 | 5.83× faster |
| argsort | 3 elements, non-monotonic | 1,305.2 | 223.7 | 5.83× faster |
| linspace: dtype=int64 | 512 samples | 8,350.0 | 1,430.0 | 5.84× faster |
| take | 3 elements | 1,096.7 | 186.7 | 5.87× faster |
| Output reuse: invert | 99 × 331, int64, column-major input and output | 16,914.4 | 2,877.1 | 5.88× faster |
| 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,221.2 | 1,057.0 | 5.89× faster |
| 2D vector cross product | pre-existing rows | 471.6 | 79.9 | 5.90× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 819.3 | 138.7 | 5.90× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,100.0 | 5.91× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 4, float64/float64 | 7,925.3 | 1,340.5 | 5.91× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,207.0 | 1,388.0 | 5.91× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 838,201.0 | 141,721.7 | 5.91× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 154,378.5 | 26,063.5 | 5.92× faster |
| Output reuse: 2D add with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 5,745.0 | 968.2 | 5.93× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,186.3 | 2,385.8 | 5.95× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,689,360.0 | 451,960.0 | 5.95× faster |
| 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,800.2 | 1,308.5 | 5.96× faster |
| stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 8,107.0 | 1,359.6 | 5.96× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,425.0 | 574.0 | 5.97× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,400.0 | 12,605.0 | 5.98× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 749.0 | 125.0 | 5.99× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,599.9 | 600.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,599.9 | 1,100.0 | 6.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.1 | 1,100.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,520.0 | 4,920.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,299.9 | 549.9 | 6.00× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 20,465.7 | 3,407.5 | 6.01× faster |
| Arguments: randint dtype | 512 Boolean elements | 6,550.0 | 1,090.0 | 6.01× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 81,012.0 | 13,448.0 | 6.02× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,861.2 | 474.5 | 6.03× faster |
| Output reuse: radians | 512 × 3, float64 | 2,707.0 | 448.8 | 6.03× faster |
| 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,298.8 | 1,375.5 | 6.03× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,050.0 | 1,500.0 | 6.03× faster |
| norm: rank 2, bool, reversed, axis=None, ord=fro | 35,937 × 3 | 242,940.0 | 40,220.0 | 6.04× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 551,028.8 | 91,225.0 | 6.04× faster |
| sum | 1,024 elements | 1,746.0 | 288.9 | 6.04× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,875.2 | 2,130.0 | 6.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,650.0 | 1,100.0 | 6.05× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,893.8 | 1,304.7 | 6.05× faster |
| Output reuse: 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 742,028.7 | 122,601.5 | 6.05× faster |
| Arguments: take clip | 512 × 3, float64 | 6,210.0 | 1,025.0 | 6.06× faster |
| Output reuse: 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 458,443.0 | 75,666.8 | 6.06× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 11,391.0 | 1,879.0 | 6.06× faster |
| Output reuse: stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 7,784.2 | 1,282.5 | 6.07× faster |
| stack: rank 2, float64, contiguous, axis=1 | 576 × 3 | 8,107.0 | 1,335.1 | 6.07× faster |
| 2D divide with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 456,597.5 | 75,180.7 | 6.07× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,123.3 | 1,007.7 | 6.08× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,060.5 | 2,312.0 | 6.08× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 468,903.3 | 77,037.5 | 6.09× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 3,300.0 | 6.09× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 75,335.0 | 12,365.0 | 6.09× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 400,191.8 | 65,679.7 | 6.09× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 576 × 3 | 12,315.0 | 2,020.0 | 6.10× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,245.0 | 4,960.0 | 6.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,300.0 | 3,000.0 | 6.10× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,900.0 | 6.10× faster |
| Output reuse: 2D maximum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 473,297.5 | 77,510.7 | 6.11× faster |
| Output reuse: stack: rank 2, int64, contiguous, axis=1 | 576 × 3 | 7,973.7 | 1,303.5 | 6.12× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 550,735.5 | 90,021.0 | 6.12× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,069.0 | 1,318.7 | 6.12× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 10,045.0 | 1,640.5 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 1,500.0 | 6.13× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 1 by 512 × 3, float64/float64 | 5,856.5 | 953.7 | 6.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,564.5 | 254.7 | 6.14× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,993,880.0 | 323,960.0 | 6.15× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 756.0 | 122.8 | 6.16× faster |
| norm: rank 2, bool, contiguous, axis=(1,), ord=None | 576 × 3 | 12,293.0 | 1,995.0 | 6.16× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,937,060.0 | 638,860.0 | 6.16× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,500.0 | 3,000.0 | 6.17× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,320.0 | 2,970.0 | 6.17× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 743.5 | 120.5 | 6.17× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,488.2 | 1,374.5 | 6.18× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,150.0 | 510.0 | 6.18× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 2,800.0 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,800.1 | 1,100.0 | 6.18× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,234.0 | 523.0 | 6.18× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,423.5 | 714.8 | 6.19× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 164,251.2 | 26,505.8 | 6.20× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,099.9 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,300.0 | 1,500.0 | 6.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,175.0 | 1,800.0 | 6.21× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 395,275.0 | 63,585.0 | 6.22× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,345.0 | 1,020.0 | 6.22× faster |
| ravel multi index | 1,024 elements | 6,472.2 | 1,039.8 | 6.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,700.0 | 3,000.0 | 6.23× faster |
| stack | 3 elements | 2,453.7 | 393.6 | 6.23× faster |
| 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,969.5 | 1,277.8 | 6.24× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 512 × 1, float64/float64 | 8,346.3 | 1,337.5 | 6.24× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 16,973.9 | 2,718.2 | 6.24× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,499.9 | 400.0 | 6.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| Output reuse: stack | 8 × 3, float64 | 2,877.0 | 459.8 | 6.26× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,400.0 | 3,100.0 | 6.26× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,594.5 | 254.7 | 6.26× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,150.0 | 10,885.0 | 6.26× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,174.3 | 666.5 | 6.26× faster |
| zeros like: dtype=int | 8 elements | 1,190.0 | 190.0 | 6.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,334.4 | 372.7 | 6.26× faster |
| norm: rank 3, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,580,860.0 | 889,540.0 | 6.27× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,184.2 | 507.0 | 6.28× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 576 × 3 | 12,443.5 | 1,980.0 | 6.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 500.0 | 6.30× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 802,944.8 | 127,402.3 | 6.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 800.0 | 6.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,359.0 | 373.0 | 6.32× faster |
| norm: rank 2, bool, reversed, axis=(1,), ord=None | 35,937 × 3 | 907,060.0 | 143,380.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,631.3 | 257.8 | 6.33× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 4, float64/float64 | 8,357.7 | 1,320.3 | 6.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,426.2 | 857.0 | 6.33× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 21,550.0 | 3,400.0 | 6.34× faster |
| norm: rank 4, int64, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,094,480.0 | 1,749,100.0 | 6.34× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,118.0 | 333.7 | 6.35× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,910.5 | 772.7 | 6.36× faster |
| expand dims | 3 elements | 1,374.2 | 216.0 | 6.36× faster |
| Output reuse: 2D minimum with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,739.0 | 1,214.2 | 6.37× faster |
| expand dims | 1,024 elements | 1,379.3 | 216.2 | 6.38× faster |
| 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,959.8 | 1,246.8 | 6.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,117.2 | 957.8 | 6.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,823.5 | 1,223.3 | 6.40× faster |
| concatenate: rank 2, int64, stepped, axis=1 | 35,937 × 2 | 519,440.0 | 81,180.0 | 6.40× faster |
| array | 1,024 elements | 36,244.0 | 5,664.3 | 6.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,652.7 | 258.2 | 6.40× faster |
| linspace: dtype=bool | 512 samples | 7,620.0 | 1,190.0 | 6.40× faster |
| zeros like: dtype=int | 512 elements | 1,410.0 | 220.0 | 6.41× faster |
| zeros like: dtype=float | 512 elements | 1,410.0 | 220.0 | 6.41× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,874.5 | 604.2 | 6.41× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 5,793,140.0 | 901,380.0 | 6.43× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,909.5 | 1,386.0 | 6.43× faster |
| zeros like: dtype=bool | 512 elements | 1,350.0 | 210.0 | 6.43× faster |
| Column-major output: invert | 99 × 331, int64, transposed | 18,788.9 | 2,917.5 | 6.44× faster |
| 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,293.7 | 1,287.7 | 6.44× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,575.0 | 244.1 | 6.45× faster |
| norm: rank 4, bool, inner reversed, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 5,797,960.0 | 897,820.0 | 6.46× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,730.0 | 10,930.0 | 6.47× faster |
| 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,121.5 | 1,254.2 | 6.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 615,199.5 | 94,872.0 | 6.48× faster |
| Output reuse: 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 613,932.8 | 94,671.0 | 6.48× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,570.0 | 550.0 | 6.49× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 553,935.5 | 85,318.5 | 6.49× faster |
| operator.left shift | 1,024 elements | 1,710.7 | 263.2 | 6.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,199.9 | 800.0 | 6.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| operator.right shift | 1,024 elements | 2,091.5 | 321.8 | 6.50× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 8,818.2 | 1,354.5 | 6.51× faster |
| deg2rad | 1,024 elements | 1,953.2 | 299.8 | 6.51× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 632,112.0 | 97,033.7 | 6.51× faster |
| zeros like: dtype=float | 8 elements | 1,240.0 | 190.0 | 6.53× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 554,915.8 | 84,974.5 | 6.53× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 512 × 3 by 512 × 1, float64/float64 | 6,439.7 | 985.7 | 6.53× faster |
| radians | 1,024 elements | 1,957.7 | 299.2 | 6.54× faster |
| Output reuse: stack | 512 × 3, float64 | 7,586.8 | 1,154.8 | 6.57× faster |
| stack: rank 3, bool, reversed, axis=0 | 576 × 3 × 5 | 9,209.1 | 1,400.0 | 6.58× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,985.0 | 1,060.0 | 6.59× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,154.5 | 3,361.7 | 6.59× faster |
| around | 3 elements | 1,234.8 | 187.3 | 6.59× faster |
| Array method: sum | 3 elements | 674.2 | 102.2 | 6.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,900.0 | 1,500.0 | 6.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| meshgrid | two 3-element vectors | 12,404.5 | 1,879.0 | 6.60× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 576 × 3 | 13,237.0 | 2,001.5 | 6.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,614.3 | 243.5 | 6.63× faster |
| norm: rank 3, bool, inner reversed, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,968,780.0 | 447,280.0 | 6.64× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 17,957.7 | 2,705.3 | 6.64× faster |
| 2D add with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 921,939.7 | 138,763.5 | 6.64× faster |
| norm: rank 3, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,736,800.0 | 863,340.0 | 6.64× faster |
| norm: rank 2, bool, stepped, axis=(1,), ord=None | 35,937 × 3 | 973,260.0 | 145,820.0 | 6.67× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 576 × 3 | 13,184.5 | 1,974.0 | 6.68× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=None | 35,937 × 3 × 3 | 2,341,620.0 | 350,420.0 | 6.68× faster |
| mean: empty rows | 10,000 elements | 14,649.8 | 2,185.5 | 6.70× faster |
| Output reuse: 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 348,946.7 | 51,949.5 | 6.72× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 349,743.0 | 52,017.0 | 6.72× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 676,607.3 | 100,428.0 | 6.74× faster |
| Arguments: ones like dtype | 8 × 3, int64 | 1,400.8 | 207.8 | 6.74× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,037,367.7 | 153,691.3 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 468,772.2 | 69,440.5 | 6.75× faster |
| norm: rank 4, int64, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,717,980.0 | 1,734,100.0 | 6.76× faster |
| Arguments: ones like dtype | 512 × 3, int64 | 1,960.0 | 290.0 | 6.76× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 467,886.0 | 69,059.0 | 6.78× faster |
| argwhere | 1,024 elements | 7,441.7 | 1,097.8 | 6.78× faster |
| 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 467,784.7 | 69,007.2 | 6.78× faster |
| Output reuse: 2D less with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 467,897.2 | 68,979.0 | 6.78× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 3, float64/float64 | 7,761.8 | 1,142.2 | 6.80× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,768.0 | 701.2 | 6.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,400.0 | 500.0 | 6.80× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 500.0 | 6.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 23,800.0 | 3,499.9 | 6.80× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 831,430.5 | 121,876.5 | 6.82× faster |
| Array method: mean | 3 elements | 2,402.3 | 352.0 | 6.82× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,052,571.3 | 153,692.3 | 6.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,512.5 | 804.3 | 6.85× faster |
| 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 337,756.5 | 49,122.2 | 6.88× faster |
| take | 1,024 elements | 4,669.3 | 678.2 | 6.88× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 711,334.7 | 103,276.8 | 6.89× faster |
| 2D multiply with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 912,735.8 | 132,448.3 | 6.89× faster |
| Output reuse: 2D add with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 344,546.2 | 49,879.0 | 6.91× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 9, float64/float64 | 903,925.5 | 130,653.5 | 6.92× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,950.0 | 860.0 | 6.92× faster |
| Output reuse: prod | 512 × 3, float64 | 6,668.3 | 962.0 | 6.93× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,562.5 | 225.4 | 6.93× faster |
| ones | 1,024 elements | 1,255.4 | 181.0 | 6.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,933.2 | 999.6 | 6.94× faster |
| Arguments: isclose equal nan | 512 × 3, float64 | 24,040.0 | 3,465.0 | 6.94× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 739.1 | 106.3 | 6.96× faster |
| Array method: any | 1,024 elements | 2,616.7 | 375.0 | 6.98× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,565.0 | 510.0 | 6.99× faster |
| array split | 1,024 elements | 6,378.2 | 912.0 | 6.99× faster |
| Arguments: argmax keepdims | 512 × 3, float64 | 6,785.0 | 970.0 | 6.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 512 × 1, float64/float64 | 7,954.3 | 1,136.0 | 7.00× faster |
| Arguments: argmin keepdims | 512 × 3, float64 | 6,375.0 | 910.0 | 7.01× faster |
| Output reuse: 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,395.5 | 1,907.2 | 7.02× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,615.5 | 936.5 | 7.06× faster |
| split | 1,024 elements | 6,973.0 | 987.0 | 7.06× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 719.5 | 101.6 | 7.08× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 742.2 | 104.7 | 7.09× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 15,690.8 | 2,213.0 | 7.09× faster |
| Arguments: flip axis | 512 × 3, float64 | 1,560.0 | 220.0 | 7.09× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 8, float64/float64 | 12,258.0 | 1,725.0 | 7.11× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,825.8 | 959.0 | 7.12× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,560.0 | 219.0 | 7.12× faster |
| Output reuse: 2D less with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,113.0 | 1,137.7 | 7.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,594.1 | 223.4 | 7.13× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 741.4 | 103.9 | 7.14× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 725.0 | 101.6 | 7.14× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,020.5 | 841.8 | 7.15× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 453,209.0 | 63,169.2 | 7.17× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,718.0 | 936.3 | 7.18× faster |
| inner | 3 elements | 979.8 | 136.5 | 7.18× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 2 × 3 × 3 | 4,988,780.0 | 694,440.0 | 7.18× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,668.0 | 371.0 | 7.19× faster |
| Output reuse: stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 11,062.5 | 1,537.5 | 7.20× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 9 by 35,937 × 1, float64/float64 | 895,802.3 | 124,444.8 | 7.20× faster |
| Arguments: split axis | 8 × 3, float64 | 7,269.0 | 1,009.5 | 7.20× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 4,097 × 3 × 5 | 135,033.4 | 18,733.3 | 7.21× faster |
| Arguments: split axis | 512 × 3, float64 | 7,065.0 | 980.0 | 7.21× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,218.3 | 1,138.7 | 7.22× faster |
| Output reuse: 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 456,654.3 | 63,195.8 | 7.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 512 × 1, float64/float64 | 8,062.0 | 1,114.8 | 7.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 3, float64/float64 | 8,016.0 | 1,106.2 | 7.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| norm: rank 2, int64, reversed, axis=None, ord=1 | 35,937 × 3 | 852,400.0 | 117,440.0 | 7.26× faster |
| Output reuse: 2D minimum with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 451,854.5 | 62,201.7 | 7.26× faster |
| ones like | 1,024 elements | 1,512.5 | 207.7 | 7.28× faster |
| operator.matmul | 3 elements | 1,043.3 | 143.2 | 7.28× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,557.8 | 899.7 | 7.29× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=1 | 35,937 × 3 | 862,340.0 | 118,220.0 | 7.29× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 753.1 | 103.1 | 7.30× faster |
| norm: rank 4, bool, contiguous, axis=(-1,), ord=None | 35,937 × 2 × 3 × 3 | 4,996,100.0 | 683,720.0 | 7.31× faster |
| cos | 1,024 elements | 4,100.1 | 561.1 | 7.31× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 4,097 × 3 × 5 | 142,066.7 | 19,400.0 | 7.32× faster |
| sin | 1,024 elements | 4,075.1 | 555.2 | 7.34× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,114.7 | 831.7 | 7.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,080.0 | 690.0 | 7.36× faster |
| norm: rank 2, int64, reversed, axis=None, ord=-1 | 35,937 × 3 | 875,300.0 | 118,840.0 | 7.37× faster |
| norm: rank 2, int64, contiguous, axis=None, ord=-1 | 35,937 × 3 | 870,400.0 | 118,020.0 | 7.38× faster |
| Output reuse: stack: rank 3, bool, column, axis=1 | 576 × 3 × 5 | 20,736.4 | 2,809.1 | 7.38× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 14,183.0 | 1,921.3 | 7.38× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,100.1 | 3,400.0 | 7.38× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,981.6 | 943.7 | 7.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 500.0 | 7.40× faster |
| split | 3 elements | 6,153.5 | 828.8 | 7.43× faster |
| Output reuse: stack: rank 3, bool, column, axis=0 | 576 × 3 × 5 | 20,163.6 | 2,709.1 | 7.44× faster |
| Output reuse: amax | 8 × 3, float64 | 2,339.5 | 313.8 | 7.46× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,400.0 | 3,400.0 | 7.47× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 356,112.8 | 47,529.2 | 7.49× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,659.0 | 3,157.2 | 7.49× faster |
| array split | 3 elements | 5,594.2 | 746.0 | 7.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,999.9 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 576 × 3 × 5 | 20,709.1 | 2,754.5 | 7.52× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 14,837.0 | 1,971.0 | 7.53× faster |
| Output reuse: amin | 8 × 3, float64 | 2,272.5 | 301.7 | 7.53× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 3 by 35,937 × 1, float64/float64 | 355,291.0 | 47,141.8 | 7.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,643.4 | 1,014.1 | 7.54× faster |
| 2D divide with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 477,811.7 | 63,357.7 | 7.54× faster |
| norm: rank 3, bool, contiguous, axis=(-1,), ord=2 | 35,937 × 3 × 3 | 2,630,840.0 | 348,540.0 | 7.55× faster |
| Arguments: interp period | 8 elements | 11,499.7 | 1,509.7 | 7.62× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,900.0 | 3,400.0 | 7.62× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 318,340.0 | 41,670.0 | 7.64× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,835.0 | 240.0 | 7.65× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 4,097 × 3 × 5 | 136,766.7 | 17,866.6 | 7.65× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,870.0 | 3,890.0 | 7.68× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,500.0 | 3,450.0 | 7.68× faster |
| Output reuse: 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 335,453.5 | 43,634.7 | 7.69× faster |
| indices | 2 × 2 | 2,797.8 | 363.5 | 7.70× faster |
| 2D logical or with column and row broadcast | 512 × 1 by 9, float64/float64 | 17,055.8 | 2,208.8 | 7.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,313.7 | 1,846.9 | 7.75× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,685.2 | 991.0 | 7.75× faster |
| Output reuse: 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 14,189.5 | 1,827.5 | 7.76× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,409.4 | 309.4 | 7.79× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,118.8 | 272.0 | 7.79× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 35,937 × 3 | 629,240.0 | 80,780.0 | 7.79× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,343,792.5 | 172,322.3 | 7.80× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,300.0 | 3,500.0 | 7.80× faster |
| Arguments: indices dtype | 2 × 8 × 3, float64 | 3,227.3 | 413.5 | 7.80× faster |
| Output reuse: stack: rank 3, bool, column, axis=3 | 576 × 3 × 5 | 21,227.3 | 2,718.2 | 7.81× faster |
| zeros like | 1,024 elements | 1,346.4 | 172.3 | 7.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 550.0 | 7.82× faster |
| Output reuse: stack: rank 3, bool, column, axis=2 | 4,097 × 3 × 5 | 131,633.3 | 16,833.3 | 7.82× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,609.8 | 972.7 | 7.82× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,150.0 | 530.0 | 7.83× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 478,800.8 | 60,964.5 | 7.85× faster |
| norm: rank 1, bool, reversed, axis=None, ord=1 | 576 elements | 3,623.0 | 461.0 | 7.86× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,099.5 | 267.0 | 7.86× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 479,943.0 | 60,954.2 | 7.87× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 513,019.5 | 65,013.5 | 7.89× faster |
| 2D subtract with matrix and column broadcast | 35,937 × 1 by 35,937 × 3, float64/float64 | 344,510.7 | 43,616.5 | 7.90× faster |
| ones like | 3 elements | 1,246.8 | 157.5 | 7.92× faster |
| ones | 3 elements | 933.2 | 117.8 | 7.92× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,385.8 | 3,327.5 | 7.93× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 8, float64/float64 | 15,262.0 | 1,924.0 | 7.93× faster |
| concatenate: rank 3, bool, reversed, axis=0 | 35,937 × 2 × 3 | 154,800.0 | 19,500.0 | 7.94× faster |
| Output reuse: std | 512 × 3, float64 | 30,491.0 | 3,824.5 | 7.97× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,590.0 | 950.0 | 7.99× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 300.0 | 8.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 350.0 | 8.00× faster |
| cumsum | 3 elements | 1,431.7 | 178.3 | 8.03× faster |
| round | 3 elements | 1,071.8 | 133.3 | 8.04× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 34,533.7 | 4,270.2 | 8.09× faster |
| concatenate: rank 2, int64, contiguous, axis=1 | 35,937 × 2 | 503,820.0 | 62,220.0 | 8.10× faster |
| 2D minimum with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,310,280.3 | 161,656.7 | 8.11× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 562,864.5 | 69,387.5 | 8.11× faster |
| stack: rank 2, bool, reversed, axis=0 | 4,097 × 3 | 12,887.5 | 1,587.5 | 8.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 400.0 | 8.12× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=1 | 576 elements | 3,715.0 | 455.5 | 8.16× faster |
| concatenate: rank 2, float64, contiguous, axis=1 | 35,937 × 2 | 507,480.0 | 62,000.0 | 8.19× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,503.3 | 303.7 | 8.24× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 459,731.8 | 55,763.2 | 8.24× faster |
| 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 458,861.7 | 55,626.2 | 8.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 400.0 | 8.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,300.8 | 1,731.2 | 8.26× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 350.0 | 8.29× faster |
| Output reuse: 2D less with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 459,479.2 | 55,433.7 | 8.29× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 459,401.7 | 55,255.0 | 8.31× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 16,256.0 | 1,950.5 | 8.33× faster |
| isneginf | 3 elements | 1,434.5 | 171.7 | 8.35× faster |
| Output reuse: round | 8 × 3, float64 | 1,154.8 | 138.2 | 8.35× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,600.0 | 430.0 | 8.37× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 16,927.0 | 2,017.5 | 8.39× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 512 × 1, float64/float64 | 8,037.0 | 957.0 | 8.40× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,139.7 | 254.5 | 8.41× faster |
| 2D maximum with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 725,584.0 | 86,202.0 | 8.42× faster |
| linspace: endpoint=False | 512 samples | 5,260.0 | 620.0 | 8.48× faster |
| Output reuse: 2D add with column and row broadcast | 512 × 1 by 2, float64/float64 | 8,039.2 | 947.2 | 8.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| Output reuse: var | 512 × 3, float64 | 28,966.2 | 3,401.0 | 8.52× faster |
| mean | 1,024 elements | 2,866.0 | 336.2 | 8.52× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 3 × 3 | 1,619,960.0 | 190,040.0 | 8.52× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,095.0 | 245.5 | 8.53× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,220.0 | 610.0 | 8.56× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 9, float64/float64 | 16,143.3 | 1,885.5 | 8.56× faster |
| repeat | 1,024 elements | 6,376.2 | 743.8 | 8.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,690.0 | 430.0 | 8.58× faster |
| 2D logical xor with column and row broadcast | 512 × 1 by 9, float64/float64 | 18,304.2 | 2,130.7 | 8.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 500.0 | 8.60× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,851.5 | 214.7 | 8.62× faster |
| Output reuse: 2D subtract with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,938.5 | 919.5 | 8.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 600.0 | 8.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 600.0 | 8.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,130.0 | 3,475.0 | 8.67× faster |
| Output reuse: 2D multiply with column and row broadcast | 512 × 1 by 2, float64/float64 | 7,905.7 | 911.5 | 8.67× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=fro | 35,937 × 2 × 3 × 3 | 3,084,840.0 | 355,500.0 | 8.68× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 28,554.7 | 3,278.8 | 8.71× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 10,963.5 | 1,258.2 | 8.71× faster |
| clip | 3 elements | 2,113.8 | 242.5 | 8.72× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 955,277.0 | 109,458.0 | 8.73× faster |
| Output reuse: sum | 8 × 3, float64 | 2,122.5 | 243.0 | 8.73× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,750.0 | 200.0 | 8.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 400.0 | 8.75× faster |
| dot | 3 elements | 721.5 | 82.3 | 8.76× faster |
| Arguments: diagflat offset | 8 elements, float64, offset=2 | 5,289.5 | 602.7 | 8.78× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,500.0 | 3,470.0 | 8.79× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,190.0 | 590.0 | 8.80× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 500.0 | 8.80× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 35,937 × 3 | 632,220.0 | 71,840.0 | 8.80× faster |
| stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 46,666.7 | 5,300.0 | 8.81× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 786,609.0 | 89,271.5 | 8.81× faster |
| Output reuse: stack: rank 3, bool, reversed, axis=0 | 4,097 × 3 × 5 | 44,133.3 | 5,000.0 | 8.83× faster |
| linspace | 1,024 elements | 6,383.9 | 723.1 | 8.83× faster |
| prod | 3 elements | 1,355.8 | 153.5 | 8.83× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 600.0 | 8.83× faster |
| 2D vector dot product | pre-existing rows | 706.3 | 79.7 | 8.86× faster |
| 3D vector dot product | pre-existing rows | 715.2 | 80.6 | 8.88× faster |
| hstack | 3 elements | 1,656.8 | 186.6 | 8.88× faster |
| Output reuse: 2D logical or with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 796,146.5 | 89,610.5 | 8.88× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 35,937 × 3 | 627,020.0 | 70,480.0 | 8.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,450.0 | 500.0 | 8.90× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 35,937 × 3 | 629,940.0 | 70,760.0 | 8.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 600.0 | 8.92× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,470.0 | 500.0 | 8.94× faster |
| Arguments: indices dtype | 2 × 512 × 3, float64 | 10,790.0 | 1,200.0 | 8.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 600.0 | 9.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,978.0 | 219.7 | 9.00× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=-1 | 576 × 3 | 12,818.0 | 1,423.5 | 9.00× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,155.0 | 570.0 | 9.04× faster |
| norm: rank 2, bool, reversed, axis=None, ord=-1 | 576 × 3 | 12,814.5 | 1,415.5 | 9.05× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 497,099.8 | 54,884.2 | 9.06× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,350.0 | 700.0 | 9.07× faster |
| mean: empty rows | 576 elements | 8,800.8 | 965.3 | 9.12× faster |
| Arguments: std correction | 512 × 3, float64 | 30,065.0 | 3,280.0 | 9.17× faster |
| tile | 1,024 elements | 3,168.2 | 345.5 | 9.17× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,563.3 | 388.3 | 9.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,050.0 | 550.0 | 9.18× faster |
| Output reuse: 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 480,118.2 | 52,135.3 | 9.21× faster |
| random.uniform | 3 elements | 2,285.3 | 248.0 | 9.21× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 464,331.0 | 50,331.7 | 9.23× faster |
| diagflat | 32 elements | 4,710.8 | 510.2 | 9.23× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 485,969.2 | 52,626.2 | 9.23× faster |
| Output reuse: 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,519.5 | 1,462.5 | 9.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 600.0 | 9.25× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,850.0 | 630.0 | 9.29× faster |
| Arguments: identity dtype | 512 × 512, int64 | 314,550.0 | 33,750.0 | 9.32× faster |
| norm: rank 2, bool, contiguous, axis=None, ord=1 | 576 × 3 | 13,411.5 | 1,439.0 | 9.32× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,799.9 | 300.0 | 9.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| outer | 3 elements | 2,086.3 | 223.5 | 9.33× faster |
| cumprod | 3 elements | 1,368.5 | 146.6 | 9.34× faster |
| linspace: dtype=int64 | 8 samples | 6,690.0 | 710.0 | 9.42× faster |
| zeros like | 3 elements | 1,078.3 | 114.4 | 9.43× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,245.5 | 237.8 | 9.44× faster |
| Output reuse: prod | 8 × 3, float64 | 2,074.2 | 219.5 | 9.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,199.9 | 550.0 | 9.45× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,604.0 | 381.0 | 9.46× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,334,119.0 | 140,950.0 | 9.47× faster |
| 2D logical or with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,039,655.7 | 109,359.3 | 9.51× faster |
| norm: rank 2, bool, reversed, axis=None, ord=1 | 576 × 3 | 13,421.0 | 1,410.0 | 9.52× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,285.0 | 3,075.0 | 9.52× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,699.9 | 700.0 | 9.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,699.9 | 700.0 | 9.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.1 | 700.0 | 9.57× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,884.2 | 196.8 | 9.58× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,136.0 | 118.0 | 9.63× faster |
| 2D logical and with column and row broadcast | 512 × 1 by 8, float64/float64 | 13,540.8 | 1,406.2 | 9.63× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 300.0 | 9.67× faster |
| linspace: retstep=True | 512 samples | 6,095.0 | 630.0 | 9.67× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,500.0 | 3,460.0 | 9.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,665.0 | 480.0 | 9.72× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 877,385.0 | 90,190.5 | 9.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 700.0 | 9.79× faster |
| unique: return index | 8 elements | 5,600.0 | 570.0 | 9.82× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 935,663.3 | 94,910.5 | 9.86× faster |
| interp.periodic | 3 elements | 11,584.3 | 1,172.7 | 9.88× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 763.2 | 77.3 | 9.88× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,867.8 | 188.0 | 9.93× faster |
| ptp | 3 elements | 2,323.0 | 233.5 | 9.95× faster |
| tan | 1,024 elements | 6,044.6 | 605.5 | 9.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.1 | 700.0 | 10.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 100.0 | 10.00× faster |
| Arguments: var correction | 512 × 3, float64 | 28,820.0 | 2,880.0 | 10.01× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 762.0 | 76.0 | 10.03× faster |
| any | 3 elements | 2,126.0 | 211.5 | 10.05× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,493.0 | 246.0 | 10.13× faster |
| squared length | 16,384 values, stepped bool | 7,468.0 | 736.8 | 10.14× faster |
| 2D subtract with column and row broadcast | 9 by 35,937 × 1, float64/float64 | 1,247,319.5 | 122,632.8 | 10.17× faster |
| linspace: subnormal scalar endpoints, retstep=True | 8 samples | 6,510.0 | 640.0 | 10.17× faster |
| Arguments: diagflat offset | 512 elements, float64, offset=2 | 346,410.0 | 34,040.0 | 10.18× faster |
| linspace: dtype=float64 | 512 samples | 6,620.0 | 650.0 | 10.18× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,565.5 | 251.3 | 10.21× faster |
| arccos | 1,024 elements | 6,254.5 | 609.3 | 10.26× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,962.9 | 288.3 | 10.28× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,965.2 | 287.5 | 10.31× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 998,290.0 | 96,560.0 | 10.34× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,929.7 | 186.2 | 10.36× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,336,297.2 | 128,797.8 | 10.38× faster |
| var | 1,024 elements | 12,234.8 | 1,169.2 | 10.46× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,720.0 | 450.0 | 10.49× faster |
| Output reuse: 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,151,894.8 | 109,691.0 | 10.50× faster |
| Output reuse: take | 512 × 3, float64 | 6,020.3 | 572.7 | 10.51× faster |
| std | 1,024 elements | 12,891.0 | 1,221.7 | 10.55× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,810.0 | 550.0 | 10.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,399.9 | 700.0 | 10.57× faster |
| 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 467,269.5 | 44,012.3 | 10.62× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,894.2 | 366.8 | 10.62× faster |
| 2D logical xor with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,158,426.0 | 108,919.0 | 10.64× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 456,781.3 | 42,904.0 | 10.65× faster |
| Output reuse: 2D less with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 466,387.8 | 43,757.5 | 10.66× faster |
| amax | 3 elements | 1,358.1 | 126.9 | 10.70× faster |
| diagflat | 3 elements | 4,409.8 | 412.0 | 10.70× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 458,671.0 | 42,829.5 | 10.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 17,200.0 | 1,600.0 | 10.75× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 53,900.1 | 5,000.0 | 10.78× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,025,956.5 | 94,995.5 | 10.80× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,336,370.3 | 123,099.0 | 10.86× faster |
| 2D subtract with column and row broadcast | 8 by 35,937 × 1, float64/float64 | 1,044,926.5 | 95,917.0 | 10.89× faster |
| amin | 3 elements | 1,373.3 | 126.1 | 10.89× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,180.0 | 200.0 | 10.90× faster |
| 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 455,084.5 | 41,656.2 | 10.92× faster |
| Output reuse: 2D less with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 452,799.0 | 41,326.3 | 10.96× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,063,168.5 | 96,986.2 | 10.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,685.0 | 5,260.0 | 10.97× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,225.0 | 5,210.0 | 10.98× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,900.0 | 535.0 | 11.03× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,300.1 | 2,200.0 | 11.05× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 9, float64/float64 | 1,033,511.0 | 93,562.0 | 11.05× faster |
| Arguments: unique options | 512 elements | 34,510.0 | 3,120.0 | 11.06× faster |
| unique: axis=0, return counts | 512 × 2 | 231,565.0 | 20,935.0 | 11.06× faster |
| norm: rank 1, bool, reversed, axis=None, ord=2 | 35,937 elements | 186,740.0 | 16,880.0 | 11.06× faster |
| Output reuse: clip | 8 × 3, float64 | 2,347.2 | 212.0 | 11.07× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,500.0 | 2,300.0 | 11.09× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,011.8 | 271.0 | 11.11× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 1,022,925.7 | 91,923.3 | 11.13× faster |
| Arguments: nanmax keepdims | 8 × 3, float64 | 4,084.5 | 365.8 | 11.17× faster |
| nansum | 1,024 elements, finite/NaN | 9,334.8 | 835.5 | 11.17× faster |
| Arguments: nanmin keepdims | 8 × 3, float64 | 4,039.0 | 361.0 | 11.19× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 58,820.0 | 5,250.0 | 11.20× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,900.1 | 4,800.0 | 11.23× faster |
| Output reuse: take | 8 × 3, float64 | 1,888.5 | 168.0 | 11.24× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,660.0 | 5,200.0 | 11.28× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,852.7 | 429.3 | 11.31× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,525.0 | 400.0 | 11.31× faster |
| isposinf | 3 elements | 1,890.8 | 167.0 | 11.32× faster |
| linspace: dtype=bool | 8 samples | 6,345.0 | 560.0 | 11.33× faster |
| Output reuse: any | 8 × 3, float64 | 2,500.0 | 220.2 | 11.35× faster |
| sum | 3 elements | 1,396.2 | 122.6 | 11.39× faster |
| 3D vector squared length | pre-existing rows | 780.6 | 68.5 | 11.40× faster |
| squared length | 3 elements | 802.1 | 70.1 | 11.44× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,810.0 | 5,310.0 | 11.45× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,125.0 | 5,250.0 | 11.45× faster |
| Output reuse: all | 512 × 3, float64 | 10,046.2 | 876.7 | 11.46× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,475.0 | 390.0 | 11.47× faster |
| 2D vector squared length | pre-existing rows | 782.2 | 68.1 | 11.48× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,500.0 | 2,300.0 | 11.52× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,165.0 | 5,305.0 | 11.53× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,805.0 | 500.0 | 11.61× faster |
| Arguments: ptp keepdims | 512 × 3, float64 | 32,285.0 | 2,770.0 | 11.66× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,924.3 | 250.5 | 11.67× faster |
| Output reuse: 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 478,816.7 | 40,886.7 | 11.71× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,900.2 | 162.2 | 11.71× faster |
| 2D subtract with column and row broadcast | 3 by 35,937 × 1, float64/float64 | 479,406.5 | 40,883.7 | 11.73× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 488,739.8 | 41,615.0 | 11.74× faster |
| norm: rank 1, bool, contiguous, axis=None, ord=2 | 35,937 elements | 185,380.0 | 15,780.0 | 11.75× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 489,209.5 | 41,637.5 | 11.75× faster |
| Output reuse: all | 8 × 3, float64 | 2,525.7 | 214.0 | 11.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 2,200.0 | 11.82× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 145,672.0 | 12,260.5 | 11.88× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,150.0 | 5,140.0 | 11.90× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,830.0 | 570.0 | 11.98× faster |
| unique: axis=0, return index | 512 × 2 | 249,090.0 | 20,785.0 | 11.98× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 400.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,400.0 | 1,200.0 | 12.00× faster |
| Arguments: tile reps | 8 × 3, float64 | 3,361.0 | 280.0 | 12.00× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 479,028.0 | 39,869.5 | 12.01× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 15,650.0 | 1,300.0 | 12.04× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 3, float64/float64 | 481,059.3 | 39,843.0 | 12.07× faster |
| Temporary arrays: add | 35,937 × 3, float64, matrix/matrix | 235,367.0 | 19,304.5 | 12.19× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,690.0 | 220.0 | 12.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,535.0 | 1,760.0 | 12.24× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 400.0 | 12.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 400.0 | 12.25× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,603.0 | 130.8 | 12.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,878.5 | 233.6 | 12.32× faster |
| Arguments: flip axis | 8 × 3, float64 | 2,685.5 | 217.5 | 12.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,390.0 | 1,570.0 | 12.35× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 76,584.0 | 6,196.0 | 12.36× faster |
| Arguments: randint dtype | 8 Boolean elements | 5,224.2 | 422.5 | 12.37× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,750.0 | 1,580.0 | 12.50× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,921.7 | 232.3 | 12.58× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 269,040.0 | 21,370.0 | 12.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,800.0 | 300.0 | 12.67× faster |
| unravel index | 1,024 elements | 15,729.5 | 1,241.3 | 12.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,976.6 | 312.1 | 12.74× faster |
| concatenate: rank 4, bool, reversed, axis=0 | 35,937 × 2 × 3 × 3 | 629,960.0 | 49,420.0 | 12.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 400.0 | 12.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 400.0 | 12.75× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,543.0 | 198.5 | 12.81× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 708,618.0 | 55,275.5 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 15,400.0 | 1,200.0 | 12.83× faster |
| Array method: all | 3 elements | 1,351.3 | 105.1 | 12.86× faster |
| Arguments: size axis | 512 × 3, float64 | 2,315.0 | 180.0 | 12.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,150.0 | 1,100.0 | 12.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,302.7 | 256.3 | 12.89× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,696.7 | 286.8 | 12.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,093.8 | 1,245.3 | 12.92× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 682,887.0 | 52,824.3 | 12.93× faster |
| Output reuse: 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 815,787.0 | 63,013.5 | 12.95× faster |
| 2D logical and with column and row broadcast | 35,937 × 1 by 8, float64/float64 | 817,450.5 | 63,115.0 | 12.95× faster |
| linspace: retstep=True | 8 samples | 5,200.0 | 400.0 | 13.00× faster |
| mean | 3 elements | 2,438.0 | 187.0 | 13.04× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 2 × 3 × 3 | 158,673.0 | 12,089.0 | 13.13× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 576 × 3 × 3 | 82,860.5 | 6,303.0 | 13.15× faster |
| Arguments: ptp keepdims | 8 × 3, float64 | 4,421.2 | 334.0 | 13.24× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,868.8 | 216.0 | 13.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 19,950.0 | 1,500.0 | 13.30× faster |
| linspace: endpoint=False | 8 samples | 4,925.0 | 370.0 | 13.31× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,053.9 | 303.1 | 13.37× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,511.2 | 261.0 | 13.45× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,895.0 | 1,330.0 | 13.45× faster |
| linspace: subnormal scalar endpoints | 8 samples | 6,495.0 | 480.0 | 13.53× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 680,091.2 | 50,135.0 | 13.57× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 4, float64/float64 | 715,994.0 | 52,691.0 | 13.59× faster |
| 2D subtract with column and row broadcast | 4 by 35,937 × 1, float64/float64 | 708,098.5 | 51,917.3 | 13.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,200.1 | 1,700.0 | 13.65× faster |
| random.seed | seed value | 1,452.8 | 106.2 | 13.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,499.6 | 1,278.5 | 13.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,499.9 | 400.0 | 13.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,150.0 | 1,100.0 | 13.77× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,582.5 | 259.5 | 13.81× faster |
| linalg.norm | 3 elements | 1,351.2 | 97.3 | 13.88× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,360.0 | 530.0 | 13.89× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 16,700.0 | 1,200.0 | 13.92× faster |
| norm: rank 3, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,412,540.0 | 388,300.0 | 13.94× faster |
| tile | 3 elements | 2,569.8 | 184.0 | 13.97× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,194.5 | 873.0 | 13.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,400.0 | 1,100.0 | 14.00× faster |
| any | 1,024 elements | 3,042.8 | 217.2 | 14.01× faster |
| sum | 128 values, packed bool | 2,577.2 | 183.8 | 14.03× faster |
| Arguments: size axis | 8 × 3, float64 | 2,209.2 | 157.0 | 14.07× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 16,900.0 | 1,200.0 | 14.08× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,100.1 | 1,700.0 | 14.18× faster |
| norm: rank 4, bool, contiguous, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 10,947,840.0 | 770,900.0 | 14.20× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 783,782.7 | 54,793.3 | 14.30× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 8,705.2 | 600.7 | 14.49× faster |
| Arguments: roll axes shift | 8 × 3, float64 | 9,373.3 | 645.2 | 14.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,167.6 | 830.1 | 14.66× faster |
| 3D vector length (norm) | pre-existing rows | 1,330.4 | 90.4 | 14.72× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 400.0 | 14.75× faster |
| linspace: dtype=float64 | 8 samples | 5,760.0 | 390.0 | 14.77× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,361.0 | 159.5 | 14.80× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,370.0 | 1,780.0 | 14.81× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,755.0 | 252.5 | 14.87× faster |
| norm: rank 3, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 3 × 3 | 5,812,960.0 | 390,340.0 | 14.89× faster |
| 2D vector length (norm) | pre-existing rows | 1,334.6 | 88.9 | 15.01× faster |
| argwhere | 3 elements | 2,324.5 | 153.8 | 15.12× faster |
| norm: rank 4, bool, inner reversed, axis=(-2, -1), ord=1 | 35,937 × 2 × 3 × 3 | 11,758,860.0 | 776,720.0 | 15.14× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,023.3 | 133.3 | 15.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,700.0 | 900.0 | 15.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 400.0 | 15.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,940.0 | 3,995.0 | 15.25× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,080.0 | 200.0 | 15.40× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,850.0 | 3,940.0 | 15.44× faster |
| distance | 3 elements | 2,153.4 | 139.1 | 15.48× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 400.0 | 15.50× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,465.0 | 3,945.0 | 15.58× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,050.0 | 900.0 | 15.61× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,205.0 | 3,915.0 | 15.63× faster |
| squared distance | 3 elements | 1,358.3 | 86.9 | 15.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,299.9 | 400.0 | 15.75× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,841.8 | 242.8 | 15.83× faster |
| 3D vector squared distance | pre-existing rows | 1,344.0 | 84.4 | 15.92× faster |
| 3D vector distance | pre-existing rows | 2,130.6 | 133.4 | 15.97× faster |
| 2D vector squared distance | pre-existing rows | 1,336.0 | 82.7 | 16.16× faster |
| 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 466,558.3 | 28,877.0 | 16.16× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 204,302.0 | 12,600.5 | 16.21× faster |
| 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 467,237.3 | 28,768.7 | 16.24× faster |
| 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 476,832.8 | 29,343.2 | 16.25× faster |
| 2D vector distance | pre-existing rows | 2,134.2 | 131.2 | 16.26× faster |
| 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 460,970.3 | 28,140.8 | 16.38× faster |
| random.randint | 3 elements | 5,121.5 | 311.8 | 16.43× faster |
| linalg.det | 3 × 3 | 2,985.8 | 181.7 | 16.43× faster |
| all | 3 elements | 2,270.9 | 138.0 | 16.45× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,659.3 | 1,918.5 | 16.50× faster |
| Output reuse: 2D add with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 473,901.2 | 28,682.0 | 16.52× faster |
| Output reuse: 2D multiply with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 461,823.2 | 27,946.0 | 16.53× faster |
| roll | 1,024 elements | 7,405.2 | 444.5 | 16.66× faster |
| determinant | 3 × 3 | 3,020.1 | 181.2 | 16.66× faster |
| Output reuse: 2D subtract with column and row broadcast | 2 by 35,937 × 1, float64/float64 | 465,428.0 | 27,788.3 | 16.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,400.0 | 800.0 | 16.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,400.0 | 800.0 | 16.75× faster |
| Output reuse: 2D subtract with column and row broadcast | 35,937 × 1 by 2, float64/float64 | 466,261.7 | 27,728.0 | 16.82× faster |
| in-place mod | 1,024 elements | 8,600.0 | 500.0 | 17.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,805.1 | 1,028.5 | 17.31× faster |
| unique | 1,024 elements | 12,939.0 | 735.6 | 17.59× faster |
| unique: return counts | 8 elements | 10,040.0 | 570.0 | 17.61× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,815.0 | 215.0 | 17.74× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,708.6 | 986.7 | 17.95× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 6,076.0 | 338.0 | 17.98× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,400.0 | 800.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,200.0 | 900.0 | 18.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,600.0 | 800.0 | 18.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,598.4 | 246.1 | 18.69× faster |
| Arguments: nansum keepdims | 8 × 3, float64 | 6,181.7 | 330.3 | 18.72× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,767.8 | 357.3 | 18.94× faster |
| nanmax | 3 elements, finite/NaN | 3,227.2 | 168.5 | 19.15× faster |
| normalize | 3 elements | 2,335.6 | 121.9 | 19.16× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,581.7 | 237.3 | 19.31× faster |
| roll | 3 elements | 6,622.0 | 341.5 | 19.39× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,996.0 | 771.3 | 19.44× faster |
| nanmin | 3 elements, finite/NaN | 3,278.5 | 168.0 | 19.51× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,518.4 | 228.9 | 19.74× faster |
| 3D vector normalization | pre-existing rows | 2,369.6 | 119.2 | 19.88× faster |
| 2D vector normalization | pre-existing rows | 2,331.0 | 117.2 | 19.88× faster |
| Output reuse: mean | 8 × 3, float64 | 4,839.5 | 240.0 | 20.16× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,150.0 | 500.0 | 20.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 600.0 | 20.33× faster |
| Output reuse: any | 512 × 3, float64 | 9,624.0 | 471.2 | 20.42× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 75,055.0 | 3,670.0 | 20.45× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,500.0 | 600.0 | 20.83× faster |
| linspace | 3 elements | 5,089.6 | 243.8 | 20.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,850.8 | 232.0 | 20.91× faster |
| Output reuse: var | 8 × 3, float64 | 11,329.0 | 539.3 | 21.01× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,903.1 | 230.5 | 21.27× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,390.0 | 760.0 | 21.57× faster |
| Output reuse: std | 8 × 3, float64 | 12,106.5 | 556.3 | 21.76× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,770.0 | 2,595.0 | 21.88× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 6,023.5 | 273.7 | 22.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,615.0 | 3,460.0 | 22.14× faster |
| allclose | 16 × 16, strided float64, broadcast column | 23,586.5 | 1,059.5 | 22.26× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,735.0 | 2,530.0 | 22.42× faster |
| unique with inverse indices | 8 elements, float64, reversed | 13,500.1 | 600.0 | 22.50× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,295.0 | 3,630.0 | 22.67× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,600.0 | 549.9 | 22.91× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,805.0 | 2,520.0 | 22.94× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,295.0 | 840.0 | 22.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 11,600.0 | 500.0 | 23.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 14,000.0 | 600.0 | 23.33× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,045.0 | 3,550.0 | 23.39× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 36,448.5 | 1,537.5 | 23.71× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,335.0 | 2,460.0 | 23.71× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,780.5 | 237.0 | 24.39× faster |
| coplanar: integer points | 576 elements | 38,187.5 | 1,560.3 | 24.48× faster |
| Array protocol: contains | 3 int64 elements | 1,706.9 | 69.7 | 24.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 13,500.0 | 550.0 | 24.55× faster |
| Arguments: unique equal nan | 8 elements | 10,027.5 | 408.2 | 24.56× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,450.0 | 500.0 | 24.90× faster |
| isclose | 16 × 16, strided float64, broadcast column | 21,532.3 | 828.2 | 26.00× faster |
| unique: return counts | 512 elements | 13,300.0 | 500.0 | 26.60× faster |
| Arguments: unique options | 8 elements | 19,044.3 | 706.5 | 26.96× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,726.7 | 432.5 | 27.11× faster |
| nansum | 3 elements, finite/NaN | 4,268.2 | 150.5 | 28.36× faster |
| Arguments: var correction | 8 × 3, float64 | 11,531.0 | 406.3 | 28.38× faster |
| Arguments: isclose atol | 8 × 3, float64 | 15,937.7 | 559.0 | 28.51× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,042.2 | 171.5 | 29.40× faster |
| Arguments: isclose rtol | 8 × 3, float64 | 15,886.7 | 530.0 | 29.98× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,512.0 | 379.0 | 30.37× faster |
| isclose | 16 × 16, strided int64, broadcast column | 22,602.0 | 722.3 | 31.29× faster |
| unique | 3 elements | 7,399.9 | 231.7 | 31.94× faster |
| Arguments: std correction | 8 × 3, float64 | 12,133.7 | 377.5 | 32.14× faster |
| Arguments: std ddof | 8 × 3, float64 | 12,233.8 | 380.0 | 32.19× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,244.3 | 370.0 | 33.09× faster |
| isclose | 3 elements | 15,662.0 | 399.3 | 39.23× faster |
| Arguments: isclose equal nan | 8 × 3, float64 | 18,120.0 | 439.0 | 41.28× faster |
| sum | 16,384 values, packed bool | 15,837.2 | 380.2 | 41.65× faster |
| Arguments: allclose atol | 8 × 3, float64 | 17,878.0 | 411.5 | 43.45× faster |
| Arguments: allclose rtol | 8 × 3, float64 | 17,984.5 | 395.5 | 45.47× faster |
| std | 3 elements | 10,998.5 | 231.5 | 47.51× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,829.7 | 898.0 | 48.81× faster |
| unique: axis=0, return index | 8 × 2 | 34,265.0 | 650.0 | 52.71× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 132,104.0 | 2,476.0 | 53.35× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,040.0 | 890.0 | 57.35× faster |
| var | 3 elements | 10,254.0 | 168.5 | 60.85× faster |
| Arguments: allclose equal nan | 8 × 3, float64 | 19,928.2 | 323.0 | 61.70× faster |
| unique: axis=0, return counts | 8 × 2 | 40,170.0 | 640.0 | 62.77× faster |
| allclose | 3 elements | 18,071.2 | 265.2 | 68.13× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 32,543.5 | 294.0 | 110.69× faster |
| cross | 3 elements | 17,430.5 | 131.6 | 132.46× faster |
| 3D vector cross product | pre-existing rows | 17,378.5 | 128.6 | 135.10× faster |
| Array protocol: repr | 3 int64 elements | 21,847.5 | 104.1 | 209.89× faster |
| coplanar | 4 points | 24,222.0 | 75.7 | 319.76× faster |
| coplanar | 1,024 points | 1,555,149.2 | 2,193.0 | 709.14× faster |
| get vector math | Python setting | — | 66.3 | — |
| set vector math | Python setting | — | 61.1 | — |
| vector math | Python setting | — | 1,321.3 | — |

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
