# nvarray full benchmark (amd64, windows)

**Run started** 2026-12-21 11:04 Mountain Standard Time on **bill**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2366/2437**
Output reuse at or above 2.0× NumPy: **501/620**
Median nvarray vs NumPy: **3.52× faster** · Average nvarray vs NumPy: **5.63× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,689.5 | 50,746.5 | 10.82× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,004.7 | 47,465.2 | 9.48× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 171,003.5 | 978,911.2 | 5.72× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 172,217.0 | 673,964.8 | 3.91× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 161,877.8 | 626,549.5 | 3.87× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,553.5 | 12,633.5 | 3.56× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 147,807.8 | 485,292.7 | 3.28× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,654.3 | 11,785.0 | 3.22× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 148,181.0 | 463,380.0 | 3.13× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 152,106.7 | 453,082.0 | 2.98× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 151,172.7 | 450,011.7 | 2.98× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,760.0 | 11,129.8 | 2.96× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 139,164.7 | 410,342.5 | 2.95× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 139,081.7 | 406,211.7 | 2.92× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 147,411.0 | 426,813.2 | 2.90× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 148,711.7 | 421,892.5 | 2.84× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,985.5 | 11,182.4 | 2.81× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,020.3 | 11,245.7 | 2.80× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,714.5 | 9,861.3 | 2.65× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 389,722.7 | 961,105.3 | 2.47× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,410.5 | 7,913.3 | 2.32× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,297.3 | 7,585.3 | 2.30× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,437.9 | 7,357.8 | 2.14× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,378.0 | 7,121.0 | 2.11× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,346.5 | 7,052.0 | 2.11× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,397.3 | 6,880.1 | 2.03× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,391.2 | 6,735.5 | 1.99× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,503.5 | 6,958.3 | 1.99× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,045.3 | 7,914.8 | 1.96× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,362.7 | 6,470.2 | 1.92× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,350.0 | 6,433.2 | 1.92× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,315.5 | 6,207.8 | 1.87× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,167.8 | 5,927.7 | 1.87× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,893.2 | 7,060.0 | 1.81× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,427.7 | 6,210.5 | 1.81× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,078.5 | 6,744.1 | 1.65× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,074.2 | 6,627.7 | 1.63× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,963.3 | 6,325.8 | 1.60× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,157.8 | 1,835.5 | 1.59× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,151.6 | 1,807.0 | 1.57× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,271.9 | 1,993.0 | 1.57× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,071.9 | 6,320.7 | 1.55× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,151.2 | 1,724.2 | 1.50× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,213.3 | 1,797.3 | 1.48× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,155.1 | 6,001.6 | 1.44× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 3,899.2 | 5,587.1 | 1.43× slower |
| minimum **NumPy wins** | 35,937 × 1, float64 | 15,287.2 | 20,579.8 | 1.35× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 346,290.5 | 464,047.0 | 1.34× slower |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,869.5 | 5,977.7 | 1.23× slower |
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 725,493.0 | 871,326.0 | 1.20× slower |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,991.8 | 5,966.8 | 1.20× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 6,932.2 | 7,946.5 | 1.15× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 901,017.3 | 1,019,473.5 | 1.13× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,381.3 | 1,547.3 | 1.12× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,401.2 | 1,552.3 | 1.11× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 14,133.7 | 15,627.2 | 1.11× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 21,105.9 | 22,856.6 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 20,628.1 | 22,318.0 | 1.08× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,379.7 | 1,455.5 | 1.05× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 20,525.4 | 21,643.0 | 1.05× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,374.6 | 1,438.3 | 1.05× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,280.1 | 22,079.3 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 97.2 | 100.3 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 97.3 | 99.7 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 97.2 | 99.0 | 1.02× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 241.1 | 243.5 | 1.01× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,346.9 | 1,360.2 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 98.2 | 99.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 50.2 | 50.5 | 1.01× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,367.2 | 1,373.8 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 52.5 | 52.7 | 1.00× slower |
| Array method: ravel | 1,024 elements | 151.4 | 150.4 | 1.01× faster |
| Array method: ravel | 3 elements | 150.2 | 146.1 | 1.03× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 30,298.5 | 29,138.0 | 1.04× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,404.7 | 1,349.2 | 1.04× faster |
| Array method: reshape | 1,024 elements | 233.8 | 222.8 | 1.05× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 11,087.3 | 10,551.8 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 21,804.8 | 20,740.5 | 1.05× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,404.3 | 1,332.8 | 1.05× faster |
| Array method: tobytes | 3 elements | 103.8 | 97.8 | 1.06× faster |
| Array method: reshape | 3 elements | 218.4 | 205.6 | 1.06× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 7,651.3 | 7,190.0 | 1.06× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 7,986.5 | 7,497.5 | 1.07× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 13,688.3 | 12,808.2 | 1.07× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 8,591.8 | 8,034.2 | 1.07× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 9,663.5 | 8,995.5 | 1.07× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 13,207.7 | 12,288.0 | 1.07× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,929.5 | 9,181.3 | 1.08× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 12,753.5 | 11,732.0 | 1.09× faster |
| log10 | 1,024 elements | 5,810.5 | 5,332.0 | 1.09× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 28,036.5 | 25,665.3 | 1.09× faster |
| Array method: tolist | 3 elements | 134.8 | 123.1 | 1.10× faster |
| sinh | 1,024 elements | 8,455.5 | 7,699.8 | 1.10× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,476.8 | 83,200.2 | 1.10× faster |
| log1p | 1,024 elements | 7,621.0 | 6,904.7 | 1.10× faster |
| log2 | 1,024 elements | 8,876.3 | 8,032.0 | 1.11× faster |
| arcsinh | 1,024 elements | 18,163.3 | 16,432.3 | 1.11× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 41,779.9 | 37,737.7 | 1.11× faster |
| exp | 1,024 elements | 5,276.8 | 4,757.5 | 1.11× faster |
| Arguments: array copy | 8 × 3, float64 | 137.0 | 123.5 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 135.2 | 121.8 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 323.8 | 290.7 | 1.11× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 6,628.5 | 5,909.5 | 1.12× faster |
| arcsin | 1,024 elements | 6,669.2 | 5,939.7 | 1.12× faster |
| expm1 | 1,024 elements | 6,277.8 | 5,588.3 | 1.12× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,691.0 | 8,583.3 | 1.13× faster |
| sin out **Below 2.0×** | 512 elements | 2,760.0 | 2,430.0 | 1.14× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 22,409.2 | 19,467.0 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 78,932.2 | 68,476.5 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| log | 1,024 elements | 5,722.5 | 4,942.5 | 1.16× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,544.8 | 1,330.2 | 1.16× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,684.0 | 7,404.5 | 1.17× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,996.5 | 10,916.5 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,278.2 | 47,203.8 | 1.19× faster |
| Arguments: array copy | 512 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| Array method: tolist | 1,024 elements | 17,821.0 | 14,922.0 | 1.19× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,530.8 | 59,036.5 | 1.19× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 231.3 | 190.2 | 1.22× faster |
| Array method: transpose | 1,024 elements | 275.8 | 226.2 | 1.22× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,089.5 | 17,244.1 | 1.22× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 31,685.4 | 25,757.2 | 1.23× faster |
| arctan | 1,024 elements | 5,923.3 | 4,797.5 | 1.23× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 4,943.7 | 3,999.2 | 1.24× faster |
| Array method: transpose | 3 elements | 283.7 | 229.0 | 1.24× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 20,994.5 | 16,875.4 | 1.24× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 20,994.9 | 16,821.1 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 399,679.0 | 317,846.5 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,415.0 | 10,621.0 | 1.26× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,429.0 | 10,618.3 | 1.26× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 4,049.8 | 3,158.0 | 1.28× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 775.8 | 604.7 | 1.28× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 10,278.3 | 7,951.1 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,700.0 | 1.29× faster |
| Output reuse: nanmax along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,818.5 | 24,544.2 | 1.30× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 775.5 | 595.5 | 1.30× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,623.2 | 1,240.2 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 149.5 | 114.0 | 1.31× faster |
| Output reuse: nanmin along axis 0 **Below 2.0×** | 512 × 64, float64, finite/NaN | 31,970.8 | 24,204.3 | 1.32× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 776.3 | 587.2 | 1.32× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 21,090.2 | 15,869.9 | 1.33× faster |
| power | 3 elements | 463.2 | 347.8 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 125,042.0 | 93,777.2 | 1.33× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,288.7 | 3,948.8 | 1.34× faster |
| pow | 3 elements | 466.5 | 346.6 | 1.35× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 3,047.2 | 2,260.3 | 1.35× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 124,902.7 | 92,531.0 | 1.35× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 788.8 | 583.2 | 1.35× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 180.5 | 133.2 | 1.36× faster |
| Output reuse: clip **Below 2.0×** | 512 × 3, float64 | 3,256.8 | 2,372.5 | 1.37× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 1,800.0 | 1.39× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 16,672.3 | 11,915.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 530.2 | 378.2 | 1.40× faster |
| float64 | scalar 1,024 | 128.7 | 91.5 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,205.1 | 2,274.7 | 1.41× faster |
| negative | 1,024 elements | 667.3 | 471.7 | 1.41× faster |
| argsort | 16 × 64, bool, strided axis 0 | 15,266.8 | 10,634.5 | 1.44× faster |
| float64 | scalar 3 | 129.3 | 89.7 | 1.44× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 395,989.5 | 270,304.3 | 1.46× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 401,695.0 | 274,142.5 | 1.47× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 23,890.5 | 16,289.5 | 1.47× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,485,732.0 | 1,010,984.0 | 1.47× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 17,106.7 | 11,628.0 | 1.47× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,400.0 | 950.0 | 1.47× faster |
| Output reuse: logical or **Below 2.0×** | 128 × 256, float64, column-major input and output | 26,481.9 | 17,800.9 | 1.49× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 27,332.6 | 18,288.5 | 1.49× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| argsort | 64 × 64, bool, strided axis 0 | 28,176.8 | 18,741.2 | 1.50× faster |
| add | 3 elements | 408.8 | 269.2 | 1.52× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 20,879.0 | 13,740.9 | 1.52× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,005.0 | 1,970.0 | 1.53× faster |
| floor | 1,024 elements | 704.7 | 460.3 | 1.53× faster |
| Output reuse: logical not **Below 2.0×** | 128 × 256, float64, column-major input and output | 21,138.1 | 13,781.9 | 1.53× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 574.3 | 372.5 | 1.54× faster |
| arcsin | 3 elements | 438.8 | 283.8 | 1.55× faster |
| minimum | 512 × 1, float64 | 742.2 | 477.0 | 1.56× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 6,396.7 | 4,096.1 | 1.56× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,533.0 | 10,575.2 | 1.56× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 199,568.7 | 127,621.7 | 1.56× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,387.1 | 2,803.5 | 1.56× faster |
| ceil | 1,024 elements | 715.9 | 457.4 | 1.57× faster |
| iterable | 1,024 elements | 127.2 | 81.0 | 1.57× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 520.5 | 330.0 | 1.58× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 584.0 | 370.0 | 1.58× faster |
| sqrt out **Below 2.0×** | 512 elements | 760.0 | 480.0 | 1.58× faster |
| iterable | 3 elements | 126.0 | 79.5 | 1.58× faster |
| Output reuse: signbit **Below 2.0×** | 512 × 3, float64 | 629.3 | 397.0 | 1.59× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 16,366.8 | 10,314.2 | 1.59× faster |
| Output reuse: logical and **Below 2.0×** | 128 × 256, float64, column-major input and output | 30,563.2 | 19,223.8 | 1.59× faster |
| subtract | 3 elements | 412.6 | 259.0 | 1.59× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 34,107.0 | 21,170.4 | 1.61× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1,253.0 | 775.0 | 1.62× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 515.7 | 318.8 | 1.62× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,593.5 | 1,593.5 | 1.63× faster |
| multiply | 3 elements | 421.9 | 258.8 | 1.63× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,630.9 | 2,796.9 | 1.66× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 525.7 | 317.3 | 1.66× faster |
| Array method: copy | 3 elements | 276.7 | 167.0 | 1.66× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 502.2 | 300.2 | 1.67× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,975.7 | 1,179.5 | 1.68× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 5,960.2 | 3,553.5 | 1.68× faster |
| Array method: astype | 1,024 elements | 1,074.1 | 639.3 | 1.68× faster |
| maximum | 1,024 elements | 781.8 | 465.3 | 1.68× faster |
| Array method: flatten | 3 elements | 279.4 | 164.7 | 1.70× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 12,141.4 | 7,147.1 | 1.70× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,083.2 | 2,403.5 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 12,238.8 | 7,176.1 | 1.71× faster |
| minimum | 1,024 elements | 787.8 | 461.8 | 1.71× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 477.0 | 279.5 | 1.71× faster |
| trunc | 1,024 elements | 785.5 | 459.3 | 1.71× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 507.5 | 296.5 | 1.71× faster |
| linalg.norm | 1,024 elements | 1,420.8 | 829.9 | 1.71× faster |
| in-place floor divide | 1,024 elements | 2,400.0 | 1,400.0 | 1.71× faster |
| fmax | 1,024 elements | 885.2 | 514.0 | 1.72× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 435,362.3 | 251,781.2 | 1.73× faster |
| true divide | 1,024 elements | 976.3 | 564.4 | 1.73× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 17,485.0 | 10,083.0 | 1.73× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 496.7 | 284.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 400.0 | 1.75× faster |
| integer abs | 1,024 elements, int64 | 1,055.5 | 599.7 | 1.76× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 850.0 | 1.76× faster |
| divide | 1,024 elements | 974.2 | 551.7 | 1.77× faster |
| fmin.different | 1,024 elements | 847.5 | 479.0 | 1.77× faster |
| integer divide | 1,024 elements, int64 | 2,604.2 | 1,471.6 | 1.77× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 1,164.3 | 656.8 | 1.77× faster |
| sqrt | 1,024 elements | 1,350.8 | 758.4 | 1.78× faster |
| fmin | 1,024 elements | 913.0 | 511.2 | 1.79× faster |
| integer true divide | 1,024 elements, int64 | 2,637.0 | 1,472.2 | 1.79× faster |
| nvarray | 3 elements | 183.3 | 101.8 | 1.80× faster |
| 3D vector subtraction | pre-existing rows | 454.6 | 252.3 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,440.2 | 1,904.3 | 1.81× faster |
| integer absolute | 1,024 elements, int64 | 1,073.2 | 593.3 | 1.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,099.9 | 1.81× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 480.2 | 265.2 | 1.81× faster |
| remainder | 1,024 elements | 14,173.0 | 7,818.8 | 1.81× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 576.0 | 317.7 | 1.81× faster |
| zeros | 1,024 elements | 330.2 | 181.9 | 1.82× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 388,845.8 | 214,194.8 | 1.82× faster |
| logical and | 1,024 elements | 1,492.5 | 821.2 | 1.82× faster |
| mod | 1,024 elements | 14,209.0 | 7,814.1 | 1.82× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 487.0 | 267.5 | 1.82× faster |
| empty | 3 elements | 180.3 | 99.0 | 1.82× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 537.5 | 295.0 | 1.82× faster |
| interp.periodic | 1,024 elements | 51,703.7 | 28,236.3 | 1.83× faster |
| isfinite | 1,024 elements | 788.0 | 430.3 | 1.83× faster |
| Arguments: empty like shape | 8 × 3, float64 | 415.2 | 226.5 | 1.83× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,650.0 | 900.0 | 1.83× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 4,272.5 | 2,324.5 | 1.84× faster |
| Output reuse: remainder **Below 2.0×** | 512 × 3, float64 | 24,786.5 | 13,467.0 | 1.84× faster |
| 3D vector addition | pre-existing rows | 451.6 | 245.3 | 1.84× faster |
| absolute | 1,024 elements | 691.2 | 374.5 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 41,530.3 | 22,478.8 | 1.85× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 15,511.2 | 8,391.8 | 1.85× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 42,554.3 | 23,011.4 | 1.85× faster |
| Array method: max | 1,024 elements | 892.0 | 481.4 | 1.85× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 503,569.7 | 271,625.0 | 1.85× faster |
| 2D vector addition | pre-existing rows | 448.8 | 242.0 | 1.85× faster |
| abs | 1,024 elements | 694.3 | 373.5 | 1.86× faster |
| Output reuse: 2D divide with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 173,694.2 | 93,390.0 | 1.86× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 11,162.8 | 6,000.7 | 1.86× faster |
| floor divide | 3 elements | 452.0 | 242.1 | 1.87× faster |
| size | 3 elements | 233.5 | 124.8 | 1.87× faster |
| zeros | 3 elements | 192.4 | 102.7 | 1.87× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,318.4 | 1,770.3 | 1.87× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| size | 1,024 elements | 234.0 | 124.8 | 1.88× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 15,867.1 | 8,442.9 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,200.6 | 632.9 | 1.90× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 3,037.5 | 1,599.0 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,620.7 | 1,376.2 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 534.7 | 280.3 | 1.91× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 528.2 | 276.0 | 1.91× faster |
| normalize | 1,024 elements | 3,005.4 | 1,569.3 | 1.92× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 584.5 | 305.2 | 1.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 451.2 | 235.1 | 1.92× faster |
| nvarray | 1,024 elements | 317.4 | 165.3 | 1.92× faster |
| Array method: astype | 3 elements | 375.0 | 195.0 | 1.92× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 184,389.8 | 95,878.0 | 1.92× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 3,402.0 | 1,766.8 | 1.93× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,511.9 | 3,374.5 | 1.93× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,329.8 | 2,242.8 | 1.93× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 527.0 | 272.5 | 1.93× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,520.0 | 785.0 | 1.94× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 566.0 | 291.5 | 1.94× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,710.0 | 880.0 | 1.94× faster |
| sin out **Below 2.0×** | 8 elements | 410.0 | 210.0 | 1.95× faster |
| 2D vector subtraction | pre-existing rows | 460.5 | 235.4 | 1.96× faster |
| log1p | 3 elements | 419.8 | 214.5 | 1.96× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,095.0 | 2,091.0 | 1.96× faster |
| 3D vector component-wise multiplication | pre-existing rows | 456.2 | 232.8 | 1.96× faster |
| Column-major output: add | 16 × 8, float64, transposed | 634.3 | 322.7 | 1.97× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,888.3 | 959.5 | 1.97× faster |
| Array method: min | 1,024 elements | 904.6 | 459.3 | 1.97× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,300.0 | 660.0 | 1.97× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 1,480.0 | 750.0 | 1.97× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 577.7 | 291.8 | 1.98× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 979.8 | 494.5 | 1.98× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 641.7 | 323.7 | 1.98× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,419.5 | 2,731.2 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 2,187.6 | 1,102.1 | 1.98× faster |
| integer mod | 1,024 elements, int64 | 8,017.1 | 4,038.5 | 1.99× faster |
| arcsinh | 3 elements | 489.0 | 245.7 | 1.99× faster |
| arctan | 3 elements | 417.0 | 209.5 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,446.0 | 2,732.5 | 1.99× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 429,327.0 | 214,861.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| Output reuse: rint | 512 × 3, float64 | 763.7 | 381.2 | 2.00× faster |
| expm1 | 3 elements | 437.2 | 218.0 | 2.01× faster |
| Output reuse: isfinite | 512 × 3, float64 | 682.5 | 340.2 | 2.01× faster |
| Output reuse: isinf | 512 × 3, float64 | 684.2 | 341.0 | 2.01× faster |
| frombuffer.writable | 3 elements | 262.5 | 130.5 | 2.01× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 446,550.0 | 221,883.8 | 2.01× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,372.3 | 1,675.0 | 2.01× faster |
| frombuffer.writable | 1,024 elements | 268.8 | 133.5 | 2.01× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,284.2 | 637.5 | 2.01× faster |
| integer remainder | 1,024 elements, int64 | 8,031.0 | 3,982.8 | 2.02× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,460.8 | 1,220.0 | 2.02× faster |
| sinh | 3 elements | 460.3 | 228.2 | 2.02× faster |
| empty | 1,024 elements | 228.4 | 113.1 | 2.02× faster |
| subtract | 1,024 elements | 791.2 | 391.6 | 2.02× faster |
| integer pow | 1,024 elements, int64 | 2,171.3 | 1,073.7 | 2.02× faster |
| isscalar | 1,024 elements | 634.2 | 313.5 | 2.02× faster |
| multiply | 1,024 elements | 773.3 | 382.2 | 2.02× faster |
| isscalar | 3 elements | 649.0 | 320.5 | 2.02× faster |
| signbit | 1,024 elements | 698.5 | 344.3 | 2.03× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 20,700.0 | 10,200.0 | 2.03× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,950.8 | 1,946.4 | 2.03× faster |
| exp | 3 elements | 429.7 | 211.3 | 2.03× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 710.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,200.0 | 9,400.0 | 2.04× faster |
| log | 3 elements | 439.2 | 215.0 | 2.04× faster |
| Output reuse: negative | 512 × 3, float64 | 774.0 | 378.2 | 2.05× faster |
| log10 | 3 elements | 434.2 | 211.8 | 2.05× faster |
| power | 1,024 elements | 17,100.0 | 8,321.5 | 2.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,350.0 | 2,600.0 | 2.06× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 501.8 | 243.8 | 2.06× faster |
| integer power | 1,024 elements, int64 | 2,143.0 | 1,040.6 | 2.06× faster |
| pow | 1,024 elements | 17,163.0 | 8,330.2 | 2.06× faster |
| log2 | 3 elements | 446.8 | 216.7 | 2.06× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,777.1 | 3,768.8 | 2.06× faster |
| integer minimum | 1,024 elements, int64 | 796.5 | 385.5 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,399.2 | 1,643.4 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,956.2 | 1,910.2 | 2.07× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 124,472.2 | 60,036.7 | 2.07× faster |
| Column-major output: less | 16 × 8, float64, transposed | 565.0 | 272.5 | 2.07× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 574.8 | 276.5 | 2.08× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 498.3 | 239.5 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,328.1 | 1,599.2 | 2.08× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 444.8 | 213.5 | 2.08× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,480.0 | 710.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,050.0 | 2,900.0 | 2.09× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 230.0 | 2.09× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 496.0 | 237.5 | 2.09× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 21,810.0 | 10,439.3 | 2.09× faster |
| arctan2 | 3 elements | 443.6 | 211.9 | 2.09× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 519.0 | 247.8 | 2.09× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 542.2 | 258.3 | 2.10× faster |
| Output reuse: tan | 8 × 3, float64 | 500.5 | 238.3 | 2.10× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 586.2 | 279.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,904.5 | 2,805.7 | 2.10× faster |
| where(condition): 1d | 8 elements | 400.0 | 190.0 | 2.11× faster |
| arctan2 | 1,024 elements | 13,235.0 | 6,285.2 | 2.11× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,120.0 | 1,480.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,495.7 | 708.6 | 2.11× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 545.8 | 258.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,781.3 | 841.5 | 2.12× faster |
| reshape | 1,024 elements | 717.7 | 339.0 | 2.12× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,513.0 | 714.5 | 2.12× faster |
| Arguments: transpose axes | 512 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,411.3 | 1,607.8 | 2.12× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 124,227.8 | 58,500.7 | 2.12× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 606.0 | 285.2 | 2.12× faster |
| where(condition): 2d | 8 × 2 | 680.0 | 320.0 | 2.12× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 514.0 | 241.8 | 2.13× faster |
| Output reuse: abs | 512 × 3, float64 | 808.8 | 380.2 | 2.13× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,900.0 | 9,350.0 | 2.13× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 631.5 | 296.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,900.0 | 2.14× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 6,966.5 | 3,253.8 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,850.0 | 10,200.1 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 96,237.3 | 44,832.3 | 2.15× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,700.0 | 8,699.9 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,450.0 | 3,000.0 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,499.6 | 696.9 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 7,033.3 | 3,264.7 | 2.15× faster |
| frombuffer | 3 elements | 282.7 | 131.0 | 2.16× faster |
| Array method: flatten | 1,024 elements | 534.4 | 247.6 | 2.16× faster |
| integer mod | 3 elements, int64 | 437.8 | 202.5 | 2.16× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 565.7 | 261.5 | 2.16× faster |
| radians | 3 elements | 405.3 | 187.2 | 2.17× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 594.2 | 274.3 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: sin | 8 × 3, float64 | 459.5 | 210.7 | 2.18× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 550.0 | 2.18× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| integer remainder | 3 elements, int64 | 441.0 | 202.0 | 2.18× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,377.0 | 1,544.5 | 2.19× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 655.3 | 299.7 | 2.19× faster |
| square | 3 elements | 435.3 | 199.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,484.8 | 677.7 | 2.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,487.9 | 1,591.4 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,495.3 | 1,594.5 | 2.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,650.0 | 4,400.0 | 2.19× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,326.3 | 603.8 | 2.20× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 218.5 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,372.3 | 1,988.3 | 2.20× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 11,000.0 | 5,000.0 | 2.20× faster |
| Output reuse: amax | 512 × 3, float64 | 17,491.0 | 7,939.0 | 2.20× faster |
| Array method: copy | 1,024 elements | 528.6 | 239.9 | 2.20× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 7,052.5 | 3,200.2 | 2.20× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,820.0 | 825.5 | 2.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,383.6 | 1,532.4 | 2.21× faster |
| floor divide | 1,024 elements | 14,326.0 | 6,482.1 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,000.0 | 9,500.0 | 2.21× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 19,887.0 | 8,996.5 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.3 | 1,591.4 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,950.0 | 4,950.0 | 2.21× faster |
| 3D vector component-wise division | pre-existing rows | 450.1 | 203.3 | 2.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,408.6 | 1,537.5 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,200.0 | 4,600.0 | 2.22× faster |
| argmax | 1,024 elements | 1,405.0 | 632.0 | 2.22× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 539.8 | 242.8 | 2.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,400.0 | 13,200.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,400.0 | 13,200.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,400.0 | 8,700.0 | 2.23× faster |
| integer floor divide | 3 elements, int64 | 454.8 | 203.7 | 2.23× faster |
| matmul | 1,024 elements | 1,020.7 | 456.9 | 2.23× faster |
| 2D vector component-wise division | pre-existing rows | 444.6 | 198.8 | 2.24× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 33,325.2 | 14,900.8 | 2.24× faster |
| rad2deg | 3 elements | 368.6 | 164.7 | 2.24× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,039.5 | 1,804.3 | 2.24× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 666.5 | 297.7 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 677.5 | 302.2 | 2.24× faster |
| Output reuse: amin | 512 × 3, float64 | 18,022.3 | 8,032.8 | 2.24× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,510.9 | 673.4 | 2.24× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 3,720.5 | 1,656.3 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,650.0 | 8,299.9 | 2.25× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,788.0 | 795.7 | 2.25× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 523.5 | 232.8 | 2.25× faster |
| count nonzero | 16,384 values, packed bool | 808.5 | 359.3 | 2.25× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 651.5 | 289.0 | 2.25× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 20,800.5 | 9,220.3 | 2.26× faster |
| frombuffer | 1,024 elements | 287.0 | 127.0 | 2.26× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 5,059.3 | 2,238.0 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,927.3 | 1,737.1 | 2.26× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 230.0 | 2.26× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 590.6 | 260.9 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,400.1 | 12,100.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.1 | 3,000.0 | 2.27× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,951.3 | 5,268.0 | 2.27× faster |
| signbit | 3 elements | 417.7 | 184.0 | 2.27× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 202.5 | 2.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,090.0 | 2,240.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.0 | 2,000.0 | 2.27× faster |
| Output reuse: add | 512 × 3, float64 | 1,015.2 | 444.5 | 2.28× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,511.7 | 1,537.5 | 2.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 20,127.0 | 8,799.7 | 2.29× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,595.5 | 1,571.7 | 2.29× faster |
| cumprod | 1,024 elements | 5,046.9 | 2,203.7 | 2.29× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 528.7 | 230.8 | 2.29× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 562.0 | 245.3 | 2.29× faster |
| where(condition): 2d | 512 × 2 | 6,235.0 | 2,720.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,850.0 | 11,700.0 | 2.29× faster |
| Output reuse: greater equal | 512 × 3, float64 | 907.0 | 395.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,200.0 | 11,400.0 | 2.30× faster |
| dot | 1,024 elements | 811.6 | 353.0 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 600.0 | 260.9 | 2.30× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 568.5 | 247.2 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| isfinite | 3 elements | 456.5 | 198.3 | 2.30× faster |
| integer negative | 1,024 elements, int64 | 672.0 | 291.7 | 2.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,540.6 | 1,536.7 | 2.30× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 564.8 | 244.8 | 2.31× faster |
| degrees | 3 elements | 383.8 | 166.2 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,350.0 | 11,400.0 | 2.31× faster |
| reshape | 3 elements | 737.2 | 318.8 | 2.31× faster |
| sqrt out | 8 elements | 370.0 | 160.0 | 2.31× faster |
| Column-major output: add | 16 × 8, int64, transposed | 683.2 | 295.0 | 2.32× faster |
| isinf | 1,024 elements | 736.5 | 317.0 | 2.32× faster |
| deg2rad | 3 elements | 385.0 | 165.7 | 2.32× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 719.2 | 309.5 | 2.32× faster |
| isnan | 3 elements | 404.5 | 174.0 | 2.32× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 567.5 | 243.7 | 2.33× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,435.8 | 1,904.0 | 2.33× faster |
| squeeze | 1 × 16 × 64 | 361.0 | 154.8 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,146.9 | 1,775.8 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,013.7 | 1,718.4 | 2.34× faster |
| isinf | 3 elements | 411.7 | 176.2 | 2.34× faster |
| Output reuse: greater | 512 × 3, float64 | 917.2 | 392.5 | 2.34× faster |
| arccos | 3 elements | 389.7 | 166.7 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,348.0 | 1,432.0 | 2.34× faster |
| integer maximum | 1,024 elements, int64 | 861.0 | 368.2 | 2.34× faster |
| sin | 3 elements | 416.4 | 178.0 | 2.34× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,519.5 | 1,930.9 | 2.34× faster |
| ndim | 1,024 elements | 209.5 | 89.5 | 2.34× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 635.7 | 271.5 | 2.34× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,714.5 | 1,584.8 | 2.34× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 48,877.7 | 20,842.5 | 2.35× faster |
| Arguments: fromiter count | 8 Python integers | 739.7 | 314.2 | 2.35× faster |
| integer operator.power | 3 elements, int64 | 450.9 | 191.2 | 2.36× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,637.9 | 694.5 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,029.7 | 1,708.6 | 2.36× faster |
| tan | 3 elements | 371.5 | 157.5 | 2.36× faster |
| Output reuse: add | 1,024 elements, packed float64 | 694.5 | 294.2 | 2.36× faster |
| Output reuse: degrees | 8 × 3, float64 | 385.0 | 163.0 | 2.36× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 488.2 | 206.5 | 2.36× faster |
| ndim | 3 elements | 210.0 | 88.8 | 2.36× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 714.0 | 301.7 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,500.0 | 2.37× faster |
| Array protocol: unpickle | 3 int64 elements | 3,580.0 | 1,512.5 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,985.5 | 1,682.0 | 2.37× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,179.7 | 1,763.7 | 2.37× faster |
| integer operator.negative | 1,024 elements, int64 | 801.0 | 337.3 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| Arguments: astype dtype | 8 × 3, float64 | 375.0 | 157.5 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,364.5 | 572.7 | 2.38× faster |
| not equal | 1,024 elements | 672.3 | 282.1 | 2.38× faster |
| Output reuse: isnan | 512 × 3, float64 | 631.5 | 264.8 | 2.38× faster |
| equal | 1,024 elements | 686.4 | 287.7 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,682.8 | 704.7 | 2.39× faster |
| less equal | 1,024 elements | 671.4 | 280.9 | 2.39× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 18,964.7 | 7,932.6 | 2.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,150.0 | 897.5 | 2.40× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 617.0 | 257.5 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,350.4 | 563.3 | 2.40× faster |
| Arguments: bincount weights | 512 elements | 1,175.0 | 490.0 | 2.40× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 23,534.9 | 9,808.3 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| less | 1,024 elements | 725.2 | 302.1 | 2.40× faster |
| empty like | 3 elements | 375.7 | 156.5 | 2.40× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,006.0 | 419.0 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 632.4 | 263.3 | 2.40× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 478.3 | 199.0 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,854.7 | 1,602.3 | 2.41× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,798.0 | 747.2 | 2.41× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,499.0 | 622.0 | 2.41× faster |
| greater | 1,024 elements | 684.0 | 283.8 | 2.41× faster |
| Output reuse: sign | 512 × 3, float64 | 1,515.5 | 628.7 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,300.0 | 10,900.1 | 2.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,682.0 | 696.1 | 2.42× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,388.7 | 1,402.0 | 2.42× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 565.5 | 233.3 | 2.42× faster |
| Output reuse: less equal | 512 × 3, float64 | 903.5 | 372.3 | 2.43× faster |
| cos | 3 elements | 387.5 | 159.6 | 2.43× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 507.0 | 208.8 | 2.43× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,957.8 | 1,625.0 | 2.44× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 641.8 | 263.3 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,823.0 | 1,564.5 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,824.2 | 1,564.1 | 2.44× faster |
| Array protocol: pickle | 3 int64 elements | 6,163.6 | 2,513.0 | 2.45× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,908.2 | 1,593.0 | 2.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,808.8 | 736.7 | 2.46× faster |
| column stack | 1,024 elements | 3,756.0 | 1,528.7 | 2.46× faster |
| floor | 3 elements | 398.1 | 161.7 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,050.0 | 8,550.0 | 2.46× faster |
| greater equal | 1,024 elements | 690.3 | 280.3 | 2.46× faster |
| squared length | 128 values, packed bool | 261.2 | 106.0 | 2.46× faster |
| Output reuse: trunc | 8 × 3, float64 | 376.0 | 152.5 | 2.47× faster |
| Output reuse: radians | 8 × 3, float64 | 401.5 | 162.8 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,439.8 | 583.2 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,150.0 | 7,350.0 | 2.47× faster |
| Arguments: interp period | 512 elements | 21,290.0 | 8,620.0 | 2.47× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,700.0 | 10,800.0 | 2.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,327.3 | 536.7 | 2.47× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 463.8 | 187.5 | 2.47× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,100.0 | 2.48× faster |
| hypot | 3 elements | 415.5 | 167.6 | 2.48× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,192.5 | 883.2 | 2.48× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,825.8 | 1,540.2 | 2.48× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 157,697.0 | 63,426.0 | 2.49× faster |
| logical and | 3 elements | 424.7 | 170.7 | 2.49× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,483.2 | 595.3 | 2.49× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,451.6 | 581.6 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 44,510.0 | 17,803.2 | 2.50× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 450.2 | 179.8 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,489.5 | 1,791.4 | 2.51× faster |
| where(condition): 1d | 512 elements | 1,880.0 | 750.0 | 2.51× faster |
| isnan | 1,024 elements | 750.7 | 299.0 | 2.51× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,750.0 | 2.51× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,496.1 | 593.7 | 2.52× faster |
| round.decimals | 3 elements | 2,824.0 | 1,120.3 | 2.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,073.4 | 1,219.1 | 2.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 1,900.0 | 2.53× faster |
| Column-major output: square | 16 × 8, float64, transposed | 610.0 | 241.0 | 2.53× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 424.8 | 167.8 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,825.4 | 1,510.2 | 2.53× faster |
| around.decimals | 3 elements | 2,829.3 | 1,116.3 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,828.9 | 1,510.5 | 2.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,099.9 | 2,800.0 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 953.5 | 375.5 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,600.0 | 8,499.9 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,177.3 | 1,643.0 | 2.54× faster |
| Output reuse: square | 8 × 3, float64 | 390.5 | 153.5 | 2.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,139.5 | 2,019.9 | 2.54× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 575.5 | 226.0 | 2.55× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 10,087.5 | 3,959.2 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,256.7 | 885.0 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 643.7 | 252.3 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,459.8 | 1,746.5 | 2.55× faster |
| operator.matmul | 1,024 elements | 1,052.3 | 411.3 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,259.0 | 882.5 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,029.7 | 791.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,514.8 | 589.8 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 29,550.0 | 11,500.0 | 2.57× faster |
| Output reuse: less | 512 × 3, float64 | 890.3 | 346.3 | 2.57× faster |
| logical not | 1,024 elements | 1,158.4 | 450.5 | 2.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,100.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,500.1 | 10,300.0 | 2.57× faster |
| rint | 1,024 elements | 807.0 | 313.5 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,487.5 | 577.7 | 2.57× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 6,691.6 | 2,597.9 | 2.58× faster |
| transpose | 1 × 3 | 414.2 | 160.8 | 2.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,699.9 | 2,600.0 | 2.58× faster |
| Arguments: searchsorted right | 512 elements | 1,160.0 | 450.0 | 2.58× faster |
| ceil | 3 elements | 397.6 | 154.2 | 2.58× faster |
| inner | 1,024 elements | 1,099.2 | 426.2 | 2.58× faster |
| integer less | 1,024 elements, int64 | 778.3 | 301.6 | 2.58× faster |
| atleast 1d | 3 elements | 319.5 | 123.8 | 2.58× faster |
| atleast 1d | 1,024 elements | 317.5 | 123.0 | 2.58× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,485.2 | 1,737.1 | 2.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,393.4 | 1,313.7 | 2.58× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,362.1 | 527.3 | 2.58× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,650.0 | 1,800.0 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,177.3 | 1,999.2 | 2.59× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.4 | 656.6 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,398.4 | 1,696.9 | 2.59× faster |
| integer greater | 1,024 elements, int64 | 792.9 | 305.6 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,450.0 | 11,350.0 | 2.59× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 14,559.0 | 5,610.8 | 2.59× faster |
| integer negative | 3 elements, int64 | 398.4 | 153.5 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,450.0 | 9,800.1 | 2.60× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 1,225.5 | 471.8 | 2.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,435.9 | 552.7 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,700.0 | 4,499.9 | 2.60× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,783.7 | 1,453.5 | 2.60× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 9,813.1 | 3,768.9 | 2.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,384.4 | 531.6 | 2.60× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 166,891.8 | 64,056.2 | 2.61× faster |
| invert | 3 elements | 373.4 | 143.3 | 2.61× faster |
| Output reuse: square | 512 × 3, float64 | 770.5 | 295.5 | 2.61× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,810.0 | 1,460.0 | 2.61× faster |
| integer greater equal | 1,024 elements, int64 | 799.1 | 306.0 | 2.61× faster |
| Output reuse: equal | 512 × 3, float64 | 918.0 | 351.2 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,450.0 | 10,500.1 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,207.0 | 1,608.2 | 2.62× faster |
| Output reuse: not equal | 512 × 3, float64 | 910.7 | 348.0 | 2.62× faster |
| fromiter | 3 elements | 720.3 | 275.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,760.9 | 1,817.2 | 2.62× faster |
| empty like | 1,024 elements | 410.3 | 156.3 | 2.63× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,527.0 | 581.2 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.0 | 7,800.1 | 2.63× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,391.0 | 1,666.8 | 2.63× faster |
| bitwise not | 3 elements | 384.2 | 145.8 | 2.64× faster |
| rint | 3 elements | 443.5 | 168.0 | 2.64× faster |
| bitwise invert | 3 elements | 378.6 | 143.4 | 2.64× faster |
| squared length | 1,024 elements | 899.2 | 340.5 | 2.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 968.8 | 366.5 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,018.7 | 763.3 | 2.64× faster |
| shape | 1,024 elements | 232.8 | 88.0 | 2.65× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 8,481.2 | 3,204.8 | 2.65× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 8,347.6 | 3,154.0 | 2.65× faster |
| isclose | 128 × 128, strided int64, broadcast column | 71,590.3 | 27,043.2 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,350.0 | 7,300.1 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,706.2 | 1,775.4 | 2.65× faster |
| shape | 3 elements | 232.0 | 87.5 | 2.65× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 8,309.4 | 3,132.8 | 2.65× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,437.1 | 540.6 | 2.66× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,622.0 | 609.5 | 2.66× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 586.2 | 220.0 | 2.66× faster |
| result type | 1,024 elements | 207.4 | 77.8 | 2.67× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 645.8 | 242.2 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,599.9 | 600.0 | 2.67× faster |
| result type | 3 elements | 207.8 | 77.9 | 2.67× faster |
| integer less equal | 1,024 elements, int64 | 811.0 | 304.0 | 2.67× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 8,709.9 | 3,258.2 | 2.67× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,134.4 | 1,545.7 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 1,239.5 | 463.3 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,500.0 | 9,900.1 | 2.68× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 449.2 | 167.8 | 2.68× faster |
| count nonzero | 3 elements | 294.5 | 110.0 | 2.68× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 638.2 | 238.3 | 2.68× faster |
| concatenate | 1,024 elements | 1,433.0 | 535.0 | 2.68× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 8,541.7 | 3,185.7 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,970.3 | 1,851.6 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,600.0 | 10,650.0 | 2.69× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 8,607.3 | 3,203.6 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,453.5 | 540.6 | 2.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,952.7 | 1,841.4 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,300.0 | 6,800.0 | 2.69× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,788.5 | 3,634.4 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,224.6 | 1,937.9 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 28,850.0 | 10,700.1 | 2.70× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,339.5 | 1,609.4 | 2.70× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,871.5 | 1,435.0 | 2.70× faster |
| linspace: dtype=float64 | 512 samples | 6,125.0 | 2,270.0 | 2.70× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 694.0 | 257.2 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,400.0 | 8,300.1 | 2.70× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,118.0 | 1,154.7 | 2.70× faster |
| Arguments: tobytes order | 8 × 3, float64 | 402.5 | 149.0 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,362.1 | 1,244.1 | 2.70× faster |
| maximum | 3 elements | 425.0 | 157.1 | 2.71× faster |
| atleast 2d | 1,024 elements | 587.8 | 217.2 | 2.71× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 10,548.3 | 3,897.2 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,532.0 | 1,674.2 | 2.71× faster |
| operator.divmod | 3 elements | 1,154.8 | 426.6 | 2.71× faster |
| logical or | 1,024 elements | 1,499.9 | 553.8 | 2.71× faster |
| diagonal | 1 × 3 | 764.2 | 281.7 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,269.5 | 467.2 | 2.72× faster |
| operator.floordiv | 3 elements | 505.2 | 185.8 | 2.72× faster |
| integer pow | 3 elements, int64 | 433.6 | 159.3 | 2.72× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,272.7 | 467.2 | 2.72× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 8,713.1 | 3,196.1 | 2.73× faster |
| copysign | 3 elements | 455.5 | 167.0 | 2.73× faster |
| Output reuse: logical not | 8 × 3, float64 | 379.5 | 139.0 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 20,350.0 | 7,450.0 | 2.73× faster |
| add | 1,024 elements | 762.9 | 279.2 | 2.73× faster |
| minimum | 3 elements | 425.6 | 155.6 | 2.74× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,393.4 | 509.4 | 2.74× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 8,718.2 | 3,186.3 | 2.74× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| integer divmod | 3 elements, int64 | 1,102.7 | 402.8 | 2.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,458.6 | 1,261.3 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,967.2 | 1,810.9 | 2.74× faster |
| atleast 2d | 3 elements | 593.3 | 216.3 | 2.74× faster |
| 2D tile | 48 × 64, reps (2, 3) | 8,971.5 | 3,270.5 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 775.0 | 282.4 | 2.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,239.8 | 1,544.1 | 2.75× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.7 | 382.5 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 777.0 | 282.8 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,283.2 | 466.4 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,564.8 | 2,021.1 | 2.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,918.8 | 1,785.2 | 2.76× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 779.7 | 282.8 | 2.76× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 942.2 | 341.5 | 2.76× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,896.2 | 687.2 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,533.2 | 1,641.4 | 2.76× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 31,667.2 | 11,453.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,152.7 | 1,501.6 | 2.77× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 8,755.9 | 3,165.2 | 2.77× faster |
| Column-major output: less | 128 × 256, float64, transposed | 8,719.4 | 3,151.8 | 2.77× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,422.7 | 1,596.5 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,946.5 | 1,784.4 | 2.77× faster |
| Array protocol: contains | 1,024 int64 elements | 2,104.7 | 758.8 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,497.3 | 539.8 | 2.77× faster |
| transpose | 16 × 64 | 434.2 | 156.5 | 2.77× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,550.0 | 2,000.0 | 2.77× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 650.8 | 234.2 | 2.78× faster |
| integer operator.remainder | 3 elements, int64 | 459.1 | 165.2 | 2.78× faster |
| concatenate | 3 elements | 845.3 | 304.0 | 2.78× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,091.5 | 392.5 | 2.78× faster |
| isclose | 128 × 128, strided float64, broadcast column | 70,192.5 | 25,236.3 | 2.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,291.0 | 464.1 | 2.78× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,305.5 | 1,547.7 | 2.78× faster |
| bincount | 3 elements | 438.3 | 157.3 | 2.79× faster |
| linspace: dtype=int64 | 512 samples | 7,635.0 | 2,740.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,054.7 | 1,455.1 | 2.79× faster |
| diagonal | 32 × 32 | 791.0 | 283.7 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| unravel index | 3 elements | 949.5 | 340.2 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 930.3 | 333.0 | 2.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,137.9 | 407.0 | 2.80× faster |
| trunc | 3 elements | 420.0 | 150.2 | 2.80× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,360.2 | 1,201.6 | 2.80× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,294.5 | 462.9 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,326.6 | 474.2 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,267.6 | 453.1 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,884.4 | 1,744.9 | 2.80× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,500.0 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 912.8 | 325.3 | 2.81× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,750.0 | 980.0 | 2.81× faster |
| Arguments: bincount weights | 8 elements | 591.5 | 210.5 | 2.81× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,968.0 | 1,054.3 | 2.82× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 671.5 | 238.5 | 2.82× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 972.0 | 345.0 | 2.82× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 10,250.8 | 3,636.2 | 2.82× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,135.9 | 402.3 | 2.82× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 1,173.8 | 415.6 | 2.82× faster |
| Output reuse: sign | 8 × 3, float64 | 391.5 | 138.5 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,116.4 | 394.9 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,937.5 | 1,746.1 | 2.83× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 648.2 | 229.0 | 2.83× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 943.8 | 332.7 | 2.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,440.6 | 507.8 | 2.84× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,404.7 | 1,551.6 | 2.84× faster |
| frombuffer.offset | 3 elements | 586.7 | 206.5 | 2.84× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 11,911.7 | 4,191.4 | 2.84× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,390.2 | 489.1 | 2.84× faster |
| integer abs | 3 elements, int64 | 389.3 | 136.9 | 2.84× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,404.7 | 493.8 | 2.84× faster |
| allclose | 128 × 128, strided float64, broadcast column | 73,552.3 | 25,829.3 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,466.8 | 513.3 | 2.86× faster |
| square | 1,024 elements | 786.0 | 275.0 | 2.86× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,842.6 | 644.5 | 2.86× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 983.5 | 344.0 | 2.86× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,393.8 | 487.5 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,495.7 | 522.7 | 2.86× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 1,127.3 | 393.8 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,409.0 | 492.2 | 2.86× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,571.2 | 1,247.2 | 2.86× faster |
| sqrt | 3 elements | 413.0 | 144.1 | 2.87× faster |
| frombuffer.offset | 1,024 elements | 591.7 | 206.0 | 2.87× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 3,832.5 | 1,334.0 | 2.87× faster |
| array | 3 elements | 375.7 | 130.7 | 2.87× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,500.4 | 521.9 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 28,363.0 | 9,863.8 | 2.88× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,674.2 | 582.0 | 2.88× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 3,853.3 | 1,339.2 | 2.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,580.1 | 1,588.7 | 2.88× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,347.3 | 467.2 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,020.7 | 1,739.5 | 2.89× faster |
| squared distance | 1,024 elements | 1,921.1 | 665.5 | 2.89× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1,161.7 | 402.3 | 2.89× faster |
| logical xor | 1,024 elements | 2,034.3 | 704.1 | 2.89× faster |
| in-place power | 1,024 elements | 1,300.0 | 449.9 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 9,335.5 | 3,224.6 | 2.90× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 967.0 | 334.0 | 2.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,450.0 | 4,300.0 | 2.90× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,315.0 | 1,490.0 | 2.90× faster |
| fabs | 3 elements | 415.0 | 143.2 | 2.90× faster |
| integer operator.less | 1,024 elements, int64 | 803.7 | 277.0 | 2.90× faster |
| logical xor | 3 elements | 412.7 | 142.2 | 2.90× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,695.3 | 583.6 | 2.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 980.5 | 337.5 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,465.2 | 504.3 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,834.4 | 1,661.3 | 2.91× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,294.5 | 444.5 | 2.91× faster |
| interp.unordered | 1,024 elements | 40,165.0 | 13,789.5 | 2.91× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,363.3 | 466.8 | 2.92× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,176.6 | 1,771.1 | 2.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,416.0 | 484.4 | 2.92× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 19,486.2 | 6,661.3 | 2.93× faster |
| integer absolute | 3 elements, int64 | 399.9 | 136.7 | 2.93× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,465.6 | 500.8 | 2.93× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,359.0 | 464.1 | 2.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,429.7 | 1,852.0 | 2.93× faster |
| fmax | 3 elements | 475.5 | 162.0 | 2.94× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,168.8 | 397.7 | 2.94× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,721.5 | 585.5 | 2.94× faster |
| squared length | 16,384 values, packed bool | 820.5 | 279.0 | 2.94× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,439.8 | 489.5 | 2.94× faster |
| Output reuse: floor | 8 × 3, float64 | 393.3 | 133.7 | 2.94× faster |
| integer power | 3 elements, int64 | 428.4 | 145.6 | 2.94× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,895.2 | 644.0 | 2.94× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,476.2 | 501.6 | 2.94× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 1,015.0 | 344.8 | 2.94× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 42,013.5 | 14,245.0 | 2.95× faster |
| linspace: dtype=bool | 512 samples | 7,160.0 | 2,425.0 | 2.95× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,384.8 | 468.7 | 2.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,756.3 | 1,609.8 | 2.95× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 970.0 | 328.2 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,850.0 | 4,000.0 | 2.96× faster |
| fmin | 3 elements | 485.5 | 163.8 | 2.96× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,114.5 | 375.8 | 2.97× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,550.0 | 4,899.9 | 2.97× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,102.0 | 371.1 | 2.97× faster |
| logical or | 3 elements | 412.9 | 138.8 | 2.97× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 1,150.4 | 386.7 | 2.97× faster |
| true divide | 3 elements | 399.1 | 134.1 | 2.98× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,910.2 | 1,646.9 | 2.98× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,096.5 | 367.6 | 2.98× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,246.9 | 418.0 | 2.98× faster |
| Output reuse: isneginf | 512 × 3, float64 | 3,086.3 | 1,033.5 | 2.99× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 4,287.5 | 1,435.0 | 2.99× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,050.0 | 4,699.9 | 2.99× faster |
| divide | 3 elements | 408.9 | 136.7 | 2.99× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,239.5 | 414.1 | 2.99× faster |
| Output reuse: sqrt | 8 × 3, float64 | 388.0 | 129.5 | 3.00× faster |
| integer equal | 1,024 elements, int64 | 749.4 | 249.9 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,100.0 | 4,700.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,100.0 | 4,699.9 | 3.00× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 9,448.2 | 3,148.5 | 3.00× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 28,953.3 | 9,644.3 | 3.00× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 1,128.8 | 376.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,125.8 | 375.0 | 3.00× faster |
| random.rand | 1,024 elements | 7,416.5 | 2,465.8 | 3.01× faster |
| integer not equal | 1,024 elements, int64 | 771.9 | 256.6 | 3.01× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 479.7 | 159.4 | 3.01× faster |
| fliplr | 1,024 elements | 405.5 | 134.7 | 3.01× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.3 | 372.7 | 3.01× faster |
| 2D vector absolute value | pre-existing rows | 383.1 | 127.2 | 3.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,090.5 | 362.0 | 3.01× faster |
| negative | 3 elements | 390.2 | 129.4 | 3.02× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,998.4 | 1,657.4 | 3.02× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,435.9 | 475.8 | 3.02× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,254.7 | 415.6 | 3.02× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,960.5 | 1,643.0 | 3.02× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 940.2 | 310.8 | 3.03× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.0 | 1,800.0 | 3.03× faster |
| 3D vector absolute value | pre-existing rows | 388.2 | 128.2 | 3.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,750.0 | 3.03× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 980.0 | 323.5 | 3.03× faster |
| nonzero | 3 elements | 645.5 | 213.0 | 3.03× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,079.0 | 1,345.8 | 3.03× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,121.9 | 369.9 | 3.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,812.9 | 1,256.3 | 3.04× faster |
| flip | 1,024 elements | 456.0 | 150.2 | 3.04× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,128.5 | 371.5 | 3.04× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 4,179.5 | 1,375.7 | 3.04× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,237.9 | 407.0 | 3.04× faster |
| linspace: retstep=True | 512 samples | 5,690.0 | 1,870.0 | 3.04× faster |
| flip | 3 elements | 455.7 | 149.7 | 3.04× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,122.7 | 368.8 | 3.04× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,922.7 | 1,288.5 | 3.04× faster |
| Output reuse: signbit | 8 × 3, float64 | 371.5 | 122.0 | 3.05× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,368.0 | 449.2 | 3.05× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,441.0 | 473.0 | 3.05× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 984.2 | 323.0 | 3.05× faster |
| absolute | 3 elements | 389.5 | 127.7 | 3.05× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,125.4 | 368.8 | 3.05× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,115.0 | 1,020.0 | 3.05× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 12,253.7 | 4,007.9 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,150.0 | 4,300.0 | 3.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,199.9 | 1,700.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,185.9 | 387.5 | 3.06× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,325.8 | 1,086.7 | 3.06× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,498.2 | 489.5 | 3.06× faster |
| Column-major output: add | 128 × 256, float64, transposed | 12,685.6 | 4,144.4 | 3.06× faster |
| diag | 3 elements | 1,242.5 | 405.7 | 3.06× faster |
| positive | 3 elements | 376.3 | 122.7 | 3.07× faster |
| integer minimum | 3 elements, int64 | 428.6 | 139.6 | 3.07× faster |
| integer maximum | 3 elements, int64 | 430.9 | 140.2 | 3.07× faster |
| abs | 3 elements | 389.7 | 126.7 | 3.08× faster |
| integer operator.greater equal | 1,024 elements, int64 | 851.5 | 276.8 | 3.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 1,150.0 | 373.4 | 3.08× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,715.0 | 2,180.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,455.1 | 471.9 | 3.08× faster |
| logical not | 3 elements | 376.1 | 121.9 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,650.0 | 4,100.0 | 3.09× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,275.8 | 413.3 | 3.09× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.6 | 364.8 | 3.09× faster |
| Output reuse: invert | 8 × 3, int64 | 412.5 | 133.5 | 3.09× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,141.8 | 369.5 | 3.09× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,174.6 | 379.7 | 3.09× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,255.1 | 405.5 | 3.10× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,750.0 | 3,150.0 | 3.10× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 1,143.8 | 369.1 | 3.10× faster |
| ix  | 1,024 elements | 2,095.1 | 675.4 | 3.10× faster |
| where | 1,024 elements | 2,316.1 | 746.5 | 3.10× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,134.4 | 365.6 | 3.10× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,364.1 | 1,083.6 | 3.10× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 1,102.7 | 354.8 | 3.11× faster |
| integer operator.less equal | 1,024 elements, int64 | 856.6 | 275.6 | 3.11× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 993.8 | 319.5 | 3.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,146.5 | 368.4 | 3.11× faster |
| integer operator.greater | 1,024 elements, int64 | 861.0 | 276.2 | 3.12× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 1,100.5 | 353.0 | 3.12× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 12,831.2 | 4,106.9 | 3.12× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,360.0 | 435.0 | 3.13× faster |
| Output reuse: ceil | 8 × 3, float64 | 384.3 | 122.8 | 3.13× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 20,166.9 | 6,426.6 | 3.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,560.0 | 8,140.0 | 3.14× faster |
| Output reuse: isnan | 8 × 3, float64 | 390.5 | 124.3 | 3.14× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 713.5 | 227.0 | 3.14× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,139.8 | 362.5 | 3.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,354.7 | 430.5 | 3.15× faster |
| sign | 3 elements | 450.8 | 143.2 | 3.15× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,136.7 | 360.5 | 3.15× faster |
| Output reuse: rint | 8 × 3, float64 | 376.2 | 119.3 | 3.15× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,136.0 | 359.7 | 3.16× faster |
| squeeze | 1 × 3 | 366.5 | 116.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,157.8 | 366.4 | 3.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,575.8 | 1,763.7 | 3.16× faster |
| fliplr | 3 elements | 403.2 | 127.5 | 3.16× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,794.1 | 1,515.2 | 3.16× faster |
| Output reuse: sum | 512 × 3, float64 | 7,483.7 | 2,364.2 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,105.5 | 349.2 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,147.7 | 362.5 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 1,141.4 | 360.5 | 3.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,134.4 | 357.0 | 3.18× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,458.6 | 459.0 | 3.18× faster |
| Output reuse: negative | 8 × 3, float64 | 396.3 | 124.7 | 3.18× faster |
| Output reuse: isfinite | 8 × 3, float64 | 389.5 | 122.5 | 3.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,100.0 | 3.18× faster |
| integer multiply | 3 elements, int64 | 429.7 | 135.0 | 3.18× faster |
| integer positive | 3 elements, int64 | 401.3 | 126.0 | 3.18× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 964.2 | 302.7 | 3.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,193.0 | 374.5 | 3.19× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,281.3 | 402.0 | 3.19× faster |
| nanmax | 1,024 elements, finite/NaN | 3,501.5 | 1,097.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,450.1 | 3,900.0 | 3.19× faster |
| round.decimals | 1,024 elements | 4,220.8 | 1,322.0 | 3.19× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,349.8 | 422.5 | 3.19× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,540.9 | 3,611.7 | 3.20× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,349.7 | 422.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,449.2 | 453.1 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,599.9 | 1,750.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,230.9 | 384.4 | 3.20× faster |
| 2D vector addition | indexed row, tuple as right operand | 946.5 | 295.5 | 3.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,654.3 | 1,764.8 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,953.5 | 1,855.1 | 3.21× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,123.4 | 350.0 | 3.21× faster |
| integer divmod | 1,024 elements, int64 | 9,048.7 | 2,817.8 | 3.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,520.3 | 473.4 | 3.21× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 1,124.3 | 350.0 | 3.21× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,415.0 | 8,220.0 | 3.21× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,410.0 | 1,060.0 | 3.22× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 9,995.8 | 3,104.2 | 3.22× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,479.7 | 459.4 | 3.22× faster |
| Output reuse: abs | 8 × 3, float64 | 397.0 | 123.2 | 3.22× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,236.3 | 383.6 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 16,799.9 | 5,200.0 | 3.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,270.0 | 8,130.0 | 3.23× faster |
| integer operator.negative | 3 elements, int64 | 458.4 | 141.8 | 3.23× faster |
| less | 3 elements | 423.2 | 130.9 | 3.23× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,403.5 | 1,050.7 | 3.24× faster |
| Column-major output: square | 128 × 256, float64, transposed | 9,959.8 | 3,073.3 | 3.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,346.1 | 1,032.4 | 3.24× faster |
| ix  | 3 elements | 2,119.4 | 653.3 | 3.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,250.0 | 4,700.0 | 3.24× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,442.6 | 444.5 | 3.25× faster |
| around.decimals | 1,024 elements | 4,360.5 | 1,343.5 | 3.25× faster |
| operator.divmod | 1,024 elements | 9,232.2 | 2,842.5 | 3.25× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 32,533.3 | 10,015.2 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| equal | 3 elements | 423.2 | 130.1 | 3.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,293.7 | 397.7 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,150.8 | 353.5 | 3.26× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 169,208.0 | 51,957.3 | 3.26× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 4,056.0 | 1,245.2 | 3.26× faster |
| divmod | 1,024 elements | 13,920.0 | 4,268.3 | 3.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 4,191.8 | 1,285.2 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 4,750.0 | 3.26× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,110.0 | 340.0 | 3.26× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,235.2 | 378.1 | 3.27× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,227.7 | 375.8 | 3.27× faster |
| diag | 32 elements | 1,685.8 | 516.0 | 3.27× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.4 | 380.5 | 3.27× faster |
| Output reuse: positive | 8 × 3, float64 | 389.0 | 119.0 | 3.27× faster |
| integer operator.invert | 3 elements, int64 | 436.8 | 133.6 | 3.27× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,270.0 | 1,000.0 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| not equal | 3 elements | 424.7 | 129.6 | 3.28× faster |
| integer equal | 3 elements, int64 | 422.8 | 129.0 | 3.28× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,516.0 | 462.5 | 3.28× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,700.3 | 518.7 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 4,600.0 | 3.28× faster |
| Output reuse: isinf | 8 × 3, float64 | 392.5 | 119.5 | 3.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,899.9 | 2,100.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| greater | 3 elements | 430.5 | 131.0 | 3.29× faster |
| arange | 3 elements | 420.3 | 127.8 | 3.29× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 169,080.3 | 51,400.7 | 3.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.4 | 364.8 | 3.29× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,370.7 | 416.4 | 3.29× faster |
| integer subtract | 1,024 elements, int64 | 1,046.9 | 318.0 | 3.29× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,243.4 | 377.3 | 3.30× faster |
| bitwise and | 3 elements | 416.3 | 126.2 | 3.30× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,347.7 | 1,014.8 | 3.30× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,378.1 | 417.2 | 3.30× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,107.4 | 335.2 | 3.30× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,141.4 | 345.3 | 3.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,646.9 | 1,707.4 | 3.31× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 951.2 | 287.5 | 3.31× faster |
| less equal | 3 elements | 446.7 | 134.9 | 3.31× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 31,333.7 | 9,460.5 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,599.9 | 3.31× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 40,856.2 | 12,324.7 | 3.31× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,528.5 | 460.9 | 3.32× faster |
| eye | 32 × 32 | 1,796.0 | 540.8 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,650.0 | 1,400.0 | 3.32× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 951.8 | 286.5 | 3.32× faster |
| integer less | 3 elements, int64 | 419.5 | 126.2 | 3.32× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 75,364.0 | 22,662.7 | 3.33× faster |
| bitwise xor | 3 elements | 416.1 | 125.1 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,486.7 | 446.9 | 3.33× faster |
| bool | scalar 3 | 284.5 | 85.5 | 3.33× faster |
| integer add | 3 elements, int64 | 424.3 | 127.5 | 3.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,236.3 | 371.1 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,500.0 | 4,050.0 | 3.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,881.6 | 563.3 | 3.34× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,700.0 | 4,100.0 | 3.34× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,700.0 | 3,800.0 | 3.34× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 9,211.8 | 2,752.8 | 3.35× faster |
| 3D vector addition | indexed row, tuple as right operand | 994.9 | 297.3 | 3.35× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,453.9 | 434.4 | 3.35× faster |
| 2D vector addition | indexed row, tuple as left operand | 952.2 | 283.9 | 3.35× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,446.0 | 431.0 | 3.35× faster |
| integer subtract | 3 elements, int64 | 419.5 | 125.0 | 3.36× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 949.2 | 282.8 | 3.36× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,700.0 | 1,400.0 | 3.36× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 974.7 | 290.1 | 3.36× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 933.8 | 277.9 | 3.36× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,476.6 | 439.1 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,450.0 | 3,700.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,800.0 | 4,100.0 | 3.37× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,262.5 | 375.0 | 3.37× faster |
| integer not equal | 3 elements, int64 | 424.9 | 126.2 | 3.37× faster |
| bool | scalar 1,024 | 286.2 | 85.0 | 3.37× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,378.9 | 1,003.1 | 3.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,584.4 | 1,064.1 | 3.37× faster |
| integer operator.positive | 3 elements, int64 | 440.7 | 130.5 | 3.38× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 963.3 | 285.0 | 3.38× faster |
| sort | 3 elements, non-monotonic | 1,025.0 | 303.2 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.1 | 2,100.0 | 3.38× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 84,850.5 | 25,095.5 | 3.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,245.3 | 368.0 | 3.38× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,760.0 | 520.0 | 3.38× faster |
| greater equal | 3 elements | 428.5 | 126.6 | 3.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,243.0 | 367.2 | 3.39× faster |
| argmin | 1,024 elements | 1,367.7 | 404.0 | 3.39× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,241.4 | 366.4 | 3.39× faster |
| count nonzero | 1,024 elements | 986.7 | 291.2 | 3.39× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,274.2 | 375.8 | 3.39× faster |
| linspace: endpoint=False | 512 samples | 4,970.0 | 1,465.0 | 3.39× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 22,082.2 | 6,508.6 | 3.39× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,137.9 | 335.2 | 3.39× faster |
| integer greater | 3 elements, int64 | 432.4 | 127.2 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 9,257.3 | 2,721.8 | 3.40× faster |
| Output reuse: multiply | 8 × 3, float64 | 972.2 | 285.7 | 3.40× faster |
| Array method: prod | 1,024 elements | 2,040.7 | 599.5 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,450.8 | 426.2 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,162.5 | 341.4 | 3.41× faster |
| flatnonzero | 3 elements | 1,196.7 | 351.3 | 3.41× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 9,647.7 | 2,826.1 | 3.41× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,392.2 | 407.8 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,300.0 | 3,600.0 | 3.42× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,050.0 | 600.0 | 3.42× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.0 | 389.8 | 3.42× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,538.0 | 448.8 | 3.43× faster |
| integer add | 1,024 elements, int64 | 1,077.2 | 314.2 | 3.43× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,400.0 | 700.0 | 3.43× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 1,145.0 | 333.7 | 3.43× faster |
| right shift | 3 elements | 419.8 | 122.2 | 3.44× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,445.7 | 420.7 | 3.44× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,334.8 | 388.3 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,800.1 | 4,300.0 | 3.44× faster |
| sign | 1,024 elements | 1,592.7 | 462.5 | 3.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,698.8 | 782.8 | 3.45× faster |
| integer greater equal | 3 elements, int64 | 431.0 | 125.0 | 3.45× faster |
| vecdot | 1,024 elements | 974.5 | 282.5 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,899.9 | 2,000.0 | 3.45× faster |
| 3D vector addition | indexed row, tuple as left operand | 992.7 | 287.6 | 3.45× faster |
| fmin.different | 3 elements | 451.2 | 130.7 | 3.45× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 989.6 | 286.6 | 3.45× faster |
| isneginf | 1,024 elements | 2,294.8 | 664.5 | 3.45× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,900.0 | 550.0 | 3.45× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 997.3 | 288.3 | 3.46× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 86,844.0 | 25,100.5 | 3.46× faster |
| integer less equal | 3 elements, int64 | 433.4 | 125.2 | 3.46× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,691.0 | 1,066.0 | 3.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,122.7 | 1,479.3 | 3.46× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 22,324.5 | 6,446.0 | 3.46× faster |
| bitwise or | 3 elements | 430.9 | 124.4 | 3.46× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,275.0 | 2,100.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 949.4 | 273.4 | 3.47× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 22,661.1 | 6,517.8 | 3.48× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 1,696.1 | 3.48× faster |
| integer floor divide | 1,024 elements, int64 | 7,950.4 | 2,285.5 | 3.48× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,145.8 | 2,915.1 | 3.48× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 6,125.0 | 1,759.5 | 3.48× faster |
| left shift | 3 elements | 427.6 | 122.7 | 3.48× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.3 | 198.0 | 3.49× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,005.0 | 575.0 | 3.49× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 15,350.0 | 4,400.0 | 3.49× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 490.6 | 140.6 | 3.49× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,389.1 | 398.0 | 3.49× faster |
| integer multiply | 1,024 elements, int64 | 1,133.2 | 324.6 | 3.49× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 970.8 | 277.7 | 3.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 562.5 | 160.9 | 3.50× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 8,780.7 | 2,510.7 | 3.50× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 18,866.5 | 5,394.2 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,799.9 | 800.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,805.5 | 1,372.7 | 3.50× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 378.5 | 108.0 | 3.50× faster |
| random.uniform | 1,024 elements | 9,623.7 | 2,745.5 | 3.51× faster |
| operator.floordiv | 1,024 elements | 8,088.7 | 2,306.8 | 3.51× faster |
| bincount | 1,024 elements | 1,528.7 | 435.0 | 3.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,460.9 | 1,268.7 | 3.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,450.0 | 3.52× faster |
| integer operator.not equal | 1,024 elements, int64 | 811.3 | 230.4 | 3.52× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,402.7 | 397.7 | 3.53× faster |
| diff | 3 elements | 2,207.0 | 625.5 | 3.53× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,104.3 | 312.5 | 3.53× faster |
| bitwise invert | 1,024 elements | 1,001.6 | 283.1 | 3.54× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,766.0 | 1,629.7 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,800.0 | 3,900.0 | 3.54× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,450.0 | 3,800.0 | 3.54× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 5,076.5 | 1,432.7 | 3.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,176.3 | 1,459.5 | 3.55× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,149.5 | 324.0 | 3.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.4 | 366.4 | 3.55× faster |
| bitwise not | 1,024 elements | 1,001.6 | 282.2 | 3.55× faster |
| invert | 1,024 elements | 1,000.7 | 281.9 | 3.55× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.2 | 382.0 | 3.56× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,799.9 | 3.56× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,351.2 | 379.7 | 3.56× faster |
| Array method: min | 3 elements | 685.1 | 192.5 | 3.56× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 1,145.7 | 321.9 | 3.56× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 9,655.9 | 2,712.0 | 3.56× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,898.2 | 1,094.8 | 3.56× faster |
| Output reuse: fabs | 8 × 3, float64 | 412.5 | 115.8 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,796.1 | 1,344.5 | 3.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,617.2 | 1,012.1 | 3.57× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 5,899.5 | 1,650.2 | 3.58× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,298.1 | 2,879.9 | 3.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,348.4 | 377.0 | 3.58× faster |
| mod | 3 elements | 450.3 | 125.7 | 3.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,299.9 | 1,200.0 | 3.58× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,450.0 | 1,800.0 | 3.58× faster |
| array equal | 3 elements | 1,457.8 | 406.7 | 3.58× faster |
| Array method: sum | 1,024 elements | 995.3 | 277.3 | 3.59× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,358.2 | 378.1 | 3.59× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,364.5 | 379.3 | 3.60× faster |
| 2D vector unary plus | pre-existing rows | 402.4 | 111.6 | 3.61× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 891.5 | 247.0 | 3.61× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,491.8 | 413.3 | 3.61× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,557.0 | 1,261.7 | 3.61× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,582.3 | 437.3 | 3.62× faster |
| cumsum | 1,024 elements | 4,303.0 | 1,189.2 | 3.62× faster |
| 3D vector unary plus | pre-existing rows | 403.9 | 111.6 | 3.62× faster |
| remainder | 3 elements | 456.3 | 126.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,850.0 | 4,100.0 | 3.62× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,341.4 | 370.3 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,500.0 | 4,000.0 | 3.62× faster |
| Array method: prod | 3 elements | 839.0 | 231.3 | 3.63× faster |
| Output reuse: fmin | 8 × 3, float64 | 713.2 | 196.5 | 3.63× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,492.2 | 410.9 | 3.63× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| integer operator.equal | 1,024 elements, int64 | 810.0 | 222.9 | 3.63× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,199.9 | 1,700.0 | 3.65× faster |
| integer operator.absolute | 3 elements, int64 | 463.4 | 127.0 | 3.65× faster |
| 3D vector negation | pre-existing rows | 418.2 | 114.6 | 3.65× faster |
| nanmin | 1,024 elements, finite/NaN | 3,485.8 | 955.0 | 3.65× faster |
| ptp | 1,024 elements | 3,037.0 | 832.0 | 3.65× faster |
| broadcast arrays | 1,024 elements | 1,278.5 | 349.7 | 3.66× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,057.8 | 1,655.5 | 3.66× faster |
| sort | 64 × 64, bool, strided axis 0 | 23,346.7 | 6,359.5 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,800.0 | 4,300.0 | 3.67× faster |
| count nonzero | 128 values, packed bool | 268.3 | 73.0 | 3.68× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,358.5 | 369.5 | 3.68× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,390.6 | 378.1 | 3.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,735.2 | 1,013.2 | 3.69× faster |
| broadcast arrays | 3 elements | 1,279.5 | 346.8 | 3.69× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,482.8 | 401.0 | 3.70× faster |
| rad2deg | 1,024 elements | 2,101.9 | 568.3 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,223.8 | 1,681.6 | 3.70× faster |
| Array protocol: reversed | 1,024 int64 elements | 31,563.0 | 8,526.7 | 3.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| array equiv | 3 elements | 1,960.3 | 528.8 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,276.6 | 613.3 | 3.71× faster |
| Output reuse: argmin | 8 × 3, float64 | 2,334.5 | 628.0 | 3.72× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 16,000.0 | 4,300.0 | 3.72× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.1 | 1,800.0 | 3.72× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,330.0 | 3,580.0 | 3.72× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,344.9 | 360.9 | 3.73× faster |
| 2D vector negation | pre-existing rows | 415.7 | 111.4 | 3.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 6,588.0 | 1,763.8 | 3.74× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 4,900.0 | 1,311.0 | 3.74× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,599.9 | 2,300.0 | 3.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,150.0 | 3.74× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 58,181.5 | 15,556.3 | 3.74× faster |
| Array method: max | 3 elements | 696.5 | 186.1 | 3.74× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,362.1 | 363.7 | 3.75× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,531.0 | 408.5 | 3.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,526.7 | 407.0 | 3.75× faster |
| distance | 1,024 elements | 2,703.6 | 718.9 | 3.76× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 509.7 | 135.3 | 3.77× faster |
| rollaxis | 1 × 3 | 720.2 | 191.0 | 3.77× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,277.3 | 603.9 | 3.77× faster |
| Output reuse: add | 8 × 3, float64 | 644.3 | 170.5 | 3.78× faster |
| random.rand | 3 elements | 761.7 | 201.5 | 3.78× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,326.3 | 350.8 | 3.78× faster |
| array equiv | 1,024 elements | 2,552.5 | 675.0 | 3.78× faster |
| variable-count repeat | 512 elements, float64, contiguous | 17,400.0 | 4,600.0 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,350.0 | 3,000.0 | 3.78× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 627.3 | 165.6 | 3.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,938.7 | 511.7 | 3.79× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,200.1 | 1,900.0 | 3.79× faster |
| arange | 1,024 elements | 753.6 | 198.7 | 3.79× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 25,566.2 | 6,736.8 | 3.80× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 5,890.5 | 1,551.8 | 3.80× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 512 elements, float64, reversed | 18,250.0 | 4,800.0 | 3.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,201.2 | 1,104.3 | 3.80× faster |
| column stack | 3 elements | 3,451.0 | 907.0 | 3.80× faster |
| Output reuse: invert | 512 × 3, int64 | 1,287.0 | 338.2 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,800.0 | 3,100.0 | 3.81× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,675.0 | 440.0 | 3.81× faster |
| isclose | 1,024 elements | 20,760.5 | 5,451.7 | 3.81× faster |
| variable-count repeat | 512 elements, int64, reversed | 18,300.0 | 4,800.0 | 3.81× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,760.0 | 1,510.0 | 3.81× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 168,828.5 | 44,141.2 | 3.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,340.6 | 350.4 | 3.83× faster |
| amax | 1,024 elements | 1,507.7 | 394.0 | 3.83× faster |
| int64 | scalar 3 | 318.5 | 83.2 | 3.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,251.2 | 1,371.5 | 3.83× faster |
| integer operator.bitwise and | 3 elements, int64 | 459.2 | 119.5 | 3.84× faster |
| rollaxis | 16 × 64 | 720.0 | 187.2 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,663.7 | 949.5 | 3.86× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 167,985.8 | 43,534.5 | 3.86× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 731.0 | 189.4 | 3.86× faster |
| Output reuse: divide | 8 × 3, float64 | 1,055.0 | 273.3 | 3.86× faster |
| variable-count repeat | 512 elements, int64, contiguous | 17,400.0 | 4,500.0 | 3.87× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,150.0 | 555.0 | 3.87× faster |
| 2D vector addition | existing row, tuple as right operand | 745.1 | 192.3 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Array protocol: iter | 1,024 int64 elements | 31,445.0 | 8,110.3 | 3.88× faster |
| Array method: all | 1,024 elements | 2,504.0 | 645.7 | 3.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,300.0 | 2,650.0 | 3.89× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.1 | 1,800.0 | 3.89× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,903.5 | 488.3 | 3.90× faster |
| int64 | scalar 1,024 | 325.0 | 83.3 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 1,056.2 | 270.5 | 3.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,950.0 | 2,800.0 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,650.0 | 1,700.0 | 3.91× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,182.0 | 302.0 | 3.91× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 1,140.6 | 291.4 | 3.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,699.9 | 1,200.0 | 3.92× faster |
| array equal | 1,024 elements | 2,102.5 | 536.8 | 3.92× faster |
| bitwise or | 1,024 elements | 1,124.2 | 286.8 | 3.92× faster |
| allclose | 1,024 elements | 22,445.0 | 5,722.2 | 3.92× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,773.0 | 961.8 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,099.9 | 1,300.0 | 3.92× faster |
| integer operator.positive | 1,024 elements, int64 | 1,025.4 | 260.8 | 3.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,699.9 | 1,700.0 | 3.94× faster |
| vstack | 1,024 elements | 3,346.8 | 848.8 | 3.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 644.2 | 163.3 | 3.94× faster |
| Output reuse: add | 32,768 elements, packed float64 | 12,471.4 | 3,160.0 | 3.95× faster |
| operator.xor | 3 elements | 477.7 | 120.9 | 3.95× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 1,114.5 | 282.0 | 3.95× faster |
| bitwise and | 1,024 elements | 1,101.7 | 278.4 | 3.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,300.0 | 2,600.0 | 3.96× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,230.0 | 310.3 | 3.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 11,100.0 | 2,800.0 | 3.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,246.1 | 1,070.7 | 3.97× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,516.7 | 382.0 | 3.97× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,676.3 | 1,427.5 | 3.98× faster |
| bitwise xor | 1,024 elements | 1,113.7 | 279.9 | 3.98× faster |
| integer operator.invert | 1,024 elements, int64 | 1,088.2 | 273.4 | 3.98× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,351.0 | 339.2 | 3.98× faster |
| eye | 2 × 2 | 1,573.0 | 394.7 | 3.99× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,960.5 | 1,994.8 | 3.99× faster |
| intp | scalar 3 | 334.5 | 83.8 | 3.99× faster |
| clip | 1,024 elements | 2,723.1 | 681.9 | 3.99× faster |
| copy | 3 elements | 538.0 | 134.7 | 3.99× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 57,476.7 | 14,382.5 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,799.9 | 700.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,300.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,600.0 | 1,400.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 1,199.9 | 4.00× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,044.0 | 760.0 | 4.01× faster |
| integer operator.multiply | 3 elements, int64 | 453.4 | 113.0 | 4.01× faster |
| intp | scalar 1,024 | 339.5 | 84.5 | 4.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,526.2 | 1,869.7 | 4.03× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,613.3 | 400.3 | 4.03× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,630.0 | 900.0 | 4.03× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,630.0 | 900.0 | 4.03× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,371.5 | 339.7 | 4.04× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,185.9 | 293.6 | 4.04× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 58,055.8 | 14,371.8 | 4.04× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,268.3 | 313.5 | 4.05× faster |
| amin | 1,024 elements | 1,529.8 | 377.4 | 4.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,086.6 | 268.0 | 4.05× faster |
| integer operator.add | 1,024 elements, int64 | 1,107.8 | 273.2 | 4.05× faster |
| 2D vector subtraction | existing row, tuple as right operand | 755.6 | 186.1 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,428.9 | 351.6 | 4.06× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 733.8 | 180.1 | 4.07× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,307.8 | 320.7 | 4.08× faster |
| 3D vector addition | existing row, tuple as right operand | 789.7 | 193.4 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,899.9 | 1,200.0 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,760.0 | 430.0 | 4.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| identity | 32 × 32 | 2,422.0 | 589.7 | 4.11× faster |
| degrees | 1,024 elements | 2,008.3 | 488.4 | 4.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,317.2 | 320.3 | 4.11× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,815.0 | 1,900.0 | 4.11× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,333.6 | 324.2 | 4.11× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,086.4 | 263.9 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as left operand | 791.3 | 192.2 | 4.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 858.0 | 208.4 | 4.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 22,155.1 | 5,380.9 | 4.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,532.4 | 1,343.4 | 4.12× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,380.5 | 335.2 | 4.12× faster |
| positive | 1,024 elements | 797.0 | 193.5 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,342.2 | 325.8 | 4.12× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 376.6 | 91.4 | 4.12× faster |
| copysign | 1,024 elements | 2,904.2 | 704.8 | 4.12× faster |
| isposinf | 1,024 elements | 2,900.5 | 703.5 | 4.12× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,299.9 | 800.0 | 4.12× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.1 | 1,600.0 | 4.13× faster |
| Output reuse: not equal | 8 × 3, float64 | 684.2 | 165.7 | 4.13× faster |
| Arguments: take clip | 8 × 3, float64 | 1,164.5 | 282.0 | 4.13× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,322.3 | 319.9 | 4.13× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 749.9 | 4.13× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 387.5 | 93.7 | 4.14× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 1,140.6 | 275.8 | 4.14× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,362.9 | 329.3 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,899.9 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,200.1 | 5,600.0 | 4.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,575.0 | 1,344.5 | 4.15× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,578.1 | 380.5 | 4.15× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 753.9 | 181.7 | 4.15× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,170.4 | 281.8 | 4.15× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,355.0 | 1,530.0 | 4.15× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,778.5 | 909.5 | 4.15× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 63,009.7 | 15,157.7 | 4.16× faster |
| integer true divide | 3 elements, int64 | 990.1 | 238.0 | 4.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 791.6 | 190.2 | 4.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,441.4 | 346.1 | 4.16× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,347.3 | 323.4 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.1 | 1,800.0 | 4.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,392.2 | 1,053.9 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,571.1 | 1,095.3 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.1 | 1,700.0 | 4.18× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,214.8 | 5,077.3 | 4.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,300.0 | 2,700.0 | 4.19× faster |
| cross | 1,024 × 3 | 25,934.0 | 6,195.6 | 4.19× faster |
| operator.right shift | 3 elements | 482.9 | 115.3 | 4.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,672.7 | 1,115.6 | 4.19× faster |
| diff | 1,024 elements | 3,154.7 | 752.5 | 4.19× faster |
| operator.left shift | 3 elements | 483.0 | 115.2 | 4.19× faster |
| integer operator.bitwise or | 3 elements, int64 | 463.8 | 110.6 | 4.19× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 749.2 | 178.6 | 4.19× faster |
| integer divide | 3 elements, int64 | 986.7 | 234.8 | 4.20× faster |
| Output reuse: positive | 512 × 3, float64 | 969.2 | 230.5 | 4.20× faster |
| 2D vector subtraction | existing row, tuple as left operand | 762.6 | 181.2 | 4.21× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 381.3 | 90.6 | 4.21× faster |
| 2D vector addition | existing row, tuple as left operand | 749.5 | 178.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| integer operator.subtract | 3 elements, int64 | 442.7 | 105.0 | 4.22× faster |
| identity | 2 × 2 | 1,849.5 | 438.5 | 4.22× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,723.5 | 645.7 | 4.22× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,438.7 | 1,526.2 | 4.22× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,986.0 | 5,678.5 | 4.22× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 159,447.7 | 37,728.7 | 4.23× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 21,231.6 | 5,021.1 | 4.23× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,446.1 | 1,524.2 | 4.23× faster |
| Output reuse: copysign | 8 × 3, float64 | 713.0 | 168.5 | 4.23× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 370.3 | 87.5 | 4.23× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,820.0 | 430.0 | 4.23× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,582.8 | 5,096.1 | 4.24× faster |
| integer operator.add | 3 elements, int64 | 460.6 | 108.7 | 4.24× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,344.1 | 317.2 | 4.24× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 918.5 | 216.7 | 4.24× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,778.3 | 418.7 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,661.3 | 626.6 | 4.25× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,463.5 | 344.5 | 4.25× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,312.9 | 5,016.4 | 4.25× faster |
| in-place bitwise and | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,378.1 | 5,022.3 | 4.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,150.0 | 4.26× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,399.9 | 1,500.0 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 785.4 | 184.0 | 4.27× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,452.2 | 339.5 | 4.28× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,700.1 | 1,800.0 | 4.28× faster |
| Output reuse: maximum | 8 × 3, float64 | 713.3 | 166.7 | 4.28× faster |
| integer operator.less | 3 elements, int64 | 446.3 | 104.3 | 4.28× faster |
| 3D vector subtraction | existing row, tuple as right operand | 814.2 | 190.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,999.9 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 385.2 | 89.8 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,300.1 | 1,700.0 | 4.29× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,299.9 | 1,000.0 | 4.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,299.9 | 1,000.0 | 4.30× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 17,792.7 | 4,135.3 | 4.30× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,540.0 | 590.0 | 4.31× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,371.5 | 550.8 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,759.8 | 4,816.0 | 4.31× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 8,145.0 | 1,888.5 | 4.31× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 23,362.3 | 5,409.4 | 4.32× faster |
| interp.unordered | 3 elements | 1,059.0 | 245.0 | 4.32× faster |
| Array protocol: iter | 3 int64 elements | 612.6 | 141.6 | 4.33× faster |
| Array method: any | 3 elements | 1,705.0 | 393.7 | 4.33× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,555.0 | 359.0 | 4.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,790.2 | 1,336.7 | 4.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,499.9 | 1,500.0 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 300.0 | 4.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: equal | 8 × 3, float64 | 695.3 | 160.3 | 4.34× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 161,013.0 | 37,107.2 | 4.34× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,326.3 | 305.5 | 4.34× faster |
| Output reuse: minimum | 8 × 3, float64 | 724.5 | 166.7 | 4.35× faster |
| Arguments: fromiter count | 512 Python integers | 8,910.0 | 2,050.0 | 4.35× faster |
| Output reuse: less | 8 × 3, float64 | 683.2 | 157.0 | 4.35× faster |
| integer operator.less equal | 3 elements, int64 | 455.3 | 104.6 | 4.35× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,534.0 | 811.7 | 4.35× faster |
| copy | 1,024 elements | 904.0 | 207.5 | 4.36× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,150.0 | 2,100.0 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,992.2 | 4,817.2 | 4.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,993.5 | 1,372.7 | 4.37× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,080.0 | 1,850.0 | 4.37× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 800.0 | 4.38× faster |
| integer operator.equal | 3 elements, int64 | 457.3 | 104.5 | 4.38× faster |
| integer operator.not equal | 3 elements, int64 | 453.3 | 103.5 | 4.38× faster |
| divmod | 3 elements | 1,139.4 | 260.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,800.1 | 1,550.0 | 4.39× faster |
| trace | 32 × 32 | 1,453.5 | 331.3 | 4.39× faster |
| operator.xor | 1,024 elements | 1,201.9 | 273.9 | 4.39× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,366.2 | 767.0 | 4.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,609.0 | 1,277.3 | 4.39× faster |
| 3D vector addition | existing row, tuple as left operand | 786.3 | 179.0 | 4.39× faster |
| integer operator.greater | 3 elements, int64 | 461.6 | 105.0 | 4.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 24,200.1 | 5,500.0 | 4.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,900.1 | 5,200.0 | 4.40× faster |
| ravel multi index | 3 elements | 1,222.7 | 277.5 | 4.41× faster |
| integer operator.greater equal | 3 elements, int64 | 462.7 | 105.0 | 4.41× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,530.5 | 347.3 | 4.41× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,088.3 | 246.9 | 4.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 680.3 | 154.3 | 4.41× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 7,500.1 | 1,700.0 | 4.41× faster |
| Output reuse: greater | 8 × 3, float64 | 681.7 | 154.5 | 4.41× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 164,983.2 | 37,363.8 | 4.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,000.1 | 5,200.0 | 4.42× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,713.7 | 839.1 | 4.43× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,484.0 | 335.2 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,099.9 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,099.9 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,300.0 | 2,100.0 | 4.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,200.0 | 1,400.0 | 4.43× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 1,006.2 | 227.0 | 4.43× faster |
| meshgrid | two 32-element vectors | 13,621.8 | 3,067.5 | 4.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,099.9 | 5,199.9 | 4.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 24,500.1 | 5,500.0 | 4.45× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,578.3 | 803.0 | 4.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,115.2 | 250.0 | 4.46× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 1,181.7 | 264.7 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 1,600.0 | 4.47× faster |
| vstack | 3 elements | 2,602.8 | 581.5 | 4.48× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,700.0 | 826.6 | 4.48× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 18,021.4 | 4,021.9 | 4.48× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,578.1 | 798.4 | 4.48× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 17,956.6 | 4,003.4 | 4.49× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,328.9 | 296.1 | 4.49× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,299.9 | 1,400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,650.0 | 1,700.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 200.0 | 4.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,400.1 | 5,200.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.1 | 1,600.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,664.5 | 1,258.2 | 4.50× faster |
| squared length | 128 values, stepped bool | 344.8 | 76.5 | 4.51× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,783.6 | 838.3 | 4.51× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 614.1 | 135.9 | 4.52× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,535.5 | 339.8 | 4.52× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,684.0 | 1,257.8 | 4.52× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,373.5 | 525.2 | 4.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,599.9 | 5,000.0 | 4.52× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.3 | 157.0 | 4.52× faster |
| interp | 3 elements | 1,096.2 | 242.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,250.0 | 1,600.0 | 4.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,800.1 | 1,500.0 | 4.53× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,740.0 | 604.2 | 4.53× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 18,806.8 | 4,141.2 | 4.54× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 776.4 | 170.9 | 4.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,999.9 | 1,100.0 | 4.55× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 412.5 | 90.6 | 4.55× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 8,232.8 | 1,807.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| integer positive | 1,024 elements, int64 | 917.1 | 200.6 | 4.57× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 500.0 | 4.58× faster |
| full like | 3 elements | 1,261.0 | 275.3 | 4.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,200.1 | 5,500.0 | 4.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,288.8 | 1,371.7 | 4.58× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 18,558.3 | 4,044.3 | 4.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,351.6 | 294.5 | 4.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,444.1 | 314.1 | 4.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,330.5 | 288.3 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,100.1 | 4,999.9 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,200.1 | 4,800.0 | 4.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,225.0 | 912.9 | 4.63× faster |
| outer | 1,024 elements | 16,395.2 | 3,541.0 | 4.63× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,994.8 | 430.0 | 4.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,798.4 | 818.7 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 810.7 | 174.5 | 4.65× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,700.0 | 580.0 | 4.66× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,324.5 | 713.8 | 4.66× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 9,800.1 | 2,100.0 | 4.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,455.0 | 740.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,313.7 | 280.5 | 4.68× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 91,718.0 | 19,563.2 | 4.69× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,631.3 | 560.9 | 4.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,335.0 | 710.0 | 4.70× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,189.8 | 253.1 | 4.70× faster |
| Output reuse: round | 512 × 3, float64 | 1,839.3 | 390.5 | 4.71× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 67,133.5 | 14,242.5 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,580.0 | 970.0 | 4.72× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,170.3 | 247.7 | 4.72× faster |
| trace | 1 × 3 | 1,423.3 | 301.0 | 4.73× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,470.0 | 945.0 | 4.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,595.3 | 759.4 | 4.73× faster |
| flatnonzero | 1,024 elements | 5,284.3 | 1,116.0 | 4.74× faster |
| full | 3 elements | 979.3 | 206.7 | 4.74× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,131.6 | 238.3 | 4.75× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,695.5 | 356.8 | 4.75× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,360.0 | 706.5 | 4.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,099.9 | 1,700.0 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,150.0 | 1,500.0 | 4.77× faster |
| Arguments: index tuple | 512 × 3, float64 | 2,050.0 | 430.0 | 4.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,599.9 | 1,800.0 | 4.78× faster |
| full like | 1,024 elements | 1,612.3 | 336.5 | 4.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,262.5 | 1,097.7 | 4.79× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.1 | 1,500.0 | 4.80× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,700.0 | 2,020.0 | 4.80× faster |
| all | 1,024 elements | 3,276.7 | 682.1 | 4.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,610.0 | 2,000.0 | 4.80× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 9,947.0 | 2,067.0 | 4.81× faster |
| where | 3 elements | 985.7 | 204.8 | 4.81× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,534.0 | 318.7 | 4.81× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,350.0 | 899.9 | 4.83× faster |
| matmul | 3 elements | 877.8 | 181.4 | 4.84× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,531.3 | 316.4 | 4.84× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,693.7 | 762.5 | 4.84× faster |
| Column-major output: add | 128 × 256, int64, transposed | 19,409.6 | 4,004.0 | 4.85× faster |
| prod | 1,024 elements | 2,648.3 | 546.0 | 4.85× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,107.8 | 228.1 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,399.9 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| searchsorted | 1,024 elements | 15,016.0 | 3,087.0 | 4.86× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,250.0 | 1,900.0 | 4.87× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,142.2 | 234.4 | 4.87× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 800.0 | 4.88× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,742.2 | 1,587.5 | 4.88× faster |
| determinant | 32 × 32 | 10,830.0 | 2,218.5 | 4.88× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 900.0 | 4.89× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,450.0 | 910.0 | 4.89× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,612.5 | 4,403.1 | 4.91× faster |
| vecdot | 3 elements | 827.2 | 168.5 | 4.91× faster |
| moveaxis | 16 × 64 | 2,387.8 | 486.3 | 4.91× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,666.0 | 4,408.2 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| Arguments: unique equal nan | 512 elements | 14,135.0 | 2,870.0 | 4.93× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 2,700.0 | 4.93× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| Output reuse: mean | 512 × 3, float64 | 11,265.7 | 2,284.0 | 4.93× faster |
| linalg.det | 32 × 32 | 11,714.5 | 2,374.8 | 4.93× faster |
| unique: return index | 512 elements | 15,555.0 | 3,150.0 | 4.94× faster |
| moveaxis | 1 × 3 | 2,358.0 | 476.5 | 4.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,300.0 | 4,500.0 | 4.96× faster |
| full | 1,024 elements | 1,294.0 | 260.8 | 4.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 24,600.0 | 4,950.0 | 4.97× faster |
| stack | 1,024 elements | 3,078.0 | 617.6 | 4.98× faster |
| Output reuse: nanmax | 512 × 3, float64 | 21,535.5 | 4,312.2 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 1,024 elements | 1,500.0 | 300.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,500.1 | 5,100.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,050.0 | 2,000.0 | 5.02× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,550.0 | 1,900.0 | 5.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,150.0 | 4,600.0 | 5.03× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,530.0 | 900.0 | 5.03× faster |
| fromiter | 1,024 elements | 18,432.2 | 3,659.5 | 5.04× faster |
| nonzero | 1,024 elements | 4,725.3 | 936.7 | 5.04× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,814.0 | 359.2 | 5.05× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,451.6 | 1,075.8 | 5.07× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,148.4 | 226.6 | 5.07× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,175.8 | 232.0 | 5.07× faster |
| Output reuse: nanmin | 512 × 3, float64 | 21,530.7 | 4,238.3 | 5.08× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 7,485.7 | 1,472.8 | 5.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 550.0 | 5.09× faster |
| indices | 32 × 32 | 4,019.7 | 789.2 | 5.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,200.0 | 2,000.0 | 5.10× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,694.5 | 528.0 | 5.10× faster |
| broadcast shapes | 3 elements | 1,329.8 | 260.2 | 5.11× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,690.6 | 1,110.9 | 5.12× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,300.0 | 2,200.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,228.5 | 433.6 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,650.0 | 900.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 59,428.5 | 11,498.5 | 5.17× faster |
| Output reuse: right shift | 8 × 3, int64 | 788.2 | 152.5 | 5.17× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 10,117.0 | 1,956.7 | 5.17× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 61,607.5 | 11,914.0 | 5.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 550.0 | 5.18× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 9,764.5 | 1,882.8 | 5.19× faster |
| fabs | 1,024 elements | 2,548.2 | 491.0 | 5.19× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 15,941.8 | 3,071.5 | 5.19× faster |
| broadcast shapes | 1,024 elements | 1,364.5 | 262.5 | 5.20× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,778.1 | 726.6 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,958.5 | 376.5 | 5.20× faster |
| around | 1,024 elements | 1,778.8 | 341.5 | 5.21× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 834.0 | 159.7 | 5.22× faster |
| Output reuse: hypot | 8 × 3, float64 | 816.3 | 156.3 | 5.22× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,845.7 | 544.7 | 5.22× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,875.0 | 550.0 | 5.23× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,727.7 | 1,095.7 | 5.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,799.9 | 1,300.0 | 5.23× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 155,575.0 | 29,740.2 | 5.23× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 829.0 | 158.3 | 5.24× faster |
| hstack | 1,024 elements | 2,346.6 | 447.2 | 5.25× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.2 | 148.2 | 5.26× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 87,645.2 | 16,623.5 | 5.27× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 835.8 | 158.5 | 5.27× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 18,717.8 | 3,548.6 | 5.27× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 178,339.7 | 33,740.3 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,700.0 | 700.0 | 5.29× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 76,154.3 | 14,405.5 | 5.29× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 22,838.2 | 4,316.2 | 5.29× faster |
| integer operator.true divide | 3 elements, int64 | 995.7 | 187.6 | 5.31× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 147,210.5 | 27,641.8 | 5.33× faster |
| searchsorted | 3 elements | 1,052.5 | 197.5 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,199.9 | 600.0 | 5.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,300.0 | 2,300.0 | 5.35× faster |
| broadcast to | 1,024 elements | 2,330.5 | 435.7 | 5.35× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,179.7 | 219.9 | 5.36× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 3,081.7 | 572.8 | 5.38× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,000.0 | 2,600.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.1 | 1,300.0 | 5.38× faster |
| Array protocol: repr | 1,024 int64 elements | 35,434.5 | 6,577.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,367.2 | 253.1 | 5.40× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,651.6 | 305.5 | 5.41× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,728.1 | 1,059.0 | 5.41× faster |
| broadcast to | 3 elements | 2,312.3 | 427.3 | 5.41× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 8,508.8 | 1,572.2 | 5.41× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 224,778.0 | 41,419.3 | 5.43× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,378.1 | 253.9 | 5.43× faster |
| hypot | 1,024 elements | 5,134.5 | 945.8 | 5.43× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 741.3 | 136.5 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,151.5 | 580.3 | 5.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,100.0 | 5.45× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,848.8 | 3,985.2 | 5.48× faster |
| in-place bitwise or | 3 elements | 1,099.9 | 200.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 1,192.8 | 216.3 | 5.51× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.8 | 253.9 | 5.52× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,691.0 | 306.3 | 5.52× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,264.5 | 228.5 | 5.53× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,913.3 | 3,957.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.1 | 1,300.0 | 5.54× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,381.6 | 249.2 | 5.54× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,000.0 | 2,700.0 | 5.56× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,162.5 | 3,987.5 | 5.56× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,382.0 | 248.4 | 5.56× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,745.3 | 1,032.5 | 5.56× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,133.2 | 562.5 | 5.57× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,959.4 | 3,938.3 | 5.58× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 19,274.0 | 3,456.6 | 5.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,382.0 | 246.9 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,799.9 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,000.0 | 2,500.0 | 5.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,400.0 | 3,100.0 | 5.61× faster |
| meshgrid | two 3-element vectors | 11,576.2 | 2,062.0 | 5.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,299.9 | 1,300.0 | 5.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,825.0 | 3,877.3 | 5.63× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 2,600.0 | 5.65× faster |
| take | 3 elements | 1,075.3 | 190.0 | 5.66× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.1 | 1,200.0 | 5.67× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 70,940.0 | 12,510.0 | 5.67× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,900.0 | 2,800.0 | 5.68× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,278.5 | 401.2 | 5.68× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,386.7 | 243.8 | 5.69× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,699.9 | 650.0 | 5.69× faster |
| 2D vector cross product | pre-existing rows | 480.2 | 84.3 | 5.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,007.4 | 3,861.7 | 5.70× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,407.4 | 246.9 | 5.70× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,400.0 | 2,700.0 | 5.70× faster |
| random.randint | 1,024 elements | 12,645.5 | 2,215.2 | 5.71× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 162,838.7 | 28,522.8 | 5.71× faster |
| Arguments: index range | 512 × 3, float64 | 29,635.0 | 5,190.0 | 5.71× faster |
| Array method: mean | 1,024 elements | 3,005.0 | 526.2 | 5.71× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,914.1 | 1,034.4 | 5.72× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,455.1 | 253.1 | 5.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 600.0 | 5.75× faster |
| right shift | 1,024 elements | 1,884.9 | 327.8 | 5.75× faster |
| Output reuse: divmod | 512 × 3, float64 | 24,526.5 | 4,251.5 | 5.77× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 71,460.0 | 12,365.0 | 5.78× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 11,786.0 | 2,037.8 | 5.78× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 711.5 | 123.0 | 5.78× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,396.9 | 241.4 | 5.79× faster |
| left shift | 1,024 elements | 1,551.2 | 267.8 | 5.79× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,800.0 | 1,000.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,471.9 | 253.5 | 5.81× faster |
| interp | 1,024 elements | 8,256.0 | 1,420.0 | 5.81× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,200.0 | 2,600.0 | 5.85× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,070.0 | 1,890.0 | 5.86× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,402.0 | 580.5 | 5.86× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 65,210.0 | 11,110.0 | 5.87× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,880.1 | 660.2 | 5.88× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 749.5 | 127.5 | 5.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| argsort | 3 elements, non-monotonic | 1,294.5 | 219.7 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,899.9 | 1,000.0 | 5.90× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| zeros like: dtype=bool | 8 elements | 1,180.0 | 200.0 | 5.90× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,162.7 | 535.8 | 5.90× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,619.0 | 274.0 | 5.91× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 10,906.2 | 1,845.3 | 5.91× faster |
| operator.right shift | 1,024 elements | 1,996.9 | 337.7 | 5.91× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 155,508.5 | 26,261.5 | 5.92× faster |
| argmax | 3 elements | 1,132.3 | 191.0 | 5.93× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 146,451.2 | 24,625.0 | 5.95× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,797.7 | 638.3 | 5.95× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 4,138.8 | 695.0 | 5.96× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,980.0 | 500.0 | 5.96× faster |
| integer operator.matmul | 3 elements, int64 | 1,007.9 | 168.5 | 5.98× faster |
| argmin | 3 elements | 1,097.0 | 183.3 | 5.98× faster |
| round | 1,024 elements | 1,797.0 | 300.1 | 5.99× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,959.4 | 660.2 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,089.8 | 1,015.2 | 6.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 150.0 | 6.00× faster |
| in-place mod | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,000.1 | 1,500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 949.9 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 549.9 | 6.00× faster |
| repeat | 3 elements | 1,111.8 | 185.2 | 6.00× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,985.0 | 2,160.0 | 6.01× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 900.0 | 6.06× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,470.0 | 3,040.0 | 6.08× faster |
| sum | 1,024 elements | 1,656.5 | 272.4 | 6.08× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 3,733.0 | 613.5 | 6.08× faster |
| Arguments: index range | 8 × 3, float64 | 2,636.2 | 433.0 | 6.09× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 66,675.0 | 10,950.0 | 6.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 2,799.9 | 6.11× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 17,354.6 | 2,840.9 | 6.11× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 17,939.1 | 2,936.3 | 6.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 17,800.0 | 2,900.0 | 6.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,498.0 | 732.0 | 6.14× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,100.0 | 4,400.0 | 6.16× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,569.5 | 254.7 | 6.16× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 4,001.2 | 649.2 | 6.16× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 11,511.0 | 1,865.3 | 6.17× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,200.0 | 1,650.0 | 6.18× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,322.5 | 1,018.8 | 6.21× faster |
| ravel multi index | 1,024 elements | 6,453.7 | 1,036.7 | 6.23× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,650.0 | 900.0 | 6.28× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,572.3 | 250.4 | 6.28× faster |
| Output reuse: stack | 8 × 3, float64 | 3,017.7 | 480.0 | 6.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,150.0 | 1,450.0 | 6.31× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 987.5 | 156.3 | 6.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,500.0 | 1,500.0 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,600.1 | 1,200.0 | 6.33× faster |
| deg2rad | 1,024 elements | 1,972.3 | 310.8 | 6.35× faster |
| expand dims | 1,024 elements | 1,484.5 | 233.3 | 6.36× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,625.0 | 1,040.0 | 6.37× faster |
| expand dims | 3 elements | 1,490.0 | 233.5 | 6.38× faster |
| Array method: any | 1,024 elements | 2,627.2 | 411.5 | 6.38× faster |
| array | 1,024 elements | 35,272.5 | 5,524.4 | 6.38× faster |
| operator.left shift | 1,024 elements | 1,701.3 | 266.4 | 6.39× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,479.7 | 1,327.2 | 6.39× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,250.0 | 1,600.0 | 6.41× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 2,700.0 | 6.41× faster |
| zeros like: dtype=int | 512 elements | 1,410.0 | 220.0 | 6.41× faster |
| sum function: out | 8 × 4 × 3, float64 | 3,050.0 | 475.0 | 6.42× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,971.5 | 618.5 | 6.42× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,592.6 | 247.7 | 6.43× faster |
| Output reuse: stack | 512 × 3, float64 | 8,109.5 | 1,256.7 | 6.45× faster |
| radians | 1,024 elements | 2,250.9 | 348.6 | 6.46× faster |
| Output reuse: radians | 512 × 3, float64 | 2,762.0 | 427.3 | 6.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,700.0 | 1,500.0 | 6.47× faster |
| stack | 3 elements | 2,374.7 | 366.9 | 6.47× faster |
| Output reuse: floor divide | 512 × 3, float64 | 27,607.5 | 4,261.0 | 6.48× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,605.5 | 247.7 | 6.48× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,584.8 | 244.5 | 6.48× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 16,950.0 | 2,600.0 | 6.52× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,375.0 | 2,050.0 | 6.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,389.5 | 825.8 | 6.53× faster |
| zeros like: dtype=float | 8 elements | 1,210.0 | 185.0 | 6.54× faster |
| Array method: sum | 3 elements | 655.2 | 100.1 | 6.55× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,019.5 | 308.5 | 6.55× faster |
| zeros like: dtype=int | 8 elements | 1,180.0 | 180.0 | 6.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 2,900.0 | 6.62× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,350.0 | 955.0 | 6.65× faster |
| zeros like: dtype=bool | 512 elements | 1,270.0 | 190.0 | 6.68× faster |
| zeros like: dtype=float | 512 elements | 1,410.0 | 210.0 | 6.71× faster |
| argwhere | 1,024 elements | 7,122.0 | 1,060.7 | 6.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,750.0 | 4,400.0 | 6.76× faster |
| operator.matmul | 3 elements | 955.0 | 141.2 | 6.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,407.0 | 799.2 | 6.77× faster |
| take | 1,024 elements | 4,656.7 | 686.0 | 6.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,853.9 | 1,006.6 | 6.81× faster |
| Arguments: take clip | 512 × 3, float64 | 6,415.0 | 940.0 | 6.82× faster |
| around | 3 elements | 1,257.5 | 184.2 | 6.83× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,900.0 | 2,900.0 | 6.86× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,055.0 | 880.0 | 6.88× faster |
| ones | 1,024 elements | 1,222.3 | 176.8 | 6.91× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,200.0 | 4,210.0 | 6.94× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,594.7 | 371.0 | 6.99× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 311,720.0 | 44,545.0 | 7.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,200.0 | 600.0 | 7.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| cos | 1,024 elements | 4,082.8 | 577.5 | 7.07× faster |
| split | 3 elements | 7,093.0 | 1,002.8 | 7.07× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,678.0 | 237.2 | 7.07× faster |
| split | 1,024 elements | 8,196.5 | 1,157.5 | 7.08× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,340.0 | 470.0 | 7.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,919.2 | 828.7 | 7.14× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 350.0 | 7.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 350.0 | 7.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,295.0 | 600.0 | 7.16× faster |
| sin | 1,024 elements | 4,543.7 | 633.5 | 7.17× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,300.0 | 460.0 | 7.17× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,230.0 | 450.0 | 7.18× faster |
| inner | 3 elements | 1,007.8 | 140.3 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 500.0 | 7.20× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 2,500.0 | 7.20× faster |
| array split | 1,024 elements | 7,335.0 | 1,017.5 | 7.21× faster |
| Array method: mean | 3 elements | 2,589.7 | 359.0 | 7.21× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,738.0 | 3,560.7 | 7.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| ones like | 1,024 elements | 1,817.0 | 250.2 | 7.26× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,246.5 | 309.0 | 7.27× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 700.0 | 7.29× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,280.0 | 450.0 | 7.29× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 12,536.0 | 1,714.7 | 7.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,797.7 | 928.9 | 7.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,563.7 | 211.7 | 7.39× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,285.0 | 580.0 | 7.39× faster |
| Output reuse: argmax | 512 × 3, float64 | 7,103.7 | 961.5 | 7.39× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 936.0 | 126.5 | 7.40× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,601.7 | 619.0 | 7.43× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,755.0 | 505.0 | 7.44× faster |
| Arguments: interp period | 8 elements | 11,137.3 | 1,495.5 | 7.45× faster |
| Output reuse: nansum | 512 × 3, float64 | 17,588.5 | 2,358.7 | 7.46× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: amin | 8 × 3, float64 | 2,670.8 | 355.7 | 7.51× faster |
| array split | 3 elements | 6,406.5 | 850.0 | 7.54× faster |
| Output reuse: argmin | 512 × 3, float64 | 8,665.0 | 1,140.5 | 7.60× faster |
| Output reuse: vecdot | 512 × 3, float64 | 7,315.8 | 960.2 | 7.62× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,755.0 | 230.0 | 7.63× faster |
| Output reuse: prod | 512 × 3, float64 | 7,560.5 | 989.7 | 7.64× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,815.0 | 630.0 | 7.64× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,275.0 | 950.0 | 7.66× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,563.3 | 203.9 | 7.67× faster |
| indices | 2 × 2 | 2,578.5 | 336.0 | 7.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,852.3 | 1,022.3 | 7.68× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 17,820.5 | 2,317.5 | 7.69× faster |
| zeros like | 1,024 elements | 1,400.9 | 181.5 | 7.72× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,887.5 | 1,019.1 | 7.74× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,999.9 | 3,100.0 | 7.74× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,099.9 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: amax | 8 × 3, float64 | 2,706.7 | 348.5 | 7.77× faster |
| diagflat | 32 elements | 5,247.0 | 675.3 | 7.77× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,035.7 | 261.8 | 7.78× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,500.1 | 3,150.0 | 7.78× faster |
| ones like | 3 elements | 1,472.7 | 189.2 | 7.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.0 | 550.0 | 7.82× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 23,699.9 | 3,000.0 | 7.90× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,300.0 | 3,200.0 | 7.91× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 16,754.0 | 2,107.8 | 7.95× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 400.0 | 8.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 400.0 | 8.00× faster |
| isneginf | 3 elements | 1,495.5 | 186.7 | 8.01× faster |
| Output reuse: std | 512 × 3, float64 | 34,137.8 | 4,241.0 | 8.05× faster |
| linspace: dtype=int64 | 8 samples | 6,200.0 | 770.0 | 8.05× faster |
| cumsum | 3 elements | 1,656.0 | 205.0 | 8.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,325.0 | 530.0 | 8.16× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 28,380.7 | 3,461.8 | 8.20× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,891.5 | 2,668.7 | 8.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,525.0 | 3,720.0 | 8.21× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 34,539.2 | 4,199.5 | 8.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 400.0 | 8.25× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 6,200.0 | 749.9 | 8.27× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,840.0 | 585.0 | 8.27× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 349.9 | 8.29× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,150.0 | 3,380.0 | 8.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,788.7 | 929.7 | 8.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,899.9 | 700.0 | 8.43× faster |
| round | 3 elements | 1,256.9 | 149.0 | 8.44× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,094.5 | 248.0 | 8.45× faster |
| linspace | 1,024 elements | 6,010.5 | 711.5 | 8.45× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,820.0 | 570.0 | 8.46× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,825.0 | 570.0 | 8.46× faster |
| ones | 3 elements | 940.8 | 110.7 | 8.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 400.0 | 8.50× faster |
| Arguments: std correction | 512 × 3, float64 | 29,800.0 | 3,500.0 | 8.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,034.4 | 1,646.5 | 8.52× faster |
| diagflat | 3 elements | 4,634.5 | 542.5 | 8.54× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,890.3 | 220.7 | 8.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 700.0 | 8.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 350.0 | 8.57× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 2,088.8 | 243.5 | 8.58× faster |
| random.uniform | 3 elements | 2,184.0 | 254.0 | 8.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| linspace: dtype=float64 | 8 samples | 5,295.0 | 615.0 | 8.61× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 2,058.2 | 239.0 | 8.61× faster |
| prod | 3 elements | 1,484.0 | 172.2 | 8.62× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,640.0 | 190.0 | 8.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 300.0 | 8.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 600.0 | 8.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 400.0 | 8.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,250.0 | 600.0 | 8.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.1 | 800.0 | 8.75× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 799.9 | 8.75× faster |
| Output reuse: round | 8 × 3, float64 | 1,222.5 | 139.0 | 8.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,050.0 | 800.0 | 8.81× faster |
| repeat | 1,024 elements | 6,736.8 | 764.2 | 8.82× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,120.0 | 3,300.0 | 8.82× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 600.0 | 8.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,100.0 | 350.0 | 8.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.1 | 800.0 | 8.88× faster |
| Output reuse: var | 512 × 3, float64 | 33,098.7 | 3,728.0 | 8.88× faster |
| Output reuse: sum | 8 × 3, float64 | 2,032.0 | 228.7 | 8.89× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,035.0 | 3,360.0 | 8.94× faster |
| mean | 1,024 elements | 3,378.3 | 377.2 | 8.96× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 400.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 300.0 | 9.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 700.0 | 9.00× faster |
| hstack | 3 elements | 1,656.2 | 183.6 | 9.02× faster |
| interp.periodic | 3 elements | 11,857.5 | 1,309.5 | 9.05× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 43,100.0 | 4,750.0 | 9.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,450.0 | 600.0 | 9.08× faster |
| 2D vector dot product | pre-existing rows | 704.5 | 77.5 | 9.09× faster |
| 3D vector dot product | pre-existing rows | 715.1 | 78.5 | 9.11× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.1 | 800.0 | 9.13× faster |
| clip | 3 elements | 2,067.4 | 225.9 | 9.15× faster |
| dot | 3 elements | 718.9 | 78.4 | 9.17× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 2,154.8 | 234.3 | 9.20× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,355.0 | 580.0 | 9.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,946.9 | 1,508.6 | 9.24× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,399.9 | 800.0 | 9.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 400.0 | 9.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 400.0 | 9.25× faster |
| tile | 1,024 elements | 3,319.8 | 358.8 | 9.25× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,900.0 | 1,500.0 | 9.27× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 300.0 | 9.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 300.0 | 9.33× faster |
| Arguments: var correction | 512 × 3, float64 | 28,765.0 | 3,080.0 | 9.34× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,750.0 | 400.0 | 9.38× faster |
| Output reuse: prod | 8 × 3, float64 | 2,171.5 | 231.0 | 9.40× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,164.1 | 123.4 | 9.43× faster |
| Arguments: unique options | 512 elements | 33,570.0 | 3,555.0 | 9.44× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,403.0 | 359.5 | 9.47× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,208.7 | 127.3 | 9.49× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,850.0 | 300.0 | 9.50× faster |
| outer | 3 elements | 2,282.7 | 239.8 | 9.52× faster |
| zeros like | 3 elements | 1,142.6 | 119.9 | 9.53× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,293.2 | 240.0 | 9.55× faster |
| squared length | 16,384 values, stepped bool | 6,969.5 | 729.0 | 9.56× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| unique: return index | 8 elements | 5,360.0 | 560.0 | 9.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.1 | 750.0 | 9.60× faster |
| unique: return index, return counts, return inverse | 512 elements | 32,450.0 | 3,380.0 | 9.60× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,838.0 | 398.0 | 9.64× faster |
| ptp | 3 elements | 2,604.0 | 269.8 | 9.65× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 743.5 | 76.5 | 9.72× faster |
| tan | 1,024 elements | 5,897.4 | 605.9 | 9.73× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 740.5 | 76.0 | 9.74× faster |
| linspace: dtype=bool | 8 samples | 5,850.0 | 600.0 | 9.75× faster |
| isposinf | 3 elements | 1,881.3 | 192.5 | 9.77× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,836.0 | 391.7 | 9.79× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,950.0 | 300.0 | 9.83× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,294.8 | 233.0 | 9.85× faster |
| nansum | 1,024 elements, finite/NaN | 10,242.8 | 1,036.0 | 9.89× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,164.1 | 117.2 | 9.93× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 100.0 | 10.00× faster |
| any | 3 elements | 2,503.2 | 249.2 | 10.04× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,300.0 | 2,400.0 | 10.12× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,280.0 | 520.0 | 10.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,050.0 | 300.0 | 10.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 300.0 | 10.17× faster |
| cumprod | 3 elements | 1,518.7 | 149.2 | 10.18× faster |
| arccos | 1,024 elements | 6,363.0 | 621.6 | 10.24× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,505.7 | 244.7 | 10.24× faster |
| amin | 3 elements | 1,265.8 | 123.6 | 10.24× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,215.0 | 2,850.0 | 10.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,199.9 | 700.0 | 10.29× faster |
| var | 1,024 elements | 12,021.8 | 1,167.5 | 10.30× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,470.0 | 530.0 | 10.32× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 300.0 | 10.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,070.0 | 200.0 | 10.35× faster |
| std | 1,024 elements | 12,772.8 | 1,231.2 | 10.37× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 48,800.0 | 4,699.9 | 10.38× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,200.8 | 115.6 | 10.39× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 250.0 | 10.40× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,887.5 | 277.3 | 10.41× faster |
| amax | 3 elements | 1,273.2 | 122.1 | 10.43× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,017.0 | 192.2 | 10.49× faster |
| Output reuse: take | 512 × 3, float64 | 6,724.5 | 636.0 | 10.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,959.0 | 275.8 | 10.73× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,816.0 | 262.0 | 10.75× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,110.0 | 380.0 | 10.82× faster |
| Arguments: index memoryview | 8 × 3, float64 | 2,028.5 | 187.2 | 10.84× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 54,430.0 | 5,020.0 | 10.84× faster |
| Output reuse: clip | 8 × 3, float64 | 2,539.0 | 232.3 | 10.93× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,510.0 | 4,980.0 | 10.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,350.0 | 1,400.0 | 10.96× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,066.8 | 279.5 | 10.97× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,480.0 | 5,205.0 | 11.04× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,919.2 | 354.2 | 11.06× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,210.0 | 380.0 | 11.08× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,099.9 | 4,600.0 | 11.11× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 27,800.0 | 2,500.0 | 11.12× faster |
| unique: axis=0, return counts | 512 × 2 | 216,925.0 | 19,500.0 | 11.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,600.0 | 1,400.0 | 11.14× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,100.0 | 2,700.0 | 11.15× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,470.0 | 490.0 | 11.16× faster |
| Output reuse: all | 8 × 3, float64 | 2,598.0 | 231.8 | 11.21× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,421.9 | 126.6 | 11.23× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,360.0 | 210.0 | 11.24× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,710.0 | 4,955.0 | 11.24× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,598.4 | 1,475.4 | 11.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,841.0 | 252.3 | 11.26× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,645.7 | 1,478.1 | 11.26× faster |
| squared length | 3 elements | 793.0 | 69.8 | 11.36× faster |
| 2D vector squared length | pre-existing rows | 779.3 | 68.5 | 11.38× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 3,732.5 | 327.7 | 11.39× faster |
| Output reuse: take | 8 × 3, float64 | 2,076.5 | 181.5 | 11.44× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,410.0 | 560.0 | 11.45× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,454.7 | 126.6 | 11.49× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 57,810.0 | 5,025.0 | 11.50× faster |
| sum | 3 elements | 1,344.7 | 116.6 | 11.53× faster |
| Output reuse: all | 512 × 3, float64 | 10,819.5 | 937.7 | 11.54× faster |
| 3D vector squared length | pre-existing rows | 808.0 | 69.7 | 11.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,641.0 | 1,435.2 | 11.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,870.0 | 4,980.0 | 11.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,819.5 | 1,446.1 | 11.63× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 57,645.0 | 4,950.0 | 11.65× faster |
| unravel index | 1,024 elements | 15,869.5 | 1,361.7 | 11.65× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 35,150.0 | 3,000.0 | 11.72× faster |
| unique: axis=0, return index | 512 × 2 | 232,975.0 | 19,820.0 | 11.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,074.5 | 176.0 | 11.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 1,200.0 | 11.83× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 3,102.7 | 262.0 | 11.84× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,653.5 | 392.7 | 11.85× faster |
| Output reuse: any | 8 × 3, float64 | 2,658.5 | 224.2 | 11.86× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 55,850.0 | 4,705.0 | 11.87× faster |
| linspace: endpoint=False | 8 samples | 4,520.0 | 380.0 | 11.89× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,100.1 | 1,850.0 | 11.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 400.0 | 12.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 1,300.0 | 12.08× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,626.5 | 134.5 | 12.09× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,832.5 | 233.5 | 12.13× faster |
| linspace: retstep=True | 8 samples | 4,860.0 | 400.0 | 12.15× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,600.0 | 1,350.0 | 12.30× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,599.9 | 1,900.0 | 12.42× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 659,026.5 | 52,780.8 | 12.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 16,885.0 | 1,330.0 | 12.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,100.0 | 400.0 | 12.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 400.0 | 12.75× faster |
| 2D tile | 2 × 3, reps (2, 2) | 3,104.7 | 243.5 | 12.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 16,600.0 | 1,300.0 | 12.77× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 255,760.0 | 19,785.0 | 12.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,873.4 | 299.6 | 12.93× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,895.7 | 300.0 | 12.99× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,988.5 | 152.0 | 13.08× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,579.3 | 196.8 | 13.11× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,299.9 | 400.0 | 13.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,842.2 | 890.2 | 13.30× faster |
| random.seed | seed value | 1,421.3 | 106.0 | 13.41× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.1 | 500.0 | 13.60× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,100.0 | 520.0 | 13.65× faster |
| mean | 3 elements | 2,991.2 | 219.0 | 13.66× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,946.0 | 287.7 | 13.72× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,939.0 | 286.5 | 13.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 400.0 | 13.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,800.0 | 1,000.0 | 13.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,259.4 | 233.6 | 13.95× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 10,010.7 | 715.5 | 13.99× faster |
| any | 1,024 elements | 3,617.0 | 257.5 | 14.05× faster |
| Array method: all | 3 elements | 1,376.0 | 97.8 | 14.07× faster |
| tile | 3 elements | 2,711.5 | 191.3 | 14.17× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,611.0 | 254.5 | 14.19× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,375.0 | 1,435.0 | 14.20× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 11,990.2 | 843.0 | 14.22× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,545.0 | 1,510.0 | 14.27× faster |
| sum | 128 values, packed bool | 2,491.3 | 174.5 | 14.28× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,780.0 | 1,450.0 | 14.33× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,775.0 | 190.0 | 14.61× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,850.0 | 400.0 | 14.62× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 202,663.0 | 13,791.5 | 14.69× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,700.0 | 1,000.0 | 14.70× faster |
| distance | 3 elements | 1,997.1 | 135.1 | 14.78× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,005.0 | 1,690.0 | 14.80× faster |
| 2D vector length (norm) | pre-existing rows | 1,325.1 | 89.4 | 14.82× faster |
| mean method: out | 512 × 4 × 3, float64 | 57,460.0 | 3,870.0 | 14.85× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 57,295.0 | 3,850.0 | 14.88× faster |
| 3D vector distance | pre-existing rows | 1,997.7 | 134.2 | 14.89× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,400.0 | 900.0 | 14.89× faster |
| 3D vector length (norm) | pre-existing rows | 1,343.4 | 89.8 | 14.96× faster |
| linalg.norm | 3 elements | 1,319.9 | 88.0 | 15.00× faster |
| 2D vector distance | pre-existing rows | 1,960.8 | 130.7 | 15.00× faster |
| roll | 1,024 elements | 8,456.0 | 560.5 | 15.09× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,562.0 | 169.7 | 15.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,050.0 | 400.0 | 15.12× faster |
| mean function: out | 512 × 4 × 3, float64 | 57,475.0 | 3,800.0 | 15.12× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,063.2 | 135.8 | 15.19× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,800.0 | 900.0 | 15.33× faster |
| all | 3 elements | 2,062.8 | 134.0 | 15.39× faster |
| random.randint | 3 elements | 5,209.0 | 338.0 | 15.41× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 57,900.0 | 3,725.0 | 15.54× faster |
| squared distance | 3 elements | 1,303.4 | 83.5 | 15.61× faster |
| 2D vector squared distance | pre-existing rows | 1,316.2 | 84.0 | 15.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,299.9 | 400.0 | 15.75× faster |
| 3D vector squared distance | pre-existing rows | 1,318.6 | 83.7 | 15.75× faster |
| argwhere | 3 elements | 2,312.9 | 145.8 | 15.86× faster |
| Output reuse: ptp | 8 × 3, float64 | 4,237.5 | 266.2 | 15.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,399.9 | 400.0 | 16.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,400.0 | 900.0 | 16.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,400.0 | 900.0 | 16.00× faster |
| in-place mod | 1,024 elements | 9,800.0 | 600.0 | 16.33× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,450.0 | 210.0 | 16.43× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 900.0 | 16.44× faster |
| linalg.det | 3 × 3 | 3,001.9 | 182.1 | 16.48× faster |
| Output reuse: ptp | 512 × 3, float64 | 34,404.3 | 2,066.5 | 16.65× faster |
| roll | 3 elements | 7,630.5 | 442.5 | 17.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 22,650.1 | 1,300.0 | 17.42× faster |
| determinant | 3 × 3 | 3,216.0 | 183.9 | 17.49× faster |
| unique | 1,024 elements | 13,858.5 | 771.4 | 17.97× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,974.8 | 324.5 | 18.41× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,353.5 | 235.9 | 18.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,208.2 | 225.0 | 18.70× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 6,737.5 | 357.5 | 18.85× faster |
| 3D vector normalization | pre-existing rows | 2,237.1 | 118.4 | 18.89× faster |
| normalize | 3 elements | 2,208.9 | 116.6 | 18.94× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 4,541.2 | 236.3 | 19.22× faster |
| 2D vector normalization | pre-existing rows | 2,247.9 | 116.9 | 19.23× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,978.0 | 773.8 | 19.36× faster |
| unique: return counts | 8 elements | 9,680.0 | 500.0 | 19.36× faster |
| linspace | 3 elements | 4,752.1 | 244.8 | 19.41× faster |
| Output reuse: mean | 8 × 3, float64 | 5,054.5 | 257.7 | 19.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,700.0 | 800.0 | 19.62× faster |
| nanmin | 3 elements, finite/NaN | 3,055.5 | 153.8 | 19.87× faster |
| nanmax | 3 elements, finite/NaN | 3,129.2 | 157.0 | 19.93× faster |
| linspace: array endpoints, axis=1 | 8 samples | 15,185.0 | 760.0 | 19.98× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,498.0 | 225.0 | 19.99× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,000.0 | 699.9 | 20.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,509.4 | 225.0 | 20.04× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 71,205.0 | 3,490.0 | 20.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,300.0 | 600.0 | 20.50× faster |
| Output reuse: var | 8 × 3, float64 | 13,484.2 | 653.0 | 20.65× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,600.0 | 600.0 | 21.00× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,725.5 | 269.2 | 21.27× faster |
| sum method: out | 512 × 4 × 3, float64 | 53,665.0 | 2,520.0 | 21.30× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 72,980.0 | 3,380.0 | 21.59× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,985.0 | 2,480.0 | 21.77× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 78,215.0 | 3,590.0 | 21.79× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,300.0 | 700.0 | 21.86× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,200.0 | 600.0 | 22.00× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 15,400.0 | 699.9 | 22.00× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,700.0 | 600.0 | 22.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,700.0 | 600.0 | 22.83× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 78,620.0 | 3,400.0 | 23.12× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,275.0 | 790.0 | 23.13× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,280.0 | 2,370.0 | 23.32× faster |
| allclose | 16 × 16, strided float64, broadcast column | 24,577.8 | 1,049.2 | 23.43× faster |
| Output reuse: std | 8 × 3, float64 | 13,605.0 | 577.5 | 23.56× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 55,530.0 | 2,350.0 | 23.63× faster |
| Arguments: unique equal nan | 8 elements | 9,755.2 | 399.5 | 24.42× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 38,575.5 | 1,566.7 | 24.62× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,122.5 | 441.0 | 25.22× faster |
| nansum | 3 elements, finite/NaN | 4,838.3 | 191.3 | 25.29× faster |
| Arguments: unique options | 8 elements | 18,417.0 | 718.0 | 25.65× faster |
| Arguments: var correction | 8 × 3, float64 | 11,210.3 | 433.5 | 25.86× faster |
| Array protocol: contains | 3 int64 elements | 1,837.2 | 70.9 | 25.91× faster |
| unique: return counts | 512 elements | 12,860.0 | 495.0 | 25.98× faster |
| Output reuse: any | 512 × 3, float64 | 14,712.5 | 549.2 | 26.79× faster |
| isclose | 16 × 16, strided float64, broadcast column | 22,456.3 | 830.7 | 27.03× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,608.2 | 407.2 | 28.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 7,504.8 | 258.7 | 29.01× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,966.0 | 166.5 | 29.83× faster |
| Arguments: std correction | 8 × 3, float64 | 11,765.0 | 394.0 | 29.86× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,297.0 | 369.0 | 30.62× faster |
| isclose | 16 × 16, strided int64, broadcast column | 23,180.2 | 740.5 | 31.30× faster |
| unique | 3 elements | 7,500.1 | 229.3 | 32.71× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,896.0 | 359.0 | 33.14× faster |
| isclose | 3 elements | 15,359.2 | 399.5 | 38.45× faster |
| sum | 16,384 values, packed bool | 14,813.7 | 361.0 | 41.04× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,931.8 | 896.8 | 46.76× faster |
| std | 3 elements | 10,860.7 | 223.5 | 48.59× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 129,982.0 | 2,609.3 | 49.81× faster |
| unique: axis=0, return index | 8 × 2 | 32,200.0 | 620.0 | 51.94× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 49,205.0 | 850.0 | 57.89× faster |
| unique: axis=0, return counts | 8 × 2 | 38,115.0 | 630.0 | 60.50× faster |
| var | 3 elements | 10,062.8 | 165.5 | 60.80× faster |
| allclose | 3 elements | 18,200.7 | 258.5 | 70.41× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 33,452.8 | 285.5 | 117.17× faster |
| cross | 3 elements | 16,754.5 | 127.3 | 131.61× faster |
| 3D vector cross product | pre-existing rows | 17,488.5 | 124.5 | 140.47× faster |
| Array protocol: repr | 3 int64 elements | 24,569.0 | 113.8 | 215.90× faster |
| coplanar | 4 points | 23,854.8 | 76.3 | 312.64× faster |
| coplanar | 1,024 points | 1,477,579.0 | 2,158.7 | 684.48× faster |
| get vector math | Python setting | — | 64.7 | — |
| set vector math | Python setting | — | 59.0 | — |
| vector math | Python setting | — | 1,313.9 | — |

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
