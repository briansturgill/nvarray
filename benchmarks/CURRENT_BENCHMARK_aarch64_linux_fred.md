# nvarray full benchmark (aarch64, linux)

**Run started** 2026-12-21 10:54 MST on **fred**

Transcendental math: **scalar default**

**4877 benchmark measurements** · **2437 NumPy comparisons**

nvarray faster than NumPy: **2383/2437**
Output reuse at or above 2.0× NumPy: **509/620**
Median nvarray vs NumPy: **2.78× faster** · Average nvarray vs NumPy: **4.57× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Column-major output rows time allocation. Output reuse rows supply a preallocated `out` and time the whole public call, including any intermediate allocations.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.
**Below 2.0×** marks an output reuse row below its speed target.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| 2D divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,135.3 | 11,124.3 | 5.21× slower |
| 2D true divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,146.3 | 11,122.4 | 5.18× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 117,200.1 | 329,877.9 | 2.81× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 7,521.0 | 18,770.0 | 2.50× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 1,993.4 | 4,808.4 | 2.41× slower |
| 2D multiply with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,131.8 | 4,608.3 | 2.16× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 3, float64/float64 | 110,104.8 | 234,029.6 | 2.13× slower |
| 2D add with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,152.5 | 4,483.5 | 2.08× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 109,283.4 | 221,195.5 | 2.02× slower |
| 2D subtract with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,152.9 | 4,352.5 | 2.02× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 3, float64/float64 | 1,887.4 | 3,799.6 | 2.01× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 2,079.6 | 4,163.3 | 2.00× slower |
| 3D vector unary plus **NumPy wins** | pre-existing rows | 222.3 | 434.6 | 1.96× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 108,290.6 | 205,977.7 | 1.90× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 3, float64/float64 | 104,333.5 | 197,528.3 | 1.89× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 4, float64/float64 | 117,107.2 | 221,430.3 | 1.89× slower |
| 2D less with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 97,630.4 | 184,344.1 | 1.89× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 35,937 × 2, float64/float64 | 99,912.0 | 183,160.1 | 1.83× slower |
| 2D multiply with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 476.6 | 872.7 | 1.83× slower |
| 2D add with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 474.6 | 862.9 | 1.82× slower |
| 2D subtract with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 487.5 | 881.3 | 1.81× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 1,994.8 | 3,501.8 | 1.76× slower |
| Output reuse: 2D minimum with broadcast row **Below 2.0×** | 512 × 2, float64/float64 | 1,806.8 | 3,117.3 | 1.73× slower |
| 2D minimum with broadcast row **NumPy wins** | 35,937 × 2, float64/float64 | 100,649.5 | 171,351.2 | 1.70× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 4, float64/float64 | 1,966.7 | 3,169.1 | 1.61× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 1,836.1 | 2,956.7 | 1.61× slower |
| 2D less with broadcast row **NumPy wins** | 512 × 3, float64/float64 | 2,012.6 | 3,096.9 | 1.54× slower |
| 2D minimum with broadcast row **NumPy wins** | 512 × 2, float64/float64 | 1,890.2 | 2,819.9 | 1.49× slower |
| 2D power with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 218,896.2 | 322,578.3 | 1.47× slower |
| 2D true divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 530.7 | 718.2 | 1.35× slower |
| 2D divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 529.1 | 700.1 | 1.32× slower |
| 2D floor divide with broadcast row **NumPy wins** | 35,937 × 3, int64/int64 | 196,570.8 | 260,047.6 | 1.32× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 546.0 | 699.7 | 1.28× slower |
| 2D power with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 4,157.1 | 5,297.6 | 1.27× slower |
| 2D floor divide with broadcast row **NumPy wins** | 512 × 3, int64/int64 | 3,121.1 | 3,744.8 | 1.20× slower |
| arange **NumPy wins** | 3 elements | 260.3 | 309.8 | 1.19× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 592.3 | 702.1 | 1.19× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 553.8 | 650.3 | 1.17× slower |
| 2D power with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 595.8 | 691.1 | 1.16× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 541.7 | 622.9 | 1.15× slower |
| 2D floor divide with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 602.1 | 691.5 | 1.15× slower |
| 2D remainder with broadcast output **Below 2.0×** | 8 × 3, float64/float64, reversed inputs, strided output | 544.4 | 622.5 | 1.14× slower |
| minimum **NumPy wins** | 512 × 1, float64 | 354.9 | 404.9 | 1.14× slower |
| 2D mod with broadcast output **Below 2.0×** | 8 × 3, float64/float64, contiguous | 541.3 | 603.2 | 1.11× slower |
| Output reuse: sinh **Below 2.0×** | 512 × 3, float64 | 9,774.9 | 10,100.2 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 60.3 | 62.1 | 1.03× slower |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 7,476.2 | 7,699.0 | 1.03× slower |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 10,270.9 | 10,549.3 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 60.5 | 62.1 | 1.03× slower |
| Output reuse: log1p **Below 2.0×** | 512 × 3, float64 | 15,175.9 | 15,509.7 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 61.3 | 62.4 | 1.02× slower |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 7,452.7 | 7,582.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 61.1 | 61.6 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 51.5 | 51.7 | 1.00× slower |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 904.1 | 903.5 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.9 | 51.7 | 1.00× faster |
| 2D clip with broadcast row | 35,937 × 3, float64, row bounds | 260,810.7 | 258,617.8 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 11,698.0 | 11,597.0 | 1.01× faster |
| minimum | 35,937 × 1, float64 | 8,017.0 | 7,928.8 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 10,644.0 | 10,442.9 | 1.02× faster |
| log10 | 1,024 elements | 5,028.6 | 4,932.6 | 1.02× faster |
| sinh | 1,024 elements | 5,978.2 | 5,856.7 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,740.0 | 9,539.1 | 1.02× faster |
| Output reuse: expm1 **Below 2.0×** | 512 × 3, float64 | 5,218.1 | 5,106.0 | 1.02× faster |
| arcsinh | 1,024 elements | 6,168.5 | 6,024.6 | 1.02× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,390.5 | 5,259.2 | 1.02× faster |
| Output reuse: arccos **Below 2.0×** | 512 × 3, float64 | 6,123.3 | 5,968.5 | 1.03× faster |
| Output reuse: arcsinh **Below 2.0×** | 512 × 3, float64 | 9,504.3 | 9,253.7 | 1.03× faster |
| Output reuse: arctan2 **Below 2.0×** | 512 × 3, float64 | 9,900.7 | 9,639.1 | 1.03× faster |
| Output reuse: log10 **Below 2.0×** | 512 × 3, float64 | 7,390.0 | 7,185.8 | 1.03× faster |
| Output reuse: arctan **Below 2.0×** | 512 × 3, float64 | 4,663.8 | 4,527.8 | 1.03× faster |
| log1p | 1,024 elements | 4,605.4 | 4,470.7 | 1.03× faster |
| arctan2 | 1,024 elements | 7,558.6 | 7,311.8 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 11,849.0 | 11,447.0 | 1.04× faster |
| Output reuse: arcsin **Below 2.0×** | 512 × 3, float64 | 5,825.6 | 5,627.1 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 8,535.0 | 8,233.9 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 8,434.0 | 8,133.9 | 1.04× faster |
| Output reuse: cos **Below 2.0×** | 512 × 3, float64 | 5,511.1 | 5,307.4 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 10,845.0 | 10,443.0 | 1.04× faster |
| Array method: tolist | 3 elements | 122.0 | 117.0 | 1.04× faster |
| Output reuse: tan **Below 2.0×** | 512 × 3, float64 | 5,736.1 | 5,496.1 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 10,342.0 | 9,890.5 | 1.05× faster |
| arctan | 1,024 elements | 3,264.4 | 3,114.4 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,242.0 | 9,740.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,040.9 | 9,539.1 | 1.05× faster |
| Output reuse: sin **Below 2.0×** | 512 × 3, float64 | 5,781.6 | 5,489.8 | 1.05× faster |
| arccos | 1,024 elements | 4,128.6 | 3,899.5 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 205.8 | 194.1 | 1.06× faster |
| cos | 1,024 elements | 4,171.0 | 3,928.1 | 1.06× faster |
| expm1 | 1,024 elements | 3,610.3 | 3,396.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 67,488.4 | 63,477.1 | 1.06× faster |
| 2D power with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 10,452.1 | 9,817.4 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,621.5 | 14,628.0 | 1.07× faster |
| arcsin | 1,024 elements | 3,976.4 | 3,719.2 | 1.07× faster |
| sin | 1,024 elements | 3,946.5 | 3,690.8 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 10,644.0 | 9,941.1 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,543.0 | 9,840.5 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 153.0 | 142.7 | 1.07× faster |
| power | 1,024 elements | 6,507.5 | 6,052.5 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 100.4 | 93.3 | 1.08× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 7,691.6 | 7,111.5 | 1.08× faster |
| Arguments: array copy | 8 × 3, float64 | 99.4 | 91.8 | 1.08× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 78,488.9 | 72,155.9 | 1.09× faster |
| sin out **Below 2.0×** | 512 elements | 1,947.9 | 1,787.3 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,205.0 | 1,105.0 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,205.0 | 1,104.0 | 1.09× faster |
| 2D remainder with broadcast row | 35,937 × 3, float64/float64 | 528,730.0 | 483,833.5 | 1.09× faster |
| Array method: tobytes | 3 elements | 91.1 | 83.0 | 1.10× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 7,559.4 | 6,880.1 | 1.10× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,105.0 | 1,004.0 | 1.10× faster |
| Array method: transpose | 3 elements | 189.5 | 171.8 | 1.10× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1,004.0 | 904.0 | 1.11× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,004.0 | 904.0 | 1.11× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1,005.0 | 903.5 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 64,949.6 | 58,378.2 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 196.5 | 175.5 | 1.12× faster |
| Arguments: asarray copy | 512 × 3, float64 | 183.5 | 163.2 | 1.12× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 904.1 | 803.5 | 1.13× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 904.0 | 803.0 | 1.13× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 7,563.3 | 6,709.4 | 1.13× faster |
| tan | 1,024 elements | 4,361.3 | 3,826.3 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 54,075.9 | 47,098.7 | 1.15× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,104.0 | 954.0 | 1.16× faster |
| Output reuse: power **Below 2.0×** | 512 × 3, float64 | 10,703.7 | 9,231.4 | 1.16× faster |
| pow | 1,024 elements | 6,500.3 | 5,558.6 | 1.17× faster |
| Array method: reshape | 1,024 elements | 155.7 | 132.9 | 1.17× faster |
| Output reuse: log2 **Below 2.0×** | 512 × 3, float64 | 5,101.5 | 4,341.2 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,047.4 | 890.6 | 1.18× faster |
| Array protocol: reversed | 3 int64 elements | 256.4 | 217.4 | 1.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,238.0 | 7,832.0 | 1.18× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 954.0 | 803.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 124.0 | 104.0 | 1.19× faster |
| 2D remainder with broadcast row | 512 × 3, float64/float64 | 8,162.4 | 6,831.7 | 1.19× faster |
| log2 | 1,024 elements | 3,515.8 | 2,916.0 | 1.21× faster |
| log | 1,024 elements | 3,427.1 | 2,839.1 | 1.21× faster |
| Output reuse: log **Below 2.0×** | 512 × 3, float64 | 4,991.8 | 4,124.6 | 1.21× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,104.0 | 904.0 | 1.22× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,105.0 | 903.0 | 1.22× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,338.0 | 7,581.0 | 1.23× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, reversed inputs, strided output | 2,157.2 | 1,749.3 | 1.23× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,004.0 | 804.0 | 1.25× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,004.0 | 804.0 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 112.4 | 89.5 | 1.26× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,234.1 | 6,526.5 | 1.26× faster |
| Array method: transpose | 1,024 elements | 184.5 | 145.5 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,405.9 | 1,105.0 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,405.9 | 1,104.0 | 1.27× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,155.0 | 904.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 106.4 | 82.8 | 1.29× faster |
| Array method: ravel | 3 elements | 107.2 | 83.3 | 1.29× faster |
| Output reuse: arcsinh **Below 2.0×** | 8 × 3, float64 | 337.2 | 261.6 | 1.29× faster |
| 2D logical xor with broadcast output **Below 2.0×** | 512 × 3, float64/float64, contiguous | 2,485.1 | 1,923.9 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,433.9 | 6,526.0 | 1.29× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,104.1 | 853.5 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,305.0 | 1,004.0 | 1.30× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,305.0 | 1,004.0 | 1.30× faster |
| 2D clip with broadcast row | 512 × 3, float64, row bounds | 5,347.8 | 4,109.5 | 1.30× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,191.6 | 910.0 | 1.31× faster |
| Output reuse: sinh **Below 2.0×** | 8 × 3, float64 | 315.3 | 240.0 | 1.31× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,204.0 | 904.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,205.0 | 904.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,205.0 | 904.0 | 1.33× faster |
| in-place power | 3 elements | 816.0 | 612.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,205.0 | 903.5 | 1.33× faster |
| Output reuse: sin **Below 2.0×** | 4 × 4 × 8, stepped int64 input and float64 output | 1,060.3 | 786.2 | 1.35× faster |
| Array method: reshape | 3 elements | 156.8 | 116.1 | 1.35× faster |
| Arguments: astype copy | 512 × 3, float64 | 193.7 | 142.7 | 1.36× faster |
| Output reuse: sqrt **Below 2.0×** | 512 × 3, float64 | 654.8 | 482.2 | 1.36× faster |
| zeros | 1,024 elements | 184.7 | 135.6 | 1.36× faster |
| Output reuse: exp **Below 2.0×** | 512 × 3, float64 | 4,119.8 | 3,008.3 | 1.37× faster |
| Output reuse: log10 **Below 2.0×** | 8 × 3, float64 | 295.8 | 215.6 | 1.37× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,105.0 | 803.5 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,104.5 | 803.0 | 1.38× faster |
| exp | 1,024 elements | 3,192.0 | 2,290.1 | 1.39× faster |
| Output reuse: log1p **Below 2.0×** | 8 × 3, float64 | 273.2 | 195.8 | 1.40× faster |
| Output reuse: arcsin **Below 2.0×** | 8 × 3, float64 | 267.7 | 188.5 | 1.42× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,027.0 | 718.0 | 1.43× faster |
| Output reuse: expm1 **Below 2.0×** | 8 × 3, float64 | 262.9 | 183.2 | 1.44× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,154.5 | 804.0 | 1.44× faster |
| nvarray | 3 elements | 119.6 | 81.1 | 1.47× faster |
| float64 | scalar 1,024 | 105.8 | 71.0 | 1.49× faster |
| in-place bitwise or | 3 elements | 918.1 | 612.0 | 1.50× faster |
| Arguments: empty like shape | 512 × 3, float64 | 336.5 | 224.3 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,540.1 | 1,026.0 | 1.50× faster |
| in-place left shift | 3 elements | 918.1 | 611.5 | 1.50× faster |
| Output reuse: arctan **Below 2.0×** | 8 × 3, float64 | 246.1 | 162.7 | 1.51× faster |
| float64 | scalar 3 | 106.5 | 70.2 | 1.52× faster |
| empty | 3 elements | 116.1 | 76.0 | 1.53× faster |
| sqrt | 1,024 elements | 533.3 | 348.6 | 1.53× faster |
| empty | 1,024 elements | 142.8 | 93.1 | 1.53× faster |
| sinh | 3 elements | 228.5 | 146.1 | 1.56× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,129.0 | 719.0 | 1.57× faster |
| sqrt out **Below 2.0×** | 512 elements | 441.8 | 281.2 | 1.57× faster |
| in-place power | 1,024 elements | 1,122.0 | 714.0 | 1.57× faster |
| nvarray | 1,024 elements | 186.6 | 118.7 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,130.0 | 718.5 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,720.5 | 1,089.4 | 1.58× faster |
| zeros | 3 elements | 120.9 | 76.5 | 1.58× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 975.0 | 616.0 | 1.58× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,642.5 | 1,026.0 | 1.60× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 10,292.0 | 6,426.9 | 1.60× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 10,142.0 | 6,326.0 | 1.60× faster |
| Output reuse: log2 **Below 2.0×** | 8 × 3, float64 | 253.5 | 156.1 | 1.62× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,334.9 | 821.0 | 1.63× faster |
| expm1 | 3 elements | 228.7 | 140.0 | 1.63× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 1,693.3 | 1,034.9 | 1.64× faster |
| Output reuse: tan **Below 2.0×** | 8 × 3, float64 | 266.6 | 162.4 | 1.64× faster |
| iterable | 1,024 elements | 102.9 | 62.4 | 1.65× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,694.0 | 1,027.0 | 1.65× faster |
| iterable | 3 elements | 102.4 | 61.6 | 1.66× faster |
| in-place mod | 3 elements | 1,019.0 | 612.0 | 1.67× faster |
| in-place bitwise and | 3 elements | 1,019.0 | 612.0 | 1.67× faster |
| in-place bitwise xor | 3 elements | 1,019.0 | 612.0 | 1.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,026.1 | 616.0 | 1.67× faster |
| sin out **Below 2.0×** | 8 elements | 301.2 | 180.8 | 1.67× faster |
| in-place floor divide | 3 elements | 1,019.9 | 612.0 | 1.67× faster |
| in-place right shift | 3 elements | 1,019.0 | 611.0 | 1.67× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 7,604.9 | 4,547.5 | 1.67× faster |
| arcsinh | 3 elements | 230.6 | 137.7 | 1.67× faster |
| arcsin | 3 elements | 239.5 | 142.4 | 1.68× faster |
| Output reuse: sin **Below 2.0×** | 8 × 3, float64 | 269.2 | 159.5 | 1.69× faster |
| Output reuse: cos **Below 2.0×** | 8 × 3, float64 | 260.8 | 153.7 | 1.70× faster |
| Output reuse: arccos **Below 2.0×** | 8 × 3, float64 | 297.9 | 175.5 | 1.70× faster |
| Output reuse: log **Below 2.0×** | 8 × 3, float64 | 262.4 | 154.2 | 1.70× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 7,620.2 | 4,477.3 | 1.70× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 35,937 × 4, float64/float64 | 108,880.5 | 63,565.1 | 1.71× faster |
| in-place bitwise or | 1,024 elements | 1,223.1 | 714.0 | 1.71× faster |
| in-place bitwise xor | 1,024 elements | 1,223.1 | 714.0 | 1.71× faster |
| fmin | 1,024 elements | 416.0 | 242.8 | 1.71× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,232.0 | 719.0 | 1.71× faster |
| in-place bitwise and | 1,024 elements | 1,224.0 | 714.0 | 1.71× faster |
| in-place right shift | 1,024 elements | 1,224.0 | 714.0 | 1.71× faster |
| in-place left shift | 1,024 elements | 1,224.0 | 713.0 | 1.72× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 7,712.8 | 4,487.5 | 1.72× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 3,117.4 | 1,806.6 | 1.73× faster |
| Output reuse: sqrt **Below 2.0×** | 16 × 8, float64, column-major input and output | 282.9 | 163.7 | 1.73× faster |
| Output reuse: square **Below 2.0×** | 16 × 8, float64, column-major input and output | 271.0 | 156.5 | 1.73× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 309.5 | 178.4 | 1.73× faster |
| 2D vector subtraction | pre-existing rows | 266.0 | 152.9 | 1.74× faster |
| log10 | 3 elements | 229.8 | 131.6 | 1.75× faster |
| exp | 3 elements | 230.6 | 131.9 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,437.0 | 821.0 | 1.75× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,437.0 | 821.0 | 1.75× faster |
| Output reuse: exp **Below 2.0×** | 8 × 3, float64 | 243.7 | 139.2 | 1.75× faster |
| log2 | 3 elements | 217.7 | 123.4 | 1.76× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 287.3 | 162.8 | 1.76× faster |
| log | 3 elements | 222.9 | 126.3 | 1.76× faster |
| Array method: flatten | 3 elements | 162.8 | 91.9 | 1.77× faster |
| Output reuse: divide **Below 2.0×** | 16 × 8, float64, column-major input and output | 285.0 | 160.8 | 1.77× faster |
| Output reuse: bitwise and **Below 2.0×** | 16 × 8, int64, column-major input and output | 335.9 | 189.4 | 1.77× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,429.4 | 805.9 | 1.77× faster |
| integer multiply | 1,024 elements, int64 | 551.0 | 310.4 | 1.78× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 284.0 | 159.3 | 1.78× faster |
| Output reuse: 2D less with broadcast row **Below 2.0×** | 512 × 4, float64/float64 | 1,915.3 | 1,073.9 | 1.78× faster |
| Output reuse: invert **Below 2.0×** | 128 × 256, int64, column-major input and output | 5,323.6 | 2,983.5 | 1.78× faster |
| Array method: copy | 3 elements | 160.1 | 89.7 | 1.78× faster |
| Column-major output: greater equal | 16 × 8, float64, transposed | 309.3 | 172.7 | 1.79× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, reversed inputs, strided output | 7,603.7 | 4,242.3 | 1.79× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 16,567.1 | 9,237.0 | 1.79× faster |
| Column-major output: less equal | 16 × 8, float64, transposed | 362.9 | 202.1 | 1.80× faster |
| Column-major output: equal | 16 × 8, float64, transposed | 312.1 | 173.7 | 1.80× faster |
| sqrt out **Below 2.0×** | 8 elements | 271.1 | 150.7 | 1.80× faster |
| 2D floor divide with broadcast output **Below 2.0×** | 512 × 3, float64/int64, contiguous | 7,691.6 | 4,263.1 | 1.80× faster |
| Column-major output: greater | 16 × 8, float64, transposed | 309.8 | 171.6 | 1.81× faster |
| Column-major output: less | 16 × 8, float64, transposed | 364.3 | 201.3 | 1.81× faster |
| Column-major output: not equal | 16 × 8, float64, transposed | 315.0 | 174.0 | 1.81× faster |
| arctan | 3 elements | 236.4 | 130.5 | 1.81× faster |
| interp | 128 × 128, strided float64 queries, 2 samples | 43,448.9 | 23,982.3 | 1.81× faster |
| where(condition): 1d | 8 elements | 291.2 | 160.7 | 1.81× faster |
| Column-major output: add | 16 × 8, float64, transposed | 317.7 | 175.3 | 1.81× faster |
| frombuffer.writable | 3 elements | 163.5 | 90.0 | 1.82× faster |
| log1p | 3 elements | 240.8 | 131.9 | 1.83× faster |
| frombuffer.writable | 1,024 elements | 164.0 | 89.8 | 1.83× faster |
| rad2deg | 3 elements | 208.3 | 113.6 | 1.83× faster |
| Array method: flatten | 1,024 elements | 318.0 | 173.2 | 1.84× faster |
| Output reuse: negative **Below 2.0×** | 16 × 8, float64, column-major input and output | 273.9 | 148.8 | 1.84× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, float64, column-major input and output | 288.7 | 156.5 | 1.84× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,464.0 | 1,334.9 | 1.85× faster |
| Output reuse: invert **Below 2.0×** | 16 × 8, int64, column-major input and output | 274.4 | 148.5 | 1.85× faster |
| Array method: copy | 1,024 elements | 322.8 | 174.6 | 1.85× faster |
| radians | 3 elements | 202.9 | 109.6 | 1.85× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 395.6 | 213.5 | 1.85× faster |
| Column-major output: bitwise xor | 16 × 8, int64, transposed | 306.5 | 165.2 | 1.86× faster |
| Output reuse: floor **Below 2.0×** | 16 × 8, float64, column-major input and output | 271.6 | 146.2 | 1.86× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,334.0 | 718.0 | 1.86× faster |
| Column-major output: square | 16 × 8, float64, transposed | 279.7 | 150.5 | 1.86× faster |
| Output reuse: absolute **Below 2.0×** | 16 × 8, float64, column-major input and output | 327.4 | 176.1 | 1.86× faster |
| Arguments: empty like shape | 8 × 3, float64 | 271.2 | 145.8 | 1.86× faster |
| deg2rad | 3 elements | 206.7 | 111.1 | 1.86× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 319.3 | 171.6 | 1.86× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 683.1 | 367.0 | 1.86× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 3,101.3 | 1,663.1 | 1.86× faster |
| empty like | 1,024 elements | 215.3 | 115.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,012.0 | 1,607.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,012.0 | 1,607.0 | 1.87× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,506.1 | 803.5 | 1.87× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,012.0 | 1,606.5 | 1.87× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 382.3 | 203.9 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,012.0 | 1,606.1 | 1.88× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 319.5 | 170.3 | 1.88× faster |
| Column-major output: bitwise and | 16 × 8, int64, transposed | 309.5 | 164.5 | 1.88× faster |
| Output reuse: absolute **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,121.3 | 2,717.9 | 1.88× faster |
| Output reuse: bitwise xor **Below 2.0×** | 16 × 8, int64, column-major input and output | 302.7 | 160.6 | 1.88× faster |
| arctan2 | 3 elements | 243.8 | 129.2 | 1.89× faster |
| integer subtract | 1,024 elements, int64 | 448.4 | 237.5 | 1.89× faster |
| degrees | 3 elements | 208.5 | 110.3 | 1.89× faster |
| Output reuse: add **Below 2.0×** | 16 × 8, int64, column-major input and output | 304.8 | 161.1 | 1.89× faster |
| Output reuse: multiply **Below 2.0×** | 16 × 8, float64, column-major input and output | 288.7 | 152.5 | 1.89× faster |
| Output reuse: floor **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,167.8 | 2,729.0 | 1.89× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 279.5 | 147.5 | 1.89× faster |
| Output reuse: subtract **Below 2.0×** | 16 × 8, float64, column-major input and output | 290.5 | 153.3 | 1.89× faster |
| Output reuse: arctan2 **Below 2.0×** | 8 × 3, float64 | 455.1 | 240.0 | 1.90× faster |
| integer less equal | 1,024 elements, int64 | 383.9 | 202.3 | 1.90× faster |
| concatenate | 1,024 elements | 673.5 | 354.3 | 1.90× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 297.7 | 156.6 | 1.90× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 7,958.3 | 4,174.9 | 1.91× faster |
| Output reuse: bitwise or **Below 2.0×** | 16 × 8, int64, column-major input and output | 358.8 | 188.2 | 1.91× faster |
| divide | 1,024 elements | 458.8 | 240.5 | 1.91× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 277.7 | 145.5 | 1.91× faster |
| Output reuse: negative **Below 2.0×** | 128 × 256, float64, column-major input and output | 5,071.8 | 2,653.9 | 1.91× faster |
| sin | 3 elements | 211.3 | 110.5 | 1.91× faster |
| ravel multi index | 16 × 16, broadcast, per-axis modes | 1,881.8 | 982.9 | 1.91× faster |
| Column-major output: add | 16 × 8, int64, transposed | 310.3 | 162.0 | 1.92× faster |
| 2D mod with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 8,024.6 | 4,188.6 | 1.92× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, contiguous | 7,873.2 | 4,106.6 | 1.92× faster |
| 2D remainder with broadcast output **Below 2.0×** | 512 × 3, int64/float64, reversed inputs, strided output | 8,070.1 | 4,209.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,410.6 | 733.8 | 1.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 12,953.1 | 6,728.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,712.0 | 1,405.9 | 1.93× faster |
| Output reuse: greater **Below 2.0×** | 16 × 8, float64, column-major input and output | 306.6 | 158.8 | 1.93× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,304.5 | 6,878.0 | 1.93× faster |
| Array method: astype | 3 elements | 205.4 | 105.7 | 1.94× faster |
| Column-major output: logical not | 16 × 8, float64, transposed | 310.8 | 159.5 | 1.95× faster |
| integer operator.multiply | 1,024 elements, int64 | 598.1 | 306.9 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 897.4 | 460.3 | 1.95× faster |
| Arguments: fmin zero out **Below 2.0×** | 512 × 3, float64 | 795.3 | 407.8 | 1.95× faster |
| fmin.different | 1,024 elements | 419.0 | 214.8 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,410.2 | 721.7 | 1.95× faster |
| Output reuse: trunc **Below 2.0×** | 512 × 3, float64 | 417.2 | 213.5 | 1.95× faster |
| integer minimum | 1,024 elements, int64 | 427.8 | 218.4 | 1.96× faster |
| integer maximum | 1,024 elements, int64 | 429.9 | 219.3 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 861.7 | 439.5 | 1.96× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 660.4 | 336.0 | 1.97× faster |
| Arguments: tobytes order | 8 × 3, float64 | 218.4 | 111.1 | 1.97× faster |
| Output reuse: logical not **Below 2.0×** | 16 × 8, float64, column-major input and output | 363.9 | 185.1 | 1.97× faster |
| true divide | 1,024 elements | 472.2 | 239.9 | 1.97× faster |
| 2D less equal with broadcast output **Below 2.0×** | 512 × 3, int64/int64, contiguous | 1,848.6 | 938.6 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 1,413.0 | 716.9 | 1.97× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 5,022.3 | 2,546.1 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 261.9 | 132.7 | 1.97× faster |
| add | 1,024 elements | 435.4 | 220.4 | 1.98× faster |
| Output reuse: less equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 289.0 | 146.2 | 1.98× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 4,943.9 | 2,499.0 | 1.98× faster |
| Output reuse: greater equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 352.1 | 177.9 | 1.98× faster |
| Output reuse: logical or **Below 2.0×** | 16 × 8, float64, column-major input and output | 394.6 | 199.2 | 1.98× faster |
| arccos | 3 elements | 212.6 | 107.3 | 1.98× faster |
| cos | 3 elements | 214.0 | 108.0 | 1.98× faster |
| minimum | 1,024 elements | 439.6 | 221.8 | 1.98× faster |
| empty like | 3 elements | 188.4 | 95.0 | 1.98× faster |
| tan | 3 elements | 193.0 | 96.8 | 1.99× faster |
| Output reuse: equal **Below 2.0×** | 16 × 8, float64, column-major input and output | 293.5 | 147.2 | 1.99× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,552.8 | 1,280.3 | 1.99× faster |
| Output reuse: bitwise or **Below 2.0×** | 128 × 256, int64, column-major input and output | 7,605.6 | 3,809.1 | 2.00× faster |
| integer operator.power | 3 elements, int64 | 242.2 | 121.3 | 2.00× faster |
| Output reuse: square **Below 2.0×** | 512 × 3, float64 | 355.1 | 177.7 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,811.0 | 1,406.1 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,811.1 | 1,406.1 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,811.1 | 1,406.0 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,606.5 | 803.5 | 2.00× faster |
| integer equal | 1,024 elements, int64 | 369.3 | 184.7 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,310.0 | 1,155.0 | 2.00× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 419.0 | 209.5 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 1,905.0 | 951.9 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,027.0 | 513.0 | 2.00× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 362.3 | 180.7 | 2.00× faster |
| bitwise or | 1,024 elements | 462.1 | 230.1 | 2.01× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 855.7 | 426.0 | 2.01× faster |
| Output reuse: less | 16 × 8, float64, column-major input and output | 297.0 | 147.5 | 2.01× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,909.4 | 946.1 | 2.02× faster |
| Output reuse: power | 8 × 3, float64 | 449.0 | 222.4 | 2.02× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 316.0 | 156.4 | 2.02× faster |
| square | 1,024 elements | 370.1 | 182.9 | 2.02× faster |
| column stack | 1,024 elements | 1,522.9 | 752.5 | 2.02× faster |
| bitwise and | 1,024 elements | 468.9 | 231.1 | 2.03× faster |
| integer floor divide | 3 elements, int64 | 227.0 | 111.8 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 1,925.4 | 947.6 | 2.03× faster |
| isnan | 1,024 elements | 350.8 | 172.4 | 2.03× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 5,551.0 | 2,727.6 | 2.04× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 475.7 | 233.7 | 2.04× faster |
| Output reuse: ceil | 512 × 3, float64 | 353.7 | 173.7 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 651.2 | 319.6 | 2.04× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,105.2 | 4,468.6 | 2.04× faster |
| Arguments: astype dtype | 512 × 3, float64 | 540.4 | 265.1 | 2.04× faster |
| isinf | 1,024 elements | 347.2 | 170.3 | 2.04× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 617.9 | 302.7 | 2.04× faster |
| fromiter | 3 elements | 375.5 | 183.8 | 2.04× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,439.0 | 4,619.0 | 2.04× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,836.0 | 4,318.0 | 2.05× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 5,302.7 | 2,590.3 | 2.05× faster |
| integer less | 1,024 elements, int64 | 385.7 | 188.4 | 2.05× faster |
| maximum | 1,024 elements | 442.9 | 215.8 | 2.05× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,941.1 | 945.3 | 2.05× faster |
| isinf | 3 elements | 220.0 | 107.1 | 2.05× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,489.0 | 4,619.0 | 2.05× faster |
| isfinite | 3 elements | 219.0 | 106.6 | 2.05× faster |
| Output reuse: floor | 512 × 3, float64 | 360.8 | 175.6 | 2.05× faster |
| Output reuse: isfinite | 512 × 3, float64 | 331.1 | 161.1 | 2.06× faster |
| operator.divmod | 3 elements | 518.8 | 252.4 | 2.06× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 754.5 | 367.0 | 2.06× faster |
| signbit | 3 elements | 213.5 | 103.7 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 1,942.3 | 943.3 | 2.06× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 3,145.7 | 1,527.2 | 2.06× faster |
| integer greater equal | 1,024 elements, int64 | 385.5 | 186.9 | 2.06× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 425.3 | 206.1 | 2.06× faster |
| Output reuse: abs | 512 × 3, float64 | 360.8 | 174.8 | 2.06× faster |
| Output reuse: rint | 512 × 3, float64 | 350.3 | 169.5 | 2.07× faster |
| multiply | 1,024 elements | 436.4 | 211.1 | 2.07× faster |
| Output reuse: negative | 512 × 3, float64 | 356.6 | 172.4 | 2.07× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 351.1 | 169.6 | 2.07× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 335.5 | 162.0 | 2.07× faster |
| where(condition): 2d | 8 × 2 | 436.8 | 210.9 | 2.07× faster |
| less equal | 1,024 elements | 395.7 | 190.7 | 2.07× faster |
| Column-major output: bitwise or | 16 × 8, int64, transposed | 343.0 | 165.3 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 382.9 | 184.5 | 2.08× faster |
| isnan | 3 elements | 221.3 | 106.6 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,250.6 | 1,084.1 | 2.08× faster |
| less | 1,024 elements | 397.0 | 190.6 | 2.08× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,346.8 | 2,563.5 | 2.09× faster |
| Arguments: bincount weights | 8 elements | 342.3 | 164.1 | 2.09× faster |
| greater | 1,024 elements | 396.4 | 189.8 | 2.09× faster |
| Row scatter | 64 × 48 × 8, int64 to float64, reversed row indices | 5,471.8 | 2,617.9 | 2.09× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,310.0 | 1,104.1 | 2.09× faster |
| equal | 1,024 elements | 397.5 | 189.9 | 2.09× faster |
| greater equal | 1,024 elements | 397.3 | 189.8 | 2.09× faster |
| sign | 1,024 elements | 646.7 | 308.8 | 2.09× faster |
| Column-major output: square | 128 × 256, float64, transposed | 4,883.1 | 2,331.6 | 2.09× faster |
| Output reuse: not equal | 16 × 8, float64, column-major input and output | 312.5 | 149.2 | 2.09× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,836.0 | 4,216.9 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 697.0 | 332.6 | 2.10× faster |
| sort | 256 × 64, finite float64, strided axis 0 | 384,638.4 | 183,433.2 | 2.10× faster |
| Output reuse: divide | 512 × 3, float64 | 578.8 | 275.8 | 2.10× faster |
| 2D repeat, axis 0 | 48 × 64, count 2 | 1,536.0 | 731.2 | 2.10× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 640.7 | 304.7 | 2.10× faster |
| Output reuse: divmod | 8 × 3, float64 | 673.3 | 320.0 | 2.10× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 707.3 | 336.0 | 2.11× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 10,714.2 | 5,086.0 | 2.11× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 7,878.4 | 3,737.4 | 2.11× faster |
| bitwise xor | 1,024 elements | 483.7 | 229.1 | 2.11× faster |
| integer remainder | 3 elements, int64 | 229.4 | 108.6 | 2.11× faster |
| Output reuse: sign | 512 × 3, float64 | 801.4 | 379.3 | 2.11× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 7,737.6 | 3,652.2 | 2.12× faster |
| integer mod | 3 elements, int64 | 230.4 | 108.6 | 2.12× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,707.0 | 804.0 | 2.12× faster |
| rint | 3 elements | 201.5 | 94.8 | 2.13× faster |
| integer divmod | 3 elements, int64 | 506.1 | 238.1 | 2.13× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,707.0 | 803.0 | 2.13× faster |
| integer add | 1,024 elements, int64 | 444.4 | 208.8 | 2.13× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 582.4 | 273.5 | 2.13× faster |
| operator.xor | 1,024 elements | 472.3 | 221.7 | 2.13× faster |
| concatenate | 3 elements | 465.1 | 218.2 | 2.13× faster |
| pow | 3 elements | 244.5 | 114.7 | 2.13× faster |
| power | 3 elements | 243.8 | 114.3 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 721.4 | 338.2 | 2.13× faster |
| 2D vector component-wise division | pre-existing rows | 228.4 | 107.0 | 2.13× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, contiguous | 1,889.8 | 884.9 | 2.14× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 719.0 | 336.5 | 2.14× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 16,769.0 | 7,832.1 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 636.3 | 297.1 | 2.14× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 664.0 | 309.1 | 2.15× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 446.3 | 207.5 | 2.15× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 5,289.2 | 2,458.5 | 2.15× faster |
| square | 3 elements | 221.6 | 102.9 | 2.15× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 393.6 | 182.7 | 2.15× faster |
| isfinite | 1,024 elements | 339.8 | 157.7 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,812.0 | 1,305.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,901.5 | 882.1 | 2.16× faster |
| 2D logical and with broadcast output | 512 × 3, float64/float64, contiguous | 2,365.9 | 1,097.4 | 2.16× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 3, float64/float64 | 103,476.0 | 47,996.0 | 2.16× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 690.9 | 320.4 | 2.16× faster |
| fmax | 1,024 elements | 443.2 | 205.5 | 2.16× faster |
| hypot | 3 elements | 232.1 | 107.6 | 2.16× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 5,594.3 | 2,591.0 | 2.16× faster |
| sign | 3 elements | 210.4 | 97.3 | 2.16× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 521.3 | 240.8 | 2.16× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,334.0 | 616.1 | 2.17× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 477.4 | 220.4 | 2.17× faster |
| Output reuse: fmax | 512 × 3, float64 | 701.2 | 323.7 | 2.17× faster |
| size | 1,024 elements | 177.9 | 82.1 | 2.17× faster |
| maximum | 3 elements | 232.8 | 107.1 | 2.17× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 517.0 | 237.7 | 2.18× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 2,012.7 | 924.7 | 2.18× faster |
| integer operator.equal | 1,024 elements, int64 | 398.4 | 182.9 | 2.18× faster |
| size | 3 elements | 179.5 | 82.4 | 2.18× faster |
| bitwise invert | 3 elements | 205.5 | 94.3 | 2.18× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 648.8 | 297.5 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,410.0 | 1,105.0 | 2.18× faster |
| integer operator.less equal | 1,024 elements, int64 | 402.7 | 184.6 | 2.18× faster |
| array | 3 elements | 198.6 | 91.0 | 2.18× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,074.4 | 492.1 | 2.18× faster |
| logical and | 3 elements | 234.3 | 107.3 | 2.18× faster |
| integer negative | 1,024 elements, int64 | 383.3 | 175.5 | 2.18× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,927.8 | 882.5 | 2.18× faster |
| sort | 256 × 64, int64, wide range, strided axis 0 | 282,779.3 | 129,391.7 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,865.8 | 853.5 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,339.0 | 4,267.6 | 2.19× faster |
| minimum | 3 elements | 233.3 | 106.6 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 694.2 | 316.9 | 2.19× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 8,027.9 | 3,661.6 | 2.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 18,275.0 | 8,334.1 | 2.19× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 395.4 | 180.2 | 2.19× faster |
| negative | 1,024 elements | 381.0 | 173.6 | 2.19× faster |
| subtract | 1,024 elements | 450.1 | 205.0 | 2.20× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 851.3 | 387.5 | 2.20× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 486.1 | 221.2 | 2.20× faster |
| Output reuse: logical xor | 16 × 8, float64, column-major input and output | 359.8 | 163.7 | 2.20× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 15,706.6 | 7,144.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 611.1 | 277.9 | 2.20× faster |
| integer operator.less | 1,024 elements, int64 | 402.6 | 183.0 | 2.20× faster |
| floor | 1,024 elements | 377.7 | 171.6 | 2.20× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, contiguous | 1,863.9 | 846.8 | 2.20× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 1,871.7 | 850.0 | 2.20× faster |
| isscalar | 3 elements | 475.0 | 215.7 | 2.20× faster |
| Strided predicates: isnan | 16 × 8, float64, transposed, column-major output | 209.7 | 95.2 | 2.20× faster |
| signbit | 1,024 elements | 324.8 | 147.4 | 2.20× faster |
| ndim | 3 elements | 146.1 | 66.3 | 2.20× faster |
| Array method: astype | 1,024 elements | 444.9 | 201.8 | 2.20× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 19,265.7 | 8,738.1 | 2.20× faster |
| integer not equal | 1,024 elements, int64 | 411.4 | 186.5 | 2.21× faster |
| rint | 1,024 elements | 357.0 | 161.8 | 2.21× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 635.5 | 287.9 | 2.21× faster |
| invert | 3 elements | 208.4 | 94.4 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, contiguous | 1,905.8 | 862.5 | 2.21× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 17,973.9 | 8,133.5 | 2.21× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 8,024.3 | 3,631.1 | 2.21× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,352.3 | 611.5 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,899.9 | 858.6 | 2.21× faster |
| integer operator.greater equal | 1,024 elements, int64 | 402.9 | 182.0 | 2.21× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 404.7 | 182.8 | 2.21× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,113.0 | 1,405.9 | 2.21× faster |
| bitwise not | 3 elements | 207.1 | 93.5 | 2.21× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 7,463.5 | 3,366.8 | 2.22× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 294.7 | 132.8 | 2.22× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,007.9 | 904.0 | 2.22× faster |
| right shift | 1,024 elements | 537.4 | 241.7 | 2.22× faster |
| integer operator.greater | 1,024 elements, int64 | 402.5 | 181.0 | 2.22× faster |
| Output reuse: greater | 512 × 3, float64 | 477.7 | 214.8 | 2.22× faster |
| Output reuse: greater equal | 512 × 3, float64 | 480.1 | 215.8 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 712.7 | 320.1 | 2.23× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 2,126.2 | 954.9 | 2.23× faster |
| where(condition): 1d | 512 elements | 984.1 | 441.8 | 2.23× faster |
| 2D divide with broadcast output | 8 × 3, float64/float64, contiguous | 480.1 | 215.3 | 2.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 476.7 | 213.7 | 2.23× faster |
| ndim | 1,024 elements | 147.9 | 66.3 | 2.23× faster |
| Output reuse: less | 512 × 3, float64 | 476.4 | 213.5 | 2.23× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 3,623.5 | 1,623.6 | 2.23× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 695.0 | 311.4 | 2.23× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 713.9 | 319.7 | 2.23× faster |
| not equal | 1,024 elements | 422.5 | 189.1 | 2.23× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,458.0 | 652.5 | 2.23× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 653.6 | 292.3 | 2.24× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 779.2 | 348.4 | 2.24× faster |
| Output reuse: add | 512 × 3, float64 | 511.7 | 228.7 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,438.0 | 4,217.0 | 2.24× faster |
| trunc | 3 elements | 246.3 | 110.0 | 2.24× faster |
| absolute | 1,024 elements | 382.0 | 170.6 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,811.0 | 1,255.0 | 2.24× faster |
| copysign | 3 elements | 232.5 | 103.8 | 2.24× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 7,697.2 | 3,436.2 | 2.24× faster |
| integer operator.subtract | 1,024 elements, int64 | 501.6 | 223.9 | 2.24× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 629.1 | 280.7 | 2.24× faster |
| Output reuse: equal | 512 × 3, float64 | 478.5 | 213.5 | 2.24× faster |
| Output reuse: degrees | 8 × 3, float64 | 200.6 | 89.5 | 2.24× faster |
| Output reuse: clip | 512 × 3, float64 | 1,563.1 | 697.2 | 2.24× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 7,411.5 | 3,305.7 | 2.24× faster |
| integer maximum | 3 elements, int64 | 226.4 | 100.9 | 2.24× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 295.4 | 131.5 | 2.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 340.6 | 151.6 | 2.25× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 599.3 | 266.7 | 2.25× faster |
| integer minimum | 3 elements, int64 | 226.7 | 100.8 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,771.5 | 1,232.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,037.0 | 4,017.0 | 2.25× faster |
| Arguments: astype dtype | 8 × 3, float64 | 195.5 | 86.9 | 2.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,711.0 | 1,205.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,711.0 | 1,205.0 | 2.25× faster |
| ceil | 1,024 elements | 378.4 | 168.1 | 2.25× faster |
| Array method: min | 1,024 elements | 455.2 | 202.2 | 2.25× faster |
| abs | 1,024 elements | 386.2 | 171.5 | 2.25× faster |
| fabs | 3 elements | 214.0 | 95.0 | 2.25× faster |
| Output reuse: radians | 8 × 3, float64 | 199.2 | 88.4 | 2.25× faster |
| Array method: max | 1,024 elements | 460.1 | 204.0 | 2.26× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, Boolean indices | 4,698.1 | 2,083.0 | 2.26× faster |
| integer operator.negative | 1,024 elements, int64 | 385.3 | 170.8 | 2.26× faster |
| Output reuse: add | 32,768 elements, packed float64 | 7,816.3 | 3,464.1 | 2.26× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 631.1 | 279.5 | 2.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 343.5 | 152.1 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 678.4 | 300.3 | 2.26× faster |
| 2D add with broadcast output | 8 × 3, float64/float64, contiguous | 502.8 | 222.4 | 2.26× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 638.3 | 282.3 | 2.26× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, column-major output | 209.7 | 92.7 | 2.26× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 8,110.1 | 3,579.9 | 2.27× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 1,965.4 | 867.2 | 2.27× faster |
| sum | 4 × 32 × 8 × 8, bool, strided axes (0, 2) | 15,576.4 | 6,870.2 | 2.27× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 615.4 | 271.4 | 2.27× faster |
| integer negative | 3 elements, int64 | 210.6 | 92.8 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 627.1 | 276.3 | 2.27× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 7,890.6 | 3,472.9 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,566.0 | 1,129.0 | 2.27× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 13,477.5 | 5,928.7 | 2.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 204.6 | 90.0 | 2.27× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 678.9 | 298.5 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,137.0 | 4,017.0 | 2.27× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 927.8 | 407.8 | 2.28× faster |
| 2D multiply with broadcast output | 8 × 3, float64/float64, contiguous | 485.6 | 213.4 | 2.28× faster |
| integer absolute | 3 elements, int64 | 204.4 | 89.8 | 2.28× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,044.2 | 897.2 | 2.28× faster |
| Output reuse: 2D less with broadcast row | 512 × 3, float64/float64 | 1,938.4 | 850.4 | 2.28× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 15,430.6 | 6,768.1 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 650.0 | 285.1 | 2.28× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 480.5 | 210.6 | 2.28× faster |
| Strided predicates: signbit | 16 × 8, float64, transposed, column-major output | 200.8 | 88.0 | 2.28× faster |
| atleast 1d | 3 elements | 218.7 | 95.8 | 2.28× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,007.2 | 1,754.6 | 2.28× faster |
| 2D repeat, axis 1 | 64 × 48, reversed bool, variable counts | 6,272.8 | 2,745.9 | 2.28× faster |
| Column-major output: logical or | 128 × 256, float64, transposed | 15,321.6 | 6,698.4 | 2.29× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 3,096.0 | 1,351.3 | 2.29× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 7,678.7 | 3,350.3 | 2.29× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 484.2 | 211.2 | 2.29× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 15,058.2 | 6,566.4 | 2.29× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 7,731.7 | 3,371.4 | 2.29× faster |
| integer abs | 3 elements, int64 | 204.8 | 89.3 | 2.29× faster |
| operator.floordiv | 3 elements | 241.4 | 105.2 | 2.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,007.4 | 874.7 | 2.29× faster |
| Output reuse: add | 1,024 elements, packed float64 | 406.2 | 176.9 | 2.30× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 472.6 | 205.5 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,309.0 | 1,004.0 | 2.30× faster |
| Output reuse: vecdot | 8 × 3, float64 | 448.5 | 195.0 | 2.30× faster |
| Arguments: transpose axes | 512 × 3, float64 | 469.0 | 203.9 | 2.30× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 7,277.1 | 3,162.4 | 2.30× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 506.2 | 219.7 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,643.0 | 4,618.0 | 2.30× faster |
| reshape | 1,024 elements | 470.9 | 204.2 | 2.31× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 484.2 | 209.9 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 725.7 | 314.4 | 2.31× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 532.3 | 230.6 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 696.9 | 301.9 | 2.31× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 7,435.0 | 3,220.1 | 2.31× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 723.3 | 312.9 | 2.31× faster |
| atleast 1d | 1,024 elements | 220.3 | 95.3 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,794.0 | 4,669.0 | 2.31× faster |
| column stack | 3 elements | 1,040.2 | 449.8 | 2.31× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 606.0 | 262.0 | 2.31× faster |
| trunc | 1,024 elements | 415.3 | 179.5 | 2.31× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 7,587.2 | 3,277.7 | 2.31× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 657.6 | 283.9 | 2.32× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 644.4 | 278.1 | 2.32× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,977.2 | 853.1 | 2.32× faster |
| Array protocol: unpickle | 3 int64 elements | 2,315.7 | 998.7 | 2.32× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,560.0 | 1,104.0 | 2.32× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 320.8 | 138.3 | 2.32× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,182.7 | 509.8 | 2.32× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 471.5 | 203.2 | 2.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,263.1 | 1,405.9 | 2.32× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 475.4 | 204.7 | 2.32× faster |
| operator.right shift | 1,024 elements | 533.9 | 229.7 | 2.32× faster |
| Arguments: reshape copy | 512 × 3, float64 | 948.2 | 407.8 | 2.33× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 502.7 | 216.1 | 2.33× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step 2 | 13,570.5 | 5,832.5 | 2.33× faster |
| Column-major output: add | 128 × 256, float64, transposed | 7,699.0 | 3,308.5 | 2.33× faster |
| integer operator.add | 1,024 elements, int64 | 465.9 | 200.2 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 495.8 | 212.9 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 626.0 | 268.7 | 2.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 699.3 | 299.9 | 2.33× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 513.1 | 220.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,358.5 | 1,011.2 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,811.0 | 1,205.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,109.0 | 904.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,033.3 | 871.5 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,811.5 | 1,205.0 | 2.33× faster |
| Arguments: bincount weights | 512 elements | 856.4 | 367.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,109.0 | 903.0 | 2.34× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 363.2 | 155.5 | 2.34× faster |
| transpose | 1 × 3 | 292.7 | 125.3 | 2.34× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 545.3 | 233.4 | 2.34× faster |
| left shift | 1,024 elements | 523.0 | 223.8 | 2.34× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 658.8 | 281.9 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 492.0 | 210.4 | 2.34× faster |
| argsort | 256 × 64, int64, wide range, strided axis 0 | 325,719.3 | 139,165.7 | 2.34× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 619.9 | 264.6 | 2.34× faster |
| diagonal | 1 × 3 | 467.4 | 199.5 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 854.7 | 364.7 | 2.34× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.4 | 1,305.0 | 2.35× faster |
| Strided predicates: isinf | 16 × 8, float64, transposed, column-major output | 230.7 | 98.3 | 2.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 498.5 | 212.2 | 2.35× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 312.8 | 133.1 | 2.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,359.6 | 1,004.0 | 2.35× faster |
| Column-major output: add | 128 × 256, int64, transposed | 7,427.8 | 3,160.4 | 2.35× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 943.9 | 401.6 | 2.35× faster |
| result type | 3 elements | 155.6 | 66.2 | 2.35× faster |
| result type | 1,024 elements | 155.5 | 66.1 | 2.35× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 5,960.4 | 2,529.5 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 204.3 | 86.7 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,313.1 | 1,405.5 | 2.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,627.0 | 2,811.0 | 2.36× faster |
| integer operator.not equal | 1,024 elements, int64 | 428.0 | 181.5 | 2.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,313.5 | 1,405.0 | 2.36× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 347.4 | 147.3 | 2.36× faster |
| fmin | 3 elements | 243.8 | 103.3 | 2.36× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 335.2 | 142.0 | 2.36× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 718.9 | 304.3 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,611.0 | 1,105.0 | 2.36× faster |
| argsort | 256 × 64, finite float64, strided axis 0 | 422,772.3 | 178,862.9 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,611.0 | 1,104.5 | 2.36× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,611.0 | 1,104.5 | 2.36× faster |
| diag | 3 elements | 717.7 | 303.5 | 2.36× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,374.9 | 580.9 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 684.8 | 289.1 | 2.37× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, contiguous | 476.6 | 201.2 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 625.6 | 264.0 | 2.37× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 611.9 | 258.2 | 2.37× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,908.0 | 804.0 | 2.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,908.0 | 804.0 | 2.37× faster |
| logical not | 3 elements | 209.1 | 88.1 | 2.37× faster |
| in-place floor divide | 1,024 elements | 1,936.9 | 816.0 | 2.37× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 6,056.9 | 2,551.1 | 2.37× faster |
| negative | 3 elements | 210.4 | 88.6 | 2.37× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/float64, contiguous | 476.9 | 200.8 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,907.9 | 803.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,907.9 | 803.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,907.9 | 803.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,907.9 | 803.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,907.9 | 803.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,907.9 | 803.0 | 2.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,908.0 | 803.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,908.0 | 803.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,908.0 | 803.0 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,908.0 | 803.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,908.0 | 803.0 | 2.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,908.0 | 803.0 | 2.38× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,908.0 | 803.0 | 2.38× faster |
| logical xor | 3 elements | 231.2 | 97.3 | 2.38× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,907.9 | 802.9 | 2.38× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,908.0 | 802.9 | 2.38× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,908.0 | 802.9 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,908.0 | 802.9 | 2.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,908.0 | 802.9 | 2.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,908.0 | 802.9 | 2.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,908.0 | 802.9 | 2.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,908.0 | 802.9 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 576.2 | 242.4 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 204.8 | 86.1 | 2.38× faster |
| clip | 64 × 64, int64, broadcast array bounds | 7,278.6 | 3,059.6 | 2.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 625.2 | 262.8 | 2.38× faster |
| 2D repeat, axis 1 | 8 × 12, reversed bool, variable counts | 812.8 | 341.4 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 653.6 | 274.3 | 2.38× faster |
| positive | 3 elements | 209.7 | 88.0 | 2.38× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 676.5 | 283.8 | 2.38× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,113.1 | 1,305.9 | 2.38× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,112.0 | 1,305.0 | 2.38× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, contiguous | 473.4 | 198.5 | 2.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 491.1 | 205.9 | 2.39× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,112.9 | 1,305.0 | 2.39× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 667.2 | 279.5 | 2.39× faster |
| abs | 3 elements | 210.1 | 88.0 | 2.39× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 472.2 | 197.7 | 2.39× faster |
| 2D tile | 48 × 64, reps (2, 3) | 5,498.4 | 2,300.3 | 2.39× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 669.6 | 279.9 | 2.39× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 5,429.3 | 2,268.2 | 2.39× faster |
| 2D less with broadcast output | 8 × 3, float64/float64, contiguous | 476.9 | 199.2 | 2.39× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 15,769.8 | 6,583.7 | 2.40× faster |
| Output reuse: signbit | 512 × 3, float64 | 308.5 | 128.7 | 2.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/float64, contiguous | 490.7 | 204.7 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 474.2 | 197.7 | 2.40× faster |
| absolute | 3 elements | 211.8 | 88.3 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 480.0 | 200.1 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,409.4 | 1,004.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,410.0 | 1,004.0 | 2.40× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 5,688.2 | 2,367.4 | 2.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,202.8 | 916.6 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 479.7 | 199.6 | 2.40× faster |
| add | 3 elements | 226.5 | 94.2 | 2.40× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 475.4 | 197.7 | 2.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/float64, contiguous | 480.1 | 199.6 | 2.41× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 3,206.4 | 1,332.2 | 2.41× faster |
| 2D not equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 480.5 | 199.6 | 2.41× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,661.0 | 1,105.0 | 2.41× faster |
| multiply | 3 elements | 228.1 | 94.7 | 2.41× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,228.6 | 509.8 | 2.41× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 682.4 | 283.1 | 2.41× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 693.3 | 287.5 | 2.41× faster |
| isscalar | 1,024 elements | 513.7 | 213.0 | 2.41× faster |
| 2D equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 475.4 | 196.9 | 2.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 633.1 | 262.0 | 2.42× faster |
| integer positive | 3 elements, int64 | 209.7 | 86.7 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,987.0 | 3,715.0 | 2.42× faster |
| atleast 2d | 1,024 elements | 411.4 | 170.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,309.0 | 954.0 | 2.42× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,010.6 | 830.7 | 2.42× faster |
| Output reuse: positive | 4 × 512 × 8, reversed float64 input and stepped output | 12,297.2 | 5,080.6 | 2.42× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 476.6 | 196.9 | 2.42× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 5,734.7 | 2,368.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,740.0 | 4,017.0 | 2.42× faster |
| bincount | 3 elements | 257.9 | 106.3 | 2.43× faster |
| frombuffer | 1,024 elements | 192.5 | 79.3 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,535.0 | 3,514.5 | 2.43× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,490.0 | 1,437.0 | 2.43× faster |
| frombuffer | 3 elements | 194.3 | 80.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,535.0 | 3,514.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 501.7 | 206.3 | 2.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,097.0 | 451.0 | 2.43× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 593.4 | 243.8 | 2.43× faster |
| copysign | 1,024 elements | 696.8 | 286.2 | 2.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,958.0 | 804.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,539.0 | 3,916.0 | 2.44× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 620.5 | 254.6 | 2.44× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 520.1 | 213.4 | 2.44× faster |
| atleast 2d | 3 elements | 415.1 | 170.3 | 2.44× faster |
| transpose | 16 × 64 | 288.7 | 118.4 | 2.44× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,958.0 | 803.0 | 2.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,958.0 | 803.0 | 2.44× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,958.0 | 803.0 | 2.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,958.0 | 803.0 | 2.44× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,958.0 | 803.0 | 2.44× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,958.0 | 803.0 | 2.44× faster |
| Output reuse: subtract | 512 × 3, float64 | 544.3 | 223.2 | 2.44× faster |
| divmod | 1,024 elements | 4,752.6 | 1,948.8 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 353.8 | 145.0 | 2.44× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 476.1 | 195.0 | 2.44× faster |
| Truth queries: nonzero | 3 × 6 × 4, float64, reversed batches, stepped last axis | 903.0 | 369.8 | 2.44× faster |
| Column-major output: less | 128 × 256, float64, transposed | 5,849.0 | 2,394.8 | 2.44× faster |
| operator.left shift | 1,024 elements | 571.7 | 234.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,209.0 | 904.0 | 2.44× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,018.7 | 825.8 | 2.44× faster |
| logical or | 3 elements | 233.1 | 95.3 | 2.45× faster |
| integer operator.remainder | 3 elements, int64 | 247.3 | 101.1 | 2.45× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,209.0 | 903.0 | 2.45× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 3,238.4 | 1,323.6 | 2.45× faster |
| Output reuse: multiply | 512 × 3, float64 | 543.8 | 222.1 | 2.45× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 9,139.1 | 3,730.9 | 2.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 618.3 | 252.2 | 2.45× faster |
| Output reuse: floor divide | 8 × 3, float64 | 393.0 | 160.3 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,335.7 | 952.7 | 2.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,711.0 | 1,105.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,711.0 | 1,105.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,321.6 | 946.1 | 2.45× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 584.4 | 238.1 | 2.45× faster |
| 2D true divide with broadcast output | 8 × 3, float64/float64, contiguous | 527.5 | 214.9 | 2.45× faster |
| sum | 4 × 32 × 8 × 8, int64, strided axes (0, 2) | 14,222.0 | 5,792.9 | 2.46× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 248.7 | 101.3 | 2.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 475.8 | 193.8 | 2.46× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 5,894.2 | 2,400.6 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,711.0 | 1,104.1 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,711.0 | 1,104.1 | 2.46× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,711.0 | 1,104.0 | 2.46× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 640.5 | 260.8 | 2.46× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,246.7 | 913.5 | 2.46× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 489.5 | 198.9 | 2.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,213.5 | 1,305.5 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 472.2 | 191.8 | 2.46× faster |
| unravel index | 3 elements | 457.5 | 185.7 | 2.46× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 524.0 | 212.6 | 2.46× faster |
| Output reuse: not equal | 512 × 3, float64 | 528.0 | 214.2 | 2.46× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 445.1 | 180.5 | 2.47× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 488.5 | 197.8 | 2.47× faster |
| linalg.norm | 24 × 18, float64, ord='nuc' | 20,701.9 | 8,379.6 | 2.47× faster |
| copy | 1,024 elements | 430.3 | 174.0 | 2.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 593.0 | 239.7 | 2.47× faster |
| floor | 3 elements | 209.5 | 84.6 | 2.48× faster |
| integer equal | 3 elements, int64 | 225.5 | 91.0 | 2.48× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 499.7 | 201.6 | 2.48× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 5,784.7 | 2,332.9 | 2.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,728.0 | 2,711.0 | 2.48× faster |
| integer absolute | 1,024 elements, int64 | 429.4 | 173.0 | 2.48× faster |
| integer operator.invert | 3 elements, int64 | 219.5 | 88.4 | 2.48× faster |
| Strided predicates: contains | 4 × 32 × 32, float64, absent value, reversed batches, stepped last axis | 2,857.7 | 1,149.8 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,736.0 | 3,514.0 | 2.49× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,344.7 | 942.1 | 2.49× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,640.0 | 3,866.0 | 2.49× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,007.9 | 804.0 | 2.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 497.7 | 199.2 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,007.9 | 803.5 | 2.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,510.0 | 1,004.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,539.0 | 3,815.5 | 2.50× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,041.1 | 4,016.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,013.1 | 1,205.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,007.9 | 803.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,007.9 | 803.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,007.9 | 803.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,007.9 | 803.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,007.9 | 803.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,007.9 | 803.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,007.9 | 803.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,008.0 | 803.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,008.0 | 803.0 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,008.0 | 803.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,008.0 | 803.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,008.0 | 803.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,008.0 | 803.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,008.0 | 803.0 | 2.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,008.0 | 802.9 | 2.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,008.0 | 802.9 | 2.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,008.0 | 802.9 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,008.5 | 803.0 | 2.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,055.3 | 821.7 | 2.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,008.6 | 803.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,008.6 | 803.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,687.7 | 674.0 | 2.50× faster |
| unravel index | 1,024 elements | 1,567.2 | 625.5 | 2.51× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 474.2 | 189.1 | 2.51× faster |
| integer abs | 1,024 elements, int64 | 434.2 | 173.1 | 2.51× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 535.4 | 213.4 | 2.51× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 9,371.6 | 3,733.7 | 2.51× faster |
| Output reuse: square | 8 × 3, float64 | 192.4 | 76.6 | 2.51× faster |
| 2D less equal with broadcast output | 8 × 3, float64/float64, contiguous | 478.9 | 190.6 | 2.51× faster |
| bitwise not | 1,024 elements | 428.3 | 170.4 | 2.51× faster |
| Typed indices: take | 1,024 indices, transposed int64 matrix, wrap mode | 94,282.7 | 37,497.7 | 2.51× faster |
| Array method: prod | 3 elements | 398.3 | 158.3 | 2.52× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 539.3 | 214.2 | 2.52× faster |
| nanmax | 1,024 elements, finite/NaN | 1,640.5 | 651.5 | 2.52× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 527.5 | 209.4 | 2.52× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 974.0 | 386.6 | 2.52× faster |
| bitwise invert | 1,024 elements | 428.2 | 169.9 | 2.52× faster |
| integer add | 3 elements, int64 | 218.9 | 86.8 | 2.52× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,141.5 | 4,016.0 | 2.53× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,640.0 | 3,815.5 | 2.53× faster |
| nonzero | 3 elements | 397.7 | 157.4 | 2.53× faster |
| Typed indices: take | 32 indices, int64 matrix, reversed 3D int64 indices | 816.6 | 323.1 | 2.53× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 612.3 | 242.2 | 2.53× faster |
| searchsorted | 1,024 elements | 8,525.2 | 3,371.3 | 2.53× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 500.1 | 197.7 | 2.53× faster |
| invert | 1,024 elements | 433.6 | 171.2 | 2.53× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 595.4 | 235.0 | 2.53× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,907.9 | 753.0 | 2.53× faster |
| Arguments: fromiter count | 8 Python integers | 504.7 | 199.1 | 2.53× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 538.5 | 212.2 | 2.54× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 479.7 | 189.0 | 2.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,941.0 | 3,916.0 | 2.54× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,941.1 | 3,916.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,314.0 | 1,305.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 1,205.0 | 2.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 372.6 | 146.6 | 2.54× faster |
| integer pow | 3 elements, int64 | 221.7 | 87.2 | 2.54× faster |
| integer operator.negative | 3 elements, int64 | 224.5 | 88.3 | 2.54× faster |
| ceil | 3 elements | 210.6 | 82.8 | 2.54× faster |
| fmax | 3 elements | 249.0 | 97.8 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,189.8 | 859.8 | 2.55× faster |
| true divide | 3 elements | 218.8 | 85.8 | 2.55× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 517.3 | 202.8 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,394.9 | 938.6 | 2.55× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 6,002.0 | 2,352.1 | 2.55× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,739.0 | 3,815.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,274.1 | 890.4 | 2.55× faster |
| logical and | 1,024 elements | 739.7 | 289.6 | 2.55× faster |
| subtract | 3 elements | 229.4 | 89.8 | 2.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 333.0 | 130.2 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,211.8 | 864.5 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,269.8 | 886.8 | 2.56× faster |
| integer positive | 1,024 elements, int64 | 430.8 | 168.3 | 2.56× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,610.0 | 1,019.6 | 2.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,058.0 | 803.0 | 2.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,058.5 | 803.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,058.5 | 802.9 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 546.7 | 212.9 | 2.57× faster |
| Output reuse: invert | 4 × 512 × 8, reversed int64 input and stepped output | 13,090.2 | 5,096.5 | 2.57× faster |
| integer operator.positive | 1,024 elements, int64 | 438.6 | 170.7 | 2.57× faster |
| operator.floordiv | 1,024 elements | 1,125.2 | 437.9 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,807.0 | 703.0 | 2.57× faster |
| Output reuse: concatenate | 8 × 3, float64 | 465.6 | 181.1 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,808.0 | 703.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,276.9 | 885.3 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,808.0 | 702.9 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,807.9 | 702.5 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,808.0 | 702.5 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 486.8 | 189.1 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,535.0 | 3,314.0 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,535.0 | 3,313.1 | 2.58× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 4,375.7 | 1,696.7 | 2.58× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 710.5 | 275.5 | 2.58× faster |
| bool | scalar 1,024 | 161.8 | 62.7 | 2.58× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 4,438.2 | 1,719.8 | 2.58× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 622.5 | 241.2 | 2.58× faster |
| operator.divmod | 1,024 elements | 1,788.2 | 692.1 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,240.8 | 867.2 | 2.58× faster |
| nanmin | 1,024 elements, finite/NaN | 1,585.0 | 613.0 | 2.59× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 489.5 | 189.1 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,247.5 | 868.0 | 2.59× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 465.6 | 179.8 | 2.59× faster |
| sum | 4 × 4 × 8 × 8, bool, strided axes (0, 2) | 3,160.9 | 1,220.1 | 2.59× faster |
| Output reuse: maximum | 512 × 3, float64 | 696.4 | 268.5 | 2.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,640.0 | 3,716.0 | 2.59× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 4,635.4 | 1,786.7 | 2.59× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,263.2 | 872.3 | 2.59× faster |
| full | 1,024 elements | 786.4 | 302.9 | 2.60× faster |
| Output reuse: minimum | 512 × 3, float64 | 693.3 | 266.9 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 537.0 | 206.7 | 2.60× faster |
| integer greater | 3 elements, int64 | 221.2 | 85.1 | 2.60× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 489.5 | 188.3 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,610.0 | 1,004.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,610.5 | 1,004.0 | 2.60× faster |
| sum method: out | 8 × 4 × 3, float64 | 913.7 | 351.4 | 2.60× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 753.0 | 2.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,958.0 | 753.0 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,611.0 | 1,004.1 | 2.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,611.0 | 1,004.1 | 2.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,611.1 | 1,004.1 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,611.0 | 1,004.0 | 2.60× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,684.4 | 647.6 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 540.9 | 207.9 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,264.7 | 870.4 | 2.60× faster |
| divide | 3 elements | 225.4 | 86.6 | 2.60× faster |
| integer operator.absolute | 1,024 elements, int64 | 436.9 | 167.8 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 539.3 | 207.1 | 2.60× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 6,065.5 | 2,329.1 | 2.60× faster |
| sqrt | 3 elements | 204.5 | 78.5 | 2.61× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,009.3 | 387.4 | 2.61× faster |
| round.decimals | 1,024 elements | 1,916.2 | 735.0 | 2.61× faster |
| 2D greater with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,286.7 | 876.6 | 2.61× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 548.7 | 210.2 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 4,824.0 | 1,848.0 | 2.61× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,824.0 | 1,848.0 | 2.61× faster |
| Output reuse: remainder | 8 × 3, float64 | 385.1 | 147.4 | 2.61× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 513.0 | 196.1 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,414.0 | 1,305.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,414.0 | 1,305.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,414.0 | 1,305.0 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,414.0 | 1,305.0 | 2.62× faster |
| Output reuse: logical not | 8 × 3, float64 | 192.1 | 73.4 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 548.3 | 209.4 | 2.62× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 497.0 | 189.8 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 554.2 | 211.4 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 223.3 | 85.1 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,108.5 | 803.5 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,217.0 | 1,607.0 | 2.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,217.0 | 1,607.0 | 2.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,109.1 | 803.5 | 2.62× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,107.9 | 803.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,108.0 | 803.0 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,543.0 | 4,016.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,108.0 | 802.9 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,108.0 | 802.9 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,109.0 | 803.0 | 2.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,109.0 | 803.0 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,109.0 | 803.0 | 2.63× faster |
| integer not equal | 3 elements, int64 | 226.4 | 86.2 | 2.63× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,281.2 | 868.4 | 2.63× faster |
| integer multiply | 3 elements, int64 | 228.1 | 86.8 | 2.63× faster |
| shape | 1,024 elements | 167.4 | 63.7 | 2.63× faster |
| bool | scalar 3 | 163.5 | 62.2 | 2.63× faster |
| floor divide | 3 elements | 238.2 | 90.6 | 2.63× faster |
| 2D vector unary plus | pre-existing rows | 220.6 | 83.9 | 2.63× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 489.4 | 186.1 | 2.63× faster |
| 2D equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,287.9 | 869.6 | 2.63× faster |
| shape | 3 elements | 166.9 | 63.4 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,844.6 | 4,117.0 | 2.63× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 10,441.5 | 3,955.7 | 2.64× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 620.5 | 234.9 | 2.64× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,517.7 | 953.0 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 544.0 | 205.9 | 2.64× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,798.0 | 1,437.0 | 2.64× faster |
| 2D divide with broadcast row | 512 × 4, float64/float64 | 4,477.2 | 1,693.5 | 2.64× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,113.6 | 4,960.2 | 2.64× faster |
| not equal | 3 elements | 231.1 | 87.4 | 2.64× faster |
| integer divmod | 1,024 elements, int64 | 1,793.2 | 678.1 | 2.64× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 560.1 | 211.8 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,303.2 | 870.7 | 2.65× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,857.5 | 702.0 | 2.65× faster |
| remainder | 3 elements | 222.4 | 84.0 | 2.65× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 364.4 | 137.3 | 2.65× faster |
| round.decimals | 3 elements | 1,433.8 | 540.2 | 2.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,688.7 | 1,012.3 | 2.66× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 662.8 | 249.4 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,354.0 | 5,021.0 | 2.66× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 567.6 | 213.4 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,354.9 | 5,020.1 | 2.66× faster |
| logical or | 1,024 elements | 727.6 | 273.5 | 2.66× faster |
| equal | 3 elements | 232.9 | 87.5 | 2.66× faster |
| count nonzero | 3 elements | 220.0 | 82.6 | 2.66× faster |
| integer power | 3 elements, int64 | 246.3 | 92.4 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,008.0 | 753.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,008.0 | 753.0 | 2.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,008.0 | 753.0 | 2.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,008.0 | 753.0 | 2.67× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,008.0 | 753.0 | 2.67× faster |
| integer less equal | 3 elements, int64 | 228.9 | 85.8 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 642.3 | 240.6 | 2.67× faster |
| integer less | 3 elements, int64 | 230.6 | 86.3 | 2.67× faster |
| integer operator.positive | 3 elements, int64 | 225.0 | 84.2 | 2.67× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 14,359.0 | 5,372.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 555.8 | 207.9 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,153.5 | 4,920.0 | 2.67× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 11,376.5 | 4,252.4 | 2.68× faster |
| greater equal | 3 elements | 235.8 | 88.0 | 2.68× faster |
| Arguments: unique equal nan | 512 elements | 6,204.0 | 2,314.4 | 2.68× faster |
| around.decimals | 1,024 elements | 1,972.2 | 735.5 | 2.68× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 5,926.4 | 2,209.6 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,045.0 | 4,117.0 | 2.68× faster |
| integer greater equal | 3 elements, int64 | 230.2 | 85.8 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,326.3 | 866.8 | 2.68× faster |
| greater | 3 elements | 235.0 | 87.5 | 2.69× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 11,326.3 | 4,217.2 | 2.69× faster |
| Arguments: tobytes order | 512 × 3, float64 | 876.8 | 326.3 | 2.69× faster |
| reshape | 3 elements | 486.7 | 181.1 | 2.69× faster |
| bitwise and | 3 elements | 228.5 | 85.0 | 2.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 735.4 | 273.5 | 2.69× faster |
| 3D vector negation | pre-existing rows | 224.7 | 83.5 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,543.0 | 3,916.0 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,543.5 | 3,916.1 | 2.69× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,125.8 | 2,645.4 | 2.69× faster |
| bitwise xor | 3 elements | 231.6 | 85.9 | 2.70× faster |
| eye | 32 × 32 | 1,078.1 | 399.8 | 2.70× faster |
| Output reuse: invert | 8 × 3, int64 | 203.7 | 75.5 | 2.70× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 4,462.7 | 1,653.6 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,711.0 | 1,004.5 | 2.70× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,711.0 | 1,004.1 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,711.0 | 1,004.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,711.0 | 1,004.0 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,711.0 | 1,004.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,711.1 | 1,004.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,711.1 | 1,004.0 | 2.70× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 575.4 | 213.0 | 2.70× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 622.1 | 230.2 | 2.70× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,019.5 | 377.2 | 2.70× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 666.8 | 246.6 | 2.70× faster |
| Output reuse: sign | 8 × 3, float64 | 195.0 | 72.1 | 2.70× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,963.3 | 1,095.5 | 2.70× faster |
| less | 3 elements | 236.3 | 87.3 | 2.71× faster |
| Strided predicates: signbit | 8 × 16, float64, fully reversed | 327.0 | 120.7 | 2.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,343.0 | 3,815.5 | 2.71× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 589.1 | 217.3 | 2.71× faster |
| where(condition): 2d | 512 × 2 | 3,675.0 | 1,355.5 | 2.71× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 10,274.0 | 3,789.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,907.0 | 703.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,907.0 | 703.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,907.5 | 703.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,907.5 | 703.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,907.9 | 703.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,907.9 | 703.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,907.9 | 703.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,908.0 | 703.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,908.0 | 703.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,908.0 | 703.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,908.0 | 703.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,908.0 | 703.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,908.0 | 703.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,908.0 | 703.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,907.9 | 702.9 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,907.9 | 702.9 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,908.0 | 702.9 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,908.0 | 702.9 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,816.0 | 1,405.5 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 779.5 | 287.1 | 2.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,907.9 | 702.5 | 2.72× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,907.9 | 702.0 | 2.72× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,908.0 | 702.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,643.5 | 3,916.0 | 2.72× faster |
| Output reuse: invert | 512 × 3, int64 | 453.8 | 166.9 | 2.72× faster |
| less equal | 3 elements | 236.6 | 87.0 | 2.72× faster |
| integer operator.invert | 1,024 elements, int64 | 440.9 | 162.1 | 2.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,414.0 | 1,255.0 | 2.72× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,414.0 | 1,255.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,794.0 | 3,966.0 | 2.72× faster |
| bitwise or | 3 elements | 231.4 | 85.0 | 2.72× faster |
| 2D vector negation | pre-existing rows | 224.1 | 82.2 | 2.73× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 369.5 | 135.3 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 10,844.0 | 3,966.0 | 2.73× faster |
| floor divide | 1,024 elements | 4,292.5 | 1,568.4 | 2.74× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 16,117.0 | 5,887.1 | 2.74× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 637.5 | 232.6 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,294.1 | 837.0 | 2.74× faster |
| Array protocol: pickle | 3 int64 elements | 3,672.4 | 1,339.2 | 2.74× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 14,057.0 | 5,121.0 | 2.74× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 611.9 | 222.8 | 2.75× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 611.1 | 222.4 | 2.75× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,761.5 | 1,004.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,209.0 | 803.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,209.0 | 802.9 | 2.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 675.2 | 245.4 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,393.8 | 870.0 | 2.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 631.5 | 229.5 | 2.75× faster |
| in-place mod | 1,024 elements | 2,243.0 | 815.0 | 2.75× faster |
| around.decimals | 3 elements | 1,498.5 | 544.0 | 2.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 564.4 | 204.7 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,389.8 | 866.0 | 2.76× faster |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 428.0 | 155.0 | 2.76× faster |
| right shift | 3 elements | 229.5 | 83.1 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,319.6 | 839.0 | 2.76× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,216.9 | 801.7 | 2.77× faster |
| sum | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,220.0 | 5,499.3 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,844.0 | 3,916.0 | 2.77× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 571.5 | 206.3 | 2.77× faster |
| Output reuse: nanmax along axis 0 | 8 × 33, float64, finite/NaN | 1,506.0 | 543.5 | 2.77× faster |
| full like | 1,024 elements | 920.9 | 332.2 | 2.77× faster |
| integer subtract | 3 elements, int64 | 229.0 | 82.6 | 2.77× faster |
| Array method: min | 3 elements | 342.2 | 123.4 | 2.77× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 573.4 | 206.7 | 2.77× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 680.0 | 245.0 | 2.78× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,344.3 | 844.5 | 2.78× faster |
| Arguments: reshape copy | 8 × 3, float64 | 709.9 | 255.6 | 2.78× faster |
| Output reuse: floor divide | 512 × 3, float64 | 6,697.6 | 2,406.9 | 2.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,342.0 | 3,714.9 | 2.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,958.0 | 703.0 | 2.79× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 703.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,399.3 | 860.5 | 2.79× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,661.0 | 954.0 | 2.79× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 10,196.3 | 3,655.3 | 2.79× faster |
| Output reuse: sqrt | 8 × 3, float64 | 190.8 | 68.4 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,339.6 | 838.6 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,392.5 | 3,714.9 | 2.80× faster |
| Array method: max | 3 elements | 343.0 | 122.6 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,310.6 | 825.6 | 2.80× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,811.0 | 1,004.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,811.0 | 1,004.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,349.0 | 838.6 | 2.80× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,294.9 | 817.4 | 2.81× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 340.0 | 121.1 | 2.81× faster |
| diag | 32 elements | 975.4 | 347.4 | 2.81× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,583.2 | 1,275.7 | 2.81× faster |
| fmin.different | 3 elements | 225.0 | 80.0 | 2.81× faster |
| eye | 2 × 2 | 806.2 | 286.4 | 2.81× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 593.0 | 210.6 | 2.82× faster |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 2,119.3 | 752.4 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,112.5 | 1,105.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,112.9 | 1,105.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,112.9 | 1,105.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,113.1 | 1,105.0 | 2.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,097.0 | 1,099.0 | 2.82× faster |
| left shift | 3 elements | 233.1 | 82.7 | 2.82× faster |
| vstack | 1,024 elements | 1,481.8 | 525.6 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,112.9 | 1,104.0 | 2.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,113.0 | 1,104.0 | 2.82× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 604.0 | 214.2 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,363.6 | 838.2 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,498.5 | 886.0 | 2.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,346.0 | 4,016.9 | 2.82× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 567.9 | 200.8 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,177.6 | 768.0 | 2.84× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 641.7 | 226.3 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,543.0 | 3,715.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,543.0 | 3,715.0 | 2.84× faster |
| 3D vector addition | pre-existing rows | 246.3 | 86.7 | 2.84× faster |
| bincount | 64 × 64, flattened, stepped float64 weights | 7,638.3 | 2,688.6 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 589.9 | 207.5 | 2.84× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 529.9 | 186.3 | 2.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,857.5 | 653.0 | 2.84× faster |
| Output reuse: 2D divide with broadcast row | 512 × 4, float64/float64 | 1,979.2 | 695.5 | 2.85× faster |
| 2D add with broadcast row | 512 × 4, float64/float64 | 2,146.3 | 753.4 | 2.85× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,866.0 | 1,355.5 | 2.85× faster |
| diagonal | 32 × 32 | 497.7 | 174.5 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,007.9 | 703.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,007.9 | 703.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,008.0 | 703.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,008.0 | 703.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,008.0 | 703.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,008.0 | 703.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,008.0 | 703.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,008.0 | 703.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,008.0 | 703.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,007.9 | 702.9 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,008.0 | 702.9 | 2.86× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 409.1 | 143.2 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,008.5 | 703.0 | 2.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,467.1 | 862.9 | 2.86× faster |
| mean | 4 × 32 × 8 × 8, float64, strided axes (0, 2) | 15,982.1 | 5,585.9 | 2.86× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,163.0 | 1,105.0 | 2.86× faster |
| Output reuse: isnan | 8 × 3, float64 | 189.8 | 66.3 | 2.86× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,163.0 | 1,104.0 | 2.87× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,163.0 | 1,104.0 | 2.87× faster |
| Output reuse: floor | 8 × 3, float64 | 221.9 | 77.4 | 2.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 190.3 | 66.3 | 2.87× faster |
| 3D vector component-wise division | pre-existing rows | 237.0 | 82.5 | 2.87× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,309.0 | 802.9 | 2.88× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,310.0 | 803.0 | 2.88× faster |
| 2D vector addition | pre-existing rows | 246.0 | 85.5 | 2.88× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 984.1 | 341.4 | 2.88× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 655.6 | 227.4 | 2.88× faster |
| 2D add with broadcast row | 512 × 3, float64/int64 | 2,355.1 | 816.7 | 2.88× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 608.7 | 211.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,765.6 | 1,305.0 | 2.89× faster |
| 2D less with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,179.6 | 755.0 | 2.89× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 625.7 | 216.7 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,611.0 | 904.1 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,522.0 | 1,908.0 | 2.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,522.0 | 1,907.9 | 2.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 246.9 | 85.3 | 2.89× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 588.3 | 203.2 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,362.0 | 815.8 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,458.9 | 848.8 | 2.90× faster |
| Output reuse: isfinite | 8 × 3, float64 | 191.6 | 66.1 | 2.90× faster |
| isclose | 128 × 128, strided int64, broadcast column | 44,837.5 | 15,458.6 | 2.90× faster |
| Output reuse: signbit | 8 × 3, float64 | 187.1 | 64.5 | 2.90× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,123.2 | 731.5 | 2.90× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,739.9 | 599.4 | 2.90× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 659.6 | 226.9 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,213.1 | 1,105.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,212.9 | 1,104.0 | 2.91× faster |
| copy | 3 elements | 275.3 | 94.5 | 2.91× faster |
| Output reuse: negative | 8 × 3, float64 | 190.3 | 65.3 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,479.7 | 850.4 | 2.92× faster |
| Output reuse: abs | 8 × 3, float64 | 190.6 | 65.3 | 2.92× faster |
| 2D vector component-wise multiplication | pre-existing rows | 246.7 | 84.4 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,908.0 | 652.5 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,908.0 | 652.5 | 2.92× faster |
| Output reuse: rint | 8 × 3, float64 | 183.2 | 62.6 | 2.93× faster |
| flip | 3 elements | 372.4 | 127.1 | 2.93× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,209.0 | 753.0 | 2.93× faster |
| squeeze | 1 × 3 | 256.4 | 87.4 | 2.93× faster |
| integer operator.power | 1,024 elements, int64 | 1,334.2 | 454.1 | 2.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 931.0 | 316.8 | 2.94× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step -1 | 13,440.2 | 4,570.0 | 2.94× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 590.7 | 200.8 | 2.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 187.4 | 63.7 | 2.94× faster |
| flip | 1,024 elements | 371.1 | 126.1 | 2.94× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,661.0 | 903.5 | 2.95× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,094.5 | 371.5 | 2.95× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 619.3 | 210.2 | 2.95× faster |
| Output reuse: copysign | 512 × 3, float64 | 919.1 | 311.9 | 2.95× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 13,479.0 | 4,570.0 | 2.95× faster |
| sort | 3 elements, non-monotonic | 495.0 | 167.8 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,924.0 | 2,008.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,924.0 | 2,007.9 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,226.0 | 2,109.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,226.0 | 2,108.5 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,226.0 | 2,108.5 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,225.5 | 2,108.0 | 2.95× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 610.7 | 206.7 | 2.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,527.1 | 2,209.0 | 2.95× faster |
| interp.periodic | 1,024 elements | 21,054.7 | 7,117.2 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,715.0 | 1,255.0 | 2.96× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 472.2 | 159.2 | 2.97× faster |
| Output reuse: fabs | 8 × 3, float64 | 219.5 | 74.0 | 2.97× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 626.4 | 211.0 | 2.97× faster |
| normalize | 1,024 elements | 1,639.0 | 551.8 | 2.97× faster |
| Output reuse: 2D less with broadcast row | 512 × 2, float64/float64 | 1,840.7 | 617.7 | 2.98× faster |
| Output reuse: trunc | 8 × 3, float64 | 221.3 | 74.2 | 2.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,706.9 | 572.3 | 2.98× faster |
| integer operator.not equal | 3 elements, int64 | 247.4 | 82.9 | 2.98× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 347.2 | 116.3 | 2.99× faster |
| Array method: all | 1,024 elements | 742.5 | 248.3 | 2.99× faster |
| Arguments: interp period | 512 elements | 8,477.5 | 2,834.4 | 2.99× faster |
| integer operator.less equal | 3 elements, int64 | 246.5 | 82.4 | 2.99× faster |
| operator.left shift | 3 elements | 252.3 | 84.3 | 2.99× faster |
| integer operator.greater equal | 3 elements, int64 | 247.6 | 82.7 | 2.99× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,807.0 | 603.0 | 3.00× faster |
| integer operator.greater | 3 elements, int64 | 247.1 | 82.4 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,711.5 | 904.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,012.0 | 1,004.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,012.0 | 1,004.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,109.0 | 703.0 | 3.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,109.0 | 703.0 | 3.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,109.1 | 703.0 | 3.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,040.4 | 680.1 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,012.5 | 1,004.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,711.0 | 903.5 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,314.0 | 1,104.0 | 3.00× faster |
| integer operator.equal | 3 elements, int64 | 247.3 | 82.2 | 3.01× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,134.4 | 376.5 | 3.01× faster |
| Arguments: take clip | 512 × 3, float64 | 1,661.9 | 550.6 | 3.02× faster |
| outer | 1,024 elements | 6,206.7 | 2,055.3 | 3.02× faster |
| random.rand | 3 elements | 2,200.0 | 728.5 | 3.02× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,063.0 | 351.9 | 3.02× faster |
| Strided predicates: isnan | 8 × 16, float64, fully reversed | 391.5 | 129.5 | 3.02× faster |
| Output reuse: 2D less with broadcast row | 35,937 × 2, float64/float64 | 96,578.3 | 31,937.5 | 3.02× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,644.0 | 3,514.0 | 3.03× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,405.0 | 4,418.0 | 3.03× faster |
| Output reuse: positive | 8 × 3, float64 | 191.9 | 63.2 | 3.04× faster |
| 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,045.2 | 673.3 | 3.04× faster |
| int64 | scalar 3 | 186.0 | 61.2 | 3.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,020.8 | 664.8 | 3.04× faster |
| Strided predicates: isfinite | 8 × 16, float64, fully reversed | 333.0 | 109.5 | 3.04× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,995.0 | 3,615.0 | 3.04× faster |
| integer operator.less | 3 elements, int64 | 249.0 | 81.8 | 3.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,734.6 | 569.8 | 3.04× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,212.9 | 1,054.5 | 3.05× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 674.4 | 221.3 | 3.05× faster |
| sum | 4 × 4 × 8 × 8, int64, strided axes (0, 2) | 2,842.9 | 932.7 | 3.05× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 366.9 | 120.3 | 3.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,062.5 | 1,004.1 | 3.05× faster |
| operator.right shift | 3 elements | 231.8 | 76.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,824.0 | 1,908.0 | 3.05× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 577.8 | 189.1 | 3.06× faster |
| frombuffer.offset | 1,024 elements | 361.5 | 118.3 | 3.06× faster |
| fliplr | 3 elements | 302.1 | 98.7 | 3.06× faster |
| 3D vector subtraction | pre-existing rows | 268.5 | 87.7 | 3.06× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,460.0 | 803.0 | 3.06× faster |
| fliplr | 1,024 elements | 256.6 | 83.7 | 3.07× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,187.8 | 387.4 | 3.07× faster |
| frombuffer.offset | 3 elements | 361.8 | 118.0 | 3.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,555.0 | 4,418.0 | 3.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,627.0 | 2,159.0 | 3.07× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 635.0 | 206.7 | 3.07× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 635.0 | 206.7 | 3.07× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/float64, contiguous | 477.7 | 155.3 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,008.0 | 652.6 | 3.08× faster |
| ones | 1,024 elements | 726.2 | 236.0 | 3.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,874.0 | 1,908.0 | 3.08× faster |
| integer operator.bitwise and | 3 elements, int64 | 248.1 | 80.5 | 3.08× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 1,979.2 | 641.7 | 3.08× faster |
| Strided predicates: isinf | 8 × 16, float64, fully reversed | 338.7 | 109.8 | 3.08× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,802.4 | 1,231.8 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,624.4 | 849.2 | 3.09× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,414.0 | 1,104.5 | 3.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,526.9 | 2,109.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,053.1 | 4,217.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,112.9 | 1,005.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,113.0 | 1,004.5 | 3.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,113.0 | 1,004.1 | 3.10× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,112.9 | 1,004.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,113.1 | 1,004.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,113.1 | 1,004.0 | 3.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 630.7 | 203.2 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,924.0 | 1,907.9 | 3.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,924.0 | 1,907.9 | 3.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,126.3 | 362.7 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,925.0 | 1,908.0 | 3.11× faster |
| Output reuse: fmax | 8 × 3, float64 | 310.0 | 99.8 | 3.11× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1,932.1 | 621.9 | 3.11× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,623.1 | 1,807.0 | 3.11× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 18,952.1 | 6,086.6 | 3.11× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 628.3 | 201.6 | 3.12× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,643.0 | 3,414.0 | 3.12× faster |
| Array method: any | 3 elements | 669.5 | 214.5 | 3.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,510.0 | 803.0 | 3.13× faster |
| integer operator.bitwise or | 3 elements, int64 | 248.3 | 79.3 | 3.13× faster |
| Strided predicates: signbit | 4 × 8 × 4, int64, reversed batches, stepped last axis | 487.7 | 155.5 | 3.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 1,876.6 | 598.2 | 3.14× faster |
| Column-major output: logical xor | 128 × 256, float64, transposed | 19,237.0 | 6,125.3 | 3.14× faster |
| ravel multi index | 64 × 64, broadcast, per-axis modes | 24,209.8 | 7,707.6 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,626.9 | 2,109.0 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,209.0 | 703.0 | 3.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,209.0 | 703.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,209.1 | 703.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,209.0 | 702.9 | 3.14× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,045.0 | 3,514.0 | 3.14× faster |
| integer operator.multiply | 3 elements, int64 | 246.1 | 78.2 | 3.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,906.2 | 605.5 | 3.15× faster |
| flatnonzero | 3 elements | 725.1 | 230.3 | 3.15× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 1,993.1 | 632.6 | 3.15× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,164.6 | 369.4 | 3.15× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,024.0 | 1,908.0 | 3.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,024.5 | 1,908.0 | 3.16× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,025.0 | 1,907.9 | 3.16× faster |
| Truth queries: any | 8 × 32 × 32, float64, stepped last axis, all zeros | 4,860.2 | 1,537.1 | 3.16× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 11,128.2 | 3,513.7 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,723.0 | 1,807.0 | 3.17× faster |
| integer operator.add | 3 elements, int64 | 249.9 | 78.9 | 3.17× faster |
| count nonzero | 1,024 elements | 455.3 | 143.7 | 3.17× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 473.0 | 149.0 | 3.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,756.2 | 552.9 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,514.0 | 1,104.5 | 3.18× faster |
| Output reuse: hypot | 8 × 3, float64 | 370.1 | 116.3 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,514.0 | 1,104.1 | 3.18× faster |
| integer operator.subtract | 3 elements, int64 | 248.3 | 77.8 | 3.19× faster |
| operator.xor | 3 elements | 250.0 | 78.3 | 3.19× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,167.0 | 1,305.0 | 3.19× faster |
| mod | 3 elements | 257.9 | 80.7 | 3.20× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,213.1 | 1,004.5 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,212.9 | 1,004.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,213.1 | 1,004.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, reversed inputs, strided output | 558.5 | 174.1 | 3.21× faster |
| 2D where with broadcast row | 512 × 3, Boolean row mask, float64 and scalar | 2,918.1 | 909.4 | 3.21× faster |
| arange | 1,024 elements | 640.8 | 199.5 | 3.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,692.2 | 837.4 | 3.21× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,646.7 | 822.9 | 3.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,782.5 | 864.1 | 3.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 907.8 | 281.9 | 3.22× faster |
| isclose | 128 × 128, strided float64, broadcast column | 43,269.4 | 13,435.5 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,477.1 | 2,008.0 | 3.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,144.7 | 354.7 | 3.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 675.6 | 209.3 | 3.23× faster |
| array equiv | 1,024 elements | 1,209.9 | 374.8 | 3.23× faster |
| matmul | 3 elements | 411.2 | 127.3 | 3.23× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,216.9 | 1,305.0 | 3.23× faster |
| Output reuse: copysign | 8 × 3, float64 | 312.7 | 96.6 | 3.24× faster |
| integer pow | 1,024 elements, int64 | 1,320.1 | 407.2 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,611.0 | 804.1 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,053.5 | 4,017.0 | 3.25× faster |
| broadcast arrays | 3 elements | 852.8 | 262.4 | 3.25× faster |
| Array protocol: iter | 3 int64 elements | 416.8 | 128.2 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,611.0 | 803.0 | 3.25× faster |
| vecdot | 3 elements | 369.5 | 113.5 | 3.26× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,824.8 | 867.6 | 3.26× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1,965.8 | 603.6 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,723.0 | 1,757.0 | 3.26× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 465.2 | 142.8 | 3.26× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,512.6 | 771.1 | 3.26× faster |
| interp | 16 × 16, strided float64 queries, 2 samples | 1,420.0 | 435.0 | 3.26× faster |
| Strided predicates: isposinf | 256 × 128, float64, fully reversed | 11,179.1 | 3,424.2 | 3.26× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 4, float64/float64 | 2,119.9 | 649.2 | 3.27× faster |
| trace | 32 × 32 | 724.6 | 221.9 | 3.27× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,902.8 | 582.4 | 3.27× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 610.7 | 186.9 | 3.27× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,748.7 | 840.5 | 3.27× faster |
| allclose | 128 × 128, strided float64, broadcast column | 45,007.3 | 13,760.8 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,154.0 | 4,017.0 | 3.27× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,159.6 | 658.5 | 3.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,864.8 | 873.5 | 3.28× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,309.0 | 703.0 | 3.28× faster |
| 2D logical and with broadcast output | 8 × 3, float64/float64, contiguous | 474.6 | 144.3 | 3.29× faster |
| diff | 1,024 elements | 1,583.7 | 480.9 | 3.29× faster |
| broadcast arrays | 1,024 elements | 839.3 | 254.8 | 3.29× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,623.0 | 1,707.0 | 3.29× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,313.0 | 1,004.1 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,313.0 | 1,004.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,313.5 | 1,004.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,314.0 | 1,004.1 | 3.30× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,314.0 | 1,004.0 | 3.30× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,314.0 | 1,004.0 | 3.30× faster |
| Truth queries: count nonzero | 8 × 32 × 32, float64, stepped last axis, axis 0 | 7,874.6 | 2,385.6 | 3.30× faster |
| integer power | 1,024 elements, int64 | 1,319.6 | 399.7 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,817.0 | 853.1 | 3.30× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,974.0 | 1,807.0 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 16,496.3 | 4,978.6 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,326.0 | 1,908.0 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,326.0 | 1,908.0 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,326.0 | 1,908.0 | 3.32× faster |
| positive | 1,024 elements | 576.0 | 173.5 | 3.32× faster |
| array equal | 1,024 elements | 1,023.6 | 308.2 | 3.32× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 1,959.5 | 589.4 | 3.32× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,007.9 | 603.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,012.0 | 904.1 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,012.0 | 904.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,012.9 | 904.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,012.9 | 904.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,013.0 | 904.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,013.0 | 904.0 | 3.33× faster |
| sum | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 3,037.1 | 910.8 | 3.33× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,012.9 | 903.0 | 3.34× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,012.9 | 903.0 | 3.34× faster |
| vstack | 3 elements | 1,135.2 | 340.1 | 3.34× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 1,877.7 | 562.3 | 3.34× faster |
| linspace: dtype=float64 | 512 samples | 2,821.5 | 843.5 | 3.34× faster |
| integer remainder | 1,024 elements, int64 | 1,495.3 | 446.8 | 3.35× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 12,480.9 | 3,720.9 | 3.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 341.9 | 101.9 | 3.36× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 1,988.1 | 592.4 | 3.36× faster |
| fromiter | 1,024 elements | 12,877.7 | 3,837.2 | 3.36× faster |
| intp | scalar 1,024 | 207.5 | 61.7 | 3.36× faster |
| Output reuse: add | 8 × 3, float64 | 309.0 | 91.6 | 3.37× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 477.0 | 141.2 | 3.38× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,882.1 | 851.5 | 3.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,418.1 | 1,305.0 | 3.39× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,414.0 | 1,004.0 | 3.40× faster |
| Output reuse: 2D add with broadcast row | 512 × 4, float64/float64 | 1,928.4 | 566.6 | 3.40× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,765.0 | 1,105.0 | 3.41× faster |
| cumprod | 1,024 elements | 3,876.8 | 1,137.8 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,765.6 | 1,105.0 | 3.41× faster |
| integer mod | 1,024 elements, int64 | 1,493.1 | 438.0 | 3.41× faster |
| int64 | scalar 1,024 | 210.5 | 61.7 | 3.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,823.9 | 1,707.0 | 3.41× faster |
| Output reuse: sum | 512 × 3, float64 | 5,049.7 | 1,477.8 | 3.42× faster |
| trace | 1 × 3 | 722.2 | 211.3 | 3.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,468.0 | 1,305.0 | 3.42× faster |
| logical xor | 1,024 elements | 846.1 | 246.8 | 3.43× faster |
| Order queries: searchsorted | 64 float64 values, 4 × 4 queries, strided | 791.4 | 230.8 | 3.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 559.7 | 163.2 | 3.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 471.9 | 137.3 | 3.44× faster |
| clip | 16 × 16, int64, broadcast array bounds | 2,211.6 | 642.1 | 3.44× faster |
| inner | 4,096 values per vector, 8 × 8 Boolean inner products | 772.1 | 224.0 | 3.45× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,038.0 | 301.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,464.0 | 1,004.0 | 3.45× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 752.3 | 217.6 | 3.46× faster |
| random.randint | 1,024 elements | 7,899.7 | 2,282.2 | 3.46× faster |
| Array method: sum | 1,024 elements | 508.3 | 146.7 | 3.46× faster |
| array equiv | 3 elements | 946.7 | 272.9 | 3.47× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 457.5 | 131.7 | 3.47× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 10,391.3 | 2,988.9 | 3.48× faster |
| squared distance | 1,024 elements | 1,140.1 | 327.9 | 3.48× faster |
| bincount | 16 × 16, flattened, stepped float64 weights | 917.3 | 263.8 | 3.48× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,606.5 | 461.8 | 3.48× faster |
| intp | scalar 3 | 216.0 | 62.0 | 3.48× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,523.9 | 437.2 | 3.49× faster |
| take | 1,024 elements | 1,163.0 | 333.5 | 3.49× faster |
| random.uniform | 1,024 elements | 4,171.0 | 1,195.0 | 3.49× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 2,617.9 | 749.8 | 3.49× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,460.0 | 703.0 | 3.50× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,514.0 | 1,004.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,616.7 | 461.9 | 3.50× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 10,680.2 | 3,050.0 | 3.50× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,104.5 | 1,171.9 | 3.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 556.6 | 158.9 | 3.50× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 456.5 | 130.2 | 3.51× faster |
| Array method: prod | 1,024 elements | 1,445.2 | 411.5 | 3.51× faster |
| Output reuse: logical not | 512 × 3, float64 | 776.7 | 221.1 | 3.51× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 2,610.5 | 742.3 | 3.52× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,420.7 | 1,825.3 | 3.52× faster |
| Arguments: index tuple | 512 × 3, float64 | 968.6 | 275.3 | 3.52× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 652.3 | 185.1 | 3.52× faster |
| Output reuse: nanmin along axis 0 | 8 × 33, float64, finite/NaN | 1,497.5 | 424.7 | 3.53× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,108.5 | 596.7 | 3.53× faster |
| 2D vector addition | indexed row, tuple as left operand | 471.1 | 133.1 | 3.54× faster |
| Strided predicates: isfinite | 4 × 8 × 4, int64, reversed batches, stepped last axis | 410.5 | 115.8 | 3.54× faster |
| argmax | 1,024 elements | 959.9 | 270.0 | 3.56× faster |
| Output reuse: divide | 8 × 3, float64 | 325.8 | 91.6 | 3.56× faster |
| sort | 16 × 64, bool, strided axis 0 | 10,850.8 | 3,047.3 | 3.56× faster |
| identity | 32 × 32 | 1,516.0 | 425.6 | 3.56× faster |
| logical not | 1,024 elements | 659.3 | 185.0 | 3.56× faster |
| ix  | 1,024 elements | 1,545.0 | 433.1 | 3.57× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 473.2 | 132.6 | 3.57× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 10,693.2 | 2,995.2 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 2,590.2 | 725.3 | 3.57× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 8,669.7 | 2,425.2 | 3.57× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 477.0 | 133.2 | 3.58× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 705.9 | 197.1 | 3.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 651.9 | 182.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,318.1 | 1,205.0 | 3.58× faster |
| mod | 1,024 elements | 4,276.1 | 1,192.0 | 3.59× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 483.7 | 134.8 | 3.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,957.4 | 823.7 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 469.7 | 130.8 | 3.59× faster |
| squared length | 128 values, packed bool | 182.8 | 50.9 | 3.59× faster |
| remainder | 1,024 elements | 4,270.9 | 1,188.2 | 3.59× faster |
| Arguments: searchsorted right | 512 elements | 769.8 | 214.1 | 3.60× faster |
| integer operator.matmul | 3 elements, int64 | 420.8 | 116.9 | 3.60× faster |
| 2D divide with broadcast row | 512 × 3, float64/float64 | 2,090.0 | 580.2 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 663.3 | 184.0 | 3.60× faster |
| rollaxis | 16 × 64 | 533.5 | 147.9 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 486.8 | 134.9 | 3.61× faster |
| diff | 3 elements | 1,352.3 | 374.5 | 3.61× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,719.0 | 1,305.0 | 3.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,719.0 | 1,305.0 | 3.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,825.1 | 1,334.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 647.6 | 178.8 | 3.62× faster |
| random.rand | 1,024 elements | 3,411.2 | 940.2 | 3.63× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,676.8 | 461.9 | 3.63× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,438.5 | 671.5 | 3.63× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 4,172.2 | 1,145.2 | 3.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 1,803.5 | 495.0 | 3.64× faster |
| Arguments: fromiter count | 512 Python integers | 7,096.0 | 1,947.4 | 3.64× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed, row-major output | 422.2 | 115.8 | 3.65× faster |
| 2D vector addition | indexed row, tuple as right operand | 480.2 | 131.7 | 3.65× faster |
| Typed indices: take | 1,024 indices, reversed float64 vector, stepped int64 indices | 4,693.3 | 1,286.5 | 3.65× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,795.5 | 766.2 | 3.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,876.0 | 1,334.0 | 3.66× faster |
| 3D vector addition | indexed row, tuple as left operand | 493.8 | 135.0 | 3.66× faster |
| 2D logical or with broadcast output | 8 × 3, float64/float64, contiguous | 617.4 | 168.7 | 3.66× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 684.0 | 186.7 | 3.66× faster |
| Output reuse: right shift | 512 × 3, int64 | 638.5 | 174.2 | 3.67× faster |
| rollaxis | 1 × 3 | 541.4 | 147.7 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 479.9 | 130.9 | 3.67× faster |
| inner | 64 values per vector, 8 × 8 Boolean inner products | 795.4 | 216.7 | 3.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,848.7 | 774.3 | 3.68× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,737.4 | 743.4 | 3.68× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 577.8 | 156.9 | 3.68× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 177.2 | 48.1 | 3.68× faster |
| 3D vector addition | indexed row, tuple as right operand | 491.6 | 133.3 | 3.69× faster |
| linalg.norm | 1,024 elements | 1,039.8 | 281.7 | 3.69× faster |
| Output reuse: positive | 512 × 3, float64 | 673.0 | 182.1 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,082.6 | 833.4 | 3.70× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 24,144.2 | 6,524.1 | 3.70× faster |
| ravel multi index | 3 elements | 559.0 | 151.0 | 3.70× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 576.6 | 155.7 | 3.70× faster |
| ones like | 1,024 elements | 1,119.6 | 301.6 | 3.71× faster |
| ix  | 3 elements | 1,546.9 | 416.6 | 3.71× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 498.1 | 134.0 | 3.72× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 162,659.9 | 43,691.1 | 3.72× faster |
| array equal | 3 elements | 777.0 | 208.2 | 3.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,475.1 | 663.2 | 3.73× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 4,802.1 | 1,284.6 | 3.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 2,851.7 | 762.2 | 3.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,993.2 | 532.5 | 3.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,903.4 | 508.4 | 3.74× faster |
| Output reuse: subtract | 8 × 3, float64 | 312.7 | 83.4 | 3.75× faster |
| count nonzero | 16,384 values, packed bool | 751.3 | 200.1 | 3.75× faster |
| Output reuse: invert | 4 × 512 × 8, reversed bool input and stepped output | 10,805.2 | 2,869.8 | 3.77× faster |
| Output reuse: left shift | 512 × 3, int64 | 655.1 | 173.7 | 3.77× faster |
| linspace: dtype=int64 | 512 samples | 3,373.8 | 893.6 | 3.78× faster |
| Arguments: take clip | 8 × 3, float64 | 697.9 | 184.8 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,414.0 | 904.0 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,414.0 | 904.0 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,414.0 | 904.0 | 3.78× faster |
| 2D repeat, axis 0 | 8 × 12, count 2 | 665.9 | 176.3 | 3.78× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 625.5 | 165.6 | 3.78× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,462.8 | 1,181.5 | 3.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 2,947.9 | 780.3 | 3.78× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,414.0 | 903.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,414.1 | 902.9 | 3.78× faster |
| zeros like: dtype=bool | 8 elements | 722.9 | 190.8 | 3.79× faster |
| divmod | 3 elements | 537.2 | 141.6 | 3.79× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,702.6 | 448.6 | 3.80× faster |
| Output reuse: maximum | 8 × 3, float64 | 315.8 | 83.2 | 3.80× faster |
| squared length | 16,384 values, packed bool | 753.7 | 198.5 | 3.80× faster |
| Output reuse: minimum | 8 × 3, float64 | 316.1 | 83.2 | 3.80× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 631.9 | 166.3 | 3.80× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 20,638.0 | 5,421.5 | 3.81× faster |
| Output reuse: multiply | 8 × 3, float64 | 320.8 | 84.2 | 3.81× faster |
| 2D divide with broadcast row | 35,937 × 4, float64/float64 | 115,536.9 | 30,279.7 | 3.82× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,425.0 | 635.5 | 3.82× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 162,934.3 | 42,649.2 | 3.82× faster |
| 2D add with broadcast row | 512 × 3, float64/float64 | 1,916.4 | 501.4 | 3.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 1,963.1 | 513.6 | 3.82× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 556.5 | 145.1 | 3.84× faster |
| linspace: retstep=True | 512 samples | 2,696.0 | 702.9 | 3.84× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 589.4 | 153.6 | 3.84× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 172.4 | 44.9 | 3.84× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,297.8 | 2,159.0 | 3.84× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,031.3 | 1,048.9 | 3.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 1,888.1 | 490.8 | 3.85× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 558.5 | 145.1 | 3.85× faster |
| 2D multiply with broadcast row | 512 × 3, float64/float64 | 2,059.9 | 534.9 | 3.85× faster |
| identity | 2 × 2 | 1,203.1 | 312.2 | 3.85× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 511.3 | 132.4 | 3.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,085.0 | 1,056.1 | 3.87× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,447.0 | 632.1 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,112.9 | 803.5 | 3.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,113.1 | 803.0 | 3.88× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,225.2 | 1,345.8 | 3.88× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 4, float64/float64 | 118,714.2 | 30,566.2 | 3.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,514.0 | 904.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,514.0 | 904.0 | 3.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,515.0 | 904.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,515.0 | 903.5 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,514.5 | 903.0 | 3.89× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 490.3 | 125.8 | 3.90× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 564.2 | 144.7 | 3.90× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 516.8 | 132.4 | 3.90× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,317.0 | 1,105.0 | 3.91× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 13,341.1 | 3,413.2 | 3.91× faster |
| count nonzero | 128 values, packed bool | 183.6 | 46.9 | 3.91× faster |
| stack | 1,024 elements | 1,698.7 | 433.8 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,719.0 | 1,205.0 | 3.92× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,719.0 | 1,205.0 | 3.92× faster |
| Array method: sum | 3 elements | 334.0 | 85.2 | 3.92× faster |
| Order queries: searchsorted | 64 int64 values, 4 × 4 queries, strided | 864.9 | 220.6 | 3.92× faster |
| Array method: any | 1,024 elements | 832.7 | 212.3 | 3.92× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,039.9 | 265.0 | 3.92× faster |
| Arguments: index range | 512 × 3, float64 | 16,802.2 | 4,271.9 | 3.93× faster |
| linalg.norm | 8 × 6, float64, ord='nuc' | 9,795.8 | 2,489.5 | 3.93× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 387.3 | 97.9 | 3.96× faster |
| hstack | 1,024 elements | 1,234.2 | 311.9 | 3.96× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,462.0 | 621.7 | 3.96× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,151.2 | 795.5 | 3.96× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 171.6 | 43.3 | 3.96× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 410.4 | 103.5 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 530.2 | 133.7 | 3.97× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,495.7 | 629.1 | 3.97× faster |
| operator.matmul | 3 elements | 390.3 | 98.2 | 3.97× faster |
| where | 1,024 elements | 1,027.5 | 258.5 | 3.97× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 657.2 | 165.2 | 3.98× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 12,871.5 | 3,229.7 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 553.7 | 138.7 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 577.8 | 144.7 | 3.99× faster |
| deg2rad | 1,024 elements | 1,053.3 | 263.4 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,615.0 | 904.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 397.3 | 99.3 | 4.00× faster |
| 2D vector addition | existing row, tuple as left operand | 397.9 | 99.4 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 390.1 | 97.4 | 4.01× faster |
| degrees | 1,024 elements | 1,053.3 | 262.7 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as right operand | 400.0 | 99.7 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 579.4 | 144.4 | 4.01× faster |
| 2D vector subtraction | existing row, tuple as left operand | 399.1 | 99.4 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 398.8 | 99.3 | 4.02× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,841.2 | 1,702.7 | 4.02× faster |
| Output reuse: 2D divide with broadcast row | 512 × 3, float64/float64 | 1,866.0 | 463.5 | 4.03× faster |
| 2D vector addition | existing row, tuple as right operand | 401.0 | 99.6 | 4.03× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 565.0 | 140.3 | 4.03× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 1,941.1 | 481.2 | 4.03× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 21,305.1 | 5,279.3 | 4.04× faster |
| where | 3 elements | 502.0 | 124.1 | 4.05× faster |
| radians | 1,024 elements | 1,055.2 | 260.8 | 4.05× faster |
| Output reuse: greater | 8 × 3, float64 | 321.9 | 79.5 | 4.05× faster |
| Output reuse: mean | 512 × 3, float64 | 6,077.7 | 1,500.5 | 4.05× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 182.0 | 44.9 | 4.05× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 636.2 | 156.9 | 4.05× faster |
| 3D vector addition | existing row, tuple as left operand | 413.0 | 101.7 | 4.06× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,451.1 | 356.6 | 4.07× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 618.7 | 152.0 | 4.07× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 403.1 | 98.9 | 4.08× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 640.5 | 156.9 | 4.08× faster |
| 2D add with broadcast row | 35,937 × 4, float64/float64 | 116,381.5 | 28,504.9 | 4.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 784.5 | 191.8 | 4.09× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 412.6 | 100.8 | 4.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,231.4 | 544.8 | 4.10× faster |
| squared length | 128 values, stepped bool | 207.7 | 50.6 | 4.10× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 770.3 | 187.6 | 4.11× faster |
| full like | 3 elements | 651.9 | 158.7 | 4.11× faster |
| 3D vector addition | existing row, tuple as right operand | 414.1 | 100.7 | 4.11× faster |
| Truth queries: count nonzero | 512 × 64, float64, packed, axis 0 | 16,382.2 | 3,983.5 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,715.0 | 903.0 | 4.11× faster |
| interp.unordered | 3 elements | 487.0 | 118.3 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as right operand | 416.4 | 101.1 | 4.12× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,519.1 | 368.7 | 4.12× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,531.2 | 371.5 | 4.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 412.0 | 99.9 | 4.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 792.7 | 192.2 | 4.12× faster |
| argsort | 16 × 64, bool, strided axis 0 | 11,915.2 | 2,887.6 | 4.13× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,480.9 | 1,085.8 | 4.13× faster |
| full | 3 elements | 512.2 | 124.0 | 4.13× faster |
| Arguments: full like shape | 8 × 3, float64 | 772.1 | 186.8 | 4.13× faster |
| integer divide | 3 elements, int64 | 489.5 | 118.4 | 4.13× faster |
| 3D vector subtraction | existing row, tuple as left operand | 415.5 | 100.4 | 4.14× faster |
| Output reuse: cumsum | 512 × 32, float64, reversed, flattened | 54,291.4 | 13,112.5 | 4.14× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 626.3 | 151.2 | 4.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,912.0 | 703.0 | 4.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,645.1 | 396.6 | 4.15× faster |
| Output reuse: round | 512 × 3, float64 | 841.7 | 202.7 | 4.15× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,422.0 | 1,305.0 | 4.15× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 11,074.5 | 2,665.1 | 4.16× faster |
| Output reuse: 2D add with broadcast row | 512 × 3, float64/float64 | 1,902.0 | 457.0 | 4.16× faster |
| zeros like: dtype=bool | 512 elements | 753.1 | 180.8 | 4.17× faster |
| unique: multidimensional input | 128 × 8 × 4, strided int64, all options | 88,100.6 | 21,147.0 | 4.17× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 180.4 | 43.3 | 4.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,838.0 | 440.9 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,033.3 | 5,042.0 | 4.17× faster |
| repeat | 1,024 elements | 1,711.8 | 410.1 | 4.17× faster |
| zeros like: dtype=float | 8 elements | 712.9 | 170.7 | 4.18× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 888.3 | 211.8 | 4.19× faster |
| integer true divide | 3 elements, int64 | 500.1 | 119.0 | 4.20× faster |
| zeros like: dtype=int | 8 elements | 717.9 | 170.7 | 4.21× faster |
| Arguments: take wrap | 8 × 3, float64 | 708.1 | 168.2 | 4.21× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,679.7 | 1,111.4 | 4.21× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 189,611.1 | 45,016.3 | 4.21× faster |
| broadcast shapes | 1,024 elements | 808.8 | 191.9 | 4.21× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 605.1 | 143.5 | 4.22× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 118,765.2 | 28,124.3 | 4.22× faster |
| 2D multiply with broadcast row | 35,937 × 4, float64/float64 | 121,149.6 | 28,675.2 | 4.22× faster |
| interp | 3 elements | 488.0 | 115.5 | 4.23× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,122.3 | 738.6 | 4.23× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 638.9 | 151.0 | 4.23× faster |
| around | 1,024 elements | 779.5 | 184.0 | 4.24× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 2,136.9 | 504.4 | 4.24× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 753.1 | 177.7 | 4.24× faster |
| Arguments: ones like shape | 8 × 3, float64 | 752.2 | 177.4 | 4.24× faster |
| Output reuse: less equal | 8 × 3, float64 | 322.7 | 76.1 | 4.24× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,229.0 | 289.7 | 4.24× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 4, float64/float64 | 119,754.7 | 28,223.1 | 4.24× faster |
| Arguments: index tuple | 8 × 3, float64 | 912.8 | 215.1 | 4.24× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 634.2 | 149.4 | 4.24× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 742.9 | 174.9 | 4.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 640.1 | 150.6 | 4.25× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,012.5 | 237.7 | 4.26× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 5,512.8 | 1,291.8 | 4.27× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,407.5 | 329.8 | 4.27× faster |
| broadcast shapes | 3 elements | 819.1 | 191.6 | 4.28× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 10,534.8 | 2,460.8 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,012.0 | 703.0 | 4.28× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,390.6 | 1,024.5 | 4.29× faster |
| Array protocol: iter | 1,024 int64 elements | 21,300.2 | 4,961.7 | 4.29× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,570.1 | 2,454.2 | 4.31× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 1,658.4 | 384.9 | 4.31× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,891.2 | 438.4 | 4.31× faster |
| mean | 4 × 4 × 8 × 8, float64, strided axes (0, 2) | 4,056.3 | 937.1 | 4.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,526.9 | 1,505.9 | 4.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 1,778.7 | 409.0 | 4.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,510.8 | 577.0 | 4.35× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 5,484.5 | 1,258.2 | 4.36× faster |
| vecdot | 1,024 elements | 732.5 | 167.8 | 4.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,515.0 | 804.0 | 4.37× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,515.0 | 804.0 | 4.37× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 24,251.8 | 5,542.1 | 4.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,514.0 | 803.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,515.0 | 802.9 | 4.38× faster |
| Slice assignment | 4 × 4 × 8, int64 to float64, reversed middle axis | 284.9 | 65.0 | 4.38× faster |
| indices | 32 × 32 | 2,070.0 | 472.0 | 4.39× faster |
| Broadcast assignment | 4 × 8 × 32 × 2, stepped float64 | 3,024.0 | 689.3 | 4.39× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,872.7 | 426.7 | 4.39× faster |
| linspace: endpoint=False | 512 samples | 2,470.0 | 562.2 | 4.39× faster |
| Output reuse: greater equal | 8 × 3, float64 | 320.3 | 72.9 | 4.39× faster |
| cumsum | 1,024 elements | 4,011.6 | 912.0 | 4.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,418.0 | 1,004.0 | 4.40× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,418.0 | 1,004.0 | 4.40× faster |
| array | 1,024 elements | 16,883.5 | 3,834.6 | 4.40× faster |
| meshgrid | two 32-element vectors | 6,974.0 | 1,582.5 | 4.41× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 686.7 | 155.7 | 4.41× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,551.3 | 351.5 | 4.41× faster |
| integer true divide | 1,024 elements, int64 | 1,189.9 | 269.3 | 4.42× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 1,797.3 | 406.7 | 4.42× faster |
| Output reuse: less | 8 × 3, float64 | 321.1 | 72.6 | 4.42× faster |
| Output reuse: amax | 512 × 3, float64 | 7,794.3 | 1,758.7 | 4.43× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 3, float64/float64 | 1,958.7 | 441.9 | 4.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,017.0 | 904.0 | 4.44× faster |
| integer divide | 1,024 elements, int64 | 1,202.6 | 270.2 | 4.45× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,848.1 | 2,661.0 | 4.45× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,648.0 | 2,611.0 | 4.46× faster |
| 2D multiply with broadcast output | 512 × 3, float64/float64, contiguous | 1,944.3 | 435.4 | 4.47× faster |
| 2D add with broadcast output | 512 × 3, float64/float64, contiguous | 1,979.2 | 443.2 | 4.47× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,057.4 | 684.4 | 4.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,124.3 | 475.5 | 4.47× faster |
| zeros like: dtype=float | 512 elements | 853.5 | 190.7 | 4.48× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 186.9 | 41.7 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,524.1 | 563.0 | 4.48× faster |
| 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,871.5 | 417.2 | 4.49× faster |
| 2D true divide with broadcast output | 512 × 3, float64/float64, contiguous | 1,973.7 | 439.3 | 4.49× faster |
| vecdot | 64 values per vector, stepped bool vectors, first pair true | 357.0 | 79.4 | 4.50× faster |
| vecdot | 4,096 values per vector, stepped bool vectors, first pair true | 352.1 | 78.3 | 4.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/float64, contiguous | 1,972.5 | 438.5 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,066.5 | 904.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,615.0 | 803.5 | 4.50× faster |
| Output reuse: equal | 8 × 3, float64 | 328.2 | 72.9 | 4.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/float64, contiguous | 1,958.4 | 433.8 | 4.51× faster |
| zeros like: dtype=int | 512 elements | 863.5 | 190.8 | 4.53× faster |
| integer operator.true divide | 3 elements, int64 | 514.4 | 113.5 | 4.53× faster |
| distance | 1,024 elements | 1,583.8 | 349.3 | 4.53× faster |
| Arguments: searchsorted right | 8 elements | 663.5 | 146.3 | 4.54× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 4,402.2 | 969.5 | 4.54× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,472.5 | 1,205.0 | 4.54× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 913.7 | 200.8 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 11,384.4 | 2,498.9 | 4.56× faster |
| argsort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 44,605.4 | 9,768.1 | 4.57× faster |
| Output reuse: not equal | 8 × 3, float64 | 331.4 | 72.4 | 4.58× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step -1 | 1,529.2 | 333.8 | 4.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,056.1 | 663.6 | 4.61× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,167.0 | 904.0 | 4.61× faster |
| 2D add with broadcast row | 512 × 2, float64/float64 | 2,018.5 | 436.8 | 4.62× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,714.9 | 803.6 | 4.62× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,221.7 | 264.0 | 4.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,767.2 | 381.6 | 4.63× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,491.1 | 321.4 | 4.64× faster |
| 2D vector cross product | pre-existing rows | 307.9 | 66.1 | 4.66× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,217.0 | 903.5 | 4.67× faster |
| clip | 1,024 elements | 1,528.2 | 327.4 | 4.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,585.4 | 768.1 | 4.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,124.5 | 669.1 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 619.3 | 132.6 | 4.67× faster |
| 2D divide with broadcast row | 512 × 2, float64/float64 | 1,849.7 | 396.0 | 4.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,021.1 | 432.2 | 4.68× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step -1 | 1,523.5 | 325.7 | 4.68× faster |
| repeat | 3 elements | 613.8 | 131.1 | 4.68× faster |
| operator.matmul | 1,024 elements | 780.9 | 166.6 | 4.69× faster |
| argsort | 64 × 64, bool, strided axis 0 | 22,748.3 | 4,851.2 | 4.69× faster |
| ptp | 1,024 elements | 1,460.0 | 311.1 | 4.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,034.1 | 433.0 | 4.70× faster |
| sort | 64 × 64, int64, 13 distinct keys, strided axis 0 | 40,070.6 | 8,529.0 | 4.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,071.7 | 440.1 | 4.71× faster |
| moveaxis | 1 × 3 | 1,957.9 | 413.7 | 4.73× faster |
| Output reuse: nanmin across strided rows | 8 × 33, float64, step 2 | 1,527.5 | 322.0 | 4.74× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,069.4 | 435.4 | 4.75× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,069.0 | 434.6 | 4.76× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,490.2 | 522.1 | 4.77× faster |
| argwhere | 1,024 elements | 2,986.8 | 624.6 | 4.78× faster |
| unique: return index | 512 elements | 7,450.4 | 1,556.4 | 4.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, reversed inputs, strided output | 2,393.4 | 498.9 | 4.80× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 284.7 | 59.3 | 4.80× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,444.4 | 300.8 | 4.80× faster |
| dot | 1,024 elements | 703.0 | 146.4 | 4.80× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,527.7 | 734.1 | 4.81× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 304.7 | 63.3 | 4.81× faster |
| Output reuse: radians | 512 × 3, float64 | 1,443.9 | 299.8 | 4.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,596.6 | 331.4 | 4.82× faster |
| all | 1,024 elements | 1,240.6 | 256.8 | 4.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 641.7 | 132.6 | 4.84× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 4,669.5 | 963.7 | 4.85× faster |
| 3D vector dot product | pre-existing rows | 328.2 | 67.7 | 4.85× faster |
| hypot | 1,024 elements | 3,883.3 | 797.9 | 4.87× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 288.7 | 59.3 | 4.87× faster |
| Typed indices: repeat | 32 indices, int64 vector, strided int64 counts | 672.5 | 138.1 | 4.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,043.7 | 624.0 | 4.88× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,277.0 | 876.8 | 4.88× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,334.1 | 272.7 | 4.89× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 20,993.6 | 4,286.2 | 4.90× faster |
| broadcast to | 1,024 elements | 1,455.2 | 297.1 | 4.90× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,581.5 | 321.3 | 4.92× faster |
| Output reuse: argmax | 8 × 3, float64 | 635.1 | 129.0 | 4.92× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 315.1 | 64.0 | 4.92× faster |
| round | 1,024 elements | 820.8 | 166.7 | 4.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,029.3 | 614.7 | 4.93× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,772.3 | 764.7 | 4.93× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,586.4 | 321.3 | 4.94× faster |
| Array method: mean | 1,024 elements | 1,422.2 | 288.0 | 4.94× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,033.3 | 411.7 | 4.94× faster |
| broadcast to | 3 elements | 1,472.6 | 296.9 | 4.96× faster |
| Row scatter | 4 × 4 × 8, int64 to float64, reversed row indices | 643.8 | 129.7 | 4.96× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,696.9 | 341.4 | 4.97× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 368.2 | 74.0 | 4.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 4,716.1 | 944.5 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,242.2 | 248.7 | 4.99× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,514.0 | 703.0 | 5.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,514.0 | 703.0 | 5.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,515.0 | 703.0 | 5.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 380.8 | 76.1 | 5.00× faster |
| Truth queries: nonzero | 8 × 32 × 32, float64, reversed batches, stepped last axis | 29,435.9 | 5,879.8 | 5.01× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,203.7 | 240.4 | 5.01× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 313.6 | 62.5 | 5.02× faster |
| Arguments: index range | 8 × 3, float64 | 1,328.0 | 264.6 | 5.02× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 395.1 | 78.4 | 5.04× faster |
| interp | 1,024 elements | 2,917.2 | 578.5 | 5.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,518.9 | 697.3 | 5.05× faster |
| unique: multidimensional input | 8 × 8 × 4, strided int64, all options | 13,071.0 | 2,589.2 | 5.05× faster |
| dot | 3 elements | 343.3 | 68.0 | 5.05× faster |
| Strided predicates: isneginf | 256 × 128, float64, fully reversed | 10,009.3 | 1,982.5 | 5.05× faster |
| stack | 3 elements | 1,233.6 | 244.1 | 5.05× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 25,730.1 | 5,090.8 | 5.05× faster |
| rad2deg | 1,024 elements | 1,239.5 | 245.0 | 5.06× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,436.5 | 1,661.3 | 5.08× faster |
| bincount | 1,024 elements | 1,132.5 | 222.7 | 5.09× faster |
| Output reuse: stack | 8 × 3, float64 | 1,508.6 | 296.1 | 5.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,586.5 | 311.3 | 5.10× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,427.3 | 671.5 | 5.10× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 2,521.3 | 493.6 | 5.11× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 3,366.1 | 658.9 | 5.11× faster |
| diagflat | 32 elements | 2,417.2 | 473.0 | 5.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,742.6 | 535.7 | 5.12× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 4,871.5 | 949.2 | 5.13× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,615.0 | 703.0 | 5.14× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,615.0 | 703.0 | 5.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,615.0 | 703.0 | 5.14× faster |
| prod | 1,024 elements | 2,028.7 | 394.5 | 5.14× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,974.6 | 383.6 | 5.15× faster |
| inner | 1,024 elements | 791.7 | 153.8 | 5.15× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 755.4 | 146.7 | 5.15× faster |
| moveaxis | 16 × 64 | 2,186.9 | 424.5 | 5.15× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,509.1 | 680.8 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,446.5 | 668.4 | 5.16× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,526.8 | 876.8 | 5.16× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 1,867.6 | 361.5 | 5.17× faster |
| vector norm: ord=1, axis=0 | 8 elements | 933.8 | 180.7 | 5.17× faster |
| Output reuse: argmin | 8 × 3, float64 | 671.9 | 130.0 | 5.17× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,257.2 | 5,065.7 | 5.18× faster |
| inner | 3 elements | 414.2 | 79.8 | 5.19× faster |
| Output reuse: prod | 512 × 3, float64 | 4,116.4 | 793.0 | 5.19× faster |
| 2D vector dot product | pre-existing rows | 329.0 | 63.3 | 5.20× faster |
| squared length | 1,024 elements | 744.8 | 142.6 | 5.22× faster |
| Array method: mean | 3 elements | 1,260.0 | 240.5 | 5.24× faster |
| linalg.norm | 4 × 8, float64, ord=2.5 | 2,509.0 | 478.3 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,117.1 | 211.8 | 5.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,814.6 | 533.4 | 5.28× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,175.0 | 5,331.8 | 5.28× faster |
| Output reuse: 2D divide with broadcast row | 512 × 2, float64/float64 | 1,842.2 | 347.8 | 5.30× faster |
| Output reuse: nanmax across strided rows | 8 × 33, float64, step 2 | 1,548.0 | 291.2 | 5.32× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 6,106.1 | 1,148.3 | 5.32× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 194,086.6 | 36,470.9 | 5.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,496.8 | 468.3 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 7,985.4 | 1,495.2 | 5.34× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 396.4 | 74.0 | 5.36× faster |
| 3D vector squared length | pre-existing rows | 359.5 | 67.1 | 5.36× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,563.2 | 2,156.9 | 5.36× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 671.9 | 125.1 | 5.37× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,572.4 | 292.4 | 5.38× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,053.1 | 752.3 | 5.39× faster |
| Typed indices: take | 32 indices, transposed int64 matrix, wrap mode | 6,194.0 | 1,148.3 | 5.39× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,284.3 | 422.8 | 5.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 307.9 | 56.9 | 5.41× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 307.9 | 56.9 | 5.41× faster |
| linalg.det | 32 × 32 | 5,563.9 | 1,027.5 | 5.41× faster |
| Output reuse: left shift | 8 × 3, int64 | 378.2 | 69.7 | 5.43× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,018.3 | 371.5 | 5.43× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,138.8 | 391.6 | 5.46× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 28,260.4 | 5,171.1 | 5.47× faster |
| 2D vector squared length | pre-existing rows | 363.9 | 66.5 | 5.47× faster |
| nonzero | 1,024 elements | 2,076.6 | 379.3 | 5.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,504.4 | 456.7 | 5.48× faster |
| 2D where with broadcast row | 35,937 × 3, Boolean row mask, float64 and scalar | 159,708.1 | 29,003.5 | 5.51× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,292.6 | 415.8 | 5.51× faster |
| flatnonzero | 1,024 elements | 2,446.9 | 442.7 | 5.53× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 1,998.2 | 361.5 | 5.53× faster |
| Truth queries: argwhere | 8 × 32 × 32, float64, reversed batches, stepped last axis | 31,697.0 | 5,724.0 | 5.54× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,363.2 | 426.7 | 5.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,125.1 | 1,104.5 | 5.55× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,414.9 | 792.0 | 5.57× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,186.7 | 390.7 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,586.9 | 282.7 | 5.61× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,226.0 | 1,105.0 | 5.63× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,226.0 | 1,105.0 | 5.63× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,226.0 | 1,105.0 | 5.63× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,280.2 | 226.7 | 5.65× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,134.7 | 200.8 | 5.65× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,815.6 | 674.2 | 5.66× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 2,966.3 | 523.7 | 5.66× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,256.7 | 221.6 | 5.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,051.9 | 889.6 | 5.68× faster |
| 2D divide with broadcast row | 35,937 × 3, float64/float64 | 113,734.2 | 19,990.6 | 5.69× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,182.2 | 207.1 | 5.71× faster |
| Output reuse: 2D add with broadcast row | 512 × 2, float64/float64 | 4,097.6 | 717.5 | 5.71× faster |
| isneginf | 1,024 elements | 1,061.2 | 185.8 | 5.71× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,530.9 | 793.0 | 5.71× faster |
| 2D add with broadcast row | 35,937 × 3, float64/int64 | 112,238.3 | 19,636.0 | 5.72× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,330.4 | 231.4 | 5.75× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 3, float64/float64 | 111,469.7 | 19,361.8 | 5.76× faster |
| 2D add with broadcast row | 35,937 × 3, float64/float64 | 110,830.0 | 19,186.5 | 5.78× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 3, float64/float64 | 108,721.7 | 18,806.2 | 5.78× faster |
| Output reuse: 2D multiply with broadcast row | 512 × 2, float64/float64 | 1,859.4 | 321.5 | 5.78× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 3,548.9 | 612.7 | 5.79× faster |
| amax | 1,024 elements | 984.9 | 170.0 | 5.79× faster |
| Output reuse: stack | 512 × 3, float64 | 4,802.5 | 827.5 | 5.80× faster |
| 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 114,846.2 | 19,753.1 | 5.81× faster |
| meshgrid | two 3-element vectors | 6,205.5 | 1,065.2 | 5.83× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 3,577.5 | 613.1 | 5.84× faster |
| split | 3 elements | 3,967.7 | 677.7 | 5.85× faster |
| split | 1,024 elements | 4,623.3 | 789.6 | 5.86× faster |
| ravel multi index | 1,024 elements | 3,240.5 | 553.3 | 5.86× faster |
| take | 3 elements | 583.0 | 99.2 | 5.88× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 3, float64/float64 | 112,737.1 | 19,162.2 | 5.88× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,604.1 | 611.7 | 5.89× faster |
| Output reuse: sum Boolean rows | 8 × 64, bool | 1,509.7 | 255.8 | 5.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 2,927.0 | 495.6 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,527.1 | 1,105.0 | 5.91× faster |
| ones like | 3 elements | 703.0 | 119.0 | 5.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,526.5 | 1,104.0 | 5.91× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 828.0 | 140.0 | 5.91× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 779.4 | 131.4 | 5.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,511.6 | 423.4 | 5.93× faster |
| Output reuse: take | 512 × 3, float64 | 1,814.0 | 305.6 | 5.94× faster |
| dot | 4,096 values per vector, stepped bool vectors, no shared true value | 6,411.7 | 1,080.1 | 5.94× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 2,861.7 | 482.0 | 5.94× faster |
| Output reuse: nansum along axis 1 | 512 × 64, float64, finite/NaN | 25,474.2 | 4,286.2 | 5.94× faster |
| 2D roll | 48 × 64, shifts (1, -1) | 6,250.4 | 1,051.5 | 5.94× faster |
| squared length | 3 elements | 433.4 | 72.9 | 5.95× faster |
| diagflat | 3 elements | 2,171.9 | 365.1 | 5.95× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,664.3 | 447.8 | 5.95× faster |
| array split | 1,024 elements | 4,224.3 | 709.3 | 5.96× faster |
| amin | 1,024 elements | 987.6 | 165.7 | 5.96× faster |
| random.uniform | 3 elements | 959.2 | 160.2 | 5.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,627.0 | 1,105.0 | 6.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,627.1 | 1,104.1 | 6.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,354.6 | 391.6 | 6.01× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,304.2 | 382.8 | 6.02× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,438.3 | 569.8 | 6.03× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,634.7 | 601.5 | 6.04× faster |
| array split | 3 elements | 3,590.8 | 594.0 | 6.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,075.0 | 1,004.0 | 6.05× faster |
| unique: return index, return counts, return inverse | 512 elements | 14,413.9 | 2,379.7 | 6.06× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,230.4 | 202.8 | 6.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,407.9 | 561.5 | 6.07× faster |
| isclose | 1,024 elements | 11,176.9 | 1,837.4 | 6.08× faster |
| argmin | 1,024 elements | 971.7 | 159.2 | 6.10× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,122.9 | 183.6 | 6.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 828.0 | 135.3 | 6.12× faster |
| expand dims | 1,024 elements | 1,277.6 | 208.2 | 6.14× faster |
| around | 3 elements | 665.0 | 108.2 | 6.15× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 821.3 | 133.0 | 6.18× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,678.8 | 755.4 | 6.19× faster |
| sort | 64 × 64, bool, strided axis 0 | 21,662.6 | 3,466.0 | 6.25× faster |
| argmax | 3 elements | 731.9 | 117.1 | 6.25× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,129.6 | 180.7 | 6.25× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,140.1 | 181.7 | 6.27× faster |
| expand dims | 3 elements | 1,259.1 | 200.6 | 6.28× faster |
| hstack | 3 elements | 850.5 | 135.0 | 6.30× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,652.0 | 2,007.9 | 6.30× faster |
| determinant | 32 × 32 | 6,529.7 | 1,034.9 | 6.31× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 834.7 | 132.2 | 6.31× faster |
| searchsorted | 3 elements | 592.2 | 93.7 | 6.32× faster |
| ones | 3 elements | 509.9 | 80.1 | 6.37× faster |
| Output reuse: amin | 512 × 3, float64 | 7,952.8 | 1,248.9 | 6.37× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 817.0 | 127.5 | 6.41× faster |
| Output reuse: nanmin across rows | 8 × 33, float64 | 1,467.5 | 229.0 | 6.41× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,721.0 | 266.9 | 6.45× faster |
| Array protocol: contains | 1,024 int64 elements | 1,141.2 | 176.8 | 6.45× faster |
| outer | 3 elements | 1,002.0 | 154.5 | 6.49× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 6,560.8 | 1,009.4 | 6.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,924.0 | 904.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,924.0 | 904.0 | 6.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,924.5 | 904.0 | 6.55× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,509.8 | 989.0 | 6.58× faster |
| argsort | 3 elements, non-monotonic | 802.2 | 121.8 | 6.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,227.9 | 338.1 | 6.59× faster |
| Arguments: unique options | 512 elements | 14,681.5 | 2,222.6 | 6.61× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,061.3 | 1,067.5 | 6.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,326.0 | 954.0 | 6.63× faster |
| linspace: dtype=int64 | 8 samples | 2,796.4 | 421.7 | 6.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 2,809.1 | 423.6 | 6.63× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 7,883.4 | 1,186.5 | 6.64× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 433.8 | 65.0 | 6.67× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,495.2 | 371.5 | 6.72× faster |
| linspace: dtype=float64 | 8 samples | 2,465.1 | 366.5 | 6.73× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,500.3 | 371.5 | 6.73× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,553.3 | 229.9 | 6.76× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,125.0 | 904.0 | 6.78× faster |
| Output reuse: std | 512 × 3, float64 | 15,112.0 | 2,229.0 | 6.78× faster |
| zeros like | 1,024 elements | 860.7 | 126.4 | 6.81× faster |
| Output reuse: var | 512 × 3, float64 | 14,685.6 | 2,151.6 | 6.83× faster |
| dot | 64 values per vector, stepped bool vectors, no shared true value | 452.0 | 66.1 | 6.84× faster |
| Output reuse: sum | 8 × 3, float64 | 1,152.0 | 167.7 | 6.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,523.0 | 803.5 | 6.87× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,511.3 | 219.8 | 6.88× faster |
| Array method: all | 3 elements | 569.8 | 82.8 | 6.88× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,349.6 | 341.4 | 6.88× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,123.3 | 744.2 | 6.88× faster |
| round | 3 elements | 645.4 | 93.4 | 6.91× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,359.7 | 341.4 | 6.91× faster |
| tile | 1,024 elements | 2,019.2 | 291.4 | 6.93× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,573.0 | 803.0 | 6.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,325.5 | 904.1 | 7.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,326.0 | 904.0 | 7.00× faster |
| linspace: retstep=True | 8 samples | 2,294.3 | 326.3 | 7.03× faster |
| Broadcast assignment | 4 × 128 × 32 × 2, stepped float64 | 49,720.2 | 7,063.2 | 7.04× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 466.1 | 66.1 | 7.05× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,752.0 | 1,808.0 | 7.05× faster |
| argmin | 3 elements | 709.8 | 100.0 | 7.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,426.0 | 904.0 | 7.11× faster |
| isneginf | 3 elements | 752.2 | 105.8 | 7.11× faster |
| allclose | 1,024 elements | 10,708.7 | 1,502.9 | 7.13× faster |
| linspace: dtype=bool | 8 samples | 2,650.9 | 371.6 | 7.13× faster |
| unique: return index | 8 elements | 2,440.0 | 341.4 | 7.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 3,193.3 | 445.9 | 7.16× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,048.6 | 2,100.3 | 7.16× faster |
| Arguments: std correction | 512 × 3, float64 | 14,921.1 | 2,079.9 | 7.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,145.0 | 159.0 | 7.20× faster |
| Arguments: var correction | 512 × 3, float64 | 14,615.3 | 2,028.9 | 7.20× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,696.8 | 2,039.1 | 7.21× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,967.0 | 2,074.8 | 7.21× faster |
| sum | 1,024 elements | 1,146.1 | 158.7 | 7.22× faster |
| Output reuse: nanmax across rows | 8 × 33, float64 | 1,543.0 | 213.5 | 7.23× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 14,987.4 | 2,069.7 | 7.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,824.0 | 803.0 | 7.25× faster |
| linspace: endpoint=False | 8 samples | 2,118.6 | 291.2 | 7.28× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,874.0 | 803.5 | 7.31× faster |
| isposinf | 1,024 elements | 1,351.8 | 184.8 | 7.31× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,549.0 | 1,983.0 | 7.34× faster |
| Strided predicates: isneginf | 16 × 8, float64, transposed, column-major output | 666.2 | 90.7 | 7.35× faster |
| cumsum | 3 elements | 963.8 | 131.1 | 7.35× faster |
| linspace | 1,024 elements | 2,874.4 | 390.9 | 7.35× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,095.9 | 148.7 | 7.37× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,371.3 | 999.1 | 7.38× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 429.0 | 57.7 | 7.44× faster |
| Output reuse: amax | 8 × 3, float64 | 1,176.0 | 157.9 | 7.45× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 424.2 | 56.9 | 7.46× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,778.0 | 904.0 | 7.50× faster |
| Truth queries: count nonzero | 3 × 6 × 4, float64, stepped last axis, axis 0 | 1,586.8 | 211.1 | 7.52× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,210.0 | 421.6 | 7.61× faster |
| Arguments: index memoryview | 8 × 3, float64 | 934.4 | 122.1 | 7.65× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,928.5 | 904.0 | 7.66× faster |
| interp | 128 × 128, strided float64 queries, 128 samples | 474,867.4 | 61,921.7 | 7.67× faster |
| zeros like | 3 elements | 640.5 | 83.0 | 7.72× faster |
| indices | 2 × 2 | 1,465.7 | 188.0 | 7.80× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 428.2 | 54.5 | 7.86× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 469.9 | 59.3 | 7.92× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,435.9 | 180.8 | 7.94× faster |
| any | 3 elements | 1,072.3 | 135.0 | 7.94× faster |
| Output reuse: logical xor | 8 × 3, float64 | 793.3 | 99.2 | 8.00× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,789.2 | 220.0 | 8.13× faster |
| 3D vector squared distance | pre-existing rows | 559.5 | 68.7 | 8.14× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,380.0 | 904.0 | 8.16× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,389.7 | 291.2 | 8.21× faster |
| Output reuse: all | 8 × 3, float64 | 1,104.4 | 134.2 | 8.23× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 469.1 | 56.9 | 8.24× faster |
| 2D vector squared distance | pre-existing rows | 567.2 | 68.5 | 8.28× faster |
| ptp | 3 elements | 1,245.4 | 150.3 | 8.29× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,443.8 | 174.1 | 8.29× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,531.0 | 904.0 | 8.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 2,846.6 | 341.4 | 8.34× faster |
| Output reuse: prod | 8 × 3, float64 | 1,089.4 | 130.0 | 8.38× faster |
| Arguments: interp period | 8 elements | 5,333.0 | 635.2 | 8.40× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,189.1 | 141.6 | 8.40× faster |
| cumprod | 3 elements | 895.3 | 106.5 | 8.41× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 12,516.1 | 1,486.1 | 8.42× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,038.3 | 241.0 | 8.46× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,578.3 | 659.3 | 8.46× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,198.3 | 141.6 | 8.46× faster |
| Output reuse: any | 8 × 3, float64 | 1,147.0 | 135.0 | 8.50× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,878.9 | 338.1 | 8.51× faster |
| squared distance | 3 elements | 588.8 | 69.0 | 8.53× faster |
| dot | 4,096 values per vector, stepped bool vectors, first pair true | 414.4 | 48.5 | 8.54× faster |
| interp.periodic | 3 elements | 4,814.0 | 558.7 | 8.62× faster |
| interp.unordered | 1,024 elements | 37,588.7 | 4,352.0 | 8.64× faster |
| Output reuse: cumprod | 8 × 12, float64, packed, axis 0 | 1,324.1 | 153.2 | 8.64× faster |
| Order queries: searchsorted | 4,096 float64 values, 32 × 32 queries, strided | 36,941.2 | 4,218.8 | 8.76× faster |
| dot | 64 values per vector, stepped bool vectors, first pair true | 427.6 | 48.8 | 8.76× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,515.2 | 171.6 | 8.83× faster |
| prod | 3 elements | 869.6 | 98.2 | 8.86× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,208.8 | 136.5 | 8.86× faster |
| isposinf | 3 elements | 933.6 | 105.3 | 8.87× faster |
| Output reuse: logical and | 8 × 3, float64 | 805.9 | 90.8 | 8.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 8,876.2 | 994.1 | 8.93× faster |
| 2D divide with broadcast row | 35,937 × 2, float64/float64 | 100,208.4 | 11,180.0 | 8.96× faster |
| Output reuse: 2D add with broadcast row | 35,937 × 2, float64/float64 | 100,552.0 | 11,204.7 | 8.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,191.6 | 1,134.6 | 8.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,221.8 | 1,134.6 | 9.01× faster |
| any | 1,024 elements | 1,233.9 | 136.9 | 9.01× faster |
| Output reuse: 2D divide with broadcast row | 35,937 × 2, float64/float64 | 98,682.2 | 10,898.0 | 9.06× faster |
| 2D add with broadcast row | 35,937 × 2, float64/float64 | 101,912.2 | 11,244.7 | 9.06× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,664.0 | 2,942.0 | 9.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 5,194.7 | 571.1 | 9.10× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,518.3 | 2,911.9 | 9.11× faster |
| clip | 3 elements | 1,195.8 | 131.1 | 9.12× faster |
| mean | 1,024 elements | 1,675.5 | 183.2 | 9.15× faster |
| 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,473.4 | 11,178.2 | 9.17× faster |
| Output reuse: cumsum | 8 × 12, float64, transposed, axis 0 | 1,431.8 | 155.8 | 9.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,264.9 | 136.9 | 9.24× faster |
| Strided predicates: isneginf | 8 × 16, float64, fully reversed | 988.0 | 106.5 | 9.28× faster |
| var | 1,024 elements | 5,735.5 | 616.5 | 9.30× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,894.8 | 2,886.8 | 9.32× faster |
| Truth queries: any | 3 × 6 × 4, float64, stepped last axis, all zeros | 1,237.3 | 131.9 | 9.38× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,401.4 | 149.0 | 9.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,296.5 | 2,901.9 | 9.41× faster |
| Output reuse: amin | 8 × 3, float64 | 1,246.5 | 132.4 | 9.41× faster |
| squared length | 16,384 values, stepped bool | 4,715.7 | 499.1 | 9.45× faster |
| Output reuse: 2D multiply with broadcast row | 35,937 × 2, float64/float64 | 102,880.4 | 10,879.5 | 9.46× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,418.6 | 150.0 | 9.46× faster |
| 2D vector length (norm) | pre-existing rows | 697.6 | 73.4 | 9.50× faster |
| linalg.norm | 3 elements | 699.7 | 73.5 | 9.52× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,914.0 | 2,932.0 | 9.52× faster |
| std | 1,024 elements | 6,233.0 | 654.3 | 9.53× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,175.1 | 2,952.1 | 9.54× faster |
| matmul | 1,024 elements | 1,834.7 | 192.0 | 9.56× faster |
| Output reuse: logical or | 8 × 3, float64 | 805.9 | 84.2 | 9.57× faster |
| Output reuse: round | 8 × 3, float64 | 638.0 | 66.6 | 9.58× faster |
| Strided predicates: isposinf | 16 × 8, float64, transposed, column-major output | 993.7 | 103.5 | 9.60× faster |
| 3D vector length (norm) | pre-existing rows | 703.8 | 72.9 | 9.65× faster |
| Output reuse: take | 8 × 3, float64 | 5,291.3 | 547.7 | 9.66× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,747.2 | 180.7 | 9.67× faster |
| Truth queries: argwhere | 3 × 6 × 4, float64, reversed batches, stepped last axis | 2,328.0 | 240.6 | 9.68× faster |
| 3D vector distance | pre-existing rows | 955.4 | 97.7 | 9.78× faster |
| amax | 3 elements | 867.4 | 88.7 | 9.78× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,687.2 | 2,921.9 | 9.82× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 1,910.9 | 194.2 | 9.84× faster |
| cross | 1,024 × 3 | 14,980.5 | 1,521.3 | 9.85× faster |
| 2D vector distance | pre-existing rows | 952.6 | 96.3 | 9.89× faster |
| amin | 3 elements | 871.6 | 88.0 | 9.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,933.2 | 2,911.9 | 9.94× faster |
| distance | 3 elements | 971.5 | 97.7 | 9.94× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 1,936.8 | 193.4 | 10.01× faster |
| roll | 1,024 elements | 4,255.4 | 421.9 | 10.09× faster |
| sum | 3 elements | 897.5 | 88.3 | 10.16× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,511.8 | 147.1 | 10.28× faster |
| Order queries: argmin | 8 × 16 float64, reversed | 1,063.1 | 103.2 | 10.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,254.8 | 121.6 | 10.32× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 16,698.5 | 1,610.5 | 10.37× faster |
| Truth queries: count nonzero | 8 × 12, float64, packed, axis 0 | 1,553.1 | 147.9 | 10.50× faster |
| Output reuse: isneginf | 8 × 3, float64 | 680.9 | 64.7 | 10.52× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,642.2 | 155.5 | 10.56× faster |
| 2D roll | 8 × 12, shifts (1, -1) | 5,464.2 | 511.9 | 10.67× faster |
| Output reuse: cumsum | 8 × 12, float64, reversed, flattened | 1,553.6 | 145.0 | 10.71× faster |
| Output reuse: any | 512 × 3, float64 | 4,579.9 | 422.4 | 10.84× faster |
| Strided predicates: isposinf | 8 × 16, float64, fully reversed | 1,168.5 | 107.3 | 10.89× faster |
| linspace: array endpoints, axis=1 | 512 samples | 11,301.2 | 1,034.3 | 10.93× faster |
| fabs | 1,024 elements | 1,927.7 | 175.0 | 11.02× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,269.7 | 657.7 | 11.05× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,740.6 | 155.2 | 11.22× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,011.2 | 89.5 | 11.30× faster |
| sort | 1,024 elements, non-monotonic, repeated | 16,245.2 | 1,433.2 | 11.33× faster |
| random.randint | 3 elements | 2,355.5 | 201.2 | 11.71× faster |
| all | 3 elements | 1,072.7 | 91.5 | 11.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 4,609.1 | 384.9 | 11.97× faster |
| mean | 3 elements | 1,503.9 | 124.8 | 12.05× faster |
| determinant | 3 × 3 | 1,308.0 | 107.2 | 12.20× faster |
| Strided predicates: contains | 4 × 8 × 4, float64, absent value, reversed batches, stepped last axis | 1,220.5 | 99.0 | 12.33× faster |
| normalize | 3 elements | 1,021.8 | 81.5 | 12.54× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,094.9 | 165.5 | 12.66× faster |
| nansum | 1,024 elements, finite/NaN | 4,054.3 | 320.0 | 12.67× faster |
| linalg.det | 3 × 3 | 1,376.6 | 107.9 | 12.76× faster |
| 2D tile | 2 × 3, reps (2, 2) | 2,053.5 | 156.1 | 13.16× faster |
| linspace | 3 elements | 2,220.9 | 168.4 | 13.19× faster |
| Output reuse: all | 512 × 3, float64 | 4,782.5 | 360.8 | 13.26× faster |
| 3D vector normalization | pre-existing rows | 1,097.6 | 82.8 | 13.26× faster |
| unique: multidimensional rows | 128 × 8 × 4, strided int64, all options | 100,644.8 | 7,545.7 | 13.34× faster |
| 2D vector normalization | pre-existing rows | 1,097.5 | 81.4 | 13.48× faster |
| Strided predicates: isfinite | 4 × 32 × 32, int64, reversed batches, stepped last axis | 1,786.6 | 131.6 | 13.58× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,726.6 | 124.8 | 13.83× faster |
| Output reuse: clip | 8 × 3, float64 | 1,294.9 | 93.2 | 13.89× faster |
| unique: return counts | 8 elements | 4,403.0 | 316.3 | 13.92× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 29,359.9 | 2,108.6 | 13.92× faster |
| 2D logical or with broadcast output | 512 × 3, float64/float64, contiguous | 2,514.6 | 177.3 | 14.18× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,813.4 | 338.9 | 14.20× faster |
| random.seed | seed value | 1,184.5 | 83.0 | 14.27× faster |
| Output reuse: var | 8 × 3, float64 | 4,710.4 | 327.7 | 14.37× faster |
| tile | 3 elements | 1,798.7 | 124.8 | 14.41× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 27,487.3 | 1,877.7 | 14.64× faster |
| Output reuse: mean | 8 × 3, float64 | 2,091.4 | 142.7 | 14.66× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,777.6 | 461.9 | 14.67× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,135.8 | 1,847.6 | 14.69× faster |
| roll | 3 elements | 3,897.4 | 262.9 | 14.82× faster |
| Output reuse: cumprod | 512 × 32, float64, packed, axis 0 | 50,413.7 | 3,398.4 | 14.83× faster |
| Output reuse: isposinf | 8 × 3, float64 | 950.1 | 64.0 | 14.85× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,668.9 | 110.3 | 15.13× faster |
| nanmax | 3 elements, finite/NaN | 1,524.7 | 100.5 | 15.17× faster |
| Array protocol: contains | 3 int64 elements | 940.1 | 61.7 | 15.24× faster |
| Output reuse: std | 8 × 3, float64 | 5,086.5 | 331.4 | 15.35× faster |
| Output reuse: cumsum | 512 × 32, float64, transposed, axis 0 | 105,364.5 | 6,824.4 | 15.44× faster |
| Output reuse: fabs | 512 × 3, float64 | 2,716.7 | 173.7 | 15.64× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 204,765.3 | 12,985.4 | 15.77× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,515.7 | 472.0 | 15.92× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,038.0 | 438.2 | 16.06× faster |
| sum | 128 values, packed bool | 1,245.8 | 77.2 | 16.14× faster |
| Arguments: unique equal nan | 8 elements | 4,456.5 | 275.8 | 16.16× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 29,846.9 | 1,827.5 | 16.33× faster |
| argwhere | 3 elements | 1,547.4 | 94.3 | 16.41× faster |
| nanmin | 3 elements, finite/NaN | 1,539.7 | 92.0 | 16.74× faster |
| Arguments: var ddof | 8 × 3, float64 | 4,816.6 | 287.8 | 16.74× faster |
| Output reuse: nansum along axis 1 | 8 × 33, float64, finite/NaN | 2,609.0 | 152.2 | 17.14× faster |
| Arguments: unique options | 8 elements | 7,735.1 | 433.6 | 17.84× faster |
| Arguments: var correction | 8 × 3, float64 | 4,856.6 | 270.9 | 17.93× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,506.4 | 139.2 | 18.01× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 26,513.3 | 1,445.9 | 18.34× faster |
| mean method: out | 512 × 4 × 3, float64 | 26,473.1 | 1,435.9 | 18.44× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,894.8 | 1,405.7 | 19.13× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,396.9 | 1,405.7 | 19.49× faster |
| unique | 1,024 elements | 7,270.8 | 370.3 | 19.63× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,161.2 | 258.2 | 19.99× faster |
| unique: return counts | 512 elements | 6,240.5 | 311.3 | 20.05× faster |
| Typed indices: take | 32 indices, reversed float64 vector, Boolean indices | 3,578.8 | 176.3 | 20.30× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,107.9 | 250.8 | 20.37× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,690.9 | 1,205.0 | 20.49× faster |
| Arguments: var dtype | 8 × 3, float64 | 4,800.8 | 233.7 | 20.54× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,087.5 | 1,210.0 | 20.73× faster |
| nansum | 3 elements, finite/NaN | 2,125.3 | 102.4 | 20.75× faster |
| allclose | 16 × 16, strided float64, broadcast column | 12,032.8 | 562.8 | 21.38× faster |
| Output reuse: ptp | 512 × 3, float64 | 15,281.2 | 712.2 | 21.46× faster |
| Arguments: std correction | 8 × 3, float64 | 5,127.1 | 237.6 | 21.58× faster |
| sum function: out | 512 × 4 × 3, float64 | 25,644.8 | 1,184.8 | 21.64× faster |
| Typed indices: take | 32 indices, reversed float64 vector, stepped int64 indices | 3,477.5 | 159.8 | 21.76× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 25,880.7 | 1,174.8 | 22.03× faster |
| isclose | 16 × 16, strided float64, broadcast column | 10,372.4 | 426.6 | 24.31× faster |
| Typed indices: take | 1,024 indices, 65,536-element reversed float64 vector | 21,588.9 | 886.2 | 24.36× faster |
| isclose | 16 × 16, strided int64, broadcast column | 11,000.2 | 420.6 | 26.15× faster |
| unique | 3 elements | 4,537.1 | 153.9 | 29.48× faster |
| sum | 16,384 values, packed bool | 7,356.1 | 226.4 | 32.49× faster |
| unique: axis=0, return index | 8 × 2 | 13,761.3 | 421.7 | 32.63× faster |
| std | 3 elements | 5,231.0 | 157.5 | 33.21× faster |
| isclose | 3 elements | 7,781.4 | 224.2 | 34.71× faster |
| unique: axis=0, return counts | 512 × 2 | 127,239.7 | 3,654.9 | 34.81× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,711.4 | 532.2 | 35.16× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 17,564.8 | 495.5 | 35.45× faster |
| unique: axis=0, return counts | 8 × 2 | 15,523.4 | 431.8 | 35.95× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,177.6 | 3,775.4 | 37.13× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 181,694.0 | 4,863.3 | 37.36× faster |
| var | 3 elements | 4,882.5 | 122.0 | 40.02× faster |
| unique: axis=0, return index | 512 × 2 | 132,506.2 | 3,293.5 | 40.23× faster |
| unique: multidimensional rows | 8 × 8 × 4, strided int64, all options | 62,716.4 | 1,551.0 | 40.44× faster |
| allclose | 3 elements | 10,012.3 | 159.8 | 62.66× faster |
| cross | 3 elements | 10,029.0 | 85.5 | 117.30× faster |
| 3D vector cross product | pre-existing rows | 10,043.0 | 83.7 | 119.99× faster |
| Array protocol: repr | 3 int64 elements | 12,217.0 | 98.2 | 124.41× faster |
| Typed indices: take | 32 indices, 65,536-element reversed float64 vector | 20,021.3 | 145.2 | 137.89× faster |
| coplanar | 4 points | 11,641.2 | 46.8 | 248.74× faster |
| coplanar | 1,024 points | 752,347.2 | 973.3 | 772.99× faster |
| get vector math | Python setting | — | 52.5 | — |
| set vector math | Python setting | — | 53.8 | — |
| vector math | Python setting | — | 896.0 | — |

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
