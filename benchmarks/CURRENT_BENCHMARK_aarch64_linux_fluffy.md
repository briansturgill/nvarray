# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-21 11:50 MST on **fluffy**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2389/2437**
Output reuse at or above 2.0× NumPy: **518/620**
Median nvarray vs NumPy: **3.07× faster** · Average nvarray vs NumPy: **4.61× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,309.4 | 13,419.7 | 5.81× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,208.6 | 12,713.4 | 5.76× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 113,392.0 | 252,024.2 | 2.22× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,197.7 | 4,830.9 | 2.20× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,310.6 | 5,025.8 | 2.18× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,325.4 | 4,826.2 | 2.08× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 124,766.1 | 258,314.7 | 2.07× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,037.3 | 4,109.3 | 2.02× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 2,087.8 | 4,162.8 | 1.99× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 101,097.4 | 198,827.0 | 1.97× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 570.3 | 1,093.8 | 1.92× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 568.8 | 1,090.2 | 1.92× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 123,849.1 | 237,063.6 | 1.91× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 114,637.7 | 217,952.6 | 1.90× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 106,364.4 | 191,119.9 | 1.80× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 571.1 | 1,025.0 | 1.79× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,077.8 | 3,650.0 | 1.76× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,056.5 | 3,568.5 | 1.74× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 104,483.4 | 178,072.3 | 1.70× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,042.0 | 3,444.8 | 1.69× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,044.3 | 3,305.3 | 1.62× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,957.8 | 3,149.5 | 1.61× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 2,108.3 | 3,238.8 | 1.54× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 537.5 | 822.7 | 1.53× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 535.9 | 818.4 | 1.53× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 1,963.0 | 2,809.5 | 1.43× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 634.4 | 827.7 | 1.30× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 4,017.3 | 5,119.8 | 1.27× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 692.2 | 881.7 | 1.27× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 668.4 | 838.7 | 1.25× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 620.7 | 766.8 | 1.24× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 626.6 | 764.1 | 1.22× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 3,376.8 | 4,108.0 | 1.22× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 724.2 | 867.6 | 1.20× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 630.5 | 752.0 | 1.19× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 429.0 | 481.8 | 1.12× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 684.0 | 744.1 | 1.09× slower |
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 281,372.0 | 294,294.3 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.3 | 68.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 69.5 | 71.5 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 11,159.5 | 11,463.4 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.2 | 68.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 68.5 | 1.01× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,013.0 | 9,133.7 | 1.01× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 8,737.2 | 8,800.5 | 1.01× slower |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 56.3 | 56.3 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist | 3 elements | 128.2 | 127.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 57.3 | 56.6 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,200.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 12,000.0 | 1.02× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 10,582.1 | 10,388.3 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,800.0 | 1.02× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,576.1 | 7,417.3 | 1.02× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 6,186.6 | 6,042.5 | 1.02× faster |
| cos | 1,024 elements | 4,481.3 | 4,371.8 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,932.3 | 4,806.8 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,800.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.5 | 13,800.0 | 1.03× faster |
| expm1 | 1,024 elements | 4,078.3 | 3,952.0 | 1.03× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 7,363.1 | 7,133.6 | 1.03× faster |
| sinh | 1,024 elements | 6,893.1 | 6,674.1 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,464.6 | 6,252.8 | 1.03× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 9,110.3 | 8,808.3 | 1.03× faster |
| log10 | 1,024 elements | 5,597.1 | 5,400.0 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,518.8 | 5,316.3 | 1.04× faster |
| log1p | 1,024 elements | 5,280.5 | 5,079.0 | 1.04× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,987.8 | 9,598.6 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,800.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 12,000.0 | 1.04× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,879.1 | 5,635.3 | 1.04× faster |
| arccos | 1,024 elements | 4,632.8 | 4,436.5 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,563.9 | 70,337.3 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,850.5 | 84,731.2 | 1.05× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,813.3 | 5,527.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 218.6 | 207.8 | 1.05× faster |
| arcsin | 1,024 elements | 4,355.3 | 4,137.8 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,600.5 | 11,000.0 | 1.05× faster |
| arctan | 1,024 elements | 3,642.8 | 3,442.8 | 1.06× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 11,381.8 | 10,705.8 | 1.06× faster |
| minimum | 35,937 × 1, float64 | 9,431.1 | 8,842.6 | 1.07× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 750.0 | 1.07× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 750.0 | 1.07× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,933.6 | 5,543.8 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,300.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,200.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| arctan2 | 1,024 elements | 8,884.7 | 8,284.7 | 1.07× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 11,278.6 | 10,514.2 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 11,300.0 | 1.08× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 8,879.0 | 8,202.1 | 1.08× faster |
| tan | 1,024 elements | 4,480.3 | 4,127.2 | 1.09× faster |
| sin out **Below 2.0×** | 512 elements | 2,250.0 | 2,070.0 | 1.09× faster |
| Array method: tolist | 1,024 elements | 16,919.1 | 15,502.1 | 1.09× faster |
| Arguments: array copy | 8 × 3, float64 | 116.5 | 106.5 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| sin | 1,024 elements | 4,149.7 | 3,767.8 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.9 | 87.2 | 1.11× faster |
| arcsinh | 1,024 elements | 7,867.6 | 7,075.1 | 1.11× faster |
| Array method: reshape | 1,024 elements | 176.6 | 158.3 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,970.1 | 66,121.1 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 227.3 | 202.0 | 1.13× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 8,881.4 | 7,888.8 | 1.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.5 | 9,300.0 | 1.13× faster |
| Arguments: asarray copy | 8 × 3, float64 | 118.0 | 104.5 | 1.13× faster |
| pow | 1,024 elements | 6,872.7 | 6,073.7 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,189.5 | 51,997.9 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 287.8 | 252.8 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 9,115.3 | 7,933.7 | 1.15× faster |
| Array method: transpose | 1,024 elements | 184.0 | 160.0 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,258.2 | 1,088.2 | 1.16× faster |
| power | 1,024 elements | 6,864.1 | 5,926.7 | 1.16× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,743.6 | 9,151.6 | 1.17× faster |
| Array method: transpose | 3 elements | 188.0 | 159.3 | 1.18× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.0 | 118.0 | 1.21× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,286.0 | 4,361.8 | 1.21× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,653.2 | 2,181.7 | 1.22× faster |
| log2 | 1,024 elements | 3,839.8 | 3,147.3 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 900.0 | 1.22× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 8,916.6 | 7,282.1 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 127.5 | 102.5 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,600.5 | 8,500.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 113.8 | 90.6 | 1.26× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,792.6 | 2,210.6 | 1.26× faster |
| zeros | 1,024 elements | 219.4 | 173.2 | 1.27× faster |
| Array method: ravel | 3 elements | 115.0 | 90.7 | 1.27× faster |
| log | 1,024 elements | 3,885.5 | 3,050.8 | 1.27× faster |
| Array method: reshape | 3 elements | 167.3 | 131.3 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 349.0 | 268.0 | 1.30× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 5,496.8 | 4,213.3 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,399.6 | 1,070.9 | 1.31× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 750.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 6,900.0 | 1.35× faster |
| nvarray | 3 elements | 129.4 | 95.5 | 1.35× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 324.5 | 237.3 | 1.37× faster |
| exp | 1,024 elements | 3,357.8 | 2,447.5 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,501.0 | 6,900.0 | 1.38× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 744.0 | 538.5 | 1.38× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 403.8 | 291.3 | 1.39× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,619.5 | 3,320.8 | 1.39× faster |
| empty | 1,024 elements | 155.9 | 111.1 | 1.40× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 303.0 | 214.3 | 1.41× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| nvarray | 1,024 elements | 232.1 | 159.6 | 1.45× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 293.3 | 201.5 | 1.46× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,342.5 | 921.3 | 1.46× faster |
| empty | 3 elements | 125.2 | 85.7 | 1.46× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 296.0 | 201.5 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,785.6 | 1,195.3 | 1.49× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| zeros | 3 elements | 129.4 | 85.7 | 1.51× faster |
| float64 | scalar 3 | 130.0 | 85.8 | 1.52× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 273.5 | 180.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,618.8 | 1,064.5 | 1.52× faster |
| 2D power with broadcast row | 35,937 × 3, int64/int64 | 529,666.8 | 346,951.2 | 1.53× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 7,500.0 | 1.53× faster |
| float64 | scalar 1,024 | 130.5 | 84.7 | 1.54× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,741.0 | 1,124.2 | 1.55× faster |
| sqrt | 1,024 elements | 626.9 | 401.9 | 1.56× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 950.0 | 600.0 | 1.58× faster |
| arctan2 | 3 elements | 260.0 | 163.5 | 1.59× faster |
| sinh | 3 elements | 263.0 | 165.0 | 1.59× faster |
| arcsinh | 3 elements | 269.5 | 168.2 | 1.60× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,974.7 | 5,587.2 | 1.61× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 306.8 | 190.7 | 1.61× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 7,200.0 | 1.62× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,115.7 | 5,599.3 | 1.63× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 292.3 | 179.5 | 1.63× faster |
| sin out **Below 2.0×** | 8 elements | 310.0 | 190.0 | 1.63× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 279.5 | 169.8 | 1.65× faster |
| sqrt out **Below 2.0×** | 512 elements | 480.0 | 290.0 | 1.66× faster |
| sin | 3 elements | 222.3 | 133.8 | 1.66× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 279.0 | 167.7 | 1.66× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 9,302.8 | 5,584.8 | 1.67× faster |
| iterable | 3 elements | 119.2 | 71.5 | 1.67× faster |
| tan | 3 elements | 219.6 | 131.6 | 1.67× faster |
| log10 | 3 elements | 258.0 | 153.8 | 1.68× faster |
| expm1 | 3 elements | 254.3 | 151.5 | 1.68× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 288.5 | 171.5 | 1.68× faster |
| iterable | 1,024 elements | 120.5 | 71.5 | 1.69× faster |
| log1p | 3 elements | 259.5 | 153.8 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,704.7 | 1,003.9 | 1.70× faster |
| arcsin | 3 elements | 257.0 | 151.3 | 1.70× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 112,639.5 | 66,308.6 | 1.70× faster |
| arctan | 3 elements | 254.8 | 149.3 | 1.71× faster |
| Array method: copy | 3 elements | 170.0 | 98.9 | 1.72× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 9,640.0 | 5,591.5 | 1.72× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 296.8 | 172.0 | 1.73× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 306.8 | 176.8 | 1.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 685.6 | 394.5 | 1.74× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 341.5 | 195.8 | 1.74× faster |
| exp | 3 elements | 257.3 | 147.3 | 1.75× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 365.0 | 208.8 | 1.75× faster |
| log | 3 elements | 255.5 | 145.8 | 1.75× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 269.8 | 153.8 | 1.75× faster |
| log2 | 3 elements | 255.0 | 145.3 | 1.75× faster |
| 2D minimum with broadcast row | 35,937 × 3, float64/float64 | 405,059.3 | 230,094.3 | 1.76× faster |
| 2D floor divide with broadcast row | 35,937 × 3, int64/int64 | 487,823.2 | 276,866.2 | 1.76× faster |
| arccos | 3 elements | 230.5 | 130.7 | 1.76× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 850.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 950.4 | 538.3 | 1.77× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 8,751.7 | 4,938.7 | 1.77× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| where(condition): 1d | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 889,013.2 | 499,864.8 | 1.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 664.8 | 373.1 | 1.78× faster |
| integer operator.power | 3 elements, int64 | 258.0 | 144.6 | 1.78× faster |
| Column-major output: less | 16 × 8, float64, transposed | 352.3 | 196.5 | 1.79× faster |
| Array method: flatten | 3 elements | 182.4 | 101.6 | 1.80× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 8,917.3 | 4,965.7 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 507.0 | 282.3 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 350.3 | 194.5 | 1.80× faster |
| Array method: flatten | 1,024 elements | 343.9 | 190.5 | 1.81× faster |
| radians | 3 elements | 215.6 | 119.4 | 1.81× faster |
| cos | 3 elements | 231.5 | 128.2 | 1.81× faster |
| Column-major output: add | 16 × 8, float64, transposed | 371.0 | 205.0 | 1.81× faster |
| degrees | 3 elements | 227.1 | 125.3 | 1.81× faster |
| rad2deg | 3 elements | 216.0 | 118.8 | 1.82× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,332.5 | 5,125.5 | 1.82× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 362.0 | 198.8 | 1.82× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 346.3 | 189.7 | 1.83× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 348.0 | 190.0 | 1.83× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 369.3 | 201.5 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,578.1 | 860.2 | 1.83× faster |
| Arguments: empty like shape | 8 × 3, float64 | 295.8 | 161.0 | 1.84× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 625.0 | 340.0 | 1.84× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 354.3 | 192.3 | 1.84× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 371.3 | 201.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,014.9 | 548.4 | 1.85× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 344.8 | 186.2 | 1.85× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 347.8 | 187.8 | 1.85× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 353.5 | 190.8 | 1.85× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 326.3 | 176.0 | 1.85× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 348.3 | 187.8 | 1.85× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 308.8 | 166.5 | 1.85× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 353.3 | 190.0 | 1.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 631.6 | 339.5 | 1.86× faster |
| integer multiply | 1,024 elements, int64 | 640.9 | 344.2 | 1.86× faster |
| 2D less with broadcast row | 35,937 × 3, float64/float64 | 394,505.2 | 211,567.6 | 1.86× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 750.0 | 1.87× faster |
| concatenate | 1,024 elements | 739.3 | 396.0 | 1.87× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 656.6 | 351.2 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 541.3 | 289.5 | 1.87× faster |
| deg2rad | 3 elements | 236.0 | 126.2 | 1.87× faster |
| sqrt out **Below 2.0×** | 8 elements | 290.0 | 155.0 | 1.87× faster |
| integer floor divide | 3 elements, int64 | 239.9 | 128.1 | 1.87× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 313.8 | 167.5 | 1.87× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 334.3 | 178.3 | 1.87× faster |
| Column-major output: square | 16 × 8, float64, transposed | 342.5 | 182.5 | 1.88× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 687.9 | 366.4 | 1.88× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 372.0 | 198.0 | 1.88× faster |
| Array method: copy | 1,024 elements | 351.5 | 187.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 250.0 | 1.88× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 2,016.0 | 1,071.8 | 1.88× faster |
| operator.divmod | 3 elements | 567.5 | 301.0 | 1.89× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,246.6 | 4,904.0 | 1.89× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,700.0 | 900.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,594.9 | 843.8 | 1.89× faster |
| frombuffer.writable | 3 elements | 194.8 | 102.8 | 1.89× faster |
| integer subtract | 1,024 elements, int64 | 490.4 | 258.5 | 1.90× faster |
| Array method: astype | 3 elements | 221.3 | 116.6 | 1.90× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 357.5 | 188.3 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 698.8 | 367.6 | 1.90× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 502.0 | 263.5 | 1.91× faster |
| Arguments: divmod partial out **Below 2.0×** | 8 × 3, float64 | 847.8 | 444.3 | 1.91× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 327.3 | 171.5 | 1.91× faster |
| integer equal | 1,024 elements, int64 | 416.8 | 218.0 | 1.91× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 9,258.3 | 4,839.1 | 1.91× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 353.3 | 184.5 | 1.91× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 342.0 | 178.5 | 1.92× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 9,832.5 | 5,128.6 | 1.92× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 351.8 | 183.3 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,300.0 | 1.92× faster |
| frombuffer.writable | 1,024 elements | 194.8 | 101.2 | 1.92× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 349.5 | 181.5 | 1.93× faster |
| Column-major output: add | 16 × 8, int64, transposed | 382.0 | 198.3 | 1.93× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 341.0 | 177.0 | 1.93× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,996.7 | 1,554.6 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,701.0 | 7,600.0 | 1.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 703.1 | 363.3 | 1.94× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 366.8 | 189.5 | 1.94× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 697.7 | 360.2 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 388.8 | 200.5 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 364.0 | 187.5 | 1.94× faster |
| concatenate | 3 elements | 408.0 | 210.0 | 1.94× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 677.0 | 348.4 | 1.94× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 7,800.0 | 1.95× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 357.8 | 183.5 | 1.95× faster |
| hypot | 3 elements | 246.2 | 126.1 | 1.95× faster |
| integer mod | 3 elements, int64 | 239.9 | 122.8 | 1.95× faster |
| integer remainder | 3 elements, int64 | 240.6 | 122.4 | 1.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 475.0 | 241.3 | 1.97× faster |
| divide | 1,024 elements | 530.0 | 269.1 | 1.97× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 382.5 | 194.0 | 1.97× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 524.0 | 265.5 | 1.97× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 706.6 | 357.8 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 256.8 | 130.0 | 1.98× faster |
| Arguments: bincount weights | 8 elements | 374.5 | 189.5 | 1.98× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 353.8 | 178.7 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 370.5 | 187.0 | 1.98× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,279.2 | 1,150.3 | 1.98× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 513.8 | 259.0 | 1.98× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 500.3 | 252.0 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 505.3 | 254.5 | 1.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 460.3 | 231.5 | 1.99× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 358.3 | 180.0 | 1.99× faster |
| Arguments: tobytes order | 8 × 3, float64 | 241.0 | 121.0 | 1.99× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 352.8 | 177.0 | 1.99× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 374.8 | 188.0 | 1.99× faster |
| logical and | 3 elements | 246.3 | 123.4 | 2.00× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 391.3 | 195.8 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 461.8 | 231.0 | 2.00× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,784.5 | 2,892.6 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 500.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| bitwise xor | 1,024 elements | 532.3 | 265.7 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 876.5 | 437.5 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 662.5 | 330.5 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 754.7 | 376.2 | 2.01× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 703.1 | 350.4 | 2.01× faster |
| Output reuse: divmod | 8 × 3, float64 | 713.5 | 355.5 | 2.01× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 421.5 | 210.0 | 2.01× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,694.8 | 2,836.6 | 2.01× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 360.5 | 179.5 | 2.01× faster |
| array | 3 elements | 217.7 | 108.3 | 2.01× faster |
| integer divmod | 3 elements, int64 | 546.3 | 271.4 | 2.01× faster |
| pow | 3 elements | 259.7 | 128.8 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 685.2 | 339.8 | 2.02× faster |
| integer greater | 1,024 elements, int64 | 418.1 | 207.2 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 700.0 | 346.9 | 2.02× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 360.8 | 178.8 | 2.02× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,316.4 | 1,147.3 | 2.02× faster |
| empty like | 3 elements | 220.5 | 109.2 | 2.02× faster |
| Output reuse: trunc | 512 × 3, float64 | 404.0 | 200.0 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 635.9 | 314.8 | 2.02× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 347.5 | 172.0 | 2.02× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 678.9 | 335.9 | 2.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 510.0 | 252.3 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 723.4 | 357.8 | 2.02× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| integer minimum | 1,024 elements, int64 | 467.8 | 231.2 | 2.02× faster |
| column stack | 1,024 elements | 1,715.5 | 847.8 | 2.02× faster |
| bitwise or | 1,024 elements | 529.5 | 261.6 | 2.02× faster |
| 2D vector component-wise division | pre-existing rows | 267.3 | 132.0 | 2.02× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 764.1 | 377.3 | 2.03× faster |
| integer less equal | 1,024 elements, int64 | 439.8 | 217.0 | 2.03× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 671.5 | 331.3 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 797.7 | 393.4 | 2.03× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 795.3 | 392.2 | 2.03× faster |
| fmin | 1,024 elements | 521.8 | 257.3 | 2.03× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 655.9 | 323.4 | 2.03× faster |
| integer less | 1,024 elements, int64 | 416.2 | 205.2 | 2.03× faster |
| integer maximum | 1,024 elements, int64 | 469.3 | 231.2 | 2.03× faster |
| integer operator.subtract | 1,024 elements, int64 | 517.1 | 254.1 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 469.0 | 230.0 | 2.04× faster |
| greater | 1,024 elements | 447.3 | 219.2 | 2.04× faster |
| bitwise and | 1,024 elements | 519.6 | 254.5 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 497.3 | 243.5 | 2.04× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,711.5 | 837.8 | 2.04× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 364.5 | 178.0 | 2.05× faster |
| greater equal | 1,024 elements | 431.2 | 210.1 | 2.05× faster |
| Output reuse: square | 512 × 3, float64 | 424.3 | 206.5 | 2.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 470.8 | 229.0 | 2.06× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 686.7 | 334.0 | 2.06× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 365.0 | 177.5 | 2.06× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 505.3 | 245.5 | 2.06× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 395.3 | 192.0 | 2.06× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 694.5 | 337.1 | 2.06× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 5,829.0 | 2,826.9 | 2.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,957.4 | 948.5 | 2.06× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 392.8 | 190.3 | 2.06× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 698.4 | 338.3 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,064.5 | 999.2 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.5 | 1,500.0 | 2.07× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,070.7 | 1,001.6 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 699.6 | 338.3 | 2.07× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,471.5 | 711.5 | 2.07× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 692.2 | 334.4 | 2.07× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,444.5 | 697.5 | 2.07× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 325.8 | 157.3 | 2.07× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 5,732.2 | 2,767.4 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 678.5 | 327.3 | 2.07× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,444.4 | 7,438.2 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 677.3 | 325.8 | 2.08× faster |
| true divide | 1,024 elements | 537.3 | 258.4 | 2.08× faster |
| integer not equal | 1,024 elements, int64 | 449.8 | 215.9 | 2.08× faster |
| integer negative | 1,024 elements, int64 | 395.2 | 189.6 | 2.08× faster |
| signbit | 3 elements | 251.3 | 120.5 | 2.09× faster |
| power | 3 elements | 271.8 | 130.3 | 2.09× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,337.2 | 7,347.3 | 2.09× faster |
| isfinite | 3 elements | 255.3 | 122.3 | 2.09× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 706.3 | 338.3 | 2.09× faster |
| operator.xor | 1,024 elements | 516.3 | 247.2 | 2.09× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 473.5 | 226.5 | 2.09× faster |
| bitwise not | 3 elements | 224.4 | 107.3 | 2.09× faster |
| isnan | 3 elements | 255.5 | 122.0 | 2.09× faster |
| invert | 3 elements | 224.9 | 107.3 | 2.10× faster |
| fmax | 1,024 elements | 530.0 | 252.8 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 664.5 | 316.8 | 2.10× faster |
| bitwise invert | 3 elements | 227.2 | 108.3 | 2.10× faster |
| isinf | 1,024 elements | 419.0 | 199.7 | 2.10× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,701.0 | 5,100.0 | 2.10× faster |
| square | 1,024 elements | 449.8 | 214.3 | 2.10× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,991.0 | 948.5 | 2.10× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 702.0 | 334.4 | 2.10× faster |
| trunc | 1,024 elements | 451.3 | 214.5 | 2.10× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 9,022.2 | 4,287.2 | 2.10× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 669.5 | 318.0 | 2.11× faster |
| square | 3 elements | 253.3 | 120.3 | 2.11× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 280.0 | 2.11× faster |
| Output reuse: isfinite | 512 × 3, float64 | 398.0 | 188.8 | 2.11× faster |
| less equal | 1,024 elements | 437.7 | 207.5 | 2.11× faster |
| integer operator.multiply | 1,024 elements, int64 | 717.7 | 340.2 | 2.11× faster |
| Output reuse: divide | 512 × 3, float64 | 677.5 | 321.0 | 2.11× faster |
| Output reuse: abs | 512 × 3, float64 | 405.3 | 192.0 | 2.11× faster |
| Output reuse: ceil | 512 × 3, float64 | 405.3 | 192.0 | 2.11× faster |
| integer greater equal | 1,024 elements, int64 | 439.1 | 207.8 | 2.11× faster |
| isinf | 3 elements | 257.3 | 121.7 | 2.11× faster |
| equal | 1,024 elements | 443.0 | 209.5 | 2.11× faster |
| Output reuse: fmin | 512 × 3, float64 | 760.3 | 359.5 | 2.11× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 16,796.4 | 7,941.8 | 2.11× faster |
| empty like | 1,024 elements | 243.0 | 114.8 | 2.12× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,800.0 | 5,100.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,116.4 | 999.2 | 2.12× faster |
| Output reuse: negative | 512 × 3, float64 | 406.5 | 191.8 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 923.0 | 434.5 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,016.4 | 949.2 | 2.12× faster |
| Output reuse: fmax | 512 × 3, float64 | 758.0 | 356.5 | 2.13× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 11,730.6 | 5,512.8 | 2.13× faster |
| minimum | 3 elements | 244.1 | 114.7 | 2.13× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,475.0 | 7,269.1 | 2.13× faster |
| isnan | 1,024 elements | 426.5 | 200.3 | 2.13× faster |
| integer operator.greater equal | 1,024 elements, int64 | 431.9 | 202.8 | 2.13× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 659.0 | 309.4 | 2.13× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 598.5 | 280.5 | 2.13× faster |
| less | 1,024 elements | 441.0 | 206.6 | 2.13× faster |
| maximum | 3 elements | 246.9 | 115.6 | 2.14× faster |
| operator.floordiv | 3 elements | 263.6 | 123.4 | 2.14× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 691.0 | 323.4 | 2.14× faster |
| Output reuse: sign | 512 × 3, float64 | 900.8 | 421.5 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 562.5 | 262.9 | 2.14× faster |
| sign | 1,024 elements | 769.3 | 359.5 | 2.14× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 351.2 | 164.1 | 2.14× faster |
| isscalar | 1,024 elements | 561.0 | 262.0 | 2.14× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 538.3 | 250.8 | 2.15× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 9,597.3 | 4,470.0 | 2.15× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 2,071.0 | 964.3 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 342.0 | 159.0 | 2.15× faster |
| integer negative | 3 elements, int64 | 215.6 | 100.2 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,300.5 | 2.15× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 20,370.7 | 9,460.3 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 508.8 | 236.0 | 2.16× faster |
| integer add | 1,024 elements, int64 | 491.8 | 228.1 | 2.16× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 689.9 | 319.5 | 2.16× faster |
| logical not | 3 elements | 232.7 | 107.7 | 2.16× faster |
| isscalar | 3 elements | 563.3 | 260.7 | 2.16× faster |
| Output reuse: rint | 512 × 3, float64 | 400.5 | 185.3 | 2.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 9,250.0 | 2.16× faster |
| rint | 3 elements | 245.5 | 113.5 | 2.16× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 705.1 | 325.8 | 2.16× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 698.4 | 322.7 | 2.16× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 730.5 | 337.5 | 2.16× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,350.5 | 9,400.0 | 2.16× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 692.6 | 319.5 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 440.3 | 203.1 | 2.17× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,577.1 | 2,110.5 | 2.17× faster |
| Arguments: astype dtype | 8 × 3, float64 | 231.0 | 106.5 | 2.17× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 730.5 | 336.7 | 2.17× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 46,095.9 | 21,244.9 | 2.17× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 535.5 | 246.6 | 2.17× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 577.4 | 265.6 | 2.17× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 548.8 | 252.4 | 2.17× faster |
| integer operator.equal | 1,024 elements, int64 | 461.4 | 212.2 | 2.17× faster |
| fromiter | 3 elements | 439.0 | 201.8 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,016.0 | 926.6 | 2.18× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,791.7 | 1,741.9 | 2.18× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 357.8 | 164.1 | 2.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 702.3 | 321.9 | 2.18× faster |
| size | 3 elements | 207.3 | 95.0 | 2.18× faster |
| fmin.different | 1,024 elements | 499.3 | 228.8 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,490.7 | 1,141.0 | 2.18× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.0 | 104.8 | 2.19× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 261.8 | 119.8 | 2.19× faster |
| sign | 3 elements | 220.9 | 101.0 | 2.19× faster |
| integer minimum | 3 elements, int64 | 242.8 | 111.0 | 2.19× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 683.6 | 312.1 | 2.19× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 420.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,300.5 | 4,700.0 | 2.19× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 403.0 | 183.8 | 2.19× faster |
| integer absolute | 3 elements, int64 | 213.9 | 97.4 | 2.20× faster |
| integer maximum | 3 elements, int64 | 243.4 | 110.8 | 2.20× faster |
| logical xor | 3 elements | 245.0 | 111.5 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 335,732.3 | 152,536.8 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.5 | 500.0 | 2.20× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 737.5 | 334.8 | 2.20× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,300.0 | 590.0 | 2.20× faster |
| Array method: min | 1,024 elements | 489.2 | 221.7 | 2.21× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 557.0 | 252.3 | 2.21× faster |
| right shift | 1,024 elements | 584.4 | 264.7 | 2.21× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 450.5 | 204.0 | 2.21× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 706.7 | 319.9 | 2.21× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 6,102.8 | 2,759.8 | 2.21× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 455,414.1 | 205,937.0 | 2.21× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 330.0 | 2.21× faster |
| size | 1,024 elements | 209.5 | 94.7 | 2.21× faster |
| Output reuse: floor | 512 × 3, float64 | 433.0 | 195.7 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 4,700.0 | 2.21× faster |
| Arguments: fromiter count | 8 Python integers | 526.8 | 237.8 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 734.0 | 331.3 | 2.22× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 687.5 | 310.2 | 2.22× faster |
| multiply | 1,024 elements | 500.3 | 225.7 | 2.22× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 376,282.4 | 169,632.9 | 2.22× faster |
| integer operator.less | 1,024 elements, int64 | 456.5 | 205.7 | 2.22× faster |
| Output reuse: degrees | 8 × 3, float64 | 222.2 | 100.0 | 2.22× faster |
| rint | 1,024 elements | 452.3 | 203.5 | 2.22× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 551.2 | 247.7 | 2.23× faster |
| Array method: max | 1,024 elements | 492.9 | 221.0 | 2.23× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 567.6 | 254.3 | 2.23× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 1,963.3 | 879.3 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,050.5 | 4,500.0 | 2.23× faster |
| Output reuse: add | 1,024 elements, packed float64 | 434.5 | 194.5 | 2.23× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,970.3 | 881.3 | 2.24× faster |
| subtract | 1,024 elements | 503.2 | 225.0 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 735.9 | 328.9 | 2.24× faster |
| Output reuse: clip | 512 × 3, float64 | 1,744.5 | 779.0 | 2.24× faster |
| maximum | 1,024 elements | 494.6 | 220.8 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,972.7 | 880.5 | 2.24× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,849.7 | 1,717.7 | 2.24× faster |
| Column-major output: add | 128 × 256, int64, transposed | 8,633.9 | 3,852.3 | 2.24× faster |
| sqrt | 3 elements | 227.8 | 101.6 | 2.24× faster |
| not equal | 1,024 elements | 463.5 | 206.7 | 2.24× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,400.0 | 2.24× faster |
| ndim | 1,024 elements | 171.8 | 76.5 | 2.25× faster |
| Output reuse: add | 512 × 3, float64 | 571.0 | 254.2 | 2.25× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 6,088.1 | 2,710.1 | 2.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 535.9 | 238.3 | 2.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 539.5 | 239.8 | 2.25× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 9,200.0 | 2.25× faster |
| fabs | 3 elements | 247.5 | 110.0 | 2.25× faster |
| Array protocol: unpickle | 3 int64 elements | 2,622.1 | 1,165.3 | 2.25× faster |
| Output reuse: greater | 512 × 3, float64 | 532.3 | 236.5 | 2.25× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 6,051.9 | 2,686.7 | 2.25× faster |
| Output reuse: less | 512 × 3, float64 | 535.3 | 237.5 | 2.25× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 241.5 | 107.0 | 2.26× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 587.5 | 260.2 | 2.26× faster |
| Output reuse: greater equal | 512 × 3, float64 | 544.0 | 240.8 | 2.26× faster |
| Output reuse: vecdot | 8 × 3, float64 | 459.3 | 203.3 | 2.26× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 255.8 | 113.2 | 2.26× faster |
| Output reuse: radians | 8 × 3, float64 | 219.3 | 97.0 | 2.26× faster |
| Column-major output: less | 128 × 256, float64, transposed | 6,448.6 | 2,850.3 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 2,096.5 | 925.4 | 2.27× faster |
| integer operator.negative | 1,024 elements, int64 | 423.1 | 186.7 | 2.27× faster |
| trunc | 3 elements | 255.0 | 112.5 | 2.27× faster |
| Array method: astype | 1,024 elements | 492.1 | 217.1 | 2.27× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 821.3 | 362.3 | 2.27× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 566.8 | 250.0 | 2.27× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 242.0 | 106.5 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 261.4 | 115.0 | 2.27× faster |
| isfinite | 1,024 elements | 412.3 | 181.3 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,994.6 | 877.0 | 2.27× faster |
| integer operator.less equal | 1,024 elements, int64 | 460.0 | 202.1 | 2.28× faster |
| Output reuse: less equal | 512 × 3, float64 | 538.5 | 236.5 | 2.28× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,476.6 | 5,478.0 | 2.28× faster |
| integer positive | 3 elements, int64 | 215.9 | 94.7 | 2.28× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 109,362.5 | 47,963.4 | 2.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 752.0 | 329.7 | 2.28× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 364.5 | 159.8 | 2.28× faster |
| absolute | 3 elements | 231.4 | 101.4 | 2.28× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,679.3 | 1,611.8 | 2.28× faster |
| minimum | 1,024 elements | 524.2 | 229.6 | 2.28× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 500.0 | 219.0 | 2.28× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 350.0 | 2.29× faster |
| atleast 1d | 3 elements | 216.0 | 94.5 | 2.29× faster |
| 3D vector absolute value | pre-existing rows | 218.9 | 95.7 | 2.29× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 495,469.7 | 216,535.8 | 2.29× faster |
| signbit | 1,024 elements | 391.3 | 171.0 | 2.29× faster |
| positive | 3 elements | 217.4 | 95.0 | 2.29× faster |
| ndim | 3 elements | 174.5 | 76.2 | 2.29× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,625.8 | 6,822.1 | 2.29× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 6,709.1 | 2,928.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,101.0 | 4,400.0 | 2.30× faster |
| Output reuse: equal | 512 × 3, float64 | 542.5 | 236.3 | 2.30× faster |
| 2D vector absolute value | pre-existing rows | 217.7 | 94.8 | 2.30× faster |
| add | 1,024 elements | 522.0 | 227.3 | 2.30× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 599.2 | 260.9 | 2.30× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,320.0 | 1,010.0 | 2.30× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 568.0 | 246.9 | 2.30× faster |
| abs | 3 elements | 231.7 | 100.7 | 2.30× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 571.1 | 247.7 | 2.31× faster |
| reshape | 1,024 elements | 547.5 | 237.3 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 559.0 | 242.2 | 2.31× faster |
| Output reuse: isinf | 512 × 3, float64 | 412.7 | 178.8 | 2.31× faster |
| negative | 3 elements | 218.9 | 94.8 | 2.31× faster |
| add | 3 elements | 246.2 | 106.6 | 2.31× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 17,942.9 | 7,764.4 | 2.31× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 568.0 | 245.7 | 2.31× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 689.9 | 298.4 | 2.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 727.7 | 314.5 | 2.31× faster |
| atleast 1d | 1,024 elements | 209.0 | 90.3 | 2.31× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,824.1 | 1,652.0 | 2.31× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 604.3 | 260.9 | 2.32× faster |
| column stack | 3 elements | 1,167.0 | 503.8 | 2.32× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 2,063.0 | 889.8 | 2.32× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 14,956.1 | 6,449.8 | 2.32× faster |
| integer abs | 3 elements, int64 | 226.0 | 97.4 | 2.32× faster |
| Output reuse: multiply | 512 × 3, float64 | 603.3 | 259.5 | 2.32× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 735.6 | 316.4 | 2.32× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 570.3 | 245.3 | 2.32× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 576.2 | 247.7 | 2.33× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 7,422.3 | 3,186.8 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 600.0 | 2.33× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,640.6 | 3,273.3 | 2.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 613.7 | 262.5 | 2.34× faster |
| floor | 1,024 elements | 440.8 | 188.5 | 2.34× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 510.3 | 218.2 | 2.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,310.0 | 560.0 | 2.34× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,423.8 | 1,463.0 | 2.34× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 470.0 | 2.34× faster |
| Arguments: transpose axes | 8 × 3, float64 | 413.3 | 176.5 | 2.34× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 575.4 | 245.7 | 2.34× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,164.9 | 924.2 | 2.34× faster |
| Output reuse: isnan | 512 × 3, float64 | 393.8 | 168.0 | 2.34× faster |
| integer operator.not equal | 1,024 elements, int64 | 473.6 | 201.8 | 2.35× faster |
| left shift | 1,024 elements | 554.6 | 236.3 | 2.35× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,302.4 | 979.7 | 2.35× faster |
| atleast 2d | 1,024 elements | 382.5 | 162.7 | 2.35× faster |
| integer operator.invert | 3 elements, int64 | 231.1 | 98.3 | 2.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,159.8 | 918.4 | 2.35× faster |
| atleast 2d | 3 elements | 380.0 | 161.5 | 2.35× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 540.6 | 229.7 | 2.35× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 8,929.9 | 3,791.4 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 450.0 | 2.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 550.4 | 233.6 | 2.36× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 6,047.2 | 2,564.8 | 2.36× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 685.2 | 290.6 | 2.36× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 545.3 | 231.2 | 2.36× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 575.0 | 243.7 | 2.36× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 542.2 | 229.7 | 2.36× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 15,940.9 | 6,749.6 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 782.8 | 331.3 | 2.36× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 578.9 | 244.9 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,562.9 | 1,083.6 | 2.37× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 575.4 | 243.0 | 2.37× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.1 | 230.5 | 2.37× faster |
| logical or | 1,024 elements | 771.2 | 325.5 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,550.0 | 4,450.0 | 2.37× faster |
| Column-major output: square | 128 × 256, float64, transposed | 6,028.7 | 2,542.4 | 2.37× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 547.8 | 231.0 | 2.37× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 963.3 | 405.8 | 2.37× faster |
| floor | 3 elements | 228.8 | 96.3 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 917.2 | 385.9 | 2.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 630.9 | 265.2 | 2.38× faster |
| divmod | 1,024 elements | 5,761.7 | 2,421.3 | 2.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 542.2 | 227.7 | 2.38× faster |
| integer power | 3 elements, int64 | 240.4 | 100.9 | 2.38× faster |
| where(condition): 1d | 512 elements | 1,120.0 | 470.0 | 2.38× faster |
| integer pow | 3 elements, int64 | 239.5 | 100.5 | 2.38× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,487.0 | 1,462.5 | 2.38× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,214.6 | 5,541.3 | 2.38× faster |
| bincount | 3 elements | 257.0 | 107.7 | 2.39× faster |
| fmin | 3 elements | 282.3 | 118.3 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,604.7 | 1,091.4 | 2.39× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 558.6 | 234.0 | 2.39× faster |
| unravel index | 3 elements | 574.3 | 240.3 | 2.39× faster |
| ceil | 3 elements | 229.2 | 95.8 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,177.8 | 909.8 | 2.39× faster |
| frombuffer | 3 elements | 226.5 | 94.5 | 2.40× faster |
| Output reuse: concatenate | 8 × 3, float64 | 467.5 | 195.0 | 2.40× faster |
| result type | 3 elements | 175.4 | 73.1 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 6,039.2 | 2,513.1 | 2.40× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,802.3 | 2,414.0 | 2.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.9 | 258.6 | 2.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 725.4 | 301.6 | 2.41× faster |
| result type | 1,024 elements | 167.2 | 69.5 | 2.41× faster |
| copysign | 3 elements | 275.5 | 114.5 | 2.41× faster |
| integer operator.negative | 3 elements, int64 | 235.8 | 98.0 | 2.41× faster |
| 2D tile | 48 × 64, reps (2, 3) | 6,464.6 | 2,686.0 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,742.2 | 723.4 | 2.41× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 382.0 | 158.6 | 2.41× faster |
| integer floor divide | 1,024 elements, int64 | 1,224.4 | 507.9 | 2.41× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 606.6 | 251.6 | 2.41× faster |
| operator.right shift | 1,024 elements | 612.0 | 253.7 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,175.0 | 901.6 | 2.41× faster |
| integer abs | 1,024 elements, int64 | 459.3 | 190.3 | 2.41× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 632.0 | 261.7 | 2.41× faster |
| negative | 1,024 elements | 435.7 | 180.4 | 2.42× faster |
| Output reuse: signbit | 512 × 3, float64 | 361.8 | 149.8 | 2.42× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 549.2 | 227.3 | 2.42× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,805.5 | 1,988.5 | 2.42× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,200.0 | 2.42× faster |
| ceil | 1,024 elements | 451.5 | 186.8 | 2.42× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 383.6 | 158.6 | 2.42× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 3,335.5 | 1,378.8 | 2.42× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 22,464.9 | 9,283.1 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 536.3 | 221.5 | 2.42× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 747.8 | 308.8 | 2.42× faster |
| operator.divmod | 1,024 elements | 2,046.3 | 844.4 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,700.0 | 4,000.0 | 2.43× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 610.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 607.8 | 250.4 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 612.5 | 252.3 | 2.43× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 6,164.4 | 2,536.9 | 2.43× faster |
| integer operator.add | 1,024 elements, int64 | 522.4 | 214.8 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,306.7 | 948.4 | 2.43× faster |
| Output reuse: floor divide | 8 × 3, float64 | 452.0 | 185.7 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 645.7 | 265.2 | 2.43× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,234.6 | 2,560.3 | 2.44× faster |
| searchsorted | 1,024 elements | 9,114.3 | 3,741.8 | 2.44× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 573.1 | 235.2 | 2.44× faster |
| integer not equal | 3 elements, int64 | 241.5 | 99.1 | 2.44× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,340.0 | 960.0 | 2.44× faster |
| frombuffer | 1,024 elements | 227.2 | 93.2 | 2.44× faster |
| logical and | 1,024 elements | 807.8 | 331.3 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 443.8 | 182.0 | 2.44× faster |
| integer operator.absolute | 3 elements, int64 | 231.7 | 95.0 | 2.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 532.8 | 218.4 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 612.1 | 250.8 | 2.44× faster |
| operator.left shift | 1,024 elements | 570.1 | 233.4 | 2.44× faster |
| abs | 1,024 elements | 456.3 | 186.8 | 2.44× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 646.1 | 264.5 | 2.44× faster |
| Arguments: tobytes order | 512 × 3, float64 | 855.0 | 350.0 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 445.3 | 182.0 | 2.45× faster |
| integer absolute | 1,024 elements, int64 | 465.9 | 190.4 | 2.45× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 726.6 | 296.9 | 2.45× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 546.9 | 223.4 | 2.45× faster |
| logical or | 3 elements | 257.9 | 105.3 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,078.5 | 440.0 | 2.45× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 614.8 | 250.8 | 2.45× faster |
| fmax | 3 elements | 283.5 | 115.5 | 2.45× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 8,805.8 | 3,586.8 | 2.46× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,947.7 | 3,640.2 | 2.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,212.5 | 900.0 | 2.46× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 621.1 | 252.4 | 2.46× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 621.1 | 252.3 | 2.46× faster |
| Output reuse: subtract | 512 × 3, float64 | 644.0 | 261.5 | 2.46× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,334.0 | 947.3 | 2.46× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,924.9 | 3,621.4 | 2.46× faster |
| Output reuse: not equal | 512 × 3, float64 | 585.0 | 237.0 | 2.47× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 8,969.6 | 3,628.6 | 2.47× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 8,847.8 | 3,578.4 | 2.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 547.7 | 221.5 | 2.47× faster |
| absolute | 1,024 elements | 467.1 | 188.9 | 2.47× faster |
| nanmax | 1,024 elements, finite/NaN | 1,951.0 | 789.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 4,400.5 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 4,400.0 | 2.48× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 648.4 | 261.7 | 2.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,140.0 | 460.0 | 2.48× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 6,529.8 | 2,634.0 | 2.48× faster |
| integer operator.positive | 3 elements, int64 | 232.1 | 93.6 | 2.48× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 623.1 | 251.2 | 2.48× faster |
| Column-major output: add | 128 × 256, float64, transposed | 8,633.7 | 3,478.9 | 2.48× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 11,060.6 | 4,454.5 | 2.48× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 6,692.4 | 2,693.5 | 2.48× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 710.6 | 285.9 | 2.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,173.9 | 1,275.8 | 2.49× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 552.0 | 221.5 | 2.49× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 11,072.8 | 4,443.0 | 2.49× faster |
| copy | 1,024 elements | 502.3 | 201.5 | 2.49× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,660.0 | 2.49× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 642.2 | 257.4 | 2.49× faster |
| divide | 3 elements | 238.2 | 95.4 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,533.6 | 1,014.1 | 2.50× faster |
| integer divmod | 1,024 elements, int64 | 1,915.6 | 766.4 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,000.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.5 | 3,800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,501.0 | 4,200.0 | 2.50× faster |
| integer greater equal | 3 elements, int64 | 243.9 | 97.5 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 580.9 | 232.0 | 2.50× faster |
| less | 3 elements | 254.6 | 101.6 | 2.51× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 621.1 | 247.7 | 2.51× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,838.4 | 1,530.6 | 2.51× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 6,629.1 | 2,642.4 | 2.51× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 656.3 | 261.3 | 2.51× faster |
| mod | 3 elements | 250.9 | 99.8 | 2.51× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 8,995.2 | 3,577.1 | 2.51× faster |
| 2D vector unary plus | pre-existing rows | 245.2 | 97.5 | 2.51× faster |
| arange | 3 elements | 293.0 | 116.5 | 2.52× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 421.9 | 167.6 | 2.52× faster |
| subtract | 3 elements | 257.2 | 102.1 | 2.52× faster |
| integer less equal | 3 elements, int64 | 242.1 | 96.1 | 2.52× faster |
| integer equal | 3 elements, int64 | 243.4 | 96.6 | 2.52× faster |
| floor divide | 3 elements | 253.2 | 100.4 | 2.52× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,525.4 | 1,000.8 | 2.52× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,060.0 | 420.0 | 2.52× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 553.1 | 219.1 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 650.0 | 257.4 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 585.9 | 232.0 | 2.53× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 647.3 | 256.3 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,398.5 | 949.6 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,541.4 | 1,005.5 | 2.53× faster |
| true divide | 3 elements | 241.9 | 95.7 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,348.1 | 928.5 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 648.8 | 256.3 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,408.2 | 951.2 | 2.53× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,402.3 | 2,527.6 | 2.53× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 611.7 | 241.4 | 2.53× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,531.0 | 1,391.8 | 2.54× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 489.8 | 193.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 6,514.1 | 2,566.0 | 2.54× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 392.3 | 154.5 | 2.54× faster |
| 3D vector negation | pre-existing rows | 244.6 | 96.3 | 2.54× faster |
| round.decimals | 3 elements | 1,595.5 | 627.8 | 2.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 612.5 | 241.0 | 2.54× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 712.9 | 280.5 | 2.54× faster |
| integer less | 3 elements, int64 | 241.3 | 94.9 | 2.54× faster |
| full | 1,024 elements | 729.0 | 286.5 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 3,850.5 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 780.5 | 306.6 | 2.55× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,709.7 | 2,632.6 | 2.55× faster |
| Arguments: reshape copy | 8 × 3, float64 | 743.5 | 291.5 | 2.55× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,960.0 | 1,160.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,424.6 | 950.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 3,800.0 | 2.55× faster |
| integer add | 3 elements, int64 | 241.3 | 94.5 | 2.55× faster |
| operator.floordiv | 1,024 elements | 1,253.7 | 490.8 | 2.55× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,273.1 | 1,280.9 | 2.56× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 104,012.4 | 40,702.6 | 2.56× faster |
| around.decimals | 3 elements | 1,592.8 | 623.3 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.5 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.5 | 899.9 | 2.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 442.8 | 173.0 | 2.56× faster |
| Array protocol: pickle | 3 int64 elements | 4,119.9 | 1,608.3 | 2.56× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 676.6 | 264.1 | 2.56× faster |
| equal | 3 elements | 261.7 | 102.1 | 2.56× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,385.2 | 930.1 | 2.56× faster |
| Output reuse: minimum | 512 × 3, float64 | 757.3 | 295.3 | 2.56× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 563.3 | 219.5 | 2.57× faster |
| diag | 32 elements | 1,040.3 | 405.0 | 2.57× faster |
| around.decimals | 1,024 elements | 2,198.3 | 855.8 | 2.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,768.4 | 688.3 | 2.57× faster |
| integer positive | 1,024 elements, int64 | 495.7 | 192.9 | 2.57× faster |
| integer subtract | 3 elements, int64 | 240.3 | 93.5 | 2.57× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 8,892.2 | 3,458.7 | 2.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 1,050.0 | 2.57× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 896.0 | 348.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 643.8 | 250.0 | 2.58× faster |
| Output reuse: maximum | 512 × 3, float64 | 761.0 | 295.5 | 2.58× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 395.5 | 153.5 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 562.9 | 218.4 | 2.58× faster |
| unravel index | 1,024 elements | 1,975.3 | 765.8 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,477.0 | 959.8 | 2.58× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,645.0 | 1,024.0 | 2.58× faster |
| greater equal | 3 elements | 251.6 | 97.4 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,850.5 | 4,200.0 | 2.58× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 521.5 | 201.8 | 2.58× faster |
| greater | 3 elements | 251.9 | 97.4 | 2.59× faster |
| bool | scalar 1,024 | 195.5 | 75.5 | 2.59× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 577.7 | 222.7 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,476.6 | 954.7 | 2.59× faster |
| invert | 1,024 elements | 496.8 | 191.4 | 2.60× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| multiply | 3 elements | 256.1 | 98.5 | 2.60× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 677.5 | 260.5 | 2.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.5 | 500.0 | 2.60× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 9,020.1 | 3,466.8 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 622.3 | 239.1 | 2.60× faster |
| not equal | 3 elements | 247.7 | 95.1 | 2.60× faster |
| remainder | 3 elements | 249.8 | 95.9 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 2,800.0 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 621.9 | 238.3 | 2.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,212.5 | 464.5 | 2.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.5 | 3,600.0 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,389.1 | 914.5 | 2.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 210.5 | 80.5 | 2.61× faster |
| integer operator.absolute | 1,024 elements, int64 | 482.9 | 184.6 | 2.62× faster |
| integer multiply | 3 elements, int64 | 239.4 | 91.5 | 2.62× faster |
| bool | scalar 3 | 196.3 | 75.0 | 2.62× faster |
| bitwise invert | 1,024 elements | 501.5 | 191.6 | 2.62× faster |
| bitwise not | 1,024 elements | 499.3 | 190.5 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,450.5 | 3,600.5 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.5 | 1,200.0 | 2.63× faster |
| bitwise or | 3 elements | 244.5 | 93.1 | 2.63× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 9,005.4 | 3,427.7 | 2.63× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 16,041.1 | 6,105.5 | 2.63× faster |
| reshape | 3 elements | 565.8 | 215.3 | 2.63× faster |
| round.decimals | 1,024 elements | 2,239.3 | 851.3 | 2.63× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,650.8 | 2,906.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 650.4 | 246.9 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,800.5 | 4,100.0 | 2.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 730.1 | 277.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 655.1 | 248.4 | 2.64× faster |
| diagonal | 1 × 3 | 523.0 | 198.2 | 2.64× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 6,531.5 | 2,475.2 | 2.64× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 2,224.0 | 842.5 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,312.9 | 875.8 | 2.64× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 717.2 | 271.1 | 2.65× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,342.2 | 884.8 | 2.65× faster |
| nanmin | 1,024 elements, finite/NaN | 2,006.5 | 757.5 | 2.65× faster |
| integer greater | 3 elements, int64 | 256.0 | 96.6 | 2.65× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 5,212.5 | 1,966.3 | 2.65× faster |
| shape | 1,024 elements | 193.0 | 72.8 | 2.65× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 657.0 | 247.7 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,339.5 | 882.0 | 2.65× faster |
| diag | 3 elements | 810.5 | 305.5 | 2.65× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 16,760.9 | 6,317.1 | 2.65× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,010.1 | 5,280.0 | 2.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,750.1 | 5,180.0 | 2.65× faster |
| shape | 3 elements | 193.0 | 72.7 | 2.65× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 9,156.7 | 3,444.0 | 2.66× faster |
| Output reuse: square | 8 × 3, float64 | 206.3 | 77.5 | 2.66× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 473.3 | 177.8 | 2.66× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,473.9 | 928.9 | 2.66× faster |
| bitwise xor | 3 elements | 242.9 | 91.2 | 2.66× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,875.1 | 5,200.0 | 2.67× faster |
| integer operator.positive | 1,024 elements, int64 | 485.0 | 181.7 | 2.67× faster |
| transpose | 16 × 64 | 334.8 | 125.3 | 2.67× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 6,100.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 676.6 | 253.1 | 2.67× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 8,905.7 | 3,329.3 | 2.67× faster |
| integer operator.invert | 1,024 elements, int64 | 490.5 | 183.3 | 2.68× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 562.5 | 210.2 | 2.68× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,478.9 | 925.8 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,399.2 | 894.9 | 2.68× faster |
| Output reuse: sign | 8 × 3, float64 | 215.3 | 80.3 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,408.6 | 897.7 | 2.68× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,298.3 | 856.5 | 2.68× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 682.0 | 253.9 | 2.69× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 14,695.6 | 5,467.8 | 2.69× faster |
| Array method: max | 3 elements | 357.0 | 132.8 | 2.69× faster |
| bitwise and | 3 elements | 246.8 | 91.8 | 2.69× faster |
| fmin.different | 3 elements | 263.5 | 98.0 | 2.69× faster |
| Output reuse: sqrt | 8 × 3, float64 | 200.5 | 74.3 | 2.70× faster |
| full like | 1,024 elements | 859.5 | 318.5 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 999.9 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 999.9 | 2.70× faster |
| right shift | 3 elements | 242.9 | 89.9 | 2.70× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,711.4 | 2,481.0 | 2.71× faster |
| transpose | 1 × 3 | 336.3 | 124.3 | 2.71× faster |
| Arguments: unique equal nan | 512 elements | 7,120.1 | 2,630.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 4,100.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,101.0 | 4,100.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,338.3 | 862.9 | 2.71× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 6,651.0 | 2,453.1 | 2.71× faster |
| diagonal | 32 × 32 | 541.0 | 199.5 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,850.5 | 4,000.0 | 2.71× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 692.2 | 255.1 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,140.0 | 420.0 | 2.71× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,140.1 | 420.0 | 2.71× faster |
| less equal | 3 elements | 262.6 | 96.7 | 2.72× faster |
| Array method: min | 3 elements | 360.2 | 132.6 | 2.72× faster |
| nonzero | 3 elements | 434.8 | 160.0 | 2.72× faster |
| left shift | 3 elements | 255.2 | 93.9 | 2.72× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 695.7 | 255.9 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,150.5 | 4,100.0 | 2.72× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 10,921.5 | 4,015.7 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,911.5 | 702.8 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 646.5 | 237.5 | 2.72× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,486.4 | 910.6 | 2.73× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,550.0 | 1,300.0 | 2.73× faster |
| 2D vector negation | pre-existing rows | 249.9 | 91.5 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,200.0 | 4,100.0 | 2.73× faster |
| 3D vector unary plus | pre-existing rows | 254.6 | 93.2 | 2.73× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 692.6 | 253.5 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,500.0 | 2.73× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,531.7 | 926.2 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,421.5 | 885.6 | 2.73× faster |
| floor divide | 1,024 elements | 4,854.1 | 1,773.9 | 2.74× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,150.1 | 420.0 | 2.74× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.8 | 98.5 | 2.74× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 655.1 | 239.1 | 2.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,473.5 | 902.7 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,406.3 | 878.1 | 2.74× faster |
| Output reuse: invert | 512 × 3, int64 | 504.3 | 184.0 | 2.74× faster |
| Output reuse: add | 32,768 elements, packed float64 | 8,840.7 | 3,224.6 | 2.74× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 657.8 | 239.8 | 2.74× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 5,233.9 | 1,907.0 | 2.74× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,486.3 | 1,268.3 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,398.9 | 872.7 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,516.4 | 915.2 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 650.0 | 235.9 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.5 | 4,500.0 | 2.76× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,217.8 | 804.8 | 2.76× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 11,259.2 | 4,082.3 | 2.76× faster |
| eye | 32 × 32 | 1,008.3 | 365.5 | 2.76× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 664.5 | 240.6 | 2.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 934.8 | 338.3 | 2.76× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,522.6 | 2,721.0 | 2.76× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 659.8 | 238.3 | 2.77× faster |
| arange | 1,024 elements | 620.3 | 223.9 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,400.0 | 2.77× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 294.0 | 106.0 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 663.3 | 239.1 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,411.8 | 868.8 | 2.78× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 9,155.6 | 3,290.9 | 2.78× faster |
| outer | 1,024 elements | 6,788.6 | 2,439.5 | 2.78× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,536.0 | 910.9 | 2.78× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 420.0 | 2.79× faster |
| Arguments: interp period | 512 elements | 9,530.1 | 3,420.0 | 2.79× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 701.2 | 251.6 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| eye | 2 × 2 | 751.5 | 269.3 | 2.79× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,168.0 | 776.3 | 2.79× faster |
| ones | 1,024 elements | 793.5 | 283.5 | 2.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 999.9 | 2.80× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,548.9 | 910.2 | 2.80× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,130.6 | 2,902.3 | 2.80× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 6,696.6 | 2,390.2 | 2.80× faster |
| 3D vector subtraction | pre-existing rows | 281.4 | 100.4 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 671.1 | 239.1 | 2.81× faster |
| Array method: all | 1,024 elements | 802.9 | 286.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,950.5 | 4,250.5 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,101.0 | 4,300.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,670.3 | 948.1 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,421.9 | 859.4 | 2.82× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,553.2 | 905.5 | 2.82× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 686.3 | 243.0 | 2.82× faster |
| Output reuse: invert | 8 × 3, int64 | 205.0 | 72.5 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,680.5 | 947.7 | 2.83× faster |
| count nonzero | 3 elements | 236.3 | 83.5 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,497.3 | 881.3 | 2.83× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,500.0 | 4,050.5 | 2.84× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,546.5 | 896.9 | 2.84× faster |
| integer operator.greater equal | 3 elements, int64 | 264.9 | 93.2 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,550.4 | 896.9 | 2.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 5,801.0 | 2.84× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 405.4 | 142.5 | 2.84× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 739.5 | 259.8 | 2.85× faster |
| integer operator.less equal | 3 elements, int64 | 263.3 | 92.5 | 2.85× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 713.5 | 250.5 | 2.85× faster |
| Output reuse: isinf | 8 × 3, float64 | 221.0 | 77.5 | 2.85× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 713.3 | 250.0 | 2.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 4,100.0 | 2.85× faster |
| Array method: prod | 3 elements | 440.5 | 154.3 | 2.85× faster |
| integer operator.less | 3 elements, int64 | 262.1 | 91.8 | 2.86× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.5 | 4,200.0 | 2.86× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 716.3 | 250.5 | 2.86× faster |
| Output reuse: floor | 8 × 3, float64 | 216.0 | 75.5 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,150.0 | 1,100.5 | 2.86× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 18,348.4 | 6,408.8 | 2.86× faster |
| 2D vector addition | pre-existing rows | 268.9 | 93.8 | 2.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,245.5 | 434.0 | 2.87× faster |
| Output reuse: sum | 512 × 3, float64 | 4,690.8 | 1,633.3 | 2.87× faster |
| vstack | 1,024 elements | 1,683.0 | 585.8 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 419.9 | 146.1 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,478.5 | 859.4 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,254.8 | 435.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,850.5 | 4,100.0 | 2.89× faster |
| Output reuse: isnan | 8 × 3, float64 | 210.0 | 72.5 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 4,100.5 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 4,100.0 | 2.90× faster |
| 2D vector subtraction | pre-existing rows | 286.6 | 98.6 | 2.91× faster |
| integer operator.power | 1,024 elements, int64 | 1,556.8 | 534.9 | 2.91× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.1 | 450.0 | 2.91× faster |
| integer operator.multiply | 3 elements, int64 | 263.9 | 90.5 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 270.1 | 92.4 | 2.92× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 4,100.5 | 2.93× faster |
| flip | 3 elements | 366.8 | 125.3 | 2.93× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.0 | 91.8 | 2.93× faster |
| flip | 1,024 elements | 366.3 | 125.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 4,500.0 | 2.93× faster |
| copy | 3 elements | 319.0 | 108.7 | 2.93× faster |
| Output reuse: abs | 8 × 3, float64 | 208.5 | 71.0 | 2.94× faster |
| integer operator.greater | 3 elements, int64 | 278.7 | 94.9 | 2.94× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 800.0 | 2.94× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 571.1 | 194.1 | 2.94× faster |
| Output reuse: signbit | 8 × 3, float64 | 214.8 | 73.0 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,791.4 | 608.6 | 2.94× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 5,071.0 | 1,721.0 | 2.95× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 2,212.8 | 750.8 | 2.95× faster |
| Output reuse: copysign | 512 × 3, float64 | 982.3 | 333.0 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,194.6 | 743.8 | 2.95× faster |
| Output reuse: negative | 8 × 3, float64 | 209.5 | 71.0 | 2.95× faster |
| Output reuse: isfinite | 8 × 3, float64 | 221.5 | 75.0 | 2.95× faster |
| frombuffer.offset | 1,024 elements | 424.8 | 143.8 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,679.7 | 905.9 | 2.96× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,134.3 | 721.5 | 2.96× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,102.3 | 1,386.5 | 2.96× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,550.5 | 1,200.0 | 2.96× faster |
| interp.periodic | 1,024 elements | 24,931.2 | 8,425.8 | 2.96× faster |
| integer operator.not equal | 3 elements, int64 | 278.3 | 94.0 | 2.96× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,758.8 | 6,659.7 | 2.97× faster |
| Output reuse: ceil | 8 × 3, float64 | 205.7 | 69.3 | 2.97× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,240.3 | 754.7 | 2.97× faster |
| 3D vector addition | pre-existing rows | 277.5 | 93.4 | 2.97× faster |
| sort | 3 elements, non-monotonic | 581.8 | 195.8 | 2.97× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,300.0 | 2.98× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,958.1 | 1,664.7 | 2.98× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,656.5 | 555.8 | 2.98× faster |
| 2D vector component-wise multiplication | pre-existing rows | 278.1 | 93.3 | 2.98× faster |
| 3D vector component-wise division | pre-existing rows | 263.1 | 88.2 | 2.98× faster |
| Output reuse: rint | 8 × 3, float64 | 203.0 | 68.0 | 2.99× faster |
| squeeze | 1 × 3 | 255.5 | 85.3 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| Arguments: bincount weights | 512 elements | 960.0 | 320.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 899.9 | 3.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,015.0 | 670.0 | 3.01× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 14,770.6 | 4,901.0 | 3.01× faster |
| Array protocol: iter | 3 int64 elements | 472.7 | 156.7 | 3.02× faster |
| normalize | 1,024 elements | 1,928.9 | 638.9 | 3.02× faster |
| intp | scalar 3 | 227.5 | 75.3 | 3.02× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 19,796.6 | 6,552.4 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,250.0 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,350.0 | 2,100.0 | 3.02× faster |
| int64 | scalar 1,024 | 224.5 | 74.2 | 3.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,803.5 | 593.7 | 3.04× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 381.0 | 125.3 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,650.0 | 1,200.0 | 3.04× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 8,138.3 | 2,674.8 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| frombuffer.offset | 3 elements | 423.5 | 138.8 | 3.05× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 3,263.0 | 1,069.3 | 3.05× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 582.0 | 190.6 | 3.05× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 676.2 | 221.1 | 3.06× faster |
| intp | scalar 1,024 | 227.0 | 74.2 | 3.06× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 397.8 | 130.0 | 3.06× faster |
| Array method: any | 3 elements | 739.0 | 241.5 | 3.06× faster |
| operator.right shift | 3 elements | 267.7 | 87.4 | 3.06× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,034.5 | 664.0 | 3.06× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 15,105.4 | 4,929.8 | 3.06× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 610.0 | 3.07× faster |
| Output reuse: trunc | 8 × 3, float64 | 212.5 | 69.3 | 3.07× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 393.5 | 128.2 | 3.07× faster |
| fliplr | 1,024 elements | 299.3 | 97.5 | 3.07× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 2,014.8 | 656.0 | 3.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,892.2 | 616.0 | 3.07× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,002.6 | 3,905.6 | 3.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,769.2 | 900.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 388.5 | 125.8 | 3.09× faster |
| operator.xor | 3 elements | 269.3 | 87.2 | 3.09× faster |
| Output reuse: positive | 8 × 3, float64 | 211.0 | 68.3 | 3.09× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 100,371.6 | 32,480.3 | 3.09× faster |
| fliplr | 3 elements | 299.8 | 97.0 | 3.09× faster |
| int64 | scalar 3 | 228.0 | 73.7 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| integer operator.subtract | 3 elements, int64 | 263.4 | 85.0 | 3.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,815.3 | 908.2 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,201.0 | 4,900.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,900.0 | 3.11× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 3,332.8 | 1,072.8 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 722.3 | 232.0 | 3.11× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,337.2 | 429.1 | 3.12× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,466.3 | 470.5 | 3.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.6 | 87.0 | 3.12× faster |
| array equiv | 3 elements | 1,209.3 | 387.3 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.5 | 4,900.0 | 3.12× faster |
| integer operator.add | 3 elements, int64 | 271.5 | 86.9 | 3.12× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.1 | 2,220.0 | 3.13× faster |
| Output reuse: fmin | 8 × 3, float64 | 341.5 | 109.2 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| isclose | 128 × 128, strided int64, broadcast column | 48,250.7 | 15,398.9 | 3.13× faster |
| matmul | 3 elements | 455.0 | 145.1 | 3.14× faster |
| random.randint | 1,024 elements | 8,825.6 | 2,810.8 | 3.14× faster |
| Output reuse: hypot | 8 × 3, float64 | 407.5 | 129.7 | 3.14× faster |
| operator.left shift | 3 elements | 279.6 | 88.9 | 3.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,050.0 | 3.15× faster |
| count nonzero | 1,024 elements | 537.8 | 170.8 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| fromiter | 1,024 elements | 13,929.6 | 4,421.3 | 3.15× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| broadcast arrays | 1,024 elements | 984.5 | 312.0 | 3.16× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| logical xor | 1,024 elements | 920.2 | 291.2 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 678.9 | 214.8 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 716.8 | 226.6 | 3.16× faster |
| Output reuse: fmax | 8 × 3, float64 | 343.3 | 108.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 735.6 | 232.0 | 3.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 910.0 | 286.5 | 3.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,116.8 | 665.6 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.5 | 4,700.0 | 3.19× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 546.5 | 171.1 | 3.19× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 515.3 | 161.3 | 3.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,050.0 | 4,700.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 543.4 | 169.5 | 3.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,099.2 | 654.7 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,711.4 | 843.4 | 3.21× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 522.9 | 162.6 | 3.22× faster |
| Output reuse: fabs | 8 × 3, float64 | 222.0 | 69.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.5 | 900.0 | 3.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,910.2 | 592.2 | 3.23× faster |
| ix  | 1,024 elements | 1,669.3 | 517.3 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,230.9 | 691.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 1,300.0 | 3.23× faster |
| random.rand | 3 elements | 450.3 | 139.3 | 3.23× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 1,020.0 | 3.24× faster |
| trace | 32 × 32 | 811.5 | 250.8 | 3.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,365.0 | 730.0 | 3.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,037.9 | 628.1 | 3.24× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.1 | 158.0 | 3.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,971.5 | 914.9 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 800.0 | 3.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.5 | 1,000.0 | 3.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,971.1 | 913.3 | 3.25× faster |
| broadcast arrays | 3 elements | 987.0 | 303.3 | 3.25× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,983.3 | 1,529.5 | 3.26× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,100.5 | 3,100.0 | 3.26× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 534.6 | 164.0 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,700.0 | 4,500.0 | 3.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,941.1 | 899.2 | 3.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 700.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,849.6 | 869.5 | 3.28× faster |
| integer pow | 1,024 elements, int64 | 1,513.7 | 461.8 | 3.28× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,224.0 | 983.5 | 3.28× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 499.4 | 152.3 | 3.28× faster |
| integer power | 1,024 elements, int64 | 1,508.6 | 459.8 | 3.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,450.0 | 1,050.0 | 3.29× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,478.1 | 3,185.5 | 3.29× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,100.0 | 3.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,246.1 | 682.4 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 18,972.2 | 5,760.8 | 3.29× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,110.2 | 944.1 | 3.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,831.3 | 859.4 | 3.29× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.7 | 155.6 | 3.29× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,550.5 | 3,200.0 | 3.30× faster |
| array equiv | 1,024 elements | 1,455.0 | 441.3 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 706.6 | 214.1 | 3.30× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,964.1 | 896.5 | 3.31× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 578.9 | 175.0 | 3.31× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,186.3 | 358.5 | 3.31× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,059.8 | 622.3 | 3.31× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 518.3 | 156.5 | 3.31× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 3,200.0 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.5 | 800.0 | 3.31× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 121,803.3 | 36,756.8 | 3.31× faster |
| 3D vector addition | indexed row, tuple as left operand | 522.6 | 157.7 | 3.31× faster |
| integer remainder | 1,024 elements, int64 | 1,653.6 | 496.9 | 3.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,185.6 | 956.7 | 3.33× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 527.8 | 158.5 | 3.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,265.0 | 680.0 | 3.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,134.4 | 941.0 | 3.33× faster |
| vstack | 3 elements | 1,246.5 | 374.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.5 | 600.0 | 3.33× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 125,082.6 | 37,491.8 | 3.34× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,025.4 | 607.0 | 3.34× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,070.1 | 320.0 | 3.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,148.9 | 941.4 | 3.34× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,383.2 | 1,010.9 | 3.35× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 12,020.6 | 3,591.3 | 3.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,127.4 | 633.6 | 3.36× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 864.8 | 257.5 | 3.36× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 2,132.0 | 633.8 | 3.36× faster |
| vecdot | 3 elements | 444.5 | 132.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 950.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.5 | 3.37× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 799.9 | 3.38× faster |
| integer mod | 1,024 elements, int64 | 1,677.6 | 497.0 | 3.38× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 556.6 | 164.8 | 3.38× faster |
| cumprod | 1,024 elements | 4,444.4 | 1,313.0 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 759.0 | 224.2 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,400.0 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,750.0 | 4,650.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,202.4 | 944.2 | 3.39× faster |
| random.rand | 1,024 elements | 3,842.5 | 1,131.3 | 3.40× faster |
| ix  | 3 elements | 1,779.7 | 523.8 | 3.40× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,452.8 | 2,193.0 | 3.40× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.7 | 156.4 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 500.0 | 3.40× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 500.0 | 3.40× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,263.7 | 665.6 | 3.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 510.8 | 149.9 | 3.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 543.8 | 159.4 | 3.41× faster |
| trace | 1 × 3 | 820.0 | 240.3 | 3.41× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.1 | 150.0 | 3.41× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 571.1 | 167.2 | 3.42× faster |
| random.uniform | 1,024 elements | 4,840.3 | 1,417.0 | 3.42× faster |
| Arguments: take clip | 8 × 3, float64 | 779.5 | 228.0 | 3.42× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,672.3 | 781.3 | 3.42× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 571.9 | 167.2 | 3.42× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 840.8 | 245.3 | 3.43× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,512.5 | 441.0 | 3.43× faster |
| Output reuse: copysign | 8 × 3, float64 | 344.0 | 100.3 | 3.43× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 711.0 | 207.3 | 3.43× faster |
| Output reuse: add | 8 × 3, float64 | 341.3 | 99.5 | 3.43× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,075.8 | 1,479.5 | 3.43× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.5 | 800.0 | 3.44× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,105.5 | 901.6 | 3.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 290.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 575.4 | 166.4 | 3.46× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.8 | 158.5 | 3.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 543.8 | 157.0 | 3.46× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 515.3 | 148.7 | 3.47× faster |
| array equal | 1,024 elements | 1,258.0 | 362.8 | 3.47× faster |
| divmod | 3 elements | 578.9 | 166.7 | 3.47× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 11,701.9 | 3,369.3 | 3.47× faster |
| take | 1,024 elements | 1,454.5 | 418.5 | 3.48× faster |
| logical not | 1,024 elements | 737.8 | 212.2 | 3.48× faster |
| Array method: sum | 1,024 elements | 536.4 | 154.1 | 3.48× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 626.6 | 179.7 | 3.49× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,263.8 | 649.0 | 3.49× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 550.0 | 3.49× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 550.0 | 3.49× faster |
| flatnonzero | 3 elements | 814.8 | 233.0 | 3.50× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,076.8 | 593.5 | 3.50× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 970.5 | 277.3 | 3.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 500.0 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.5 | 600.0 | 3.50× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,680.8 | 479.1 | 3.51× faster |
| diff | 3 elements | 1,453.8 | 414.3 | 3.51× faster |
| diff | 1,024 elements | 1,770.8 | 504.5 | 3.51× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 768.3 | 218.8 | 3.51× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,702.5 | 1,336.8 | 3.52× faster |
| positive | 1,024 elements | 648.4 | 184.1 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,100.0 | 3.52× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 550.8 | 156.2 | 3.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,350.5 | 950.0 | 3.53× faster |
| Array method: prod | 1,024 elements | 1,691.3 | 479.3 | 3.53× faster |
| 3D vector addition | indexed row, tuple as right operand | 528.0 | 149.4 | 3.53× faster |
| mod | 1,024 elements | 5,201.9 | 1,470.2 | 3.54× faster |
| ravel multi index | 3 elements | 689.3 | 194.8 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| integer divide | 3 elements, int64 | 513.1 | 144.6 | 3.55× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 12,341.9 | 3,476.8 | 3.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,256.3 | 916.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| isclose | 128 × 128, strided float64, broadcast column | 47,137.9 | 13,254.6 | 3.56× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,358.8 | 663.0 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 544.3 | 152.9 | 3.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 2,165.3 | 607.8 | 3.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,315.0 | 369.0 | 3.56× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 618.8 | 173.4 | 3.57× faster |
| remainder | 1,024 elements | 4,939.3 | 1,382.0 | 3.57× faster |
| ones like | 1,024 elements | 1,025.5 | 286.3 | 3.58× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 475.5 | 132.7 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| sort | 16 × 64, bool, strided axis 0 | 13,073.9 | 3,643.3 | 3.59× faster |
| Output reuse: subtract | 8 × 3, float64 | 339.5 | 94.5 | 3.59× faster |
| Arguments: index tuple | 8 × 3, float64 | 995.5 | 277.0 | 3.59× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,645.1 | 1,570.0 | 3.60× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 3,059.8 | 850.8 | 3.60× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,111.0 | 586.8 | 3.60× faster |
| linspace: retstep=True | 512 samples | 3,130.0 | 870.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 750.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 650.0 | 3.60× faster |
| Output reuse: divide | 8 × 3, float64 | 352.8 | 98.0 | 3.60× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.8 | 433.5 | 3.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,722.3 | 478.1 | 3.60× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,965.0 | 545.0 | 3.61× faster |
| Output reuse: mean | 512 × 3, float64 | 5,902.1 | 1,636.0 | 3.61× faster |
| Output reuse: logical not | 512 × 3, float64 | 882.8 | 244.5 | 3.61× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 5,033.3 | 1,393.5 | 3.61× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,812.6 | 2,991.8 | 3.61× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,875.0 | 1,348.3 | 3.62× faster |
| identity | 32 × 32 | 1,417.8 | 392.0 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,967.2 | 820.3 | 3.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,524.2 | 697.7 | 3.62× faster |
| allclose | 128 × 128, strided float64, broadcast column | 49,397.4 | 13,626.9 | 3.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| Arguments: searchsorted right | 512 elements | 800.0 | 220.0 | 3.64× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 124,298.6 | 34,175.3 | 3.64× faster |
| integer true divide | 3 elements, int64 | 538.4 | 147.8 | 3.64× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 22,860.7 | 6,272.3 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,291.8 | 628.5 | 3.65× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 718.0 | 196.9 | 3.65× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,170.0 | 595.0 | 3.65× faster |
| squared length | 128 values, packed bool | 197.0 | 54.0 | 3.65× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 854.3 | 233.8 | 3.65× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 559.6 | 153.0 | 3.66× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,830.1 | 500.0 | 3.66× faster |
| integer operator.matmul | 3 elements, int64 | 460.5 | 125.8 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 599.9 | 3.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 932.3 | 254.0 | 3.67× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 122,403.6 | 33,323.5 | 3.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 703.5 | 191.5 | 3.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,022.3 | 822.7 | 3.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 625.8 | 170.3 | 3.67× faster |
| argmax | 1,024 elements | 1,085.8 | 295.3 | 3.68× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 11,491.0 | 3,119.5 | 3.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,698.1 | 460.9 | 3.68× faster |
| Array method: any | 1,024 elements | 904.8 | 245.5 | 3.69× faster |
| array equal | 3 elements | 921.5 | 250.0 | 3.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,170.2 | 4,655.0 | 3.69× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.5 | 3.70× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 126,072.3 | 34,103.5 | 3.70× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 624.6 | 168.7 | 3.70× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 646.9 | 174.6 | 3.71× faster |
| copysign | 1,024 elements | 1,349.8 | 364.3 | 3.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,255.5 | 878.1 | 3.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 433.1 | 116.7 | 3.71× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 179,990.0 | 48,481.2 | 3.71× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 675.8 | 182.0 | 3.71× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 731.3 | 196.9 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: left shift | 512 × 3, int64 | 712.8 | 191.5 | 3.72× faster |
| Output reuse: multiply | 8 × 3, float64 | 361.3 | 97.0 | 3.72× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 550.0 | 3.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 2,006.7 | 537.9 | 3.73× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 634.4 | 169.9 | 3.73× faster |
| broadcast shapes | 1,024 elements | 953.3 | 255.3 | 3.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: positive | 512 × 3, float64 | 754.5 | 201.0 | 3.75× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 123,943.3 | 32,990.5 | 3.76× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.3 | 213.0 | 3.76× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 649.2 | 172.7 | 3.76× faster |
| count nonzero | 16,384 values, packed bool | 814.8 | 215.8 | 3.78× faster |
| Output reuse: minimum | 8 × 3, float64 | 343.0 | 90.8 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,042.1 | 2,392.0 | 3.78× faster |
| where | 3 elements | 502.2 | 132.8 | 3.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,802.4 | 476.6 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 694.5 | 183.6 | 3.78× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,730.1 | 1,250.0 | 3.78× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,981.5 | 1,316.3 | 3.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,624.2 | 693.4 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 701.2 | 185.2 | 3.79× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 447.1 | 117.9 | 3.79× faster |
| 3D vector subtraction | existing row, tuple as right operand | 445.4 | 117.4 | 3.79× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 659.8 | 173.8 | 3.80× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 14,026.4 | 3,693.9 | 3.80× faster |
| where | 1,024 elements | 1,081.9 | 284.9 | 3.80× faster |
| Arguments: full like shape | 8 × 3, float64 | 801.3 | 211.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,136.4 | 561.3 | 3.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,664.5 | 700.0 | 3.81× faster |
| rollaxis | 16 × 64 | 538.3 | 141.3 | 3.81× faster |
| Output reuse: maximum | 8 × 3, float64 | 344.3 | 90.3 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.5 | 800.0 | 3.81× faster |
| linspace: dtype=bool | 512 samples | 3,740.0 | 980.0 | 3.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 550.0 | 3.82× faster |
| squared length | 16,384 values, packed bool | 818.3 | 214.3 | 3.82× faster |
| hstack | 1,024 elements | 1,359.4 | 355.8 | 3.82× faster |
| identity | 2 × 2 | 1,119.5 | 293.0 | 3.82× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 857.3 | 224.0 | 3.83× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 428.2 | 111.8 | 3.83× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,450.5 | 900.0 | 3.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 430.5 | 112.2 | 3.84× faster |
| rollaxis | 1 × 3 | 541.5 | 141.0 | 3.84× faster |
| stack | 1,024 elements | 1,855.9 | 482.6 | 3.85× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 22,365.2 | 5,815.5 | 3.85× faster |
| Arguments: ones like shape | 8 × 3, float64 | 811.5 | 210.5 | 3.86× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D vector subtraction | existing row, tuple as left operand | 439.1 | 113.8 | 3.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,629.3 | 680.9 | 3.86× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,701.0 | 440.3 | 3.86× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 13,906.1 | 3,594.4 | 3.87× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 486.8 | 125.5 | 3.88× faster |
| squared distance | 1,024 elements | 1,327.7 | 342.2 | 3.88× faster |
| count nonzero | 128 values, packed bool | 196.0 | 50.5 | 3.88× faster |
| squared length | 128 values, stepped bool | 221.3 | 57.0 | 3.88× faster |
| linspace: dtype=int64 | 512 samples | 4,080.1 | 1,050.1 | 3.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,055.9 | 528.9 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| interp | 3 elements | 570.5 | 146.3 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 2,037.1 | 521.9 | 3.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,734.8 | 443.7 | 3.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 802.5 | 205.0 | 3.91× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 1,200.0 | 3.92× faster |
| matmul | 1,024 elements | 897.8 | 229.2 | 3.92× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 17,112.1 | 4,366.0 | 3.92× faster |
| 2D vector addition | existing row, tuple as right operand | 451.9 | 115.1 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 2,011.7 | 511.7 | 3.93× faster |
| linalg.norm | 1,024 elements | 1,231.7 | 313.0 | 3.94× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 185,236.3 | 47,060.4 | 3.94× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,090.1 | 1,800.0 | 3.94× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,149.2 | 545.3 | 3.94× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 2,043.8 | 517.2 | 3.95× faster |
| 3D vector addition | existing row, tuple as left operand | 446.2 | 112.7 | 3.96× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,070.1 | 1,280.0 | 3.96× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 11,085.1 | 2,794.3 | 3.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,416.1 | 1,112.9 | 3.97× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,080.0 | 1,280.0 | 3.97× faster |
| 3D vector addition | existing row, tuple as right operand | 464.8 | 117.0 | 3.97× faster |
| integer operator.true divide | 3 elements, int64 | 536.0 | 134.8 | 3.98× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,494.2 | 877.4 | 3.98× faster |
| Array method: sum | 3 elements | 374.1 | 93.6 | 4.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 750.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,400.0 | 600.0 | 4.00× faster |
| 2D vector addition | existing row, tuple as left operand | 449.8 | 112.2 | 4.01× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 439.3 | 108.9 | 4.03× faster |
| 3D vector subtraction | existing row, tuple as left operand | 478.5 | 118.6 | 4.03× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 23,175.4 | 5,734.5 | 4.04× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 65,854.6 | 16,276.4 | 4.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,700.1 | 420.0 | 4.05× faster |
| interp.unordered | 3 elements | 566.0 | 139.5 | 4.06× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 2,095.0 | 516.3 | 4.06× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 729.3 | 179.5 | 4.06× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 12,789.6 | 3,142.3 | 4.07× faster |
| full like | 3 elements | 613.5 | 150.5 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 778.1 | 190.6 | 4.08× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 2,029.8 | 497.0 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 762.9 | 186.7 | 4.09× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,300.0 | 806.8 | 4.09× faster |
| operator.matmul | 3 elements | 435.5 | 106.0 | 4.11× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,978.3 | 480.0 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 790.2 | 191.4 | 4.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 468.5 | 113.2 | 4.14× faster |
| argsort | 16 × 64, bool, strided axis 0 | 13,834.6 | 3,336.3 | 4.15× faster |
| 2D vector subtraction | existing row, tuple as right operand | 460.3 | 110.9 | 4.15× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.6 | 112.1 | 4.15× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 190.0 | 4.16× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 789.9 | 189.9 | 4.16× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 446.0 | 107.2 | 4.16× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,227.0 | 535.2 | 4.16× faster |
| repeat | 1,024 elements | 2,008.5 | 482.3 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| radians | 1,024 elements | 1,266.7 | 303.5 | 4.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 550.0 | 4.18× faster |
| degrees | 1,024 elements | 1,275.8 | 304.8 | 4.19× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 189.8 | 45.3 | 4.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,361.4 | 563.3 | 4.19× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,453.2 | 1,062.1 | 4.19× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,665.0 | 870.0 | 4.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.8 | 178.1 | 4.22× faster |
| rad2deg | 1,024 elements | 1,221.1 | 289.4 | 4.22× faster |
| Output reuse: greater equal | 8 × 3, float64 | 351.5 | 83.3 | 4.22× faster |
| deg2rad | 1,024 elements | 1,285.5 | 304.6 | 4.22× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 729.7 | 172.7 | 4.23× faster |
| full | 3 elements | 498.8 | 118.0 | 4.23× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,521.8 | 358.5 | 4.24× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 800.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 727.4 | 171.1 | 4.25× faster |
| broadcast shapes | 3 elements | 951.8 | 223.5 | 4.26× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,137.0 | 266.8 | 4.26× faster |
| cumsum | 1,024 elements | 4,460.3 | 1,046.3 | 4.26× faster |
| integer divide | 1,024 elements, int64 | 1,381.6 | 323.9 | 4.27× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 186.7 | 43.7 | 4.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: searchsorted right | 8 elements | 747.8 | 175.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,000.0 | 4.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.5 | 500.0 | 4.30× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,228.5 | 518.0 | 4.30× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 738.3 | 171.5 | 4.30× faster |
| integer true divide | 1,024 elements, int64 | 1,304.5 | 302.7 | 4.31× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 860.6 | 199.2 | 4.32× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,211.4 | 511.7 | 4.32× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 28,114.5 | 6,496.1 | 4.33× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 6,490.6 | 1,499.3 | 4.33× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,973.2 | 5,302.4 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 741.4 | 171.1 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 180.0 | 4.33× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 1,200.0 | 4.33× faster |
| zeros like: dtype=int | 8 elements | 780.1 | 180.0 | 4.33× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 301.3 | 69.5 | 4.34× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,211.7 | 508.6 | 4.35× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 400.0 | 4.35× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 748.4 | 171.9 | 4.35× faster |
| vecdot | 1,024 elements | 903.8 | 207.5 | 4.36× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 201.6 | 46.1 | 4.37× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,368.6 | 312.4 | 4.38× faster |
| Output reuse: less | 8 × 3, float64 | 350.5 | 80.0 | 4.38× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,235.0 | 510.0 | 4.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 811.7 | 185.2 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 763.7 | 174.2 | 4.38× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,150.0 | 490.0 | 4.39× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 918.8 | 209.4 | 4.39× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 192.2 | 43.8 | 4.39× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,622.4 | 2,645.3 | 4.39× faster |
| Output reuse: not equal | 8 × 3, float64 | 346.5 | 78.8 | 4.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,199.2 | 727.4 | 4.40× faster |
| Output reuse: amax | 512 × 3, float64 | 8,494.3 | 1,930.8 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 500.0 | 4.40× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,672.8 | 1,058.3 | 4.42× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,700.2 | 6,260.1 | 4.42× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 378.5 | 85.5 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| hypot | 1,024 elements | 4,322.7 | 975.2 | 4.43× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,390.1 | 990.0 | 4.43× faster |
| Output reuse: less equal | 8 × 3, float64 | 361.0 | 81.3 | 4.44× faster |
| Output reuse: greater | 8 × 3, float64 | 350.8 | 79.0 | 4.44× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,820.0 | 1,085.3 | 4.44× faster |
| Output reuse: equal | 8 × 3, float64 | 350.8 | 78.8 | 4.45× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 110,358.2 | 24,768.0 | 4.46× faster |
| indices | 32 × 32 | 2,622.8 | 588.3 | 4.46× faster |
| argsort | 64 × 64, bool, strided axis 0 | 26,093.7 | 5,847.0 | 4.46× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,165.0 | 485.1 | 4.46× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 55,408.7 | 12,376.1 | 4.48× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 768.4 | 171.5 | 4.48× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,818.5 | 2,637.5 | 4.48× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 189.1 | 42.2 | 4.48× faster |
| Array protocol: iter | 1,024 int64 elements | 23,538.2 | 5,252.6 | 4.48× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,171.9 | 707.8 | 4.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| meshgrid | two 32-element vectors | 8,801.6 | 1,955.8 | 4.50× faster |
| all | 1,024 elements | 1,396.4 | 309.8 | 4.51× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 383.3 | 85.0 | 4.51× faster |
| stack | 3 elements | 1,305.1 | 289.1 | 4.51× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,340.0 | 2,500.0 | 4.54× faster |
| array | 1,024 elements | 18,592.2 | 4,095.3 | 4.54× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 3D vector dot product | pre-existing rows | 349.4 | 76.8 | 4.55× faster |
| Arguments: index range | 8 × 3, float64 | 1,396.8 | 307.0 | 4.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,480.5 | 544.9 | 4.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 610.0 | 4.56× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 26,272.5 | 5,764.1 | 4.56× faster |
| linspace: endpoint=False | 512 samples | 2,920.0 | 640.0 | 4.56× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,250.2 | 6,405.0 | 4.57× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,413.8 | 2,497.7 | 4.57× faster |
| zeros like: dtype=bool | 512 elements | 915.0 | 200.1 | 4.57× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 2,238.8 | 489.5 | 4.57× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,341.8 | 511.7 | 4.58× faster |
| repeat | 3 elements | 674.5 | 147.3 | 4.58× faster |
| Output reuse: prod | 512 × 3, float64 | 4,243.3 | 924.5 | 4.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 1,000.0 | 4.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 465.1 | 4.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,020.2 | 5,870.0 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 763.7 | 165.6 | 4.61× faster |
| clip | 1,024 elements | 1,749.6 | 379.2 | 4.61× faster |
| Output reuse: round | 512 × 3, float64 | 873.3 | 189.2 | 4.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,048.1 | 660.2 | 4.62× faster |
| 2D vector dot product | pre-existing rows | 354.6 | 76.7 | 4.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| around | 1,024 elements | 930.0 | 200.5 | 4.64× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 1,968.3 | 423.8 | 4.64× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,835.2 | 6,200.0 | 4.65× faster |
| 2D vector cross product | pre-existing rows | 339.9 | 73.0 | 4.66× faster |
| argwhere | 1,024 elements | 3,502.5 | 752.2 | 4.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 750.0 | 4.67× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 610.0 | 4.67× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 729.8 | 155.8 | 4.68× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.5 | 800.0 | 4.69× faster |
| operator.matmul | 1,024 elements | 872.8 | 186.0 | 4.69× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,836.0 | 603.9 | 4.70× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 45,347.4 | 9,651.8 | 4.70× faster |
| unique: return index | 512 elements | 9,040.1 | 1,920.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.5 | 700.0 | 4.71× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,675.1 | 990.0 | 4.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,855.1 | 604.3 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,892.3 | 823.8 | 4.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 1,500.0 | 4.73× faster |
| interp | 1,024 elements | 3,377.5 | 713.5 | 4.73× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 5,134.0 | 1,083.8 | 4.74× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,794.2 | 800.8 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,900.0 | 2,300.0 | 4.74× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,315.6 | 277.3 | 4.74× faster |
| zeros like: dtype=float | 512 elements | 950.1 | 200.0 | 4.75× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 9,369.8 | 1,969.5 | 4.76× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 193.8 | 40.6 | 4.77× faster |
| ravel multi index | 1,024 elements | 3,987.3 | 834.5 | 4.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,580.8 | 749.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.5 | 2,300.0 | 4.78× faster |
| broadcast to | 3 elements | 1,681.3 | 351.3 | 4.79× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,257.4 | 471.5 | 4.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 801.2 | 167.2 | 4.79× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,474.0 | 307.0 | 4.80× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 218,395.8 | 45,386.4 | 4.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,361.4 | 490.6 | 4.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,851.6 | 800.0 | 4.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,466.8 | 718.8 | 4.82× faster |
| Output reuse: radians | 512 × 3, float64 | 1,622.5 | 336.3 | 4.82× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,720.7 | 769.9 | 4.83× faster |
| ptp | 1,024 elements | 1,740.8 | 359.8 | 4.84× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 715.2 | 147.7 | 4.84× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 200.0 | 4.85× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,807.1 | 783.6 | 4.86× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,620.5 | 333.5 | 4.86× faster |
| round | 1,024 elements | 884.7 | 181.7 | 4.87× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,290.1 | 470.0 | 4.87× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,656.3 | 544.5 | 4.88× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,986.8 | 407.0 | 4.88× faster |
| broadcast to | 1,024 elements | 1,692.0 | 346.5 | 4.88× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,223.3 | 454.5 | 4.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,665.3 | 749.0 | 4.89× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 169,533.7 | 34,632.1 | 4.90× faster |
| Output reuse: stack | 8 × 3, float64 | 1,577.3 | 322.0 | 4.90× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,100.0 | 4.91× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,444.6 | 701.6 | 4.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,077.0 | 1,032.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,394.5 | 282.8 | 4.93× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 750.0 | 4.93× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 25,717.2 | 5,202.3 | 4.94× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,780.0 | 360.0 | 4.94× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 220.0 | 4.95× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 691.5 | 139.5 | 4.96× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,855.9 | 777.4 | 4.96× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,684.5 | 339.5 | 4.96× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 390.0 | 4.97× faster |
| Output reuse: argmax | 8 × 3, float64 | 692.3 | 139.0 | 4.98× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,371.9 | 274.6 | 5.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| moveaxis | 1 × 3 | 2,148.3 | 429.5 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,378.5 | 275.4 | 5.01× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 114,446.5 | 22,828.9 | 5.01× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,995.6 | 2,791.0 | 5.01× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,688.3 | 336.5 | 5.02× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,695.3 | 337.3 | 5.03× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 112,484.2 | 22,364.7 | 5.03× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 115,137.8 | 22,856.5 | 5.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,250.0 | 5.04× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,136.0 | 820.3 | 5.04× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,726.0 | 341.5 | 5.05× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,335.2 | 1,055.5 | 5.05× faster |
| moveaxis | 16 × 64 | 2,160.8 | 426.8 | 5.06× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,482.4 | 489.9 | 5.07× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 34,927.1 | 6,888.1 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 700.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 380.0 | 5.08× faster |
| distance | 1,024 elements | 1,922.9 | 378.3 | 5.08× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 114,727.8 | 22,550.4 | 5.09× faster |
| 3D vector squared length | pre-existing rows | 385.0 | 75.6 | 5.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,480.1 | 486.7 | 5.10× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 402.8 | 79.0 | 5.10× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 404.5 | 79.3 | 5.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 900.0 | 5.11× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 430.0 | 5.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 888.3 | 173.4 | 5.12× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 312.5 | 60.9 | 5.13× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,492.2 | 290.6 | 5.13× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 370.0 | 5.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 370.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,914.0 | 759.3 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,432.4 | 277.7 | 5.16× faster |
| prod | 1,024 elements | 2,215.5 | 429.5 | 5.16× faster |
| bincount | 1,024 elements | 1,264.3 | 244.8 | 5.16× faster |
| dot | 3 elements | 377.3 | 73.0 | 5.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,008.2 | 581.3 | 5.17× faster |
| inner | 3 elements | 511.3 | 98.8 | 5.18× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,524.2 | 294.5 | 5.18× faster |
| Array method: mean | 1,024 elements | 1,581.3 | 305.3 | 5.18× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,790.3 | 538.7 | 5.18× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 360.3 | 69.5 | 5.18× faster |
| inner | 1,024 elements | 981.8 | 189.0 | 5.19× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 410.5 | 79.0 | 5.20× faster |
| dot | 1,024 elements | 819.0 | 157.6 | 5.20× faster |
| array split | 1,024 elements | 4,585.8 | 881.3 | 5.20× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 9,892.3 | 1,900.9 | 5.20× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,955.1 | 760.0 | 5.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,295.1 | 825.0 | 5.21× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,096.1 | 593.4 | 5.22× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,310.2 | 250.8 | 5.22× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,842.3 | 544.0 | 5.22× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 208,896.8 | 39,914.8 | 5.23× faster |
| Output reuse: argmin | 8 × 3, float64 | 729.8 | 139.0 | 5.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,273.9 | 432.8 | 5.25× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,623.1 | 499.2 | 5.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 870.3 | 165.6 | 5.26× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 119,420.8 | 22,713.2 | 5.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,455.9 | 655.5 | 5.27× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 914.5 | 173.4 | 5.27× faster |
| determinant | 32 × 32 | 6,271.2 | 1,188.8 | 5.28× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 12,798.6 | 2,425.7 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.4 | 1,001.6 | 5.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 880.9 | 165.6 | 5.32× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,705.5 | 882.0 | 5.34× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 317.2 | 59.4 | 5.34× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,625.0 | 489.9 | 5.36× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 430.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,110.3 | 950.3 | 5.38× faster |
| Output reuse: right shift | 8 × 3, int64 | 402.0 | 74.5 | 5.40× faster |
| linalg.det | 32 × 32 | 6,373.8 | 1,179.2 | 5.41× faster |
| Output reuse: left shift | 8 × 3, int64 | 403.8 | 74.7 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,131.7 | 578.1 | 5.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| nonzero | 1,024 elements | 2,429.3 | 447.3 | 5.43× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,677.8 | 307.5 | 5.46× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 450.0 | 5.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,720.0 | 680.0 | 5.47× faster |
| split | 1,024 elements | 5,145.5 | 935.8 | 5.50× faster |
| 2D vector squared length | pre-existing rows | 409.2 | 74.4 | 5.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,762.0 | 320.3 | 5.50× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,774.3 | 321.0 | 5.53× faster |
| squared length | 1,024 elements | 855.5 | 154.4 | 5.54× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,644.2 | 477.0 | 5.54× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,694.8 | 1,207.0 | 5.55× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 1,905.5 | 343.3 | 5.55× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,078.6 | 1,634.3 | 5.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 900.0 | 5.56× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,685.0 | 842.0 | 5.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 700.0 | 5.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 700.0 | 5.57× faster |
| hstack | 3 elements | 898.8 | 161.1 | 5.58× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,345.0 | 420.0 | 5.58× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,946.5 | 347.3 | 5.60× faster |
| array split | 3 elements | 4,015.0 | 713.0 | 5.63× faster |
| flatnonzero | 1,024 elements | 2,883.0 | 510.8 | 5.64× faster |
| diagflat | 32 elements | 2,766.3 | 489.5 | 5.65× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,225.0 | 570.0 | 5.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,545.8 | 626.3 | 5.66× faster |
| Array method: mean | 3 elements | 1,396.3 | 246.0 | 5.68× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 7,256.8 | 1,274.0 | 5.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,538.8 | 620.0 | 5.71× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,104.4 | 1,591.4 | 5.72× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 339.9 | 59.4 | 5.72× faster |
| split | 3 elements | 4,590.0 | 800.8 | 5.73× faster |
| isneginf | 1,024 elements | 1,262.0 | 220.0 | 5.74× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,991.6 | 1,217.5 | 5.74× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,383.2 | 240.6 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 800.0 | 5.75× faster |
| Output reuse: stack | 512 × 3, float64 | 4,674.0 | 809.8 | 5.77× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 853.5 | 146.9 | 5.81× faster |
| meshgrid | two 3-element vectors | 7,243.1 | 1,246.0 | 5.81× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,645.0 | 454.8 | 5.82× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 900.4 | 153.9 | 5.85× faster |
| squared length | 3 elements | 415.5 | 70.7 | 5.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,685.6 | 456.6 | 5.88× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,990.5 | 508.0 | 5.89× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,947.8 | 329.5 | 5.91× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,065.0 | 180.0 | 5.92× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 28,387.2 | 4,793.5 | 5.92× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 7,690.8 | 1,296.5 | 5.93× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,223.3 | 205.5 | 5.95× faster |
| Output reuse: take | 512 × 3, float64 | 2,016.5 | 338.3 | 5.96× faster |
| amin | 1,024 elements | 1,111.4 | 186.4 | 5.96× faster |
| ones | 3 elements | 540.3 | 90.5 | 5.97× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 364.1 | 60.9 | 5.98× faster |
| Output reuse: std | 512 × 3, float64 | 15,193.6 | 2,540.0 | 5.98× faster |
| random.uniform | 3 elements | 1,120.5 | 187.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,915.1 | 2,980.1 | 6.01× faster |
| Array protocol: contains | 1,024 int64 elements | 1,286.7 | 214.0 | 6.01× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 348.4 | 57.8 | 6.03× faster |
| take | 3 elements | 692.8 | 114.5 | 6.05× faster |
| isclose | 1,024 elements | 10,588.8 | 1,748.8 | 6.05× faster |
| around | 3 elements | 729.5 | 120.0 | 6.08× faster |
| Output reuse: var | 512 × 3, float64 | 14,954.1 | 2,439.0 | 6.13× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,960.1 | 1,130.0 | 6.16× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 600.0 | 6.17× faster |
| argmin | 1,024 elements | 1,072.5 | 173.5 | 6.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,692.2 | 919.5 | 6.19× faster |
| sort | 64 × 64, bool, strided axis 0 | 25,029.7 | 4,034.0 | 6.20× faster |
| linspace: dtype=float64 | 8 samples | 2,830.0 | 455.0 | 6.22× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,680.0 | 430.1 | 6.23× faster |
| zeros like | 1,024 elements | 935.1 | 149.8 | 6.24× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,610.1 | 2,340.0 | 6.24× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 12,253.9 | 1,950.0 | 6.28× faster |
| Arguments: var correction | 512 × 3, float64 | 14,530.1 | 2,310.1 | 6.29× faster |
| Arguments: std correction | 512 × 3, float64 | 14,995.1 | 2,380.0 | 6.30× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,869.0 | 296.5 | 6.30× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,070.2 | 2,390.1 | 6.31× faster |
| expand dims | 1,024 elements | 1,258.5 | 199.0 | 6.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 600.0 | 6.33× faster |
| searchsorted | 3 elements | 671.8 | 105.8 | 6.35× faster |
| amax | 1,024 elements | 1,129.9 | 177.9 | 6.35× faster |
| Output reuse: amin | 512 × 3, float64 | 8,492.1 | 1,336.3 | 6.35× faster |
| outer | 3 elements | 1,143.0 | 179.8 | 6.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,490.2 | 2,270.0 | 6.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 750.0 | 6.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| expand dims | 3 elements | 1,274.0 | 198.8 | 6.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 700.0 | 6.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,400.0 | 840.0 | 6.43× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,080.2 | 4,200.0 | 6.45× faster |
| Arguments: unique options | 512 elements | 16,720.1 | 2,590.0 | 6.46× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 50,421.4 | 7,784.6 | 6.48× faster |
| diagflat | 3 elements | 2,415.8 | 372.0 | 6.49× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,353.9 | 516.4 | 6.49× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,192.2 | 489.1 | 6.53× faster |
| argsort | 3 elements, non-monotonic | 900.8 | 137.5 | 6.55× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,224.3 | 186.0 | 6.58× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 370.3 | 56.2 | 6.59× faster |
| unique: return index | 8 elements | 2,835.0 | 430.0 | 6.59× faster |
| linspace: dtype=bool | 8 samples | 3,040.0 | 460.0 | 6.61× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,550.0 | 1,140.1 | 6.62× faster |
| ones like | 3 elements | 809.8 | 121.3 | 6.68× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,830.2 | 2,365.1 | 6.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 1,000.0 | 6.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,662.3 | 247.2 | 6.72× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 479.3 | 71.0 | 6.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,160.3 | 1,356.7 | 6.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,470.2 | 3,905.0 | 6.78× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 190.0 | 6.79× faster |
| linspace: dtype=int64 | 8 samples | 3,430.0 | 505.1 | 6.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,890.1 | 425.0 | 6.80× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 47,441.9 | 6,946.1 | 6.83× faster |
| tile | 1,024 elements | 2,369.0 | 346.5 | 6.84× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,050.0 | 6.86× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,673.0 | 242.5 | 6.90× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,510.1 | 2,380.0 | 6.94× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,641.0 | 236.5 | 6.94× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 495.3 | 71.2 | 6.96× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,780.5 | 255.3 | 6.97× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,720.0 | 390.0 | 6.97× faster |
| Array method: all | 3 elements | 610.5 | 87.5 | 6.98× faster |
| linspace | 1,024 elements | 3,366.6 | 480.3 | 7.01× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,381.3 | 338.3 | 7.04× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,090.2 | 3,990.0 | 7.04× faster |
| cumsum | 3 elements | 996.0 | 141.3 | 7.05× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,895.0 | 1,120.0 | 7.05× faster |
| isneginf | 3 elements | 889.0 | 125.8 | 7.07× faster |
| linspace: retstep=True | 8 samples | 2,615.0 | 370.0 | 7.07× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,970.0 | 420.0 | 7.07× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,760.0 | 390.0 | 7.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 550.0 | 7.09× faster |
| allclose | 1,024 elements | 11,725.1 | 1,646.0 | 7.12× faster |
| linspace: endpoint=False | 8 samples | 2,425.0 | 340.0 | 7.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.0 | 1,000.0 | 7.15× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,005.0 | 140.5 | 7.15× faster |
| sum | 1,024 elements | 1,128.9 | 157.1 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| argmax | 3 elements | 811.0 | 111.7 | 7.26× faster |
| round | 3 elements | 699.9 | 96.2 | 7.28× faster |
| isposinf | 1,024 elements | 1,575.0 | 213.3 | 7.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 500.0 | 7.40× faster |
| zeros like | 3 elements | 672.9 | 90.9 | 7.40× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 808.5 | 108.8 | 7.43× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,770.0 | 238.0 | 7.44× faster |
| Arguments: interp period | 8 elements | 6,010.3 | 805.8 | 7.46× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 507,131.0 | 67,611.8 | 7.50× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,254.0 | 166.3 | 7.54× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,600.0 | 7.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 500.0 | 7.60× faster |
| indices | 2 × 2 | 1,774.5 | 229.5 | 7.73× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 9,046.3 | 1,168.8 | 7.74× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,887.3 | 243.3 | 7.76× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 6,390.3 | 821.8 | 7.78× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,370.2 | 3,380.0 | 7.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,250.5 | 800.0 | 7.81× faster |
| Output reuse: sum | 8 × 3, float64 | 1,216.3 | 155.5 | 7.82× faster |
| argmin | 3 elements | 868.5 | 111.0 | 7.82× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,343.8 | 171.1 | 7.85× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,875.2 | 3,410.0 | 7.88× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,100.2 | 3,430.0 | 7.90× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 489.9 | 61.7 | 7.94× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,185.3 | 3,420.0 | 7.95× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 484.4 | 60.9 | 7.95× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.5 | 1,500.0 | 7.97× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 486.7 | 60.9 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 477.3 | 59.4 | 8.04× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,352.4 | 168.0 | 8.05× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,440.2 | 3,400.1 | 8.07× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,288.7 | 406.3 | 8.09× faster |
| cumprod | 3 elements | 962.4 | 118.6 | 8.11× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 507.8 | 62.5 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.5 | 800.0 | 8.13× faster |
| Output reuse: prod | 8 × 3, float64 | 1,161.3 | 142.8 | 8.13× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 509.4 | 62.5 | 8.15× faster |
| any | 3 elements | 1,209.8 | 147.0 | 8.23× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 437.8 | 53.0 | 8.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,400.1 | 1,600.0 | 8.38× faster |
| 3D vector squared distance | pre-existing rows | 646.6 | 77.2 | 8.38× faster |
| interp.periodic | 3 elements | 5,547.0 | 661.0 | 8.39× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,623.5 | 193.0 | 8.41× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 390.0 | 8.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,629.3 | 193.0 | 8.44× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 467.0 | 55.2 | 8.46× faster |
| Output reuse: logical and | 8 × 3, float64 | 846.8 | 100.0 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| cross | 1,024 × 3 | 17,438.2 | 2,047.1 | 8.52× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 40,291.8 | 4,712.5 | 8.55× faster |
| ptp | 3 elements | 1,422.3 | 166.0 | 8.57× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 106,445.9 | 12,390.4 | 8.59× faster |
| 2D vector squared distance | pre-existing rows | 634.2 | 73.6 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.5 | 800.0 | 8.63× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 104,354.4 | 12,084.9 | 8.64× faster |
| interp.unordered | 1,024 elements | 45,288.4 | 5,163.5 | 8.77× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,284.3 | 145.2 | 8.85× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 105,631.4 | 11,933.9 | 8.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,201.0 | 700.0 | 8.86× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 104,315.7 | 11,742.4 | 8.88× faster |
| prod | 3 elements | 967.3 | 108.8 | 8.89× faster |
| Output reuse: all | 8 × 3, float64 | 1,201.3 | 134.0 | 8.96× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,266.8 | 141.3 | 8.97× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,875.1 | 1,210.0 | 8.99× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 260.0 | 9.00× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,260.0 | 139.5 | 9.03× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 106,583.7 | 11,774.6 | 9.05× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,596.5 | 176.3 | 9.06× faster |
| 2D vector length (norm) | pre-existing rows | 754.9 | 83.1 | 9.08× faster |
| Output reuse: round | 8 × 3, float64 | 656.8 | 72.3 | 9.08× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,306.5 | 143.8 | 9.09× faster |
| Output reuse: any | 8 × 3, float64 | 1,228.8 | 135.0 | 9.10× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 112,256.0 | 12,317.1 | 9.11× faster |
| clip | 3 elements | 1,310.3 | 143.7 | 9.12× faster |
| squared distance | 3 elements | 666.8 | 73.1 | 9.12× faster |
| mean | 1,024 elements | 1,878.8 | 205.8 | 9.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,690.1 | 1,170.0 | 9.14× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,470.0 | 270.0 | 9.15× faster |
| isposinf | 3 elements | 1,113.5 | 121.5 | 9.16× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 1,140.3 | 124.0 | 9.20× faster |
| var | 1,024 elements | 6,037.8 | 655.5 | 9.21× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,800.1 | 1,170.0 | 9.23× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,802.0 | 195.0 | 9.24× faster |
| any | 1,024 elements | 1,402.3 | 151.7 | 9.24× faster |
| Output reuse: amin | 8 × 3, float64 | 1,353.3 | 146.3 | 9.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 849.5 | 91.5 | 9.28× faster |
| std | 1,024 elements | 6,114.8 | 658.3 | 9.29× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,630.0 | 175.0 | 9.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 800.0 | 9.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.5 | 650.0 | 9.39× faster |
| squared length | 16,384 values, stepped bool | 5,111.0 | 543.8 | 9.40× faster |
| 3D vector length (norm) | pre-existing rows | 760.2 | 80.7 | 9.42× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,723.3 | 182.7 | 9.43× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,008.8 | 105.7 | 9.54× faster |
| roll | 1,024 elements | 4,916.8 | 514.0 | 9.57× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,602.5 | 167.3 | 9.58× faster |
| Output reuse: logical xor | 8 × 3, float64 | 995.5 | 103.5 | 9.62× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,602.8 | 165.7 | 9.67× faster |
| linalg.norm | 3 elements | 789.5 | 80.6 | 9.80× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 600.0 | 9.83× faster |
| amax | 3 elements | 911.7 | 92.7 | 9.83× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 6,337.6 | 641.8 | 9.87× faster |
| Output reuse: amax | 8 × 3, float64 | 1,600.5 | 161.0 | 9.94× faster |
| amin | 3 elements | 907.0 | 91.2 | 9.95× faster |
| 2D vector distance | pre-existing rows | 1,045.5 | 104.6 | 10.00× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,157.3 | 115.5 | 10.02× faster |
| 3D vector distance | pre-existing rows | 1,049.3 | 104.7 | 10.02× faster |
| sum | 3 elements | 947.0 | 93.3 | 10.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,049.6 | 201.6 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 600.0 | 10.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,995.0 | 190.0 | 10.50× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,592.8 | 246.7 | 10.51× faster |
| Output reuse: take | 8 × 3, float64 | 1,038.5 | 98.7 | 10.52× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,095.7 | 197.7 | 10.60× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,774.4 | 1,865.0 | 10.60× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,330.0 | 125.0 | 10.64× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,686.8 | 157.5 | 10.71× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,972.5 | 183.3 | 10.76× faster |
| Output reuse: isneginf | 8 × 3, float64 | 760.8 | 69.8 | 10.90× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,851.0 | 169.8 | 10.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,875.1 | 810.0 | 10.96× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,655.3 | 149.5 | 11.07× faster |
| Output reuse: any | 512 × 3, float64 | 4,856.5 | 438.5 | 11.08× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| fabs | 1,024 elements | 2,310.5 | 206.0 | 11.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,906.7 | 1,678.3 | 11.27× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 550.0 | 11.27× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.5 | 600.0 | 11.33× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,129.8 | 98.7 | 11.45× faster |
| distance | 3 elements | 1,248.9 | 109.1 | 11.45× faster |
| linalg.det | 3 × 3 | 1,512.5 | 130.5 | 11.59× faster |
| determinant | 3 × 3 | 1,512.2 | 130.0 | 11.63× faster |
| random.randint | 3 elements | 2,758.5 | 232.3 | 11.87× faster |
| all | 3 elements | 1,169.4 | 97.5 | 11.99× faster |
| mean | 3 elements | 1,680.3 | 139.0 | 12.09× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,915.1 | 1,050.0 | 12.30× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,988.7 | 157.2 | 12.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,060.6 | 162.5 | 12.68× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,213.3 | 174.3 | 12.70× faster |
| Output reuse: all | 512 × 3, float64 | 5,144.5 | 405.0 | 12.70× faster |
| linspace | 3 elements | 2,480.9 | 195.2 | 12.71× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,421.8 | 111.8 | 12.72× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,771.3 | 139.0 | 12.74× faster |
| normalize | 3 elements | 1,184.4 | 91.8 | 12.90× faster |
| 3D vector normalization | pre-existing rows | 1,181.3 | 91.5 | 12.91× faster |
| argwhere | 3 elements | 1,531.4 | 118.4 | 12.93× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 112,789.4 | 8,698.6 | 12.97× faster |
| Output reuse: clip | 8 × 3, float64 | 1,355.8 | 103.5 | 13.10× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,850.2 | 2,230.0 | 13.39× faster |
| 2D vector normalization | pre-existing rows | 1,241.3 | 92.6 | 13.40× faster |
| unique: return counts | 8 elements | 5,430.0 | 400.0 | 13.57× faster |
| Output reuse: isposinf | 8 × 3, float64 | 952.3 | 69.5 | 13.70× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,810.2 | 2,080.1 | 13.85× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,262.1 | 163.3 | 13.85× faster |
| nansum | 1,024 elements, finite/NaN | 5,335.5 | 383.5 | 13.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,257.4 | 160.9 | 14.03× faster |
| tile | 3 elements | 2,054.5 | 146.0 | 14.07× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,840.1 | 550.0 | 14.25× faster |
| roll | 3 elements | 4,504.5 | 314.5 | 14.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,484.4 | 173.1 | 14.35× faster |
| random.seed | seed value | 1,390.5 | 96.3 | 14.44× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,755.3 | 2,120.0 | 14.51× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 59,126.8 | 4,069.3 | 14.53× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,605.3 | 518.8 | 14.66× faster |
| Arguments: unique equal nan | 8 elements | 4,868.8 | 328.0 | 14.84× faster |
| Output reuse: var | 8 × 3, float64 | 5,185.8 | 344.3 | 15.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,785.3 | 2,100.1 | 15.14× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,445.1 | 620.0 | 15.23× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 126,228.8 | 8,158.8 | 15.47× faster |
| Array protocol: contains | 3 int64 elements | 1,056.7 | 68.0 | 15.54× faster |
| Output reuse: mean | 8 × 3, float64 | 2,465.3 | 158.3 | 15.57× faster |
| nanmax | 3 elements, finite/NaN | 1,791.0 | 114.8 | 15.60× faster |
| sum | 128 values, packed bool | 1,311.8 | 84.0 | 15.62× faster |
| Output reuse: std | 8 × 3, float64 | 5,495.8 | 347.5 | 15.82× faster |
| nanmin | 3 elements, finite/NaN | 1,801.5 | 113.2 | 15.91× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,310.0 | 326.8 | 16.25× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,088.3 | 189.7 | 16.28× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,630.3 | 1,660.0 | 16.64× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,655.2 | 1,660.0 | 16.66× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,788.5 | 106.8 | 16.75× faster |
| Arguments: unique options | 8 elements | 9,253.6 | 537.3 | 17.22× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 3,104.0 | 180.0 | 17.24× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,215.2 | 1,630.0 | 17.31× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 401,467.0 | 23,149.9 | 17.34× faster |
| Arguments: var correction | 8 × 3, float64 | 5,249.8 | 302.5 | 17.35× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,225.2 | 1,620.1 | 17.42× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,617.5 | 150.0 | 17.45× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 228,933.4 | 12,784.9 | 17.91× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 399,419.2 | 21,852.4 | 18.28× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,160.3 | 1,470.0 | 18.48× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,275.3 | 1,470.0 | 18.55× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,611.5 | 300.8 | 18.66× faster |
| unique | 1,024 elements | 8,283.0 | 430.4 | 19.24× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,415.3 | 1,360.0 | 19.42× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,535.2 | 1,360.0 | 19.51× faster |
| Arguments: std correction | 8 × 3, float64 | 5,528.0 | 275.0 | 20.10× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,727.0 | 185.0 | 20.15× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,260.6 | 601.5 | 20.38× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,468.8 | 267.5 | 20.44× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,755.1 | 794.0 | 21.10× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,835.8 | 276.5 | 21.11× faster |
| nansum | 3 elements, finite/NaN | 2,433.0 | 114.5 | 21.25× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,733.8 | 171.0 | 21.84× faster |
| unique: return counts | 512 elements | 7,690.0 | 350.0 | 21.97× faster |
| isclose | 16 × 16, strided float64, broadcast column | 11,167.1 | 465.0 | 24.02× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 22,488.2 | 884.5 | 25.42× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,347.1 | 437.0 | 25.97× faster |
| unique | 3 elements | 5,000.0 | 190.9 | 26.19× faster |
| std | 3 elements | 5,222.3 | 169.8 | 30.76× faster |
| unique: axis=0, return counts | 512 × 2 | 140,511.3 | 4,560.0 | 30.81× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,870.2 | 720.0 | 31.76× faster |
| sum | 16,384 values, packed bool | 7,969.6 | 246.3 | 32.36× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,651.3 | 4,490.1 | 33.11× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 186,386.6 | 5,620.1 | 33.16× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,289.9 | 575.0 | 33.55× faster |
| unique: axis=0, return index | 8 × 2 | 16,820.2 | 500.0 | 33.64× faster |
| isclose | 3 elements | 8,303.3 | 241.8 | 34.34× faster |
| unique: axis=0, return index | 512 × 2 | 141,051.2 | 4,105.0 | 34.36× faster |
| unique: axis=0, return counts | 8 × 2 | 19,060.1 | 550.0 | 34.65× faster |
| var | 3 elements | 5,067.3 | 128.5 | 39.43× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 76,099.6 | 1,896.0 | 40.14× faster |
| allclose | 3 elements | 9,444.8 | 154.5 | 61.13× faster |
| cross | 3 elements | 11,207.6 | 93.8 | 119.48× faster |
| 3D vector cross product | pre-existing rows | 11,211.1 | 92.6 | 121.07× faster |
| Array protocol: repr | 3 int64 elements | 14,118.1 | 114.7 | 123.09× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 21,180.2 | 157.5 | 134.48× faster |
| coplanar | 4 points | 13,688.1 | 59.5 | 230.05× faster |
| coplanar | 1,024 points | 734,545.9 | 1,063.3 | 690.82× faster |
| get vector math | Python setting | — | 54.5 | — |
| set vector math | Python setting | — | 56.4 | — |
| vector math | Python setting | — | 968.7 | — |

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
