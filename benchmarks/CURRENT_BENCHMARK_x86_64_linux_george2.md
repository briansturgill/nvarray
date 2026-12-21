# nvarray full benchmark (x86_64, linux)

**Run started** 2026-12-21 10:58 MST on **george2**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2364/2437**
Output reuse at or above 2.0× NumPy: **464/620**
Median nvarray vs NumPy: **3.23× faster** · Average nvarray vs NumPy: **5.26× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,283.0 | 57,746.3 | 13.48× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,337.5 | 57,449.6 | 13.24× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 197,748.2 | 779,901.8 | 3.94× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 189,789.8 | 667,109.1 | 3.51× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 184,956.9 | 591,378.8 | 3.20× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,549.1 | 10,641.8 | 3.00× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 184,963.3 | 508,127.3 | 2.75× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,649.5 | 9,962.8 | 2.73× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,598.2 | 8,271.1 | 2.30× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 919.8 | 2,054.4 | 2.23× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 926.6 | 2,060.2 | 2.22× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 169,837.0 | 373,165.0 | 2.20× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 168,669.7 | 355,621.6 | 2.11× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,260.2 | 8,939.8 | 2.10× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,740.7 | 7,806.3 | 2.09× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 165,338.2 | 340,285.4 | 2.06× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 168,436.7 | 345,845.5 | 2.05× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 169,525.9 | 327,280.0 | 1.93× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 170,276.7 | 322,956.4 | 1.90× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 159,884.3 | 303,072.7 | 1.90× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 927.4 | 1,747.2 | 1.88× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 933.8 | 1,743.5 | 1.87× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,286.8 | 7,905.2 | 1.84× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 161,517.1 | 297,603.8 | 1.84× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 930.0 | 1,709.1 | 1.84× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,346.4 | 6,126.3 | 1.83× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,308.6 | 7,711.7 | 1.79× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,323.1 | 5,897.5 | 1.77× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 3,543.1 | 5,492.5 | 1.55× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 3,369.6 | 5,160.7 | 1.53× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,698.1 | 5,617.9 | 1.52× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,332.2 | 4,995.7 | 1.50× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,334.7 | 4,953.8 | 1.49× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,310.3 | 4,870.7 | 1.47× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 3,370.9 | 4,892.4 | 1.45× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 3,355.2 | 4,833.0 | 1.44× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,452.0 | 4,937.2 | 1.43× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 3,729.9 | 5,232.3 | 1.40× slower |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 3,271.8 | 4,565.6 | 1.40× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 3,330.0 | 4,590.9 | 1.38× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 370,781.3 | 476,185.6 | 1.28× slower |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,560.9 | 5,750.4 | 1.26× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,285.0 | 1,600.7 | 1.25× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,150.5 | 1,420.4 | 1.23× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,283.3 | 1,555.7 | 1.21× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,141.8 | 1,370.2 | 1.20× slower |
| 2D clip with broadcast row **NumPy wins** | 35,937 × 3, float64, row bounds | 405,818.7 | 486,558.9 | 1.20× slower |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,436.7 | 5,314.1 | 1.20× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 978,893.2 | 1,152,243.6 | 1.18× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,123.6 | 1,322.4 | 1.18× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 1,131.5 | 1,330.1 | 1.18× slower |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,537.0 | 5,323.5 | 1.17× slower |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,556.1 | 5,268.9 | 1.16× slower |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,548.8 | 5,211.4 | 1.15× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 6,685.0 | 7,593.8 | 1.14× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,118.2 | 1,269.6 | 1.14× slower |
| 2D greater equal with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 4,475.7 | 5,076.4 | 1.13× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 1,125.3 | 1,262.0 | 1.12× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 15,342.7 | 17,200.8 | 1.12× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 18,949.2 | 21,140.2 | 1.12× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 26,281.7 | 28,524.1 | 1.09× slower |
| Strided predicates: isinf **NumPy wins** | 256 × 128, float64, fully reversed | 9,793.0 | 10,623.9 | 1.08× slower |
| 2D log finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 17,163.0 | 18,473.0 | 1.08× slower |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 8,779.0 | 9,361.8 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 82.0 | 86.7 | 1.06× slower |
| log **NumPy wins** | 1,024 elements | 6,090.1 | 6,388.4 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 82.9 | 86.5 | 1.04× slower |
| Order queries: argmin **NumPy wins** | 256 × 128 float64, reversed | 22,403.6 | 23,196.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 82.7 | 85.6 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 83.1 | 85.4 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 26,199.6 | 26,763.3 | 1.02× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 18,607.8 | 18,808.9 | 1.01× slower |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,898.6 | 4,949.3 | 1.01× slower |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 40,749.0 | 40,548.4 | 1.00× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 17,188.6 | 17,093.3 | 1.01× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 17,168.0 | 17,071.9 | 1.01× faster |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 20,988.8 | 20,862.4 | 1.01× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 26,421.2 | 26,210.6 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 27,778.4 | 27,546.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,590.9 | 18,406.0 | 1.01× faster |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 12,732.3 | 12,600.8 | 1.01× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 13,586.9 | 13,428.5 | 1.01× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 11,398.5 | 11,254.7 | 1.01× faster |
| power | 1,024 elements | 16,768.1 | 16,542.6 | 1.01× faster |
| arcsinh | 1,024 elements | 16,982.4 | 16,742.3 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 41,223.5 | 40,603.5 | 1.02× faster |
| sinh | 1,024 elements | 13,924.6 | 13,699.3 | 1.02× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 943.5 | 928.0 | 1.02× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 8,845.5 | 8,688.4 | 1.02× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 25,064.2 | 24,594.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 50,137.5 | 49,167.0 | 1.02× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 9,181.2 | 8,992.6 | 1.02× faster |
| pow | 1,024 elements | 16,898.9 | 16,539.4 | 1.02× faster |
| minimum | 35,937 × 1, float64 | 14,031.1 | 13,711.9 | 1.02× faster |
| log10 | 1,024 elements | 9,361.0 | 9,143.6 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,966.0 | 24,366.9 | 1.02× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 882.0 | 860.0 | 1.03× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 50,409.5 | 49,109.5 | 1.03× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 10,638.5 | 10,354.5 | 1.03× faster |
| expm1 | 1,024 elements | 7,458.4 | 7,254.9 | 1.03× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 898.6 | 874.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,739.0 | 18,219.0 | 1.03× faster |
| log1p | 1,024 elements | 8,370.2 | 8,132.5 | 1.03× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 9,625.5 | 9,350.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 21,653.0 | 21,024.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 21,467.5 | 20,843.5 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 25,331.5 | 24,535.5 | 1.03× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,823.5 | 1,762.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 21,507.5 | 20,780.9 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 21,662.0 | 20,929.6 | 1.03× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,930.0 | 16,342.5 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,031.0 | 18,370.5 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 19,889.5 | 19,177.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 17,793.6 | 17,143.5 | 1.04× faster |
| arccos | 1,024 elements | 6,332.1 | 6,098.4 | 1.04× faster |
| arcsin | 1,024 elements | 6,240.9 | 6,008.5 | 1.04× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,092.0 | 1,051.0 | 1.04× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,594.0 | 1,533.4 | 1.04× faster |
| divmod | 1,024 elements | 10,256.8 | 9,851.8 | 1.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 21,036.0 | 20,170.5 | 1.04× faster |
| arctan | 1,024 elements | 6,226.3 | 5,965.9 | 1.04× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 8,604.6 | 8,235.6 | 1.04× faster |
| arctan2 | 1,024 elements | 16,724.5 | 15,994.5 | 1.05× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,192.6 | 4,961.4 | 1.05× faster |
| sin | 1,024 elements | 6,795.0 | 6,471.8 | 1.05× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 724.6 | 689.6 | 1.05× faster |
| tan | 1,024 elements | 8,107.3 | 7,703.8 | 1.05× faster |
| Array protocol: len | 1,024 int64 elements | 49.5 | 47.0 | 1.05× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 22,625.2 | 21,444.3 | 1.06× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 11,277.1 | 10,665.9 | 1.06× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 17,392.5 | 16,443.5 | 1.06× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,240.5 | 1,171.5 | 1.06× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 648.0 | 611.5 | 1.06× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,062.5 | 17,957.5 | 1.06× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 10,775.2 | 10,140.4 | 1.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,135.5 | 17,066.5 | 1.06× faster |
| Array protocol: len | 3 int64 elements | 49.9 | 46.9 | 1.06× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 907.5 | 852.0 | 1.07× faster |
| exp | 1,024 elements | 6,021.2 | 5,625.5 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 63,435.2 | 59,233.7 | 1.07× faster |
| Array method: tolist | 1,024 elements | 13,803.7 | 12,873.1 | 1.07× faster |
| log2 | 1,024 elements | 7,439.2 | 6,910.1 | 1.08× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 21,035.0 | 19,514.5 | 1.08× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 23,496.5 | 21,644.0 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 70,157.5 | 64,531.6 | 1.09× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 39,735.8 | 36,536.5 | 1.09× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,013.0 | 930.0 | 1.09× faster |
| Arguments: asarray copy | 512 × 3, float64 | 135.9 | 123.8 | 1.10× faster |
| cos | 1,024 elements | 7,605.1 | 6,860.4 | 1.11× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 508.0 | 456.6 | 1.11× faster |
| Array method: tolist | 3 elements | 124.6 | 111.6 | 1.12× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 444.8 | 397.7 | 1.12× faster |
| Arguments: asarray copy | 8 × 3, float64 | 124.3 | 110.9 | 1.12× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 492.2 | 438.9 | 1.12× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 902.0 | 804.0 | 1.12× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 536.1 | 477.7 | 1.12× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 9,428.3 | 8,381.0 | 1.12× faster |
| Arguments: array copy | 512 × 3, float64 | 137.8 | 122.4 | 1.13× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 6,074.1 | 5,370.8 | 1.13× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 17,598.0 | 15,486.5 | 1.14× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 17,096.0 | 15,042.8 | 1.14× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 17,155.6 | 15,087.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,734.7 | 2,399.9 | 1.14× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 138.8 | 121.8 | 1.14× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 463.4 | 405.9 | 1.14× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 8,630.0 | 7,519.8 | 1.15× faster |
| Array method: transpose | 1,024 elements | 240.8 | 208.9 | 1.15× faster |
| Array method: transpose | 3 elements | 249.3 | 215.7 | 1.16× faster |
| Array method: tobytes | 1,024 elements | 227.2 | 196.3 | 1.16× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 476.9 | 411.1 | 1.16× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 453.3 | 390.5 | 1.16× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 442.1 | 380.4 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 127.5 | 108.9 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 288.1 | 245.5 | 1.17× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 1,104,340.8 | 937,674.1 | 1.18× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 22,498.0 | 19,063.5 | 1.18× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 12,118.7 | 10,221.4 | 1.19× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 3,424.8 | 2,877.6 | 1.19× faster |
| sin out **Below 2.0×** | 512 elements | 4,402.7 | 3,676.4 | 1.20× faster |
| Array method: tolist.rows | 3 × 3 float64 | 175.2 | 145.2 | 1.21× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 17,218.4 | 14,246.5 | 1.21× faster |
| Array method: tobytes | 3 elements | 107.4 | 88.6 | 1.21× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,249.1 | 1,853.2 | 1.21× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,204.5 | 1,796.0 | 1.23× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 13,879.1 | 11,247.8 | 1.23× faster |
| subtract | 1,024 elements | 695.3 | 559.1 | 1.24× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 9,758.0 | 7,790.5 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,973.5 | 1,574.5 | 1.25× faster |
| sort | 16 × 64, bool, strided axis 0 | 12,550.0 | 9,913.9 | 1.27× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 916.9 | 722.5 | 1.27× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 14,138.7 | 11,132.9 | 1.27× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 1,539.2 | 1,211.7 | 1.27× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,162.0 | 2,486.9 | 1.27× faster |
| Column-major output: add | 16 × 8, float64, transposed | 512.7 | 401.2 | 1.28× faster |
| Arguments: astype copy | 512 × 3, float64 | 154.8 | 120.7 | 1.28× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,918.7 | 50,586.5 | 1.28× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,993.9 | 45,179.1 | 1.28× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 999.9 | 777.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 12,379.2 | 9,596.1 | 1.29× faster |
| Output reuse: floor **Below 2.0×** | 512 × 3, float64 | 692.4 | 535.8 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 812.5 | 1.29× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 609.8 | 468.8 | 1.30× faster |
| Array method: all | 1,024 elements | 1,296.5 | 994.7 | 1.30× faster |
| vector norm: ord=3, axis=0 | 512 elements | 12,406.8 | 9,486.1 | 1.31× faster |
| Output reuse: ceil **Below 2.0×** | 512 × 3, float64 | 699.5 | 534.1 | 1.31× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 538.6 | 410.9 | 1.31× faster |
| integer divide | 1,024 elements, int64 | 2,373.0 | 1,805.1 | 1.31× faster |
| integer true divide | 1,024 elements, int64 | 2,382.3 | 1,806.0 | 1.32× faster |
| square | 3 elements | 378.0 | 285.5 | 1.32× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 7,091.5 | 5,325.9 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,602.0 | 1,193.0 | 1.34× faster |
| sqrt | 1,024 elements | 1,155.9 | 859.5 | 1.34× faster |
| Arguments: astype copy | 8 × 3, float64 | 146.0 | 107.7 | 1.36× faster |
| Array method: reshape | 1,024 elements | 239.9 | 176.9 | 1.36× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,472.0 | 1,085.0 | 1.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,414.3 | 1,775.4 | 1.36× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,018.0 | 744.1 | 1.37× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 2,154.3 | 1,562.3 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,265.0 | 912.5 | 1.39× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 11,738.7 | 8,455.1 | 1.39× faster |
| Array method: ravel | 1,024 elements | 139.6 | 100.4 | 1.39× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,334.5 | 958.5 | 1.39× faster |
| floor | 1,024 elements | 596.6 | 428.5 | 1.39× faster |
| Array method: ravel | 3 elements | 139.9 | 100.1 | 1.40× faster |
| Output reuse: trunc **Below 2.0×** | 8 × 3, float64 | 330.3 | 236.0 | 1.40× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 472,643.0 | 333,724.1 | 1.42× faster |
| Output reuse: square **Below 2.0×** | 8 × 3, float64 | 327.3 | 230.5 | 1.42× faster |
| Output reuse: divide **Below 2.0×** | 512 × 3, float64 | 1,402.6 | 986.1 | 1.42× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 5,990.5 | 4,211.0 | 1.42× faster |
| ceil | 1,024 elements | 609.8 | 427.5 | 1.43× faster |
| Output reuse: divide **Below 2.0×** | 128 × 256, float64, column-major input and output | 22,125.5 | 15,452.3 | 1.43× faster |
| argsort | 16 × 64, bool, strided axis 0 | 14,038.8 | 9,787.9 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,381.4 | 955.5 | 1.45× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 501,101.0 | 346,548.1 | 1.45× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 4,465.0 | 3,085.1 | 1.45× faster |
| float64 | scalar 3 | 131.8 | 90.5 | 1.46× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 89,944.8 | 61,724.3 | 1.46× faster |
| Output reuse: power **Below 2.0×** | 8 × 3, float64 | 947.3 | 648.8 | 1.46× faster |
| float64 | scalar 1,024 | 132.1 | 90.2 | 1.46× faster |
| isfinite | 1,024 elements | 617.7 | 417.4 | 1.48× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 18,976.5 | 12,734.5 | 1.49× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,309.0 | 878.0 | 1.49× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,237.6 | 827.0 | 1.50× faster |
| zeros | 1,024 elements | 270.9 | 180.1 | 1.50× faster |
| sqrt out **Below 2.0×** | 512 elements | 772.9 | 512.9 | 1.51× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,363.0 | 901.5 | 1.51× faster |
| divide | 1,024 elements | 945.5 | 620.8 | 1.52× faster |
| Array method: reshape | 3 elements | 238.1 | 156.3 | 1.52× faster |
| true divide | 1,024 elements | 946.5 | 621.3 | 1.52× faster |
| in-place floor divide | 1,024 elements | 2,018.5 | 1,324.0 | 1.52× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 7,001.0 | 4,563.7 | 1.53× faster |
| normalize | 1,024 elements | 2,625.0 | 1,703.3 | 1.54× faster |
| Output reuse: divmod **Below 2.0×** | 8 × 3, float64 | 1,305.2 | 845.6 | 1.54× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,350.9 | 861.8 | 1.57× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,360.7 | 864.6 | 1.57× faster |
| minimum | 512 × 1, float64 | 610.4 | 385.7 | 1.58× faster |
| Output reuse: floor divide **Below 2.0×** | 8 × 3, float64 | 778.1 | 491.4 | 1.58× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,969.9 | 1,864.4 | 1.59× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,359.5 | 853.0 | 1.59× faster |
| Column-major output: less | 128 × 256, float64, transposed | 9,388.7 | 5,887.1 | 1.59× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 626.4 | 391.7 | 1.60× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 3,750.4 | 2,335.3 | 1.61× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 9,403.3 | 5,825.9 | 1.61× faster |
| integer negative | 1,024 elements, int64 | 548.0 | 339.0 | 1.62× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,439.5 | 885.0 | 1.63× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 9,385.9 | 5,758.5 | 1.63× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 9,416.9 | 5,777.2 | 1.63× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,331.5 | 815.0 | 1.63× faster |
| Output reuse: less **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,397.7 | 5,746.9 | 1.64× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 9,631.2 | 5,886.7 | 1.64× faster |
| iterable | 3 elements | 135.7 | 82.8 | 1.64× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 5,319.4 | 3,244.6 | 1.64× faster |
| Output reuse: greater **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,249.8 | 5,640.5 | 1.64× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 9,521.1 | 5,800.2 | 1.64× faster |
| Output reuse: greater equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,303.2 | 5,631.7 | 1.65× faster |
| iterable | 1,024 elements | 136.2 | 82.4 | 1.65× faster |
| Output reuse: equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,321.5 | 5,623.0 | 1.66× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 10,901.5 | 6,574.0 | 1.66× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,423.9 | 858.4 | 1.66× faster |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,442.6 | 864.7 | 1.67× faster |
| Output reuse: not equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,563.0 | 5,728.5 | 1.67× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 488.0 | 291.6 | 1.67× faster |
| Output reuse: subtract **Below 2.0×** | 128 × 256, float64, column-major input and output | 22,292.2 | 13,284.7 | 1.68× faster |
| add | 3 elements | 371.9 | 221.3 | 1.68× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,093.8 | 649.3 | 1.68× faster |
| Output reuse: sqrt **Below 2.0×** | 4 × 512 × 8, stepped int64 input and float64 output | 21,360.3 | 12,650.5 | 1.69× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 467.3 | 276.5 | 1.69× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 4,810.5 | 2,841.1 | 1.69× faster |
| Output reuse: less equal **Below 2.0×** | 128 × 256, float64, column-major input and output | 9,573.9 | 5,642.9 | 1.70× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 8,756.0 | 5,149.6 | 1.70× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,236.2 | 726.8 | 1.70× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,732.0 | 2,189.0 | 1.70× faster |
| nvarray | 3 elements | 169.5 | 99.3 | 1.71× faster |
| Output reuse: negative **Below 2.0×** | 512 × 3, float64 | 699.7 | 409.5 | 1.71× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 11,257.4 | 6,578.3 | 1.71× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 805.0 | 470.1 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,331.6 | 777.1 | 1.71× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 9,861.4 | 5,740.7 | 1.72× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,251.5 | 728.2 | 1.72× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,143.2 | 1,246.1 | 1.72× faster |
| empty | 3 elements | 167.5 | 97.1 | 1.73× faster |
| Output reuse: remainder **Below 2.0×** | 8 × 3, float64 | 761.7 | 440.7 | 1.73× faster |
| zeros | 3 elements | 169.6 | 98.0 | 1.73× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 37,316.2 | 21,489.8 | 1.74× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,202.2 | 691.5 | 1.74× faster |
| arcsinh | 3 elements | 409.7 | 235.4 | 1.74× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, contiguous | 1,204.3 | 691.3 | 1.74× faster |
| Array method: astype | 1,024 elements | 816.7 | 468.4 | 1.74× faster |
| Output reuse: abs **Below 2.0×** | 512 × 3, float64 | 720.0 | 412.4 | 1.75× faster |
| Output reuse: add **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,745.6 | 7,868.1 | 1.75× faster |
| random.rand | 1,024 elements | 6,231.5 | 3,565.6 | 1.75× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 2,447.7 | 1,396.7 | 1.75× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 10,329.5 | 5,893.5 | 1.75× faster |
| multiply | 3 elements | 369.7 | 210.7 | 1.75× faster |
| Output reuse: bitwise and **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,732.6 | 7,818.5 | 1.76× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,310.8 | 11,559.6 | 1.76× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,414.1 | 60,524.8 | 1.76× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 13,830.2 | 7,864.2 | 1.76× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 466.3 | 265.0 | 1.76× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,204.1 | 683.7 | 1.76× faster |
| sinh | 3 elements | 402.8 | 228.7 | 1.76× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 439,376.5 | 249,335.3 | 1.76× faster |
| isinf | 1,024 elements | 620.2 | 350.8 | 1.77× faster |
| nvarray | 1,024 elements | 291.6 | 164.7 | 1.77× faster |
| Output reuse: rint **Below 2.0×** | 512 × 3, float64 | 677.5 | 382.6 | 1.77× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,322.6 | 88,828.1 | 1.77× faster |
| Output reuse: bitwise xor **Below 2.0×** | 128 × 256, int64, column-major input and output | 14,032.6 | 7,922.6 | 1.77× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,275.6 | 719.7 | 1.77× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/int64, reversed inputs, strided output | 1,217.8 | 686.9 | 1.77× faster |
| not equal | 1,024 elements | 557.0 | 314.1 | 1.77× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 106,603.6 | 59,962.7 | 1.78× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 498.2 | 279.1 | 1.79× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 157,861.4 | 88,418.1 | 1.79× faster |
| Array method: min | 1,024 elements | 722.9 | 404.6 | 1.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,092.9 | 610.5 | 1.79× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 2,602.0 | 1,451.5 | 1.79× faster |
| Output reuse: right shift **Below 2.0×** | 512 × 3, int64 | 1,131.5 | 630.0 | 1.80× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,315.1 | 728.3 | 1.81× faster |
| subtract | 3 elements | 375.9 | 207.6 | 1.81× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,619.3 | 11,381.0 | 1.81× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 628.7 | 347.0 | 1.81× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 100,324.5 | 55,306.5 | 1.81× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,509.3 | 831.1 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 433.7 | 238.5 | 1.82× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 595.9 | 327.3 | 1.82× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,258.6 | 690.8 | 1.82× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 567.6 | 311.3 | 1.82× faster |
| 2D logical and with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 5,162.4 | 2,830.2 | 1.82× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,326.1 | 726.6 | 1.83× faster |
| Arguments: empty like shape | 8 × 3, float64 | 376.7 | 206.3 | 1.83× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 469,480.7 | 256,896.7 | 1.83× faster |
| size | 1,024 elements | 221.9 | 121.4 | 1.83× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 35,723.8 | 19,542.2 | 1.83× faster |
| size | 3 elements | 221.6 | 121.1 | 1.83× faster |
| frombuffer.writable | 3 elements | 241.8 | 132.1 | 1.83× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, contiguous | 1,266.8 | 690.9 | 1.83× faster |
| argsort | 64 × 64, bool, strided axis 0 | 27,955.6 | 15,240.6 | 1.83× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 14,315.7 | 7,785.4 | 1.84× faster |
| log2 | 3 elements | 382.1 | 207.6 | 1.84× faster |
| log10 | 3 elements | 390.2 | 211.8 | 1.84× faster |
| log1p | 3 elements | 386.7 | 209.8 | 1.84× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,151.3 | 624.4 | 1.84× faster |
| expm1 | 3 elements | 382.7 | 207.5 | 1.84× faster |
| integer operator.negative | 1,024 elements, int64 | 603.4 | 327.1 | 1.84× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 709.1 | 384.0 | 1.85× faster |
| Column-major output: add | 128 × 256, int64, transposed | 14,349.8 | 7,763.6 | 1.85× faster |
| Column-major output: add | 16 × 8, int64, transposed | 644.8 | 348.8 | 1.85× faster |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,269.4 | 683.9 | 1.86× faster |
| Array method: max | 1,024 elements | 724.5 | 390.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,180.5 | 1,172.5 | 1.86× faster |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, int64/float64, reversed inputs, strided output | 1,272.4 | 683.6 | 1.86× faster |
| frombuffer.writable | 1,024 elements | 248.5 | 133.4 | 1.86× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 14,384.6 | 7,719.7 | 1.86× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 14,395.5 | 7,705.5 | 1.87× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 9,495.7 | 5,079.3 | 1.87× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 464.8 | 248.6 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,926.2 | 1,563.3 | 1.87× faster |
| log | 3 elements | 378.6 | 202.1 | 1.87× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 610.6 | 325.6 | 1.88× faster |
| arcsin | 3 elements | 380.5 | 202.9 | 1.88× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 607.7 | 323.8 | 1.88× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 13,087.2 | 6,957.7 | 1.88× faster |
| Arguments: stack dtype | 512 × 3, float64 | 3,636.9 | 1,928.0 | 1.89× faster |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 916.6 | 485.8 | 1.89× faster |
| allclose | 128 × 128, strided float64, broadcast column | 72,657.0 | 38,396.9 | 1.89× faster |
| isclose | 128 × 128, strided float64, broadcast column | 72,132.6 | 38,105.8 | 1.89× faster |
| rint | 1,024 elements | 667.9 | 352.2 | 1.90× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 23,198.6 | 12,227.0 | 1.90× faster |
| Output reuse: add **Below 2.0×** | 512 × 3, float64 | 972.4 | 512.3 | 1.90× faster |
| empty | 1,024 elements | 214.7 | 113.1 | 1.90× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 889.4 | 468.4 | 1.90× faster |
| sin out **Below 2.0×** | 8 elements | 429.2 | 225.9 | 1.90× faster |
| arctan | 3 elements | 382.1 | 201.1 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 726.5 | 382.1 | 1.90× faster |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,792.3 | 1,992.2 | 1.90× faster |
| exp | 3 elements | 380.8 | 199.8 | 1.91× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 528.1 | 276.9 | 1.91× faster |
| negative | 1,024 elements | 586.0 | 307.2 | 1.91× faster |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 926.7 | 485.6 | 1.91× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 3,347.2 | 1,752.7 | 1.91× faster |
| 3D vector addition | pre-existing rows | 399.5 | 208.3 | 1.92× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 25,215.7 | 13,143.1 | 1.92× faster |
| Array protocol: unpickle | 1,024 int64 elements | 3,248.1 | 1,692.9 | 1.92× faster |
| Output reuse: sqrt **Below 2.0×** | 128 × 256, float64, column-major input and output | 25,010.9 | 13,020.3 | 1.92× faster |
| Output reuse: logical xor **Below 2.0×** | 128 × 256, float64, column-major input and output | 37,177.1 | 19,336.2 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,544.1 | 802.8 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,896.1 | 1,503.5 | 1.93× faster |
| signbit | 1,024 elements | 553.8 | 287.4 | 1.93× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 37,391.3 | 19,401.4 | 1.93× faster |
| greater equal | 1,024 elements | 555.6 | 288.1 | 1.93× faster |
| isclose | 128 × 128, strided int64, broadcast column | 71,088.8 | 36,830.7 | 1.93× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 10,386.9 | 5,381.3 | 1.93× faster |
| concatenate | 1,024 elements | 1,096.9 | 567.6 | 1.93× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,995.0 | 1,029.5 | 1.94× faster |
| 2D vector addition | pre-existing rows | 402.5 | 207.7 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 3,128.2 | 1,614.2 | 1.94× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,386.9 | 715.2 | 1.94× faster |
| 2D equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,909.5 | 1,499.7 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,904.1 | 1,496.7 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 428.0 | 220.3 | 1.94× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 549.7 | 282.8 | 1.94× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,212.0 | 1,137.0 | 1.95× faster |
| Output reuse: subtract **Below 2.0×** | 512 × 3, float64 | 977.1 | 501.0 | 1.95× faster |
| equal | 1,024 elements | 559.6 | 286.7 | 1.95× faster |
| trunc | 1,024 elements | 670.9 | 343.4 | 1.95× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,114.7 | 570.4 | 1.95× faster |
| 2D not equal with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,947.7 | 1,506.4 | 1.96× faster |
| Output reuse: isinf **Below 2.0×** | 512 × 3, float64 | 608.2 | 310.1 | 1.96× faster |
| Output reuse: multiply **Below 2.0×** | 512 × 3, float64 | 989.0 | 504.0 | 1.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,172.1 | 597.2 | 1.96× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 524.7 | 267.3 | 1.96× faster |
| Column-major output: less | 16 × 8, float64, transposed | 539.8 | 274.9 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 294.1 | 149.5 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 436.8 | 221.5 | 1.97× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 604.7 | 306.2 | 1.97× faster |
| integer subtract | 1,024 elements, int64 | 618.0 | 312.6 | 1.98× faster |
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 3,934.3 | 1,988.8 | 1.98× faster |
| less equal | 1,024 elements | 561.6 | 283.7 | 1.98× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 21,800.4 | 11,001.8 | 1.98× faster |
| 2D greater with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,956.9 | 1,490.3 | 1.98× faster |
| cumprod | 1,024 elements | 5,157.1 | 2,597.7 | 1.99× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 557.4 | 280.1 | 1.99× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 623.4 | 313.0 | 1.99× faster |
| 2D less with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 2,980.1 | 1,495.9 | 1.99× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 10,746.2 | 5,390.1 | 1.99× faster |
| integer mod | 3 elements, int64 | 383.3 | 192.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,162.5 | 581.7 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 395.4 | 197.7 | 2.00× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 501.5 | 250.7 | 2.00× faster |
| integer operator.add | 1,024 elements, int64 | 729.8 | 364.7 | 2.00× faster |
| column stack | 1,024 elements | 2,666.7 | 1,332.5 | 2.00× faster |
| add | 1,024 elements | 632.7 | 315.9 | 2.00× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 1,327.2 | 661.4 | 2.01× faster |
| greater | 1,024 elements | 567.5 | 282.7 | 2.01× faster |
| empty like | 3 elements | 283.5 | 141.2 | 2.01× faster |
| Output reuse: signbit | 512 × 3, float64 | 569.7 | 283.6 | 2.01× faster |
| Arguments: interp period | 512 elements | 16,159.3 | 8,042.1 | 2.01× faster |
| integer remainder | 3 elements, int64 | 383.2 | 190.3 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,357.2 | 673.7 | 2.01× faster |
| 2D vector component-wise multiplication | pre-existing rows | 398.7 | 197.8 | 2.02× faster |
| all | 1,024 elements | 2,032.7 | 1,005.7 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,063.3 | 526.0 | 2.02× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,091.6 | 538.9 | 2.03× faster |
| less | 1,024 elements | 583.0 | 287.6 | 2.03× faster |
| Arguments: tobytes order | 512 × 3, float64 | 994.1 | 490.0 | 2.03× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 997.2 | 489.6 | 2.04× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,430.0 | 701.4 | 2.04× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 520.1 | 254.8 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 994.8 | 486.8 | 2.04× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,946.3 | 1,441.0 | 2.04× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,001.5 | 489.8 | 2.04× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 10,273.3 | 5,023.7 | 2.04× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 519.3 | 253.9 | 2.05× faster |
| Output reuse: isfinite | 512 × 3, float64 | 633.4 | 309.4 | 2.05× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 496.4 | 242.0 | 2.05× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 619.6 | 301.6 | 2.05× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 10,294.0 | 5,008.8 | 2.06× faster |
| absolute | 1,024 elements | 610.4 | 296.7 | 2.06× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 511.4 | 248.5 | 2.06× faster |
| abs | 1,024 elements | 611.1 | 296.9 | 2.06× faster |
| ndim | 1,024 elements | 179.4 | 87.1 | 2.06× faster |
| 3D vector component-wise multiplication | pre-existing rows | 406.2 | 197.2 | 2.06× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 16,766.1 | 8,131.6 | 2.06× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 30,823.7 | 14,945.4 | 2.06× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,003.1 | 486.3 | 2.06× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,009.6 | 489.2 | 2.06× faster |
| ndim | 3 elements | 179.8 | 87.1 | 2.06× faster |
| tan | 3 elements | 345.8 | 167.5 | 2.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,369.9 | 662.9 | 2.07× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 3,825.9 | 1,842.9 | 2.08× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 465.5 | 223.5 | 2.08× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 933.3 | 447.8 | 2.08× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,004.0 | 481.3 | 2.09× faster |
| Output reuse: add | 32,768 elements, packed float64 | 13,024.9 | 6,243.6 | 2.09× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.8 | 478.8 | 2.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,062.1 | 507.9 | 2.09× faster |
| 3D vector subtraction | pre-existing rows | 412.2 | 196.9 | 2.09× faster |
| Column-major output: square | 16 × 8, float64, transposed | 527.1 | 251.7 | 2.09× faster |
| arctan2 | 3 elements | 456.9 | 218.0 | 2.10× faster |
| sin | 3 elements | 342.1 | 163.2 | 2.10× faster |
| Array method: flatten | 1,024 elements | 411.2 | 196.1 | 2.10× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 443.6 | 211.5 | 2.10× faster |
| Output reuse: greater | 512 × 3, float64 | 735.0 | 350.3 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,054.4 | 501.2 | 2.10× faster |
| Array method: flatten | 3 elements | 248.2 | 117.9 | 2.11× faster |
| integer floor divide | 3 elements, int64 | 384.0 | 182.4 | 2.11× faster |
| frombuffer | 3 elements | 255.2 | 121.1 | 2.11× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 926.5 | 439.6 | 2.11× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,012.5 | 479.9 | 2.11× faster |
| interp.periodic | 1,024 elements | 38,261.4 | 18,117.3 | 2.11× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 541.3 | 256.3 | 2.11× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,206.1 | 1,043.8 | 2.11× faster |
| integer operator.power | 3 elements, int64 | 392.2 | 185.4 | 2.12× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 569.7 | 269.2 | 2.12× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 479.9 | 226.7 | 2.12× faster |
| frombuffer | 1,024 elements | 253.7 | 119.6 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,313.2 | 1,561.7 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,964.5 | 1,867.8 | 2.12× faster |
| arccos | 3 elements | 337.5 | 159.0 | 2.12× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 927.1 | 435.3 | 2.13× faster |
| where(condition): 1d | 8 elements | 370.2 | 173.7 | 2.13× faster |
| multiply | 1,024 elements | 652.5 | 306.0 | 2.13× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,779.0 | 832.8 | 2.14× faster |
| power | 3 elements | 410.9 | 192.3 | 2.14× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 20,627.4 | 9,646.8 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 475.9 | 222.0 | 2.14× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,026.9 | 478.7 | 2.15× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 20,667.3 | 9,626.7 | 2.15× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,421.3 | 661.7 | 2.15× faster |
| random.uniform | 1,024 elements | 7,928.7 | 3,687.9 | 2.15× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,677.6 | 1,709.0 | 2.15× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,214.6 | 1,955.1 | 2.16× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,191.1 | 552.5 | 2.16× faster |
| Output reuse: greater equal | 512 × 3, float64 | 757.8 | 351.5 | 2.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,218.1 | 1,955.4 | 2.16× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 499.4 | 231.2 | 2.16× faster |
| integer maximum | 1,024 elements, int64 | 774.0 | 357.8 | 2.16× faster |
| Output reuse: add | 1,024 elements, packed float64 | 701.2 | 323.8 | 2.17× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 996.6 | 459.6 | 2.17× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 469.8 | 216.6 | 2.17× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 542.9 | 250.3 | 2.17× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,071.1 | 493.8 | 2.17× faster |
| Array method: copy | 3 elements | 243.9 | 112.4 | 2.17× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 22,534.3 | 10,382.8 | 2.17× faster |
| cos | 3 elements | 354.6 | 163.1 | 2.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,064.4 | 489.0 | 2.18× faster |
| floor divide | 1,024 elements | 8,936.4 | 4,104.6 | 2.18× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 492.4 | 226.1 | 2.18× faster |
| Column-major output: square | 128 × 256, float64, transposed | 10,901.7 | 5,004.3 | 2.18× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 604.3 | 277.3 | 2.18× faster |
| integer greater | 1,024 elements, int64 | 649.1 | 297.8 | 2.18× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 676.8 | 310.5 | 2.18× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 567.4 | 259.7 | 2.18× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,058.1 | 484.1 | 2.19× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,621.6 | 2,111.9 | 2.19× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,630.5 | 1,657.5 | 2.19× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,046.9 | 476.5 | 2.20× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 15,280.5 | 6,947.8 | 2.20× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 565.2 | 256.5 | 2.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,083.5 | 491.7 | 2.20× faster |
| integer greater equal | 1,024 elements, int64 | 655.0 | 296.7 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,979.5 | 1,802.5 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,620.5 | 8,417.5 | 2.21× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 521.7 | 235.8 | 2.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 379.1 | 171.3 | 2.21× faster |
| fromiter | 3 elements | 539.4 | 243.6 | 2.21× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 10,231.8 | 4,620.6 | 2.21× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,080.0 | 487.7 | 2.21× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,130.8 | 1,864.5 | 2.22× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 630.0 | 284.3 | 2.22× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 1,411.4 | 636.9 | 2.22× faster |
| argmax | 1,024 elements | 1,129.1 | 509.4 | 2.22× faster |
| square | 1,024 elements | 651.7 | 294.0 | 2.22× faster |
| integer less | 1,024 elements, int64 | 667.1 | 300.7 | 2.22× faster |
| fmin | 1,024 elements | 781.4 | 352.1 | 2.22× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,081.2 | 486.8 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,495.0 | 8,326.5 | 2.22× faster |
| operator.divmod | 3 elements | 985.4 | 443.3 | 2.22× faster |
| pow | 3 elements | 427.5 | 192.2 | 2.22× faster |
| Output reuse: equal | 16 × 8, float64, column-major input and output | 526.2 | 236.4 | 2.23× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 21,503.4 | 9,654.8 | 2.23× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 7,007.3 | 3,144.6 | 2.23× faster |
| concatenate | 3 elements | 586.1 | 263.0 | 2.23× faster |
| integer divmod | 3 elements, int64 | 939.4 | 421.3 | 2.23× faster |
| Array method: copy | 1,024 elements | 411.2 | 184.4 | 2.23× faster |
| Arguments: transpose axes | 8 × 3, float64 | 467.0 | 209.1 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 8,695.5 | 3,888.0 | 2.24× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,773.9 | 1,686.9 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,643.0 | 3,858.5 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,188.0 | 1,867.5 | 2.24× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,092.9 | 487.2 | 2.24× faster |
| integer less equal | 1,024 elements, int64 | 669.4 | 298.4 | 2.24× faster |
| searchsorted | 1,024 elements | 13,773.5 | 6,138.4 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 17,700.0 | 7,880.5 | 2.25× faster |
| empty like | 1,024 elements | 324.3 | 144.0 | 2.25× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,057.9 | 469.2 | 2.25× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,697.6 | 7,391.2 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 554.5 | 245.3 | 2.26× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 16,735.4 | 7,398.8 | 2.26× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,090.9 | 480.7 | 2.27× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 640.2 | 281.6 | 2.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,557.0 | 1,121.8 | 2.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,101.6 | 483.2 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,099.6 | 481.9 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,127.0 | 7,942.5 | 2.28× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.3 | 482.0 | 2.28× faster |
| floor | 3 elements | 340.2 | 148.9 | 2.28× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,908.9 | 1,710.3 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,113.5 | 7,923.1 | 2.29× faster |
| degrees | 3 elements | 326.8 | 142.6 | 2.29× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,103.6 | 481.2 | 2.29× faster |
| Output reuse: less equal | 16 × 8, float64, column-major input and output | 560.6 | 244.4 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,072.8 | 467.5 | 2.29× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,021.2 | 1,315.7 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 406.4 | 176.9 | 2.30× faster |
| Output reuse: greater | 16 × 8, float64, column-major input and output | 597.0 | 259.8 | 2.30× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,454.5 | 632.5 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,845.5 | 8,194.0 | 2.30× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,073.1 | 466.5 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,536.2 | 1,968.8 | 2.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 614.5 | 266.7 | 2.30× faster |
| rad2deg | 3 elements | 326.8 | 141.7 | 2.31× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 496.1 | 215.1 | 2.31× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,695.5 | 1,600.9 | 2.31× faster |
| radians | 3 elements | 326.7 | 141.5 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,069.2 | 462.5 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 811.2 | 350.7 | 2.31× faster |
| rint | 3 elements | 366.4 | 158.4 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,169.8 | 505.2 | 2.32× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,857.3 | 1,665.6 | 2.32× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,097.6 | 473.4 | 2.32× faster |
| Array method: astype | 3 elements | 330.9 | 142.7 | 2.32× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,549.0 | 7,996.5 | 2.32× faster |
| Output reuse: add | 8 × 3, float64 | 563.6 | 242.4 | 2.33× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 16,798.0 | 7,223.6 | 2.33× faster |
| ceil | 3 elements | 339.1 | 145.8 | 2.33× faster |
| fmax | 1,024 elements | 797.8 | 343.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,014.0 | 1,295.8 | 2.33× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 16,830.3 | 7,234.8 | 2.33× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 468.0 | 200.9 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,580.8 | 1,966.4 | 2.33× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 594.4 | 255.1 | 2.33× faster |
| signbit | 3 elements | 371.6 | 159.3 | 2.33× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,134.0 | 486.1 | 2.33× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 1,317.6 | 564.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 818.5 | 350.2 | 2.34× faster |
| integer minimum | 1,024 elements, int64 | 785.3 | 335.9 | 2.34× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,786.0 | 1,618.0 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,615.7 | 1,972.5 | 2.34× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 31,558.4 | 13,480.4 | 2.34× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,101.3 | 470.0 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,619.6 | 1,969.9 | 2.35× faster |
| Arguments: fromiter count | 8 Python integers | 694.5 | 296.1 | 2.35× faster |
| Column-major output: add | 128 × 256, float64, transposed | 18,932.9 | 8,067.2 | 2.35× faster |
| Output reuse: square | 512 × 3, float64 | 695.9 | 296.5 | 2.35× faster |
| 2D tile | 48 × 64, reps (2, 3) | 9,140.2 | 3,893.8 | 2.35× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,522.0 | 1,074.3 | 2.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 956.3 | 407.2 | 2.35× faster |
| integer add | 1,024 elements, int64 | 729.0 | 309.8 | 2.35× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 31,587.0 | 13,408.7 | 2.36× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 19,015.7 | 8,072.0 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,578.5 | 7,456.5 | 2.36× faster |
| isfinite | 3 elements | 384.6 | 163.1 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 18,264.5 | 7,737.5 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,054.9 | 446.2 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 18,212.9 | 7,693.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,177.3 | 497.2 | 2.37× faster |
| transpose | 16 × 64 | 369.7 | 156.1 | 2.37× faster |
| transpose | 1 × 3 | 368.3 | 155.5 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.7 | 464.6 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,107.7 | 465.2 | 2.38× faster |
| maximum | 1,024 elements | 670.4 | 281.4 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,174.5 | 8,047.5 | 2.38× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 621.6 | 260.6 | 2.39× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 956.1 | 400.7 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,106.9 | 463.8 | 2.39× faster |
| shape | 3 elements | 203.3 | 85.1 | 2.39× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,066.4 | 446.2 | 2.39× faster |
| isnan | 3 elements | 385.8 | 161.3 | 2.39× faster |
| squared distance | 1,024 elements | 1,566.7 | 654.5 | 2.39× faster |
| Output reuse: less equal | 512 × 3, float64 | 733.4 | 305.9 | 2.40× faster |
| integer equal | 1,024 elements, int64 | 575.4 | 239.7 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,964.7 | 1,234.3 | 2.40× faster |
| shape | 1,024 elements | 203.4 | 84.6 | 2.40× faster |
| Output reuse: multiply | 8 × 3, float64 | 564.1 | 234.5 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,099.6 | 456.9 | 2.41× faster |
| Output reuse: subtract | 8 × 3, float64 | 563.2 | 233.8 | 2.41× faster |
| interp.unordered | 3 elements | 791.6 | 328.4 | 2.41× faster |
| reshape | 1,024 elements | 682.7 | 283.2 | 2.41× faster |
| logical and | 3 elements | 374.1 | 155.0 | 2.41× faster |
| hypot | 3 elements | 395.6 | 163.8 | 2.42× faster |
| Arguments: bincount weights | 8 elements | 513.0 | 212.1 | 2.42× faster |
| atleast 1d | 3 elements | 243.6 | 100.7 | 2.42× faster |
| isinf | 3 elements | 386.1 | 159.6 | 2.42× faster |
| deg2rad | 3 elements | 345.7 | 142.9 | 2.42× faster |
| atleast 1d | 1,024 elements | 243.5 | 100.6 | 2.42× faster |
| integer absolute | 1,024 elements, int64 | 627.2 | 259.0 | 2.42× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,435.9 | 592.8 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 743.1 | 306.3 | 2.43× faster |
| Array protocol: unpickle | 3 int64 elements | 2,823.0 | 1,163.6 | 2.43× faster |
| interp | 3 elements | 792.1 | 326.3 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 742.2 | 305.7 | 2.43× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 744.5 | 306.6 | 2.43× faster |
| integer abs | 1,024 elements, int64 | 629.4 | 259.0 | 2.43× faster |
| isnan | 1,024 elements | 583.6 | 240.1 | 2.43× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,686.0 | 1,515.0 | 2.43× faster |
| minimum | 1,024 elements | 683.4 | 280.8 | 2.43× faster |
| Output reuse: equal | 512 × 3, float64 | 746.4 | 306.5 | 2.44× faster |
| 2D vector component-wise division | pre-existing rows | 385.3 | 158.2 | 2.44× faster |
| 3D vector component-wise division | pre-existing rows | 385.7 | 158.1 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,767.5 | 10,150.0 | 2.44× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,791.3 | 733.7 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,074.5 | 7,401.0 | 2.44× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,507.0 | 9,208.5 | 2.44× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,050.5 | 429.8 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,753.0 | 7,262.0 | 2.44× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 22,510.2 | 9,205.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,048.6 | 7,379.0 | 2.45× faster |
| Output reuse: not equal | 512 × 3, float64 | 750.4 | 306.4 | 2.45× faster |
| Output reuse: degrees | 8 × 3, float64 | 348.1 | 142.1 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,433.2 | 1,401.2 | 2.45× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 694.0 | 283.2 | 2.45× faster |
| bitwise invert | 3 elements | 330.1 | 134.7 | 2.45× faster |
| invert | 3 elements | 330.4 | 134.8 | 2.45× faster |
| isscalar | 3 elements | 685.1 | 279.5 | 2.45× faster |
| trunc | 3 elements | 379.9 | 154.9 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,693.8 | 1,505.7 | 2.45× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 591.0 | 240.7 | 2.46× faster |
| fmin.different | 1,024 elements | 756.6 | 307.8 | 2.46× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 22,658.2 | 9,198.3 | 2.46× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,082.9 | 439.3 | 2.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 3,745.0 | 1,519.1 | 2.47× faster |
| where(condition): 1d | 512 elements | 1,428.4 | 579.2 | 2.47× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 37,201.0 | 15,073.1 | 2.47× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,209.4 | 894.8 | 2.47× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,091.3 | 441.9 | 2.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 4,770.4 | 1,931.5 | 2.47× faster |
| Output reuse: less | 512 × 3, float64 | 755.3 | 305.8 | 2.47× faster |
| nanmax | 1,024 elements, finite/NaN | 2,835.3 | 1,147.0 | 2.47× faster |
| atleast 2d | 1,024 elements | 471.4 | 190.6 | 2.47× faster |
| isscalar | 1,024 elements | 686.6 | 277.4 | 2.48× faster |
| clip | 64 × 64, int64, broadcast array bounds | 11,329.7 | 4,576.7 | 2.48× faster |
| where(condition): 2d | 8 × 2 | 659.4 | 266.0 | 2.48× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 1,300.9 | 524.3 | 2.48× faster |
| copysign | 3 elements | 407.8 | 164.2 | 2.48× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 402.1 | 161.9 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 814.0 | 327.7 | 2.48× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 959.3 | 385.1 | 2.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 749.5 | 300.6 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 24,047.0 | 9,634.9 | 2.50× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 582.2 | 233.1 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,955.1 | 1,182.9 | 2.50× faster |
| in-place right shift | 1,024 elements | 1,245.5 | 498.5 | 2.50× faster |
| operator.floordiv | 3 elements | 415.7 | 166.3 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 16,934.6 | 6,766.5 | 2.50× faster |
| integer operator.greater | 1,024 elements, int64 | 724.6 | 289.5 | 2.50× faster |
| Output reuse: greater equal | 16 × 8, float64, column-major input and output | 598.8 | 239.1 | 2.50× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 527.6 | 210.5 | 2.51× faster |
| diagonal | 32 × 32 | 600.1 | 239.4 | 2.51× faster |
| integer operator.multiply | 1,024 elements, int64 | 802.5 | 320.0 | 2.51× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,749.0 | 1,494.9 | 2.51× faster |
| atleast 2d | 3 elements | 479.3 | 191.0 | 2.51× faster |
| logical and | 1,024 elements | 1,615.9 | 643.7 | 2.51× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 4,703.8 | 1,872.5 | 2.51× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,201.2 | 477.8 | 2.51× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 824.1 | 327.5 | 2.52× faster |
| integer operator.less | 1,024 elements, int64 | 731.4 | 290.6 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,352.0 | 10,071.5 | 2.52× faster |
| Output reuse: invert | 512 × 3, int64 | 648.4 | 257.5 | 2.52× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 856.0 | 339.8 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,526.8 | 1,399.7 | 2.52× faster |
| sqrt out | 8 elements | 375.5 | 149.0 | 2.52× faster |
| integer multiply | 1,024 elements, int64 | 759.6 | 301.4 | 2.52× faster |
| diagonal | 1 × 3 | 605.3 | 239.8 | 2.52× faster |
| where | 1,024 elements | 1,726.2 | 683.4 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,123.4 | 2,026.5 | 2.53× faster |
| frombuffer.offset | 1,024 elements | 475.1 | 187.9 | 2.53× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 3,538.4 | 1,398.8 | 2.53× faster |
| integer operator.less equal | 1,024 elements, int64 | 733.7 | 289.8 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,107.9 | 437.4 | 2.53× faster |
| Arguments: astype dtype | 8 × 3, float64 | 364.5 | 143.9 | 2.53× faster |
| integer not equal | 1,024 elements, int64 | 601.2 | 237.3 | 2.53× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 23,407.0 | 9,231.0 | 2.54× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,507.9 | 1,382.3 | 2.54× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,190.0 | 1,255.0 | 2.54× faster |
| count nonzero | 16,384 values, packed bool | 1,024.3 | 402.9 | 2.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,105.4 | 434.6 | 2.54× faster |
| integer operator.greater equal | 1,024 elements, int64 | 735.9 | 289.1 | 2.55× faster |
| array | 3 elements | 345.5 | 135.7 | 2.55× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 750.2 | 294.6 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,549.5 | 9,639.9 | 2.55× faster |
| squeeze | 1 × 3 | 288.8 | 113.4 | 2.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 4,349.7 | 1,707.0 | 2.55× faster |
| bitwise not | 1,024 elements | 532.1 | 208.7 | 2.55× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 22,280.0 | 8,737.0 | 2.55× faster |
| bincount | 3 elements | 372.7 | 146.1 | 2.55× faster |
| unravel index | 3 elements | 789.2 | 309.2 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,563.5 | 612.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,775.6 | 1,477.2 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,440.0 | 6,821.9 | 2.56× faster |
| result type | 1,024 elements | 183.4 | 71.7 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 814.2 | 317.6 | 2.56× faster |
| true divide | 3 elements | 357.4 | 139.4 | 2.56× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 816.6 | 318.1 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,771.7 | 690.0 | 2.57× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,045.0 | 1,184.9 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,126.5 | 438.1 | 2.57× faster |
| frombuffer.offset | 3 elements | 483.0 | 187.8 | 2.57× faster |
| result type | 3 elements | 183.4 | 71.3 | 2.57× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,022.0 | 1,174.0 | 2.57× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 640.2 | 248.3 | 2.58× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,124.8 | 1,987.0 | 2.58× faster |
| squared length | 16,384 values, packed bool | 1,024.2 | 397.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,307.0 | 9,421.5 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,209.0 | 2,019.0 | 2.58× faster |
| fabs | 3 elements | 369.5 | 142.8 | 2.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,770.8 | 684.3 | 2.59× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,230.1 | 1,634.4 | 2.59× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 4,098.6 | 1,583.2 | 2.59× faster |
| bitwise not | 3 elements | 348.6 | 134.5 | 2.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,149.2 | 1,986.3 | 2.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,739.5 | 1,828.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 757.3 | 291.9 | 2.59× faster |
| Output reuse: isnan | 512 × 3, float64 | 578.2 | 222.3 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,825.5 | 1,854.0 | 2.60× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 19,777.7 | 7,595.7 | 2.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,202.8 | 461.5 | 2.61× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,836.5 | 1,470.9 | 2.61× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 37,228.3 | 14,263.3 | 2.61× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 37,319.7 | 14,294.6 | 2.61× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,576.9 | 986.8 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 22,849.5 | 8,748.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 22,221.0 | 8,505.0 | 2.61× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,193.5 | 456.8 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 23,573.0 | 9,018.6 | 2.61× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 833.1 | 318.6 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,182.2 | 451.7 | 2.62× faster |
| flip | 3 elements | 405.9 | 154.9 | 2.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,178.5 | 1,212.0 | 2.62× faster |
| bitwise invert | 1,024 elements | 545.4 | 207.9 | 2.62× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,358.5 | 2,041.5 | 2.62× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 4,221.9 | 1,607.8 | 2.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 4,342.8 | 1,653.7 | 2.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,134.3 | 431.9 | 2.63× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 437.7 | 2.63× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,116.8 | 423.6 | 2.64× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 722.4 | 273.9 | 2.64× faster |
| invert | 1,024 elements | 540.2 | 204.8 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 21,257.0 | 8,050.5 | 2.64× faster |
| nonzero | 3 elements | 514.0 | 194.6 | 2.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,122.7 | 424.7 | 2.64× faster |
| sign | 3 elements | 344.3 | 130.1 | 2.65× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 14,761.7 | 5,574.0 | 2.65× faster |
| nanmin | 1,024 elements, finite/NaN | 2,840.1 | 1,072.3 | 2.65× faster |
| integer abs | 3 elements, int64 | 330.9 | 124.9 | 2.65× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 925.5 | 349.2 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,015.3 | 1,137.2 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 611.1 | 230.4 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,767.1 | 2,927.5 | 2.65× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,142.5 | 430.6 | 2.65× faster |
| flip | 1,024 elements | 405.7 | 152.9 | 2.65× faster |
| count nonzero | 3 elements | 272.9 | 102.8 | 2.65× faster |
| integer operator.absolute | 1,024 elements, int64 | 662.4 | 249.5 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 611.4 | 230.1 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,496.5 | 8,460.5 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 949.5 | 357.0 | 2.66× faster |
| Arguments: tobytes order | 8 × 3, float64 | 382.8 | 143.9 | 2.66× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 631.0 | 237.0 | 2.66× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 3,752.3 | 1,408.5 | 2.66× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,396.5 | 2,021.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 915.7 | 343.0 | 2.67× faster |
| reshape | 3 elements | 693.9 | 259.9 | 2.67× faster |
| fliplr | 1,024 elements | 355.6 | 133.0 | 2.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 704.9 | 263.6 | 2.67× faster |
| in-place power | 3 elements | 431.0 | 161.0 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,032.0 | 1,505.3 | 2.68× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 905.0 | 337.2 | 2.68× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 919.8 | 342.6 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,030.8 | 1,501.3 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,950.5 | 9,279.5 | 2.69× faster |
| Output reuse: sign | 512 × 3, float64 | 1,571.1 | 583.6 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,418.0 | 1,269.6 | 2.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 931.2 | 345.7 | 2.69× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 928.2 | 344.4 | 2.70× faster |
| copysign | 1,024 elements | 1,319.2 | 489.2 | 2.70× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 640.2 | 237.4 | 2.70× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 17,986.6 | 6,667.3 | 2.70× faster |
| divide | 3 elements | 357.5 | 132.5 | 2.70× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 920.5 | 340.8 | 2.70× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,071.5 | 396.7 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,053.2 | 1,499.5 | 2.70× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 935.1 | 345.8 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 949.5 | 351.1 | 2.70× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 18,018.5 | 6,662.6 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 923.8 | 341.2 | 2.71× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 925.8 | 341.9 | 2.71× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 22,990.3 | 8,489.7 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,078.2 | 1,505.3 | 2.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,087.0 | 1,507.5 | 2.71× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 948.9 | 349.8 | 2.71× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 676.0 | 248.9 | 2.72× faster |
| integer negative | 3 elements, int64 | 366.6 | 134.9 | 2.72× faster |
| Output reuse: radians | 8 × 3, float64 | 343.1 | 126.2 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 934.3 | 343.6 | 2.72× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,090.1 | 1,502.0 | 2.72× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,975.5 | 1,459.7 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 954.9 | 350.6 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,716.8 | 1,364.6 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,758.0 | 2,847.5 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,060.8 | 1,489.7 | 2.73× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 945.5 | 346.3 | 2.73× faster |
| integer divide | 3 elements, int64 | 824.1 | 301.8 | 2.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 3,830.2 | 1,401.9 | 2.73× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 8,003.2 | 2,929.2 | 2.73× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 903.7 | 330.3 | 2.74× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,233.0 | 2,276.5 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,614.0 | 8,987.5 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,325.2 | 1,579.1 | 2.74× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,315.0 | 1,210.0 | 2.74× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 949.3 | 346.5 | 2.74× faster |
| Array protocol: pickle | 3 int64 elements | 4,102.7 | 1,494.9 | 2.74× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,101.6 | 1,494.3 | 2.74× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,295.8 | 1,563.9 | 2.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,091.5 | 4,765.6 | 2.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 923.3 | 336.0 | 2.75× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 209,710.9 | 76,228.3 | 2.75× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 4,068.4 | 1,478.8 | 2.75× faster |
| arange | 1,024 elements | 663.2 | 241.0 | 2.75× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,012.9 | 368.0 | 2.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 17,575.3 | 6,384.1 | 2.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 987.4 | 358.5 | 2.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,168.8 | 423.8 | 2.76× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 17,572.5 | 6,370.2 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,237.5 | 1,173.5 | 2.76× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,234.8 | 447.5 | 2.76× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 1,327.3 | 480.5 | 2.76× faster |
| sqrt | 3 elements | 327.7 | 118.6 | 2.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,689.8 | 973.0 | 2.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,995.8 | 1,443.1 | 2.77× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,284.7 | 1,547.1 | 2.77× faster |
| Output reuse: logical not | 8 × 3, float64 | 341.9 | 123.4 | 2.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,811.4 | 1,014.6 | 2.77× faster |
| dot | 1,024 elements | 642.8 | 231.8 | 2.77× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,105.0 | 398.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,231.5 | 2,244.0 | 2.78× faster |
| bitwise or | 1,024 elements | 625.8 | 225.3 | 2.78× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1,132.4 | 407.4 | 2.78× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,141.9 | 410.8 | 2.78× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 206,082.1 | 74,084.5 | 2.78× faster |
| matmul | 1,024 elements | 917.7 | 329.8 | 2.78× faster |
| integer absolute | 3 elements, int64 | 349.4 | 125.5 | 2.78× faster |
| fmax | 3 elements | 438.1 | 157.3 | 2.79× faster |
| Arguments: bincount weights | 512 elements | 1,037.5 | 372.5 | 2.79× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 940.8 | 337.6 | 2.79× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,036.4 | 371.8 | 2.79× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 917.8 | 329.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,410.4 | 1,221.0 | 2.79× faster |
| fliplr | 3 elements | 352.9 | 126.3 | 2.79× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 688.1 | 246.1 | 2.80× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 45,816.8 | 16,385.9 | 2.80× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,971.8 | 704.7 | 2.80× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 916.0 | 327.3 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,207.1 | 1,145.1 | 2.80× faster |
| integer true divide | 3 elements, int64 | 852.8 | 304.4 | 2.80× faster |
| right shift | 1,024 elements | 775.2 | 276.7 | 2.80× faster |
| positive | 3 elements | 334.8 | 119.5 | 2.80× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 411.7 | 146.9 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,235.9 | 1,868.2 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 921.7 | 328.6 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 915.9 | 326.4 | 2.81× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 932.0 | 332.1 | 2.81× faster |
| Output reuse: clip | 512 × 3, float64 | 2,436.6 | 867.7 | 2.81× faster |
| in-place floor divide | 3 elements | 875.5 | 311.5 | 2.81× faster |
| maximum | 3 elements | 401.7 | 142.9 | 2.81× faster |
| bitwise and | 1,024 elements | 625.6 | 222.5 | 2.81× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 209,202.1 | 74,374.7 | 2.81× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,036.4 | 367.8 | 2.82× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 5,094.1 | 1,807.7 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,364.5 | 1,193.5 | 2.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,157.5 | 1,474.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 22,590.0 | 8,006.5 | 2.82× faster |
| integer operator.equal | 1,024 elements, int64 | 657.3 | 232.6 | 2.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,744.9 | 971.1 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 918.6 | 324.9 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,141.7 | 403.7 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,141.9 | 403.6 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 934.6 | 330.1 | 2.83× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 210,328.5 | 74,286.2 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,029.6 | 363.4 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,473.0 | 2,283.0 | 2.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,616.6 | 1,275.5 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 916.6 | 323.1 | 2.84× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,157.2 | 407.9 | 2.84× faster |
| minimum | 3 elements | 402.3 | 141.8 | 2.84× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 215,737.0 | 76,027.5 | 2.84× faster |
| sort | 64 × 64, bool, strided axis 0 | 20,258.2 | 7,137.1 | 2.84× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,458.5 | 2,274.0 | 2.84× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,186.2 | 417.4 | 2.84× faster |
| floor divide | 3 elements | 391.4 | 137.6 | 2.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,707.5 | 1,301.9 | 2.85× faster |
| Arguments: take clip | 512 × 3, float64 | 2,409.1 | 845.6 | 2.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,152.0 | 4,615.5 | 2.85× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,032.5 | 362.1 | 2.85× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 941.5 | 330.1 | 2.85× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 4,060.7 | 1,423.0 | 2.85× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 920.6 | 322.6 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,209.5 | 423.8 | 2.85× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 22,382.7 | 7,840.4 | 2.85× faster |
| integer minimum | 3 elements, int64 | 380.0 | 133.1 | 2.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,704.9 | 945.2 | 2.86× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,158.1 | 404.3 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 675.7 | 235.7 | 2.87× faster |
| Output reuse: vecdot | 8 × 3, float64 | 831.2 | 289.8 | 2.87× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 922.0 | 321.4 | 2.87× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,021.1 | 355.8 | 2.87× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 942.4 | 328.3 | 2.87× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 676.8 | 235.6 | 2.87× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,016.3 | 353.7 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,111.3 | 1,430.4 | 2.87× faster |
| 2D vector absolute value | pre-existing rows | 344.2 | 119.7 | 2.88× faster |
| arange | 3 elements | 354.4 | 123.1 | 2.88× faster |
| logical xor | 1,024 elements | 1,590.7 | 552.2 | 2.88× faster |
| vecdot | 1,024 elements | 802.8 | 278.6 | 2.88× faster |
| integer operator.invert | 3 elements, int64 | 349.3 | 121.1 | 2.88× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,163.2 | 402.9 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,400.5 | 1,524.0 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,015.1 | 1,044.0 | 2.89× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,032.0 | 357.1 | 2.89× faster |
| around.decimals | 3 elements | 2,379.4 | 823.3 | 2.89× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,810.4 | 626.4 | 2.89× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 214,656.6 | 74,228.7 | 2.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,223.5 | 1,460.4 | 2.89× faster |
| ones | 1,024 elements | 1,082.1 | 374.1 | 2.89× faster |
| column stack | 3 elements | 1,645.7 | 568.7 | 2.89× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,514.5 | 522.8 | 2.90× faster |
| hypot | 1,024 elements | 9,087.4 | 3,135.6 | 2.90× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,224.5 | 2,147.5 | 2.90× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 711.8 | 245.5 | 2.90× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 941.0 | 324.2 | 2.90× faster |
| integer positive | 3 elements, int64 | 347.5 | 119.7 | 2.90× faster |
| Output reuse: hypot | 8 × 3, float64 | 729.4 | 251.1 | 2.90× faster |
| absolute | 3 elements | 343.0 | 118.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,727.0 | 1,282.0 | 2.91× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,018.2 | 350.2 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,023.0 | 351.7 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,469.2 | 505.1 | 2.91× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,038.3 | 356.5 | 2.91× faster |
| integer maximum | 3 elements, int64 | 388.9 | 133.5 | 2.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 4,491.8 | 1,540.0 | 2.92× faster |
| negative | 3 elements | 343.6 | 117.7 | 2.92× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,104.4 | 378.3 | 2.92× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,120.0 | 383.5 | 2.92× faster |
| abs | 3 elements | 343.3 | 117.4 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,035.8 | 353.9 | 2.93× faster |
| fmin | 3 elements | 464.3 | 158.6 | 2.93× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,704.5 | 1,265.4 | 2.93× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 476.7 | 162.6 | 2.93× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,041.4 | 355.2 | 2.93× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 939.6 | 320.3 | 2.93× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 709.5 | 241.0 | 2.94× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 477.9 | 162.0 | 2.95× faster |
| operator.xor | 1,024 elements | 700.8 | 237.4 | 2.95× faster |
| Output reuse: round | 512 × 3, float64 | 1,427.4 | 483.4 | 2.95× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 4,683.0 | 1,585.8 | 2.95× faster |
| vstack | 1,024 elements | 2,381.1 | 805.7 | 2.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,245.7 | 1,097.5 | 2.96× faster |
| round.decimals | 3 elements | 2,421.9 | 818.6 | 2.96× faster |
| inner | 1,024 elements | 855.4 | 289.1 | 2.96× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,190.8 | 402.4 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,437.0 | 2,174.5 | 2.96× faster |
| logical not | 3 elements | 336.5 | 113.6 | 2.96× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,050.1 | 354.4 | 2.96× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.7 | 1,159.7 | 2.96× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,363.1 | 1,808.0 | 2.97× faster |
| sign | 1,024 elements | 1,194.7 | 402.6 | 2.97× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,642.5 | 1,225.5 | 2.97× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,421.3 | 1,150.8 | 2.97× faster |
| integer operator.not equal | 1,024 elements, int64 | 690.2 | 232.1 | 2.97× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,516.6 | 1,518.5 | 2.97× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 6,987.1 | 2,348.7 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,770.5 | 1,265.0 | 2.98× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,114.1 | 373.2 | 2.99× faster |
| logical xor | 3 elements | 388.5 | 130.1 | 2.99× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,188.8 | 397.8 | 2.99× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,107.4 | 370.5 | 2.99× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,664.1 | 1,225.0 | 2.99× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,470.9 | 1,159.8 | 2.99× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,487.2 | 1,164.2 | 3.00× faster |
| round.decimals | 1,024 elements | 3,699.6 | 1,235.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,883.4 | 1,628.5 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 4,368.4 | 1,456.7 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,993.5 | 1,331.6 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,482.9 | 1,160.7 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,824.5 | 1,606.5 | 3.00× faster |
| around.decimals | 1,024 elements | 3,732.4 | 1,242.7 | 3.00× faster |
| integer operator.negative | 3 elements, int64 | 369.5 | 122.9 | 3.01× faster |
| logical not | 1,024 elements | 1,081.5 | 359.7 | 3.01× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 990.3 | 329.2 | 3.01× faster |
| diff | 1,024 elements | 2,405.1 | 799.5 | 3.01× faster |
| linspace: dtype=bool | 512 samples | 6,171.4 | 2,051.2 | 3.01× faster |
| argmin | 1,024 elements | 1,134.4 | 377.0 | 3.01× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 696.9 | 231.4 | 3.01× faster |
| operator.matmul | 1,024 elements | 883.5 | 292.9 | 3.02× faster |
| sort | 3 elements, non-monotonic | 829.4 | 274.9 | 3.02× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,027.8 | 672.0 | 3.02× faster |
| linspace: dtype=int64 | 512 samples | 6,842.9 | 2,264.6 | 3.02× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 4,197.9 | 1,387.8 | 3.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 4,245.4 | 1,403.3 | 3.03× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,483.8 | 1,150.7 | 3.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,177.2 | 1,706.8 | 3.03× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 4,320.9 | 1,424.0 | 3.03× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,086.5 | 1,676.3 | 3.03× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1,788.9 | 589.5 | 3.03× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 495.0 | 163.1 | 3.03× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 623.3 | 205.3 | 3.04× faster |
| 3D vector absolute value | pre-existing rows | 360.1 | 118.3 | 3.04× faster |
| integer operator.absolute | 3 elements, int64 | 350.4 | 115.1 | 3.04× faster |
| Output reuse: sign | 8 × 3, float64 | 348.9 | 114.6 | 3.04× faster |
| copy | 3 elements | 428.2 | 140.5 | 3.05× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,166.4 | 382.7 | 3.05× faster |
| operator.right shift | 1,024 elements | 827.3 | 271.0 | 3.05× faster |
| where(condition): 2d | 512 × 2 | 5,478.1 | 1,793.7 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,090.1 | 356.9 | 3.05× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,103.0 | 360.9 | 3.06× faster |
| in-place power | 1,024 elements | 811.5 | 265.5 | 3.06× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,194.4 | 390.0 | 3.06× faster |
| diag | 3 elements | 1,067.0 | 347.8 | 3.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,510.3 | 1,143.3 | 3.07× faster |
| Output reuse: signbit | 8 × 3, float64 | 321.9 | 104.8 | 3.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,169.1 | 1,356.7 | 3.07× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 23,391.8 | 7,605.5 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,112.4 | 361.1 | 3.08× faster |
| squared length | 1,024 elements | 711.0 | 230.6 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 620.7 | 201.3 | 3.08× faster |
| Array protocol: contains | 1,024 int64 elements | 1,773.2 | 574.1 | 3.09× faster |
| integer equal | 3 elements, int64 | 364.6 | 118.0 | 3.09× faster |
| Output reuse: floor | 8 × 3, float64 | 329.7 | 106.7 | 3.09× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,118.3 | 361.7 | 3.09× faster |
| Arguments: unique equal nan | 512 elements | 10,982.1 | 3,551.6 | 3.09× faster |
| ptp | 1,024 elements | 2,472.2 | 799.4 | 3.09× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 3,583.4 | 1,158.5 | 3.09× faster |
| integer power | 3 elements, int64 | 363.8 | 117.6 | 3.09× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,104.4 | 357.0 | 3.09× faster |
| Output reuse: divmod | 512 × 3, float64 | 14,827.3 | 4,791.0 | 3.09× faster |
| integer less equal | 3 elements, int64 | 364.4 | 117.7 | 3.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,030.5 | 978.7 | 3.10× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 925.6 | 298.8 | 3.10× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,283.7 | 2,996.8 | 3.10× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,252.7 | 1,372.5 | 3.10× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,202.1 | 1,354.1 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,106.2 | 356.2 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 11,201.0 | 3,606.0 | 3.11× faster |
| Output reuse: floor divide | 512 × 3, float64 | 13,607.9 | 4,380.5 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,937.5 | 3,842.5 | 3.11× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 3,563.8 | 1,146.9 | 3.11× faster |
| bool | scalar 3 | 259.8 | 83.6 | 3.11× faster |
| bool | scalar 1,024 | 259.6 | 83.5 | 3.11× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 367.8 | 118.2 | 3.11× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 747.6 | 240.1 | 3.11× faster |
| integer operator.true divide | 3 elements, int64 | 853.2 | 273.9 | 3.12× faster |
| copy | 1,024 elements | 671.0 | 215.1 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 12,095.0 | 3,876.5 | 3.12× faster |
| Output reuse: sqrt | 8 × 3, float64 | 315.5 | 101.1 | 3.12× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,462.9 | 788.8 | 3.12× faster |
| flatnonzero | 3 elements | 880.0 | 281.7 | 3.12× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,305.5 | 417.8 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,940.4 | 1,260.5 | 3.13× faster |
| array equal | 1,024 elements | 1,618.1 | 517.3 | 3.13× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,085.7 | 346.6 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,241.2 | 1,673.2 | 3.13× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,561.5 | 1,135.5 | 3.14× faster |
| logical or | 3 elements | 392.6 | 125.0 | 3.14× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,091.6 | 347.4 | 3.14× faster |
| ix  | 1,024 elements | 1,920.2 | 611.1 | 3.14× faster |
| greater equal | 3 elements | 379.4 | 120.7 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,047.5 | 3,514.5 | 3.14× faster |
| integer less | 3 elements, int64 | 365.0 | 116.1 | 3.14× faster |
| broadcast arrays | 3 elements | 1,132.7 | 360.1 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,917.0 | 3,466.0 | 3.15× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,174.6 | 3.15× faster |
| isneginf | 1,024 elements | 1,774.0 | 563.0 | 3.15× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 949.3 | 301.2 | 3.15× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 39,978.3 | 12,676.8 | 3.15× faster |
| less equal | 3 elements | 378.1 | 119.8 | 3.16× faster |
| integer not equal | 3 elements, int64 | 363.9 | 115.3 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,186.1 | 375.6 | 3.16× faster |
| random.rand | 3 elements | 561.2 | 177.7 | 3.16× faster |
| Output reuse: isnan | 8 × 3, float64 | 335.1 | 106.1 | 3.16× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,274.5 | 403.5 | 3.16× faster |
| 3D vector unary plus | pre-existing rows | 356.7 | 112.8 | 3.16× faster |
| remainder | 3 elements | 392.8 | 124.1 | 3.17× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,092.5 | 1,292.0 | 3.17× faster |
| bitwise xor | 1,024 elements | 713.1 | 225.1 | 3.17× faster |
| Output reuse: rint | 8 × 3, float64 | 317.1 | 99.9 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,991.0 | 3,775.5 | 3.18× faster |
| diag | 32 elements | 1,408.3 | 443.1 | 3.18× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,054.2 | 331.6 | 3.18× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,115.1 | 350.6 | 3.18× faster |
| Array method: prod | 3 elements | 634.8 | 199.4 | 3.18× faster |
| broadcast arrays | 1,024 elements | 1,133.5 | 356.0 | 3.18× faster |
| integer operator.invert | 1,024 elements, int64 | 596.2 | 187.2 | 3.18× faster |
| bitwise xor | 3 elements | 367.5 | 115.3 | 3.19× faster |
| bitwise or | 3 elements | 372.0 | 116.7 | 3.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,455.4 | 1,710.1 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 12,258.0 | 3,842.1 | 3.19× faster |
| squared length | 128 values, packed bool | 251.1 | 78.7 | 3.19× faster |
| greater | 3 elements | 379.5 | 118.9 | 3.19× faster |
| linspace: dtype=float64 | 512 samples | 5,531.2 | 1,731.1 | 3.20× faster |
| Output reuse: ceil | 8 × 3, float64 | 328.9 | 102.8 | 3.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,473.9 | 1,710.5 | 3.20× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,020.1 | 1,256.0 | 3.20× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,866.0 | 1,518.0 | 3.21× faster |
| integer positive | 1,024 elements, int64 | 601.1 | 187.3 | 3.21× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 11,047.5 | 3,437.5 | 3.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,929.5 | 1,222.5 | 3.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,534.9 | 788.2 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,713.5 | 1,152.5 | 3.22× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 11,200.5 | 3,473.0 | 3.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,798.0 | 1,485.5 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 11,082.0 | 3,422.5 | 3.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,259.1 | 7,787.1 | 3.24× faster |
| eye | 2 × 2 | 1,074.7 | 330.8 | 3.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,680.3 | 1,132.2 | 3.25× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,491.4 | 458.8 | 3.25× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,396.6 | 1,659.4 | 3.25× faster |
| ix  | 3 elements | 1,923.1 | 590.9 | 3.25× faster |
| integer pow | 3 elements, int64 | 382.8 | 117.6 | 3.26× faster |
| not equal | 3 elements | 388.7 | 119.3 | 3.26× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,007.4 | 922.8 | 3.26× faster |
| Arguments: searchsorted right | 512 elements | 973.2 | 298.5 | 3.26× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,614.9 | 1,414.4 | 3.26× faster |
| bitwise and | 3 elements | 378.3 | 115.8 | 3.27× faster |
| Output reuse: invert | 8 × 3, int64 | 319.0 | 97.5 | 3.27× faster |
| equal | 3 elements | 396.7 | 121.2 | 3.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,337.7 | 1,018.6 | 3.28× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,530.0 | 7,782.6 | 3.28× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 951.4 | 289.6 | 3.29× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 963.6 | 293.3 | 3.29× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,483.3 | 451.4 | 3.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,595.3 | 1,397.8 | 3.29× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,715.9 | 1,130.3 | 3.29× faster |
| array equiv | 1,024 elements | 1,959.5 | 595.8 | 3.29× faster |
| 2D vector unary plus | pre-existing rows | 374.5 | 113.7 | 3.29× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 2,332.2 | 707.5 | 3.30× faster |
| integer add | 3 elements, int64 | 363.0 | 110.1 | 3.30× faster |
| integer operator.positive | 3 elements, int64 | 368.1 | 111.5 | 3.30× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 60,511.4 | 18,327.8 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,534.3 | 464.3 | 3.30× faster |
| integer subtract | 3 elements, int64 | 362.3 | 109.5 | 3.31× faster |
| Output reuse: abs | 8 × 3, float64 | 331.3 | 100.1 | 3.31× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,154.2 | 1,254.8 | 3.31× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,141.0 | 948.2 | 3.31× faster |
| trace | 32 × 32 | 970.6 | 292.8 | 3.31× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,513.0 | 1,361.0 | 3.32× faster |
| distance | 1,024 elements | 2,379.0 | 717.3 | 3.32× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,096.7 | 330.6 | 3.32× faster |
| cumsum | 1,024 elements | 3,938.2 | 1,185.8 | 3.32× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 1,201.2 | 361.6 | 3.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,334.1 | 7,921.5 | 3.32× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 10,530.5 | 3,167.5 | 3.32× faster |
| ones like | 1,024 elements | 1,387.6 | 417.0 | 3.33× faster |
| right shift | 3 elements | 366.7 | 110.1 | 3.33× faster |
| 2D vector negation | pre-existing rows | 363.8 | 109.1 | 3.33× faster |
| integer greater equal | 3 elements, int64 | 385.2 | 115.5 | 3.34× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,857.6 | 1,155.8 | 3.34× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 11,403.5 | 3,415.5 | 3.34× faster |
| variable-count repeat | 512 elements, float64, contiguous | 14,922.9 | 4,467.5 | 3.34× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 11,346.5 | 3,396.5 | 3.34× faster |
| Output reuse: isinf | 8 × 3, float64 | 337.8 | 101.1 | 3.34× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,223.6 | 1,262.9 | 3.34× faster |
| Output reuse: isfinite | 8 × 3, float64 | 336.9 | 100.6 | 3.35× faster |
| Arguments: take wrap | 8 × 3, float64 | 957.7 | 285.9 | 3.35× faster |
| left shift | 1,024 elements | 713.8 | 212.8 | 3.35× faster |
| mod | 3 elements | 410.2 | 122.2 | 3.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,357.5 | 1,298.0 | 3.36× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,292.5 | 385.0 | 3.36× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 3,610.4 | 1,075.1 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,786.5 | 3,807.5 | 3.36× faster |
| integer greater | 3 elements, int64 | 384.9 | 114.4 | 3.36× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,193.7 | 948.8 | 3.37× faster |
| full like | 1,024 elements | 1,179.6 | 350.2 | 3.37× faster |
| in-place left shift | 1,024 elements | 1,151.0 | 341.4 | 3.37× faster |
| Output reuse: negative | 8 × 3, float64 | 332.6 | 98.6 | 3.37× faster |
| less | 3 elements | 396.9 | 117.6 | 3.38× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 1,170.5 | 346.7 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 10,413.0 | 3,084.0 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 13,027.0 | 3,855.0 | 3.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,893.1 | 560.1 | 3.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 11,354.0 | 3,358.5 | 3.38× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,804.0 | 3,785.9 | 3.38× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,522.4 | 450.1 | 3.38× faster |
| variable-count repeat | 512 elements, int64, contiguous | 14,918.5 | 4,410.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,074.0 | 1,204.0 | 3.38× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,052.4 | 901.4 | 3.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 11,579.9 | 3,419.5 | 3.39× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 538.2 | 158.9 | 3.39× faster |
| Array method: prod | 1,024 elements | 1,735.3 | 512.1 | 3.39× faster |
| Array protocol: reversed | 1,024 int64 elements | 26,655.0 | 7,865.7 | 3.39× faster |
| diff | 3 elements | 1,754.3 | 517.5 | 3.39× faster |
| rollaxis | 16 × 64 | 617.6 | 182.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 10,579.0 | 3,114.5 | 3.40× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 717.5 | 211.1 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 10,698.0 | 3,145.5 | 3.40× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,534.0 | 4,565.5 | 3.40× faster |
| integer multiply | 3 elements, int64 | 382.8 | 112.5 | 3.40× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 3,929.3 | 1,154.4 | 3.40× faster |
| vstack | 3 elements | 1,754.7 | 515.2 | 3.41× faster |
| Output reuse: positive | 8 × 3, float64 | 329.5 | 96.7 | 3.41× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,378.1 | 404.0 | 3.41× faster |
| fmin.different | 3 elements | 420.4 | 123.2 | 3.41× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 525.6 | 154.0 | 3.41× faster |
| Arguments: take clip | 8 × 3, float64 | 948.7 | 277.9 | 3.41× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,501.9 | 4,526.5 | 3.42× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 525.9 | 153.4 | 3.43× faster |
| full | 1,024 elements | 1,037.3 | 302.3 | 3.43× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,305.0 | 1,252.0 | 3.44× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 75,956.0 | 22,077.4 | 3.44× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 302.2 | 87.7 | 3.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,553.0 | 1,320.5 | 3.45× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,181.0 | 342.0 | 3.45× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 27,865.5 | 8,067.7 | 3.45× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 1,217.3 | 352.4 | 3.45× faster |
| hstack | 1,024 elements | 1,849.7 | 535.0 | 3.46× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 5,444.7 | 1,574.4 | 3.46× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 18,245.8 | 5,274.0 | 3.46× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 76,571.5 | 22,112.2 | 3.46× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 4,014.7 | 1,158.6 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,249.0 | 1,800.0 | 3.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,459.5 | 1,281.0 | 3.48× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 305.2 | 87.6 | 3.48× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 44,701.9 | 12,828.9 | 3.48× faster |
| eye | 32 × 32 | 1,491.9 | 427.9 | 3.49× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 29,223.1 | 8,374.8 | 3.49× faster |
| left shift | 3 elements | 374.0 | 106.9 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,538.5 | 1,296.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 10,666.0 | 3,045.1 | 3.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 306.2 | 87.4 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 10,409.0 | 2,970.9 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,651.4 | 1,327.5 | 3.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,903.9 | 542.9 | 3.51× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,407.1 | 401.1 | 3.51× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 299.3 | 85.3 | 3.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 13,244.0 | 3,774.5 | 3.51× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,757.0 | 1,070.6 | 3.51× faster |
| Array method: sum | 1,024 elements | 775.2 | 220.5 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,755.0 | 1,352.5 | 3.52× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 309.6 | 88.0 | 3.52× faster |
| 3D vector negation | pre-existing rows | 383.3 | 108.9 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,483.5 | 1,273.0 | 3.52× faster |
| trace | 1 × 3 | 955.5 | 271.1 | 3.52× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,322.2 | 1,506.2 | 3.53× faster |
| rollaxis | 1 × 3 | 619.8 | 175.4 | 3.53× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,760.6 | 1,064.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,848.5 | 1,369.5 | 3.54× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 963.7 | 271.9 | 3.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,616.6 | 1,301.0 | 3.55× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 1,306.5 | 368.0 | 3.55× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,866.4 | 1,088.4 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,172.5 | 1,735.0 | 3.56× faster |
| integer operator.positive | 1,024 elements, int64 | 653.3 | 183.4 | 3.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,380.4 | 1,506.6 | 3.57× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,375.7 | 1,503.9 | 3.57× faster |
| isposinf | 1,024 elements | 2,239.0 | 626.3 | 3.57× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 313.5 | 87.6 | 3.58× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,804.4 | 503.8 | 3.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,484.4 | 1,251.1 | 3.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,657.5 | 1,298.0 | 3.59× faster |
| linspace: endpoint=False | 512 samples | 4,496.1 | 1,252.8 | 3.59× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 3,936.9 | 1,095.7 | 3.59× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 16,085.5 | 4,473.4 | 3.60× faster |
| Output reuse: fabs | 8 × 3, float64 | 346.7 | 96.4 | 3.60× faster |
| intp | scalar 3 | 293.7 | 81.6 | 3.60× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,385.8 | 1,495.4 | 3.60× faster |
| linspace: retstep=True | 512 samples | 5,160.4 | 1,429.7 | 3.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,517.6 | 1,250.0 | 3.61× faster |
| int64 | scalar 3 | 293.5 | 81.2 | 3.61× faster |
| intp | scalar 1,024 | 293.7 | 81.2 | 3.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,398.5 | 1,215.6 | 3.62× faster |
| stack | 1,024 elements | 2,507.8 | 693.0 | 3.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,467.0 | 957.7 | 3.62× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,919.6 | 530.2 | 3.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,479.4 | 1,237.0 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 12,287.0 | 3,392.6 | 3.62× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,208.4 | 333.5 | 3.62× faster |
| integer operator.equal | 3 elements, int64 | 393.9 | 108.6 | 3.63× faster |
| Output reuse: fmin | 8 × 3, float64 | 579.0 | 159.6 | 3.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,488.0 | 1,236.6 | 3.63× faster |
| int64 | scalar 1,024 | 293.4 | 80.8 | 3.63× faster |
| cross | 1,024 × 3 | 23,497.8 | 6,470.1 | 3.63× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,080.0 | 297.0 | 3.64× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 12,300.5 | 3,381.5 | 3.64× faster |
| Arguments: take wrap | 512 × 3, float64 | 3,097.3 | 849.8 | 3.64× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 31,947.7 | 8,755.8 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 12,323.0 | 3,373.5 | 3.65× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 200,453.8 | 54,824.7 | 3.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 12,524.0 | 3,419.5 | 3.66× faster |
| Array method: min | 3 elements | 553.4 | 151.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,844.0 | 1,321.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 19,513.1 | 5,308.3 | 3.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,278.7 | 1,435.4 | 3.68× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 961.3 | 261.3 | 3.68× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 199,188.8 | 54,098.0 | 3.68× faster |
| integer operator.less | 3 elements, int64 | 394.6 | 106.6 | 3.70× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 966.1 | 260.9 | 3.70× faster |
| array equal | 3 elements | 1,237.1 | 333.7 | 3.71× faster |
| Array method: max | 3 elements | 557.6 | 150.4 | 3.71× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 3,831.9 | 1,032.8 | 3.71× faster |
| operator.left shift | 1,024 elements | 776.3 | 209.2 | 3.71× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,141.6 | 307.4 | 3.71× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,374.1 | 369.9 | 3.71× faster |
| Output reuse: fmax | 8 × 3, float64 | 577.1 | 155.2 | 3.72× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 7,943.6 | 2,132.4 | 3.73× faster |
| integer operator.not equal | 3 elements, int64 | 394.2 | 105.7 | 3.73× faster |
| integer operator.greater | 3 elements, int64 | 394.9 | 105.7 | 3.74× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,359.6 | 1,166.0 | 3.74× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,039.0 | 1,347.5 | 3.74× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,096.1 | 1,630.0 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,340.8 | 1,160.6 | 3.74× faster |
| array equiv | 3 elements | 1,545.4 | 413.0 | 3.74× faster |
| argwhere | 1,024 elements | 5,108.0 | 1,364.3 | 3.74× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 3,586.2 | 957.3 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,343.8 | 1,159.2 | 3.75× faster |
| count nonzero | 128 values, packed bool | 251.5 | 67.1 | 3.75× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 33,503.3 | 8,927.5 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,171.6 | 312.1 | 3.75× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 62,499.3 | 16,648.9 | 3.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,366.6 | 1,163.0 | 3.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,499.0 | 399.0 | 3.76× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,188.7 | 316.3 | 3.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,368.0 | 1,162.0 | 3.76× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.7 | 1,163.4 | 3.76× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 62,674.1 | 16,649.1 | 3.76× faster |
| Array protocol: iter | 1,024 int64 elements | 29,024.0 | 7,702.0 | 3.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,336.9 | 1,411.9 | 3.78× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 961.1 | 254.2 | 3.78× faster |
| 2D vector addition | indexed row, tuple as right operand | 831.4 | 219.1 | 3.79× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,206.7 | 844.9 | 3.80× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,126.5 | 1,612.0 | 3.80× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 18,950.9 | 4,985.8 | 3.80× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,337.9 | 351.0 | 3.81× faster |
| linalg.norm | 1,024 elements | 1,210.6 | 317.4 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 815.8 | 213.3 | 3.82× faster |
| outer | 1,024 elements | 11,612.5 | 3,035.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,045.0 | 1,317.0 | 3.83× faster |
| around | 1,024 elements | 1,386.4 | 361.6 | 3.83× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,342.4 | 349.8 | 3.84× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 3,611.1 | 940.9 | 3.84× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,051.3 | 273.1 | 3.85× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,342.0 | 1,386.8 | 3.85× faster |
| 2D vector addition | indexed row, tuple as left operand | 833.2 | 216.2 | 3.85× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 19,972.6 | 5,181.5 | 3.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 832.8 | 215.8 | 3.86× faster |
| clip | 16 × 16, int64, broadcast array bounds | 3,240.5 | 839.3 | 3.86× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,210.5 | 571.7 | 3.87× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,186.8 | 306.9 | 3.87× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,958.1 | 506.2 | 3.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,631.2 | 2,488.2 | 3.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,374.0 | 1,388.1 | 3.87× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 832.7 | 215.0 | 3.87× faster |
| integer operator.less equal | 3 elements, int64 | 412.5 | 106.5 | 3.87× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,317.2 | 339.9 | 3.88× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 898.4 | 231.8 | 3.88× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,340.6 | 345.2 | 3.88× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 48,417.8 | 12,465.6 | 3.88× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 6,938.1 | 1,784.5 | 3.89× faster |
| integer operator.subtract | 3 elements, int64 | 390.0 | 100.2 | 3.89× faster |
| operator.xor | 3 elements | 402.9 | 103.0 | 3.91× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 906.5 | 231.5 | 3.92× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,417.5 | 1,638.5 | 3.92× faster |
| Output reuse: sum | 512 × 3, float64 | 8,935.6 | 2,280.1 | 3.92× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 41,522.5 | 10,590.6 | 3.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,818.0 | 1,226.5 | 3.93× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 1,023.9 | 260.5 | 3.93× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,826.5 | 464.6 | 3.93× faster |
| integer operator.multiply | 3 elements, int64 | 393.6 | 100.1 | 3.93× faster |
| 3D vector addition | indexed row, tuple as right operand | 864.9 | 219.9 | 3.93× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 5,737.0 | 1,457.3 | 3.94× faster |
| integer operator.bitwise and | 3 elements, int64 | 398.5 | 101.1 | 3.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 3,785.4 | 960.2 | 3.94× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,056.5 | 267.6 | 3.95× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 853.2 | 216.0 | 3.95× faster |
| integer operator.greater equal | 3 elements, int64 | 423.9 | 107.3 | 3.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,975.1 | 1,257.5 | 3.96× faster |
| Array method: any | 3 elements | 1,222.3 | 308.9 | 3.96× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,186.5 | 804.5 | 3.96× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,070.4 | 269.4 | 3.97× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,013.0 | 757.7 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,239.0 | 562.5 | 3.98× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 7,615.4 | 1,913.0 | 3.98× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,288.5 | 1,578.5 | 3.98× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 854.8 | 214.4 | 3.99× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 3,871.5 | 970.6 | 3.99× faster |
| ravel multi index | 3 elements | 1,060.3 | 265.5 | 3.99× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 2,774.2 | 694.3 | 4.00× faster |
| identity | 2 × 2 | 1,417.3 | 354.0 | 4.00× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 866.9 | 216.4 | 4.01× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,486.0 | 3,116.0 | 4.01× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,928.8 | 481.3 | 4.01× faster |
| 3D vector addition | indexed row, tuple as left operand | 866.5 | 216.2 | 4.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,430.9 | 5,346.0 | 4.01× faster |
| operator.right shift | 3 elements | 398.6 | 99.2 | 4.02× faster |
| Arguments: index range | 512 × 3, float64 | 27,038.8 | 6,724.9 | 4.02× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 864.5 | 214.4 | 4.03× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 3,895.2 | 965.7 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 870.9 | 215.8 | 4.04× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 501.4 | 124.2 | 4.04× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 3,839.1 | 950.5 | 4.04× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,206.8 | 545.8 | 4.04× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 938.3 | 231.6 | 4.05× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 3,644.6 | 899.3 | 4.05× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,448.0 | 604.0 | 4.05× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,772.2 | 683.5 | 4.06× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,234.2 | 304.2 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,367.5 | 1,815.4 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,151.0 | 1,762.0 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,349.5 | 578.6 | 4.06× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 842.1 | 206.6 | 4.08× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,952.1 | 478.7 | 4.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,387.5 | 5,244.0 | 4.08× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,751.0 | 919.5 | 4.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 19,464.7 | 4,768.9 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,192.7 | 292.2 | 4.08× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,493.0 | 1,589.2 | 4.09× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,257.0 | 552.0 | 4.09× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,199.6 | 293.3 | 4.09× faster |
| rad2deg | 1,024 elements | 1,753.2 | 428.6 | 4.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 881.5 | 215.4 | 4.09× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 2,987.3 | 729.2 | 4.10× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,173.0 | 286.1 | 4.10× faster |
| integer operator.add | 3 elements, int64 | 411.8 | 100.4 | 4.10× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,060.1 | 1,233.0 | 4.10× faster |
| clip | 1,024 elements | 2,293.8 | 558.9 | 4.10× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 8,061.5 | 1,963.5 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 852.8 | 207.7 | 4.11× faster |
| squared length | 128 values, stepped bool | 285.9 | 69.6 | 4.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,490.1 | 606.0 | 4.11× faster |
| Output reuse: copysign | 8 × 3, float64 | 554.7 | 134.8 | 4.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,680.0 | 893.4 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,219.7 | 296.1 | 4.12× faster |
| integer operator.bitwise or | 3 elements, int64 | 415.7 | 100.9 | 4.12× faster |
| round | 1,024 elements | 1,315.0 | 319.1 | 4.12× faster |
| Array protocol: iter | 3 int64 elements | 572.9 | 139.0 | 4.12× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,354.0 | 570.4 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,275.9 | 550.5 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 865.6 | 209.3 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,192.5 | 529.9 | 4.14× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,670.1 | 403.6 | 4.14× faster |
| logical or | 1,024 elements | 1,612.9 | 389.7 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,288.0 | 552.5 | 4.14× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,623.1 | 391.8 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,266.5 | 547.0 | 4.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,104.5 | 5,334.6 | 4.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,965.0 | 5,300.4 | 4.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,146.1 | 1,241.5 | 4.15× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,079.0 | 1,225.0 | 4.15× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 6,924.9 | 1,668.0 | 4.15× faster |
| degrees | 1,024 elements | 1,762.7 | 424.4 | 4.15× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,354.0 | 566.0 | 4.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 923.2 | 221.9 | 4.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,159.3 | 278.6 | 4.16× faster |
| Arguments: fromiter count | 512 Python integers | 10,238.7 | 2,459.8 | 4.16× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,251.5 | 540.5 | 4.17× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,211.8 | 1,251.1 | 4.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,256.5 | 541.5 | 4.17× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,136.2 | 272.4 | 4.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 7,967.5 | 1,908.5 | 4.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,160.0 | 1,235.5 | 4.18× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,052.5 | 1,928.0 | 4.18× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 5,227.3 | 1,251.2 | 4.18× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,151.7 | 275.3 | 4.18× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 932.7 | 222.9 | 4.18× faster |
| Output reuse: argmin | 8 × 3, float64 | 865.5 | 206.8 | 4.19× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,398.5 | 571.9 | 4.19× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,499.3 | 834.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,413.5 | 575.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,171.5 | 279.1 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,396.5 | 570.4 | 4.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,197.1 | 284.5 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 27,146.6 | 6,451.5 | 4.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,210.6 | 287.6 | 4.21× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,410.0 | 572.0 | 4.21× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 8,120.0 | 1,925.5 | 4.22× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 5,230.3 | 1,239.5 | 4.22× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,144.0 | 271.1 | 4.22× faster |
| Output reuse: argmax | 8 × 3, float64 | 873.1 | 206.9 | 4.22× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,203.0 | 285.0 | 4.22× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,172.3 | 277.7 | 4.22× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,251.5 | 5,034.0 | 4.22× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 26,678.7 | 6,316.6 | 4.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,125.5 | 1,213.5 | 4.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 3,587.6 | 847.8 | 4.23× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 935.6 | 221.0 | 4.23× faster |
| amin | 1,024 elements | 1,476.5 | 348.7 | 4.23× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,198.5 | 282.7 | 4.24× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,721.5 | 5,118.5 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,372.4 | 558.0 | 4.25× faster |
| positive | 1,024 elements | 823.4 | 193.6 | 4.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,320.5 | 545.5 | 4.25× faster |
| Output reuse: minimum | 8 × 3, float64 | 575.0 | 135.1 | 4.26× faster |
| operator.left shift | 3 elements | 419.0 | 98.4 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,263.5 | 531.0 | 4.26× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 631,285.2 | 148,026.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,335.0 | 547.5 | 4.26× faster |
| divmod | 3 elements | 938.7 | 220.1 | 4.26× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 4,917.5 | 1,153.0 | 4.26× faster |
| Arguments: searchsorted right | 8 elements | 970.9 | 227.5 | 4.27× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 4,920.0 | 1,152.3 | 4.27× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 7,205.2 | 1,685.4 | 4.28× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,220.3 | 519.1 | 4.28× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 921.3 | 215.1 | 4.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,215.3 | 283.7 | 4.28× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 4,713.5 | 1,099.7 | 4.29× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,447.8 | 1,735.4 | 4.29× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,275.5 | 4,956.5 | 4.29× faster |
| identity | 32 × 32 | 1,929.7 | 449.2 | 4.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,183.9 | 5,160.0 | 4.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,028.5 | 1,169.5 | 4.30× faster |
| full like | 3 elements | 920.3 | 213.9 | 4.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 5,279.6 | 1,225.5 | 4.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,714.6 | 1,093.8 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 4,906.6 | 1,138.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 4,968.0 | 1,151.0 | 4.32× faster |
| fromiter | 1,024 elements | 19,824.3 | 4,589.1 | 4.32× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 3,061.0 | 708.5 | 4.32× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,051.5 | 1,168.0 | 4.32× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,517.0 | 1,274.5 | 4.33× faster |
| Output reuse: maximum | 8 × 3, float64 | 578.9 | 133.7 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,571.0 | 1,285.0 | 4.34× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,168.7 | 269.4 | 4.34× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,194.4 | 275.1 | 4.34× faster |
| Arguments: diff order axis | 8 × 3, float64 | 3,719.8 | 855.1 | 4.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,780.5 | 869.0 | 4.35× faster |
| interp | 1,024 elements | 7,351.3 | 1,688.2 | 4.35× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,022.3 | 234.6 | 4.36× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,225.5 | 510.5 | 4.36× faster |
| amax | 1,024 elements | 1,455.3 | 333.8 | 4.36× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,460.5 | 564.0 | 4.36× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,883.5 | 1,806.9 | 4.36× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,136.0 | 260.3 | 4.36× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,486.5 | 569.5 | 4.37× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 5,092.5 | 1,166.0 | 4.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 928.4 | 212.4 | 4.37× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 76,782.8 | 17,564.8 | 4.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,207.5 | 504.9 | 4.37× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 929.6 | 211.9 | 4.39× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,489.1 | 566.0 | 4.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,644.0 | 1,508.9 | 4.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,109.5 | 1,160.0 | 4.40× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 8,475.0 | 1,923.6 | 4.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,435.9 | 552.5 | 4.41× faster |
| full | 3 elements | 748.9 | 169.7 | 4.41× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,664.0 | 1,507.7 | 4.42× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,392.1 | 541.2 | 4.42× faster |
| take | 1,024 elements | 2,327.6 | 526.3 | 4.42× faster |
| in-place bitwise and | 1,024 elements | 1,097.5 | 248.0 | 4.43× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,518.5 | 1,245.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 5,315.5 | 1,199.0 | 4.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 946.4 | 213.3 | 4.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,518.0 | 342.1 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,173.8 | 489.1 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,044.5 | 235.0 | 4.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,009.6 | 227.1 | 4.45× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,137.9 | 480.5 | 4.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,848.0 | 1,762.5 | 4.45× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,419.1 | 318.2 | 4.46× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 909.5 | 203.8 | 4.46× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 3,237.7 | 725.5 | 4.46× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,020.8 | 2,242.6 | 4.47× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,947.4 | 434.8 | 4.48× faster |
| integer operator.power | 1,024 elements, int64 | 2,445.9 | 545.8 | 4.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,715.5 | 828.5 | 4.48× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,040.4 | 231.9 | 4.49× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 77,603.2 | 17,282.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,313.5 | 514.5 | 4.50× faster |
| Output reuse: not equal | 8 × 3, float64 | 557.8 | 123.8 | 4.51× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,764.5 | 835.5 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 5,089.0 | 1,127.5 | 4.51× faster |
| fabs | 1,024 elements | 1,791.9 | 396.7 | 4.52× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,051.6 | 232.8 | 4.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,603.5 | 796.0 | 4.53× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,243.0 | 2,922.9 | 4.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 3,493.9 | 770.4 | 4.54× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 3,266.7 | 719.9 | 4.54× faster |
| where | 3 elements | 811.4 | 178.6 | 4.54× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,054.1 | 231.9 | 4.55× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,174.4 | 258.2 | 4.55× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 3,331.1 | 731.2 | 4.56× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 198,847.1 | 43,643.1 | 4.56× faster |
| Output reuse: less | 8 × 3, float64 | 558.0 | 122.4 | 4.56× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 3,284.2 | 720.0 | 4.56× faster |
| 2D vector addition | existing row, tuple as right operand | 668.7 | 146.6 | 4.56× faster |
| Output reuse: argmin | 512 × 3, float64 | 3,991.2 | 874.6 | 4.56× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,490.6 | 544.8 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,057.0 | 231.1 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,002.0 | 874.0 | 4.58× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,114.9 | 243.4 | 4.58× faster |
| in-place bitwise or | 1,024 elements | 1,118.1 | 244.0 | 4.58× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 197,791.2 | 43,101.1 | 4.59× faster |
| Output reuse: equal | 8 × 3, float64 | 551.6 | 120.2 | 4.59× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 928.2 | 202.1 | 4.59× faster |
| in-place bitwise xor | 1,024 elements | 1,121.5 | 244.0 | 4.60× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,032.4 | 224.4 | 4.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,004.9 | 4,564.9 | 4.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 4,291.1 | 932.3 | 4.60× faster |
| 2D vector subtraction | existing row, tuple as left operand | 667.9 | 145.1 | 4.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 20,867.0 | 4,528.6 | 4.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 20,634.0 | 4,478.0 | 4.61× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,473.5 | 536.5 | 4.61× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 715.0 | 155.0 | 4.61× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,763.0 | 815.0 | 4.62× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 197,689.9 | 42,802.4 | 4.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 20,593.5 | 4,456.5 | 4.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,124.0 | 4,564.0 | 4.63× faster |
| meshgrid | two 32-element vectors | 11,855.1 | 2,561.3 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,480.5 | 535.5 | 4.63× faster |
| Output reuse: less equal | 8 × 3, float64 | 556.0 | 120.0 | 4.63× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,014.5 | 4,535.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,301.5 | 496.6 | 4.63× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,336.5 | 504.1 | 4.63× faster |
| Output reuse: positive | 512 × 3, float64 | 954.3 | 205.7 | 4.64× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,498.5 | 538.5 | 4.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 670.5 | 144.5 | 4.64× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 195,768.3 | 42,156.4 | 4.64× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,227.0 | 479.5 | 4.64× faster |
| Output reuse: greater | 8 × 3, float64 | 552.7 | 119.0 | 4.64× faster |
| repeat | 3 elements | 891.0 | 191.8 | 4.65× faster |
| vecdot | 3 elements | 732.9 | 157.7 | 4.65× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,347.0 | 4,591.5 | 4.65× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,048.0 | 225.2 | 4.65× faster |
| 2D vector addition | existing row, tuple as left operand | 670.7 | 144.1 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,365.5 | 508.0 | 4.66× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 21,181.5 | 4,544.5 | 4.66× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,329.0 | 499.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,308.1 | 494.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,105.8 | 236.5 | 4.68× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 197,096.4 | 42,123.1 | 4.68× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,381.6 | 507.9 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 5,090.0 | 1,085.0 | 4.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,450.0 | 947.5 | 4.70× faster |
| determinant | 32 × 32 | 9,697.2 | 2,064.6 | 4.70× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 855.3 | 182.0 | 4.70× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,209.0 | 468.9 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,398.0 | 509.0 | 4.71× faster |
| count nonzero | 1,024 elements | 793.1 | 168.3 | 4.71× faster |
| moveaxis | 16 × 64 | 2,113.0 | 448.2 | 4.71× faster |
| linalg.det | 32 × 32 | 9,667.3 | 2,050.1 | 4.72× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,221.6 | 471.0 | 4.72× faster |
| Output reuse: stack | 8 × 3, float64 | 2,050.1 | 434.4 | 4.72× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,453.0 | 519.6 | 4.72× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 65,261.5 | 13,817.1 | 4.72× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,477.0 | 523.5 | 4.73× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,172.4 | 880.4 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,364.0 | 498.0 | 4.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 5,131.5 | 1,080.5 | 4.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,425.0 | 510.5 | 4.75× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 1,034.0 | 217.5 | 4.75× faster |
| moveaxis | 1 × 3 | 2,137.9 | 449.7 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,453.5 | 516.0 | 4.75× faster |
| Output reuse: greater equal | 8 × 3, float64 | 556.9 | 117.1 | 4.76× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,567.0 | 539.5 | 4.76× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,125.8 | 236.2 | 4.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 672.0 | 140.9 | 4.77× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,435.6 | 1,343.2 | 4.79× faster |
| broadcast shapes | 1,024 elements | 1,177.2 | 245.6 | 4.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 3,606.7 | 751.6 | 4.80× faster |
| broadcast shapes | 3 elements | 1,175.9 | 245.0 | 4.80× faster |
| 3D vector addition | existing row, tuple as right operand | 703.9 | 146.3 | 4.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,542.2 | 1,151.4 | 4.81× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 62,829.8 | 13,046.2 | 4.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,543.1 | 1,150.2 | 4.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,894.9 | 1,222.7 | 4.82× faster |
| bincount | 1,024 elements | 1,294.7 | 268.3 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,295.5 | 475.0 | 4.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,494.0 | 928.1 | 4.84× faster |
| interp.unordered | 1,024 elements | 61,507.4 | 12,691.8 | 4.85× faster |
| Output reuse: remainder | 512 × 3, float64 | 12,089.1 | 2,494.4 | 4.85× faster |
| repeat | 1,024 elements | 2,882.7 | 594.1 | 4.85× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 685.2 | 141.2 | 4.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 687.4 | 141.6 | 4.85× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 41,654.8 | 8,577.3 | 4.86× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,113.8 | 435.2 | 4.86× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 4,228.7 | 870.2 | 4.86× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,613.9 | 948.0 | 4.87× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 3,793.7 | 779.2 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 703.9 | 144.5 | 4.87× faster |
| 3D vector addition | existing row, tuple as left operand | 704.6 | 144.5 | 4.88× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,154.0 | 441.7 | 4.88× faster |
| random.randint | 1,024 elements | 11,699.6 | 2,398.9 | 4.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 4,610.4 | 945.1 | 4.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,370.2 | 895.7 | 4.88× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 655.8 | 134.4 | 4.88× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,300.5 | 471.0 | 4.88× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,432.5 | 497.4 | 4.89× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,372.5 | 484.5 | 4.90× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,428.5 | 495.1 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,350.9 | 479.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,375.5 | 483.5 | 4.91× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 179,775.1 | 36,563.7 | 4.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,402.5 | 894.5 | 4.92× faster |
| 2D vector subtraction | existing row, tuple as right operand | 694.6 | 141.1 | 4.92× faster |
| Output reuse: mean | 512 × 3, float64 | 11,211.2 | 2,276.6 | 4.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,962.9 | 804.7 | 4.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,248.4 | 456.5 | 4.93× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 5,027.5 | 1,018.5 | 4.94× faster |
| matmul | 3 elements | 798.7 | 161.8 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 699.5 | 141.7 | 4.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 8,612.6 | 1,740.5 | 4.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 8,891.5 | 1,794.5 | 4.95× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 11,591.0 | 2,334.2 | 4.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,315.5 | 465.5 | 4.97× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,408.0 | 483.9 | 4.98× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,735.6 | 1,151.0 | 4.98× faster |
| integer power | 1,024 elements, int64 | 2,370.8 | 475.7 | 4.98× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,412.3 | 1,084.1 | 4.99× faster |
| integer pow | 1,024 elements, int64 | 2,371.9 | 474.8 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,410.6 | 482.5 | 5.00× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 7,352.2 | 1,470.3 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,320.5 | 464.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,267.0 | 452.0 | 5.02× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 7,722.7 | 1,537.6 | 5.02× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,777.6 | 751.8 | 5.02× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,330.5 | 463.5 | 5.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 4,599.5 | 913.8 | 5.03× faster |
| broadcast to | 3 elements | 2,049.9 | 406.8 | 5.04× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 182,061.5 | 36,081.5 | 5.05× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 6,591.5 | 1,305.1 | 5.05× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 21,726.8 | 4,294.8 | 5.06× faster |
| Array method: any | 1,024 elements | 1,568.4 | 310.0 | 5.06× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 5,111.4 | 1,010.0 | 5.06× faster |
| stack | 3 elements | 1,817.9 | 359.2 | 5.06× faster |
| broadcast to | 1,024 elements | 2,063.1 | 407.4 | 5.06× faster |
| 3D vector subtraction | existing row, tuple as left operand | 732.1 | 144.2 | 5.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 722.6 | 142.2 | 5.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,929.8 | 772.8 | 5.09× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,306.9 | 453.0 | 5.09× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,274.5 | 446.0 | 5.10× faster |
| indices | 32 × 32 | 3,211.1 | 628.9 | 5.11× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,186.9 | 232.4 | 5.11× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 5,093.9 | 996.5 | 5.11× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,188.4 | 231.7 | 5.13× faster |
| in-place bitwise and | 3 elements | 798.0 | 155.5 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,179.3 | 229.6 | 5.14× faster |
| zeros like: dtype=bool | 8 elements | 1,041.3 | 202.6 | 5.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,925.6 | 1,541.8 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,476.5 | 481.4 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,478.5 | 481.5 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,441.0 | 473.5 | 5.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,738.0 | 1,111.5 | 5.16× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 74,209.5 | 14,307.7 | 5.19× faster |
| flatnonzero | 1,024 elements | 3,411.6 | 657.6 | 5.19× faster |
| nonzero | 1,024 elements | 2,964.0 | 571.2 | 5.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,844.5 | 1,125.0 | 5.20× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 27,639.0 | 5,318.5 | 5.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,198.0 | 230.4 | 5.20× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 8,222.2 | 1,580.9 | 5.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 4,415.0 | 847.0 | 5.21× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 704.9 | 135.2 | 5.21× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,461.9 | 663.1 | 5.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 6,403.1 | 1,222.9 | 5.24× faster |
| outer | 3 elements | 1,800.2 | 343.6 | 5.24× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,321.5 | 441.6 | 5.26× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,921.0 | 1,125.5 | 5.26× faster |
| in-place right shift | 3 elements | 819.0 | 155.5 | 5.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,749.6 | 522.0 | 5.27× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,469.0 | 468.5 | 5.27× faster |
| Arguments: index range | 8 × 3, float64 | 2,134.0 | 404.4 | 5.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,198.0 | 416.5 | 5.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 4,815.0 | 911.5 | 5.28× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 720.0 | 136.0 | 5.29× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 541.6 | 102.3 | 5.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,150.0 | 971.0 | 5.30× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,674.1 | 1,821.4 | 5.31× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,292.0 | 431.4 | 5.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,738.4 | 891.0 | 5.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,783.9 | 895.3 | 5.34× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 6,964.1 | 1,301.5 | 5.35× faster |
| expand dims | 1,024 elements | 1,268.6 | 236.9 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 4,781.1 | 892.0 | 5.36× faster |
| Array method: mean | 1,024 elements | 2,280.9 | 424.4 | 5.37× faster |
| Arguments: interp period | 8 elements | 8,817.4 | 1,639.8 | 5.38× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 8,186.8 | 1,522.5 | 5.38× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 3,417.0 | 634.9 | 5.38× faster |
| take | 3 elements | 932.3 | 172.8 | 5.40× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,229.1 | 413.0 | 5.40× faster |
| integer operator.matmul | 3 elements, int64 | 766.5 | 141.9 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 4,532.0 | 838.0 | 5.41× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 3,393.3 | 627.2 | 5.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,284.0 | 422.1 | 5.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,989.4 | 736.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,343.0 | 432.0 | 5.42× faster |
| prod | 1,024 elements | 2,416.4 | 445.1 | 5.43× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 260,494.1 | 47,960.0 | 5.43× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 731.0 | 134.5 | 5.43× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,494.7 | 458.8 | 5.44× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 4,752.9 | 872.5 | 5.45× faster |
| Arguments: prod dtype | 512 × 3, float64 | 9,365.8 | 1,718.0 | 5.45× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,255.0 | 413.5 | 5.45× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 25,806.7 | 4,730.9 | 5.45× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,325.5 | 426.0 | 5.46× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,267.0 | 415.0 | 5.46× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,815.0 | 698.0 | 5.47× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,214.5 | 405.0 | 5.47× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,089.0 | 930.0 | 5.47× faster |
| Output reuse: hypot | 512 × 3, float64 | 12,487.8 | 2,278.2 | 5.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,714.5 | 860.0 | 5.48× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 25,911.4 | 4,723.8 | 5.49× faster |
| zeros like: dtype=float | 8 elements | 1,033.3 | 188.2 | 5.49× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 652.2 | 118.4 | 5.51× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,427.0 | 440.5 | 5.51× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,221.0 | 401.5 | 5.53× faster |
| Array protocol: repr | 1,024 int64 elements | 30,296.3 | 5,473.4 | 5.54× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,257.9 | 227.0 | 5.54× faster |
| expand dims | 3 elements | 1,276.8 | 230.4 | 5.54× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,298.4 | 414.5 | 5.54× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 653.2 | 117.7 | 5.55× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,314.5 | 417.0 | 5.55× faster |
| Output reuse: logical xor | 512 × 3, float64 | 2,016.0 | 362.5 | 5.56× faster |
| deg2rad | 1,024 elements | 1,753.2 | 314.8 | 5.57× faster |
| zeros like: dtype=bool | 512 elements | 1,132.7 | 202.8 | 5.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,775.5 | 855.0 | 5.59× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,623.0 | 827.5 | 5.59× faster |
| radians | 1,024 elements | 1,751.0 | 313.2 | 5.59× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 2,535.7 | 453.1 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,258.5 | 403.5 | 5.60× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 652.6 | 116.5 | 5.60× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,340.0 | 417.5 | 5.60× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 5,382.7 | 959.2 | 5.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,394.5 | 426.1 | 5.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,303.0 | 409.5 | 5.62× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,967.7 | 349.5 | 5.63× faster |
| zeros like: dtype=int | 8 elements | 1,064.2 | 189.0 | 5.63× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 2,506.3 | 443.9 | 5.65× faster |
| searchsorted | 3 elements | 933.5 | 165.2 | 5.65× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,490.0 | 440.0 | 5.66× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,412.5 | 426.1 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,476.0 | 435.5 | 5.69× faster |
| zeros like: dtype=int | 512 elements | 1,266.2 | 222.7 | 5.69× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,435.9 | 427.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,240.4 | 392.6 | 5.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,543.0 | 796.0 | 5.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,136.5 | 1,075.0 | 5.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,953.2 | 341.7 | 5.72× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 5,166.9 | 902.9 | 5.72× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,296.5 | 400.9 | 5.73× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 2,794.2 | 487.4 | 5.73× faster |
| in-place bitwise or | 3 elements | 809.0 | 141.0 | 5.74× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,336.6 | 407.0 | 5.74× faster |
| Output reuse: radians | 512 × 3, float64 | 2,360.4 | 410.8 | 5.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,052.5 | 1,052.5 | 5.75× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 57,889.1 | 10,056.9 | 5.76× faster |
| Output reuse: right shift | 8 × 3, int64 | 656.0 | 113.9 | 5.76× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,357.6 | 409.0 | 5.76× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,280.5 | 395.0 | 5.77× faster |
| Arguments: sort descending | 512 × 3, float64 | 11,720.3 | 2,029.0 | 5.78× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,676.2 | 463.2 | 5.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,309.0 | 399.0 | 5.79× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,381.3 | 583.3 | 5.80× faster |
| around | 3 elements | 978.8 | 168.8 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,190.0 | 377.5 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,162.5 | 371.5 | 5.82× faster |
| array | 1,024 elements | 30,424.1 | 5,225.2 | 5.82× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 18,369.4 | 3,139.4 | 5.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 3,562.0 | 608.0 | 5.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,193.5 | 373.9 | 5.87× faster |
| in-place bitwise xor | 3 elements | 835.0 | 141.9 | 5.88× faster |
| Output reuse: left shift | 8 × 3, int64 | 658.5 | 111.9 | 5.88× faster |
| zeros like: dtype=float | 512 elements | 1,295.9 | 220.1 | 5.89× faster |
| in-place left shift | 3 elements | 836.5 | 142.0 | 5.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 3,323.3 | 562.7 | 5.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,201.5 | 372.5 | 5.91× faster |
| Output reuse: stack | 512 × 3, float64 | 6,919.3 | 1,170.1 | 5.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,288.6 | 724.9 | 5.92× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 4,435.5 | 749.5 | 5.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,194.7 | 201.6 | 5.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,410.0 | 406.5 | 5.93× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,323.5 | 391.4 | 5.94× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,186.9 | 199.8 | 5.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,311.3 | 725.0 | 5.95× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,473.5 | 414.5 | 5.97× faster |
| array split | 1,024 elements | 5,742.5 | 962.2 | 5.97× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,606.7 | 604.1 | 5.97× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,378.0 | 398.0 | 5.97× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,168.0 | 361.5 | 6.00× faster |
| argsort | 3 elements, non-monotonic | 1,197.3 | 199.5 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,864.0 | 1,142.7 | 6.01× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 686.9 | 114.3 | 6.01× faster |
| in-place mod | 3 elements | 841.0 | 139.9 | 6.01× faster |
| inner | 3 elements | 716.3 | 119.0 | 6.02× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 4,669.1 | 773.5 | 6.04× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 694.9 | 114.9 | 6.05× faster |
| split | 1,024 elements | 6,293.4 | 1,037.9 | 6.06× faster |
| interp.periodic | 3 elements | 9,033.2 | 1,480.6 | 6.10× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,362.5 | 387.0 | 6.10× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 160,998.3 | 26,323.6 | 6.12× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,581.1 | 2,056.4 | 6.12× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,481.6 | 405.0 | 6.13× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 2,838.7 | 462.8 | 6.13× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,216.9 | 1,339.0 | 6.14× faster |
| Array method: sum | 3 elements | 550.7 | 89.7 | 6.14× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 1,236.2 | 201.0 | 6.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 8,055.0 | 1,309.0 | 6.15× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,956.3 | 315.7 | 6.20× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 3,283.7 | 528.2 | 6.22× faster |
| operator.matmul | 3 elements | 796.9 | 128.1 | 6.22× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,824.0 | 1,096.5 | 6.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 3,647.9 | 585.6 | 6.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 8,211.0 | 1,317.5 | 6.23× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,512.0 | 403.0 | 6.23× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,313.4 | 3,251.8 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 8,097.6 | 1,296.0 | 6.25× faster |
| Arguments: array split axis | 512 × 3, float64 | 5,200.2 | 830.6 | 6.26× faster |
| argmax | 3 elements | 924.9 | 147.3 | 6.28× faster |
| argmin | 3 elements | 919.1 | 146.1 | 6.29× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,338.0 | 371.5 | 6.29× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,354.0 | 373.5 | 6.30× faster |
| array split | 3 elements | 5,030.1 | 797.7 | 6.31× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,130.3 | 337.7 | 6.31× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,181.5 | 504.1 | 6.31× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 671.2 | 106.2 | 6.32× faster |
| 2D vector cross product | pre-existing rows | 444.6 | 70.3 | 6.32× faster |
| split | 3 elements | 5,507.1 | 868.1 | 6.34× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,771.3 | 436.8 | 6.34× faster |
| Arguments: array split axis | 8 × 3, float64 | 5,089.2 | 799.5 | 6.37× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 9,524.2 | 1,494.5 | 6.37× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,779.0 | 436.0 | 6.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 2,721.2 | 426.5 | 6.38× faster |
| unique: return index | 512 elements | 14,882.5 | 2,332.5 | 6.38× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,718.9 | 268.6 | 6.40× faster |
| mod | 1,024 elements | 8,065.1 | 1,259.8 | 6.40× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 2,746.6 | 428.9 | 6.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 3,402.5 | 529.5 | 6.43× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 5,002.0 | 777.9 | 6.43× faster |
| meshgrid | two 3-element vectors | 10,726.5 | 1,662.0 | 6.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,715.5 | 1,040.5 | 6.45× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 6,026.6 | 926.2 | 6.51× faster |
| Output reuse: argmax | 512 × 3, float64 | 4,904.9 | 753.8 | 6.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,327.6 | 663.7 | 6.52× faster |
| ptp | 3 elements | 2,009.4 | 307.0 | 6.55× faster |
| isclose | 1,024 elements | 17,147.3 | 2,608.8 | 6.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,120.0 | 322.5 | 6.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,390.5 | 363.4 | 6.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,559.5 | 1,753.0 | 6.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,470.0 | 374.5 | 6.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 3,362.8 | 508.4 | 6.61× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,094.4 | 1,972.6 | 6.64× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,949.0 | 742.5 | 6.67× faster |
| hstack | 3 elements | 1,225.9 | 183.9 | 6.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,784.0 | 565.5 | 6.69× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,486.0 | 371.5 | 6.69× faster |
| Array method: mean | 3 elements | 1,909.9 | 285.4 | 6.69× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 67,504.5 | 10,084.7 | 6.69× faster |
| ones like | 3 elements | 1,066.0 | 158.5 | 6.73× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,779.1 | 412.1 | 6.74× faster |
| zeros like | 1,024 elements | 1,196.9 | 176.6 | 6.78× faster |
| linspace | 1,024 elements | 5,098.5 | 750.7 | 6.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,306.4 | 339.5 | 6.79× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 68,195.2 | 9,985.9 | 6.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,208.5 | 323.0 | 6.84× faster |
| sum | 1,024 elements | 1,565.0 | 228.7 | 6.84× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,173.5 | 316.5 | 6.87× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 168,440.8 | 24,446.1 | 6.89× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 168,957.9 | 24,500.1 | 6.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,732.0 | 396.0 | 6.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,888.0 | 707.5 | 6.91× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 17,733.5 | 2,559.4 | 6.93× faster |
| Output reuse: vecdot | 512 × 3, float64 | 4,619.5 | 666.3 | 6.93× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,830.2 | 261.6 | 7.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,437.5 | 204.9 | 7.02× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,836.0 | 404.0 | 7.02× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,281.5 | 324.5 | 7.03× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,064.0 | 293.0 | 7.04× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 3,474.3 | 492.1 | 7.06× faster |
| indices | 2 × 2 | 2,238.5 | 317.0 | 7.06× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 3,433.8 | 485.2 | 7.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,322.0 | 328.1 | 7.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,553.5 | 360.5 | 7.08× faster |
| tile | 1,024 elements | 2,955.9 | 415.9 | 7.11× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,099.5 | 295.0 | 7.12× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,162.2 | 583.7 | 7.13× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,466.1 | 204.4 | 7.17× faster |
| ravel multi index | 1,024 elements | 5,844.8 | 814.1 | 7.18× faster |
| round | 3 elements | 898.2 | 124.9 | 7.19× faster |
| cumsum | 3 elements | 1,333.7 | 185.4 | 7.19× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,560.0 | 8,550.0 | 7.20× faster |
| remainder | 1,024 elements | 8,444.8 | 1,171.9 | 7.21× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 180,119.0 | 24,947.9 | 7.22× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 179,791.1 | 24,799.3 | 7.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,048.5 | 282.5 | 7.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,984.5 | 547.0 | 7.28× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,301.5 | 315.5 | 7.29× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,335.5 | 319.5 | 7.31× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,220.0 | 302.5 | 7.34× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,660.0 | 1,043.3 | 7.34× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,333.2 | 3,721.3 | 7.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,686.0 | 1,044.7 | 7.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,815.5 | 516.5 | 7.39× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 62,616.5 | 8,473.6 | 7.39× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,725.5 | 366.5 | 7.44× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 715.6 | 96.2 | 7.44× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 711.9 | 95.6 | 7.45× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 1,684.8 | 226.1 | 7.45× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 712.5 | 95.5 | 7.46× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,077.0 | 278.1 | 7.47× faster |
| Output reuse: take | 512 × 3, float64 | 3,696.5 | 494.6 | 7.47× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 25,223.8 | 3,368.8 | 7.49× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,728.8 | 230.3 | 7.51× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 51,846.8 | 6,906.5 | 7.51× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,208.5 | 294.1 | 7.51× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,870.0 | 382.0 | 7.51× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 723.3 | 96.2 | 7.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 21,790.5 | 2,892.5 | 7.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,549.0 | 601.5 | 7.56× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 730.2 | 96.4 | 7.57× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 730.2 | 96.4 | 7.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,178.0 | 286.5 | 7.60× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,862.0 | 639.4 | 7.60× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,928.3 | 252.8 | 7.63× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,149.0 | 281.0 | 7.65× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 3,001.1 | 391.7 | 7.66× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,029.5 | 653.0 | 7.70× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,776.6 | 359.4 | 7.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,217.0 | 285.5 | 7.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,044.5 | 391.0 | 7.79× faster |
| Output reuse: amin | 512 × 3, float64 | 18,871.9 | 2,420.5 | 7.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,436.5 | 312.5 | 7.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,256.0 | 289.1 | 7.80× faster |
| clip | 3 elements | 1,702.7 | 218.0 | 7.81× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,320.3 | 552.7 | 7.82× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,650.0 | 594.0 | 7.83× faster |
| ones | 3 elements | 806.9 | 102.6 | 7.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,436.0 | 563.5 | 7.87× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,372.6 | 1,952.2 | 7.87× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,792.5 | 354.5 | 7.88× faster |
| squared length | 16,384 values, stepped bool | 5,872.4 | 745.1 | 7.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,185.6 | 530.7 | 7.89× faster |
| Output reuse: std | 512 × 3, float64 | 29,146.6 | 3,686.7 | 7.91× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 9,028.5 | 1,138.9 | 7.93× faster |
| random.uniform | 3 elements | 1,775.3 | 223.4 | 7.95× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 3,360.2 | 420.8 | 7.99× faster |
| 3D vector dot product | pre-existing rows | 542.9 | 67.8 | 8.01× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,165.4 | 270.0 | 8.02× faster |
| dot | 3 elements | 544.7 | 67.8 | 8.03× faster |
| 2D vector dot product | pre-existing rows | 541.9 | 67.4 | 8.04× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,928.4 | 239.0 | 8.07× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,775.5 | 343.0 | 8.09× faster |
| var | 1,024 elements | 10,751.5 | 1,327.0 | 8.10× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,293.0 | 282.5 | 8.12× faster |
| isneginf | 3 elements | 1,250.4 | 153.8 | 8.13× faster |
| Output reuse: cumprod | 512 × 3, float64 | 8,693.1 | 1,068.9 | 8.13× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,977.4 | 3,312.9 | 8.14× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,527.0 | 554.0 | 8.17× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 292,361.4 | 35,740.3 | 8.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,981.5 | 364.0 | 8.19× faster |
| linspace: dtype=int64 | 8 samples | 5,578.0 | 679.2 | 8.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,408.5 | 292.5 | 8.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,626.5 | 561.1 | 8.25× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,423.9 | 172.3 | 8.26× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,830.5 | 342.5 | 8.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,383.5 | 530.0 | 8.27× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,888.7 | 228.1 | 8.28× faster |
| diagflat | 32 elements | 4,329.7 | 522.1 | 8.29× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,088.0 | 251.5 | 8.30× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,179.3 | 503.1 | 8.31× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,111.2 | 1,815.3 | 8.32× faster |
| operator.divmod | 1,024 elements | 10,247.9 | 1,228.1 | 8.34× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 25,982.5 | 3,109.2 | 8.36× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 8,535.3 | 1,021.1 | 8.36× faster |
| std | 1,024 elements | 11,446.3 | 1,367.1 | 8.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,822.0 | 336.0 | 8.40× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,152.0 | 256.0 | 8.41× faster |
| integer divmod | 1,024 elements, int64 | 10,200.9 | 1,212.1 | 8.42× faster |
| Output reuse: round | 8 × 3, float64 | 901.7 | 106.9 | 8.43× faster |
| zeros like | 3 elements | 912.2 | 107.9 | 8.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,573.9 | 3,497.7 | 8.46× faster |
| Arguments: std correction | 512 × 3, float64 | 29,357.5 | 3,466.3 | 8.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,755.5 | 3,504.6 | 8.49× faster |
| allclose | 1,024 elements | 19,148.5 | 2,248.2 | 8.52× faster |
| Output reuse: sum | 8 × 3, float64 | 1,884.6 | 221.0 | 8.53× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,354.5 | 276.0 | 8.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,083.0 | 360.0 | 8.56× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,632.5 | 540.9 | 8.56× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 889.9 | 103.8 | 8.57× faster |
| Output reuse: amax | 512 × 3, float64 | 18,882.0 | 2,192.5 | 8.61× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,444.0 | 283.5 | 8.62× faster |
| diagflat | 3 elements | 3,827.6 | 443.7 | 8.63× faster |
| squared length | 3 elements | 600.8 | 69.5 | 8.64× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,286.0 | 610.5 | 8.66× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,858.3 | 2,278.3 | 8.72× faster |
| Output reuse: logical and | 512 × 3, float64 | 3,573.5 | 409.8 | 8.72× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,394.5 | 274.5 | 8.72× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,377.6 | 272.5 | 8.73× faster |
| mean | 1,024 elements | 2,591.6 | 295.7 | 8.76× faster |
| cumprod | 3 elements | 1,206.9 | 137.7 | 8.76× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,211.0 | 252.0 | 8.77× faster |
| determinant | 3 × 3 | 2,329.9 | 264.7 | 8.80× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 2,031.0 | 228.9 | 8.87× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,263.2 | 254.7 | 8.89× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,261.3 | 254.3 | 8.89× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,084.5 | 233.0 | 8.95× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,515.5 | 169.0 | 8.97× faster |
| linalg.det | 3 × 3 | 2,377.2 | 264.6 | 8.98× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 2,119.0 | 235.7 | 8.99× faster |
| unique: return index | 8 elements | 4,826.1 | 536.8 | 8.99× faster |
| Output reuse: var | 512 × 3, float64 | 28,383.9 | 3,154.3 | 9.00× faster |
| 3D vector squared length | pre-existing rows | 594.1 | 65.8 | 9.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,161.0 | 570.0 | 9.05× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 2,749.4 | 302.6 | 9.09× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,223.0 | 243.5 | 9.13× faster |
| linspace: dtype=float64 | 8 samples | 4,725.5 | 516.8 | 9.14× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 4,680.6 | 511.1 | 9.16× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 28,344.0 | 3,081.5 | 9.20× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,237.1 | 243.2 | 9.20× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,145.0 | 232.9 | 9.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,276.6 | 246.6 | 9.23× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,819.2 | 2,136.0 | 9.28× faster |
| 2D vector squared length | pre-existing rows | 606.6 | 65.3 | 9.29× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,256.1 | 3,041.4 | 9.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,856.0 | 305.5 | 9.35× faster |
| unique with inverse indices | 512 elements, int64, reversed | 29,592.5 | 3,163.4 | 9.35× faster |
| mean function: out | 8 × 4 × 3, float64 | 4,601.9 | 490.9 | 9.37× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,271.5 | 241.5 | 9.41× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,879.5 | 306.1 | 9.41× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,643.7 | 280.5 | 9.42× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,749.0 | 185.5 | 9.43× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,528.0 | 161.7 | 9.45× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,753.5 | 184.9 | 9.48× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,639.2 | 172.2 | 9.52× faster |
| Output reuse: cumsum | 512 × 3, float64 | 8,570.8 | 898.9 | 9.53× faster |
| Output reuse: prod | 8 × 3, float64 | 1,794.7 | 188.1 | 9.54× faster |
| linspace: dtype=bool | 8 samples | 5,209.8 | 542.1 | 9.61× faster |
| Arguments: var correction | 512 × 3, float64 | 28,794.0 | 2,986.0 | 9.64× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,639.4 | 273.7 | 9.64× faster |
| Output reuse: amin | 8 × 3, float64 | 2,037.6 | 211.0 | 9.66× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 630.2 | 65.1 | 9.68× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,551.0 | 263.3 | 9.69× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,553.1 | 2,944.6 | 9.70× faster |
| prod | 3 elements | 1,336.8 | 135.9 | 9.84× faster |
| Output reuse: amax | 8 × 3, float64 | 2,057.7 | 208.0 | 9.89× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 647.4 | 65.3 | 9.91× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,919.0 | 191.9 | 10.00× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 5,476.9 | 546.3 | 10.03× faster |
| linspace: endpoint=False | 8 samples | 3,863.2 | 384.3 | 10.05× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,768.5 | 174.7 | 10.12× faster |
| isposinf | 3 elements | 1,572.1 | 155.2 | 10.13× faster |
| Output reuse: all | 512 × 3, float64 | 8,451.5 | 832.3 | 10.15× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 4,742.8 | 466.2 | 10.17× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 2,219.4 | 216.5 | 10.25× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 2,349.6 | 228.3 | 10.29× faster |
| any | 3 elements | 1,924.6 | 185.7 | 10.36× faster |
| 3D vector distance | pre-existing rows | 1,526.2 | 145.4 | 10.50× faster |
| Output reuse: all | 8 × 3, float64 | 1,978.3 | 188.4 | 10.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 3,646.8 | 347.0 | 10.51× faster |
| Output reuse: prod | 512 × 3, float64 | 8,592.7 | 814.8 | 10.55× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 3,641.5 | 342.2 | 10.64× faster |
| distance | 3 elements | 1,535.1 | 144.1 | 10.65× faster |
| 2D vector distance | pre-existing rows | 1,540.8 | 144.1 | 10.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,839.6 | 1,105.9 | 10.71× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,537.9 | 143.0 | 10.75× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 2,348.7 | 218.3 | 10.76× faster |
| Array method: all | 3 elements | 978.5 | 90.9 | 10.76× faster |
| linspace: retstep=True | 8 samples | 4,423.2 | 410.2 | 10.78× faster |
| Output reuse: any | 8 × 3, float64 | 1,943.4 | 180.1 | 10.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,583.7 | 146.1 | 10.84× faster |
| Output reuse: clip | 8 × 3, float64 | 1,802.6 | 165.2 | 10.91× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,143.6 | 104.2 | 10.98× faster |
| unique: return index, return counts, return inverse | 512 elements | 31,548.3 | 2,850.7 | 11.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 12,004.0 | 1,078.5 | 11.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,034.9 | 1,342.9 | 11.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,875.0 | 1,057.5 | 11.23× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,593.6 | 1,565.4 | 11.24× faster |
| Arguments: unique options | 512 elements | 31,563.0 | 2,789.4 | 11.32× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 12,008.5 | 1,052.5 | 11.41× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,754.0 | 1,104.5 | 11.55× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,630.5 | 2,302.5 | 11.57× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,762.2 | 234.7 | 11.77× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,579.0 | 2,426.5 | 11.78× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,515.5 | 381.0 | 11.85× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 6,042.0 | 509.5 | 11.86× faster |
| linspace: array endpoints, axis=1 | 512 samples | 23,097.8 | 1,942.7 | 11.89× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 2,931.7 | 245.1 | 11.96× faster |
| any | 1,024 elements | 2,271.1 | 189.7 | 11.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 4,677.5 | 389.9 | 12.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,612.0 | 383.4 | 12.03× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 15,175.9 | 1,259.5 | 12.05× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 7,757.6 | 641.8 | 12.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 13,118.5 | 1,085.0 | 12.09× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,845.0 | 1,030.5 | 12.46× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,856.0 | 1,031.0 | 12.47× faster |
| integer remainder | 1,024 elements, int64 | 8,391.6 | 671.7 | 12.49× faster |
| integer mod | 1,024 elements, int64 | 8,369.5 | 665.4 | 12.58× faster |
| tile | 3 elements | 2,381.8 | 186.7 | 12.76× faster |
| Output reuse: nanmax | 8 × 3, float64 | 2,730.6 | 213.6 | 12.78× faster |
| random.seed | seed value | 1,382.1 | 107.4 | 12.87× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,395.0 | 341.0 | 12.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 15,582.8 | 1,208.3 | 12.90× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 272,294.4 | 21,110.7 | 12.90× faster |
| argwhere | 3 elements | 1,868.9 | 144.2 | 12.96× faster |
| sum | 3 elements | 1,287.3 | 99.3 | 12.96× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,499.2 | 654.4 | 12.99× faster |
| Output reuse: nanmin | 8 × 3, float64 | 2,795.3 | 214.4 | 13.04× faster |
| amin | 3 elements | 1,266.2 | 97.0 | 13.05× faster |
| amax | 3 elements | 1,259.7 | 96.2 | 13.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 4,498.5 | 343.0 | 13.12× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,754.9 | 133.4 | 13.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,431.0 | 336.5 | 13.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,634.5 | 4,600.9 | 13.18× faster |
| linalg.norm | 3 elements | 1,047.3 | 79.4 | 13.19× faster |
| Output reuse: ptp | 512 × 3, float64 | 36,951.1 | 2,798.3 | 13.20× faster |
| 2D vector length (norm) | pre-existing rows | 1,058.2 | 80.0 | 13.23× faster |
| 3D vector length (norm) | pre-existing rows | 1,047.8 | 79.2 | 13.23× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 60,458.7 | 4,569.5 | 13.23× faster |
| mean | 3 elements | 2,224.5 | 167.7 | 13.26× faster |
| integer floor divide | 1,024 elements, int64 | 8,387.7 | 630.0 | 13.31× faster |
| unique: axis=0, return counts | 512 × 2 | 195,769.2 | 14,675.9 | 13.34× faster |
| unravel index | 1,024 elements | 15,463.7 | 1,151.4 | 13.43× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,374.4 | 1,516.6 | 13.43× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 177,165.7 | 13,170.5 | 13.45× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,394.5 | 4,545.5 | 13.51× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,373.6 | 4,517.0 | 13.59× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,159.5 | 4,641.6 | 13.61× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,905.7 | 213.2 | 13.63× faster |
| operator.floordiv | 1,024 elements | 8,337.8 | 611.2 | 13.64× faster |
| nansum | 1,024 elements, finite/NaN | 7,565.3 | 553.6 | 13.67× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 63,439.8 | 4,594.5 | 13.81× faster |
| 3D vector squared distance | pre-existing rows | 1,012.6 | 72.8 | 13.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 63,728.1 | 4,570.6 | 13.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 11,274.0 | 807.5 | 13.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 11,144.5 | 792.5 | 14.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 63,835.2 | 4,539.1 | 14.06× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 12,497.5 | 887.5 | 14.08× faster |
| 2D vector squared distance | pre-existing rows | 1,005.0 | 71.3 | 14.10× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,638.1 | 1,390.5 | 14.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 62,785.1 | 4,421.6 | 14.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 11,459.5 | 807.0 | 14.20× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,099.8 | 217.6 | 14.25× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 19,981.7 | 1,398.3 | 14.29× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,478.0 | 103.3 | 14.31× faster |
| squared distance | 3 elements | 1,041.6 | 72.7 | 14.33× faster |
| unique: axis=0, return index | 512 × 2 | 207,953.1 | 14,457.1 | 14.38× faster |
| roll | 1,024 elements | 6,582.8 | 454.1 | 14.50× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,420.9 | 166.7 | 14.52× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 11,072.0 | 760.0 | 14.57× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 63,950.6 | 4,253.6 | 15.03× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 28,665.5 | 1,901.5 | 15.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 12,141.0 | 800.5 | 15.17× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 28,659.0 | 1,888.5 | 15.18× faster |
| normalize | 3 elements | 1,695.6 | 110.6 | 15.33× faster |
| Output reuse: any | 512 × 3, float64 | 7,802.7 | 507.0 | 15.39× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 228,106.9 | 14,811.9 | 15.40× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 12,261.0 | 792.6 | 15.47× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 68,185.5 | 4,400.1 | 15.50× faster |
| all | 3 elements | 1,668.0 | 106.7 | 15.63× faster |
| random.randint | 3 elements | 4,272.4 | 273.0 | 15.65× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 68,843.0 | 4,357.5 | 15.80× faster |
| 2D vector normalization | pre-existing rows | 1,765.3 | 111.7 | 15.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 12,158.0 | 765.4 | 15.88× faster |
| 3D vector normalization | pre-existing rows | 1,753.6 | 110.3 | 15.90× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,084.4 | 190.9 | 16.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 14,953.1 | 916.6 | 16.31× faster |
| sum | 128 values, packed bool | 2,010.5 | 123.1 | 16.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 14,998.4 | 915.1 | 16.39× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,812.0 | 352.9 | 16.47× faster |
| linspace | 3 elements | 4,064.8 | 246.2 | 16.51× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 12,169.5 | 733.0 | 16.60× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,737.0 | 343.5 | 16.70× faster |
| roll | 3 elements | 5,807.7 | 345.3 | 16.82× faster |
| Output reuse: mean | 8 × 3, float64 | 3,766.0 | 222.5 | 16.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,582.5 | 323.1 | 17.28× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 5,117.9 | 295.0 | 17.35× faster |
| allclose | 16 × 16, strided float64, broadcast column | 22,033.6 | 1,268.9 | 17.36× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,708.5 | 323.0 | 17.67× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 5,162.5 | 292.0 | 17.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,522.0 | 198.6 | 17.73× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 10,318.5 | 580.0 | 17.79× faster |
| nanmax | 3 elements, finite/NaN | 2,404.6 | 135.0 | 17.81× faster |
| nanmin | 3 elements, finite/NaN | 2,396.5 | 133.8 | 17.91× faster |
| unique: return counts | 8 elements | 8,770.2 | 487.7 | 17.98× faster |
| unique | 1,024 elements | 10,108.0 | 547.2 | 18.47× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,657.4 | 197.8 | 18.49× faster |
| isclose | 16 × 16, strided float64, broadcast column | 19,902.8 | 1,070.2 | 18.60× faster |
| linspace: array endpoints, axis=1 | 8 samples | 14,367.0 | 768.4 | 18.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,383.0 | 547.4 | 18.97× faster |
| Output reuse: var | 8 × 3, float64 | 9,740.5 | 512.4 | 19.01× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 5,112.0 | 267.6 | 19.10× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 3,820.1 | 198.5 | 19.24× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,880.0 | 147.2 | 19.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,049.5 | 555.5 | 19.89× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 24,255.0 | 1,202.0 | 20.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 10,956.5 | 539.9 | 20.29× faster |
| Array protocol: contains | 3 int64 elements | 1,427.0 | 67.5 | 21.14× faster |
| Arguments: unique equal nan | 8 elements | 8,480.9 | 400.4 | 21.18× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,902.0 | 1,171.5 | 21.26× faster |
| isclose | 16 × 16, strided int64, broadcast column | 20,942.0 | 977.7 | 21.42× faster |
| mean method: out | 512 × 4 × 3, float64 | 61,571.9 | 2,858.7 | 21.54× faster |
| Output reuse: std | 8 × 3, float64 | 10,188.8 | 470.8 | 21.64× faster |
| Output reuse: nansum | 8 × 3, float64 | 4,589.3 | 211.7 | 21.68× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 61,901.9 | 2,839.8 | 21.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 4,846.7 | 221.3 | 21.90× faster |
| mean function: out | 512 × 4 × 3, float64 | 62,208.0 | 2,832.4 | 21.96× faster |
| sum | 16,384 values, packed bool | 9,748.8 | 443.6 | 21.98× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 62,465.1 | 2,790.0 | 22.39× faster |
| Arguments: var ddof | 8 × 3, float64 | 9,716.9 | 431.8 | 22.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 18,391.5 | 807.5 | 22.78× faster |
| Arguments: var correction | 8 × 3, float64 | 9,597.6 | 396.0 | 24.24× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 33,167.3 | 1,364.8 | 24.30× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,406.4 | 506.1 | 24.51× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,537.0 | 506.0 | 24.78× faster |
| nansum | 3 elements, finite/NaN | 3,517.6 | 140.2 | 25.09× faster |
| Arguments: unique options | 8 elements | 17,476.5 | 695.2 | 25.14× faster |
| Arguments: std ddof | 8 × 3, float64 | 10,147.0 | 397.4 | 25.53× faster |
| sum method: out | 512 × 4 × 3, float64 | 57,368.5 | 2,114.4 | 27.13× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,667.6 | 2,124.9 | 27.14× faster |
| in-place mod | 1,024 elements | 9,021.0 | 331.0 | 27.25× faster |
| Arguments: var dtype | 8 × 3, float64 | 9,672.4 | 354.8 | 27.26× faster |
| isclose | 3 elements | 13,609.9 | 495.5 | 27.47× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,040.0 | 509.5 | 27.56× faster |
| Arguments: std correction | 8 × 3, float64 | 10,017.4 | 363.5 | 27.56× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,641.8 | 2,065.7 | 28.39× faster |
| sum function: out | 512 × 4 × 3, float64 | 58,418.9 | 2,050.9 | 28.48× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,311.0 | 501.0 | 28.56× faster |
| Arguments: std dtype | 8 × 3, float64 | 10,141.2 | 353.6 | 28.68× faster |
| unique: return counts | 512 elements | 12,730.7 | 424.2 | 30.01× faster |
| unique | 3 elements | 7,148.0 | 225.5 | 31.70× faster |
| allclose | 3 elements | 15,201.3 | 349.6 | 43.48× faster |
| std | 3 elements | 9,575.6 | 203.8 | 46.99× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 118,944.1 | 2,460.5 | 48.34× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 41,356.4 | 794.6 | 52.05× faster |
| unique: axis=0, return index | 8 × 2 | 34,236.6 | 645.9 | 53.01× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 51,141.0 | 920.2 | 55.58× faster |
| var | 3 elements | 8,876.6 | 157.7 | 56.29× faster |
| unique: axis=0, return counts | 8 × 2 | 38,470.2 | 675.4 | 56.96× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 30,558.3 | 259.2 | 117.89× faster |
| 3D vector cross product | pre-existing rows | 14,583.3 | 115.2 | 126.59× faster |
| cross | 3 elements | 14,903.2 | 114.9 | 129.71× faster |
| Array protocol: repr | 3 int64 elements | 19,686.3 | 101.3 | 194.34× faster |
| coplanar | 4 points | 20,591.8 | 69.8 | 295.01× faster |
| coplanar | 1,024 points | 1,167,333.6 | 1,704.1 | 685.01× faster |
| get vector math | Python setting | — | 57.6 | — |
| set vector math | Python setting | — | 55.4 | — |
| vector math | Python setting | — | 1,067.0 | — |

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
